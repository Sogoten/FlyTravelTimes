-- FlyTravelTimes Core
-- Shows a progress bar during flight paths

FlyTravelTimes = FlyTravelTimes or {}
local FTT = FlyTravelTimes

-- Saved variables (defaults are merged into existing DBs so new keys are always present)
local DEFAULTS = {
    enabled = true,
    showEstimate = true,
    barWidth = 300,
    barHeight = 30,
    posX = 0,
    posY = 200,
    barStyle = "classic", -- Default style
    fontSize = 13,        -- Font size for bar text
    barLocked = false,    -- Whether the bar is locked in place
    learned = {},         -- Flight times measured in-game for routes missing from FlightData
    landingAlert = true,  -- Sound + taskbar flash shortly before landing
    alertSeconds = 10,    -- How many seconds before landing the alert fires
    showPercent = true,   -- Show percentage on the bar text
    showArrival = false,  -- Show arrival clock time on the bar text
    barTexture = "Blizzard",          -- Bar texture (LibSharedMedia name or built-in)
    barFont = "Friz Quadrata TT",     -- Bar font (LibSharedMedia name or built-in)
    timeFormat = "colon",             -- "colon" = 1:45, "words" = 1m 45s, "seconds" = 105s
    fadeAnimation = true,             -- Fade the bar in and out
    scans = {},                       -- Flight node names collected with /ftt scan
    scanAuto = false,                 -- Scan automatically whenever a flight map opens
    stats = {},                       -- Flight statistics (see Stats.lua)
    minimapHide = false,              -- Hide the minimap button
    minimapAngle = 200,               -- Minimap button position (degrees)
}

FlyTravelTimesDB = FlyTravelTimesDB or {}
for k, v in pairs(DEFAULTS) do
    if FlyTravelTimesDB[k] == nil then
        FlyTravelTimesDB[k] = v
    end
end

-- Local variables
local flightStartTime = nil
local flightDuration = nil
local sourceNode = nil
local destNode = nil
local updateTimer = 0

-- Learning (measures routes that are not in FlightData)
local learnFrom, learnTo, learnStart = nil, nil, nil
local learnExpected = nil -- duration the timer used for this flight (nil = unknown route)
local LEARN_MIN_SECONDS = 10
local LEARN_ANNOUNCE_DIFF = 3 -- seconds
local LEARN_SAME_SECONDS = 2   -- measured within this of the database = same time, keep the database

local function LearnKey(a, b)
    return tostring(a) .. ">" .. tostring(b)
end

-- Detect game version
local function GetGameVersion()
    local _, _, _, tocversion = GetBuildInfo()

    -- WoW Forever (1.60.x, Interface 16xxx): own FOREVER table first, CLASSIC as fallback.
    -- Classic Era is 11508, so this range doesn't collide.
    if (WOW_PROJECT_CAMELOT and WOW_PROJECT_ID == WOW_PROJECT_CAMELOT)
        or (tocversion >= 16000 and tocversion < 20000) then
        return "FOREVER"
    end

    if tocversion >= 90000 then
        return "RETAIL"
    elseif tocversion >= 50000 then
        return "MOP" -- Mists of Pandaria Remix or Classic MoP
    elseif tocversion >= 40000 then
        return "CATA"
    elseif tocversion >= 30000 then
        return "WOTLK"
    elseif tocversion >= 20000 then
        return "TBC"
    else
        return "CLASSIC"
    end
end

-- Get player faction
local function GetPlayerFaction()
    local faction = UnitFactionGroup("player")
    -- UnitFactionGroup can return "Neutral" (e.g. unaligned Pandaren)
    -- or nil in rare cases. Default to "Alliance" as fallback.
    if faction ~= "Horde" and faction ~= "Alliance" then
        -- Try both factions when neutral - caller handles this
        return "Alliance"
    end
    return faction
end

FTT.GetGameVersion = GetGameVersion
FTT.GetPlayerFaction = GetPlayerFaction

-- Strip ", Zone Name" suffix from Retail taxi node names
-- e.g. "Thrallmar, Hellfire Peninsula" -> "Thrallmar"
local function StripZoneSuffix(name)
    if not name then return name end
    local stripped = name:match("^(.-)%s*,.*$")
    return stripped or name
end

-- Client node names that differ from the names used in FlightData.lua
local NODE_ALIASES = {
    ["Moonglade"] = "Nighthaven, Moonglade", -- WoW Forever
}

-- FOREVER table keys have no ", Zone" suffix; Forever calls the Moonglade node "Nighthaven"
local BARE_ALIASES = {
    ["Nighthaven"] = "Moonglade",
}

local function BareName(name)
    local bare = StripZoneSuffix(name)
    return BARE_ALIASES[bare] or bare
end

local function GetPair(tbl, a, b)
    local row = tbl and tbl[a]
    return row and row[b] or nil
end

-- Get flight time between two nodes BY NAME.
-- ignoreLearned = true returns the database value only (used to compare live measurements).
function FTT:GetFlightTime(fromName, toName, ignoreLearned)
    local rawFrom, rawTo = fromName, toName

    -- Measured in-game time for this exact direction wins over the database
    -- (the DB is not always symmetric: A>B and B>A can differ by ~20s)
    local learned = FlyTravelTimesDB.learned
    if not ignoreLearned and learned and learned[LearnKey(rawFrom, rawTo)] then
        return learned[LearnKey(rawFrom, rawTo)]
    end
    -- Translate localized node names to English before lookup
    fromName = FlyTravelTimes:TranslateNodeName(fromName)
    toName = FlyTravelTimes:TranslateNodeName(toName)
    fromName = NODE_ALIASES[fromName] or fromName
    toName = NODE_ALIASES[toName] or toName
    local version = GetGameVersion()
    local faction = GetPlayerFaction()

    local db = self.FlightDB
    if db then
        -- Sources in priority order, each with the name pairs to try
        -- (Retail returns "NodeName, ZoneName" - also try without the zone suffix)
        local fromStripped, toStripped = StripZoneSuffix(fromName), StripZoneSuffix(toName)
        local sources = {}
        if version == "FOREVER" and db.FOREVER and db.FOREVER[faction] then
            sources[#sources + 1] = { db.FOREVER[faction], { { BareName(fromName), BareName(toName) } } }
        end
        local fullVersion = (version == "FOREVER") and "CLASSIC" or version
        if db[fullVersion] and db[fullVersion][faction] then
            local pairs_ = { { fromName, toName } }
            if fromStripped ~= fromName or toStripped ~= toName then
                pairs_[#pairs_ + 1] = { fromStripped, toStripped }
            end
            sources[#sources + 1] = { db[fullVersion][faction], pairs_ }
        end

        -- Direct direction in every source first, then the reverse direction
        for _, src in ipairs(sources) do
            for _, n in ipairs(src[2]) do
                local t = GetPair(src[1], n[1], n[2])
                if t then return t end
            end
        end
        for _, src in ipairs(sources) do
            for _, n in ipairs(src[2]) do
                local t = GetPair(src[1], n[2], n[1])
                if t then return t end
            end
        end
    end

    -- Fallback: flight times measured in-game (routes missing from FlightData)
    if not ignoreLearned and learned then
        local t = learned[LearnKey(rawTo, rawFrom)]
        if t then return t end
    end

    -- WoW Forever: add up the known times of the legs of this route (RouteSum.lua)
    if not ignoreLearned and version == "FOREVER" and self.SumRoute then
        local t = self:SumRoute(rawFrom, rawTo)
        if t then return t, true end
    end

    -- Last resort (WoW Forever): estimate from the path length. Second value = approximate.
    -- Not returned when ignoreLearned, so a real measurement is always saved.
    if not ignoreLearned and version == "FOREVER" and self.FlightEstimates then
        local t = GetPair(self.FlightEstimates[faction], BareName(fromName), BareName(toName))
        if t then return t, true end
    end

    return nil
end

-- Create the flight timer bar
local timerFrame = CreateFrame("Frame", "FlyTravelTimesFrame", UIParent)
timerFrame:SetSize(FlyTravelTimesDB.barWidth, FlyTravelTimesDB.barHeight)
timerFrame:SetPoint("CENTER", FlyTravelTimesDB.posX, FlyTravelTimesDB.posY)
timerFrame:Hide()

-- Apply font size to bar text and route label
local function ApplyFontSize(size)
    size = size or FlyTravelTimesDB.fontSize or 13
    local name = FTT.Media:Resolve("font", FlyTravelTimesDB.barFont)
    FTT.Media:SetFont(timerFrame.text, name, size, "OUTLINE")
    FTT.Media:SetFont(timerFrame.routeLabel, name, math.max(size - 2, 8), "OUTLINE")
end

-- Apply the saved bar texture (colors come from the bar style, so re-apply it)
local function ApplyBarTexture()
    local name = FTT.Media:Resolve("statusbar", FlyTravelTimesDB.barTexture)
    timerFrame.bar:SetStatusBarTexture(FTT.Media:TexturePath(name))
    if FTT.BarStyles and FlyTravelTimesDB.barStyle then
        FTT.BarStyles:ApplyStyle(FlyTravelTimesDB.barStyle, timerFrame)
    end
end

-- Resize the bar live (used by the options panel)
local function ApplySize(width, height)
    timerFrame:SetSize(width, height)
    timerFrame.bar.spark:SetSize(20, math.max(height - 8, 1) * 2.5)
end

-- Exposed for Options.lua
FTT.timerFrame = timerFrame
FTT.ApplyFontSize = ApplyFontSize
FTT.ApplyBarTexture = ApplyBarTexture
FTT.ApplySize = ApplySize

-- Format a duration according to the chosen time format
-- colon = 1:45, words = 1m 45s, seconds = 105s
local function FormatTime(seconds, formatOverride)
    if not seconds then return "??:??" end
    seconds = math.max(math.floor(seconds), 0)
    local fmt = formatOverride or FlyTravelTimesDB.timeFormat
    local L = FTT.L or {}
    local mins = math.floor(seconds / 60)
    local secs = seconds % 60
    if fmt == "seconds" then
        return string.format("%d%s", seconds, L["TIME_SEC"] or "s")
    elseif fmt == "words" then
        if mins == 0 then
            return string.format("%d%s", secs, L["TIME_SEC"] or "s")
        end
        return string.format("%d%s %d%s", mins, L["TIME_MIN"] or "m", secs, L["TIME_SEC"] or "s")
    end
    return string.format("%d:%02d", mins, secs)
end
FTT.FormatTime = FormatTime

-- Fade in / out (own OnUpdate driver: no AnimationGroup API differences between clients)
local FADE_TIME = 0.35
local fadeDir = 0
local fader = CreateFrame("Frame")
fader:Hide()
fader:SetScript("OnUpdate", function(self, elapsed)
    local step = elapsed / FADE_TIME
    if fadeDir > 0 then
        local a = math.min(1, timerFrame:GetAlpha() + step)
        timerFrame:SetAlpha(a)
        if a >= 1 then fadeDir = 0; self:Hide() end
    elseif fadeDir < 0 then
        local a = math.max(0, timerFrame:GetAlpha() - step)
        timerFrame:SetAlpha(a)
        if a <= 0 then
            fadeDir = 0
            self:Hide()
            timerFrame:Hide()
            timerFrame:SetAlpha(1)
        end
    else
        self:Hide()
    end
end)

local function ShowBar()
    if FlyTravelTimesDB.fadeAnimation ~= false then
        if not timerFrame:IsShown() then timerFrame:SetAlpha(0) end
        timerFrame:Show()
        fadeDir = 1
        fader:Show()
    else
        fadeDir = 0
        fader:Hide()
        timerFrame:SetAlpha(1)
        timerFrame:Show()
    end
end

local function HideBar()
    if FlyTravelTimesDB.fadeAnimation ~= false and timerFrame:IsShown() then
        fadeDir = -1
        fader:Show()
    else
        fadeDir = 0
        fader:Hide()
        timerFrame:Hide()
        timerFrame:SetAlpha(1)
    end
end

-- Make it movable (respects lock state)
timerFrame:SetMovable(true)
timerFrame:EnableMouse(true)
timerFrame:RegisterForDrag("LeftButton")
timerFrame:SetScript("OnDragStart", function(self)
    if not FlyTravelTimesDB.barLocked then
        self:StartMoving()
    end
end)
timerFrame:SetScript("OnDragStop", function(self)
    self:StopMovingOrSizing()
    local point, _, _, x, y = self:GetPoint()
    FlyTravelTimesDB.posX = x
    FlyTravelTimesDB.posY = y
end)

-- Shift + Left Click: insert ETA message into active chat box
timerFrame:SetScript("OnMouseDown", function(self, button)
    if button == "LeftButton" and IsShiftKeyDown() then
        if sourceNode and destNode and flightStartTime and flightDuration then
            local remaining = flightDuration - (GetTime() - flightStartTime)
            if remaining < 0 then remaining = 0 end
            local msg = string.format("<%s > %s>  ETA: %s", sourceNode, destNode, FormatTime(remaining))
            local editBox = ChatEdit_GetActiveWindow and ChatEdit_GetActiveWindow()
            if editBox then
                editBox:Insert(msg)
            else
                -- Fallback: open Say and insert
                ChatFrame_OpenChat(msg)
            end
        end
    end
end)

-- Background
timerFrame.bg = timerFrame:CreateTexture(nil, "BACKGROUND")
timerFrame.bg:SetAllPoints()
timerFrame.bg:SetColorTexture(0, 0, 0, 0.8)

-- Border
timerFrame.border = timerFrame:CreateTexture(nil, "BORDER")
timerFrame.border:SetAllPoints()
timerFrame.border:SetColorTexture(0.3, 0.3, 0.3, 1)
timerFrame.border:SetPoint("TOPLEFT", 1, -1)
timerFrame.border:SetPoint("BOTTOMRIGHT", -1, 1)

-- Progress bar
timerFrame.bar = CreateFrame("StatusBar", nil, timerFrame)
timerFrame.bar:SetPoint("TOPLEFT", 4, -4)
timerFrame.bar:SetPoint("BOTTOMRIGHT", -4, 4)
timerFrame.bar:SetStatusBarTexture("Interface\\TargetingFrame\\UI-StatusBar")
timerFrame.bar:SetStatusBarColor(0.2, 0.6, 1.0)
timerFrame.bar:SetMinMaxValues(0, 100)
timerFrame.bar:SetValue(0)

-- Progress bar background
timerFrame.bar.bg = timerFrame.bar:CreateTexture(nil, "BACKGROUND")
timerFrame.bar.bg:SetAllPoints(timerFrame.bar)
timerFrame.bar.bg:SetColorTexture(0.1, 0.1, 0.1, 0.5)

-- Text overlay
timerFrame.text = timerFrame.bar:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
timerFrame.text:SetPoint("CENTER")
timerFrame.text:SetTextColor(1, 1, 1)

-- Route label (above bar)
timerFrame.routeLabel = timerFrame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
timerFrame.routeLabel:SetPoint("BOTTOM", timerFrame, "TOP", 0, 4)
timerFrame.routeLabel:SetTextColor(1, 1, 1)
timerFrame.routeLabel:SetFont("Fonts\\FRIZQT__.TTF", 11, "OUTLINE")

-- Spark effect
timerFrame.bar.spark = timerFrame.bar:CreateTexture(nil, "OVERLAY")
timerFrame.bar.spark:SetTexture("Interface\\CastingBar\\UI-CastingBar-Spark")
timerFrame.bar.spark:SetBlendMode("ADD")
timerFrame.bar.spark:SetSize(20, timerFrame.bar:GetHeight() * 2.5)

-- Bar text (remaining time, optional percentage, optional arrival clock time)
local flightApprox = false -- current duration is a length-based estimate

local function BuildBarText(remaining, percentage)
    local L = FTT.L or {}
    local text
    local left = (flightApprox and "~" or "") .. FormatTime(remaining)
    if FlyTravelTimesDB.showPercent ~= false then
        text = string.format(L["REMAINING"] or "%s remaining (%d%%)", left, percentage)
    else
        text = string.format(L["REMAINING_NOPCT"] or "%s remaining", left)
    end
    if FlyTravelTimesDB.showArrival then
        local arrival = date("%H:%M", math.floor(time() + remaining))
        text = text .. "  |  " .. string.format(L["ARRIVES"] or "Arrives %s", arrival)
    end
    return text
end

-- Landing alert: sound + taskbar flash + chat line
local alertFired = false

local function FireLandingAlert(seconds)
    local L = FTT.L or {}
    local sound = (SOUNDKIT and SOUNDKIT.READY_CHECK) or 8960
    if PlaySound then pcall(PlaySound, sound, "Master") end
    if FlashClientIcon then pcall(FlashClientIcon) end
    print(string.format("|cff00ff00%s:|r %s", L["ADDON_NAME"] or "FlyTravelTimes",
        string.format(L["LANDING_SOON"] or "Landing in %d seconds!", math.floor(seconds or 0))))
end
FTT.FireLandingAlert = FireLandingAlert

-- Once per 24 hours (account wide), WoW Forever only: a short note about WubEx
local function ShowAddonNote()
    if not (FlyTravelTimesDB.enabled and FlyTravelTimesDB.showEstimate) then return end
    if GetGameVersion() ~= "FOREVER" then return end
    local now = time()
    if now - (FlyTravelTimesDB.lastAddonNote or 0) < 86400 then return end
    FlyTravelTimesDB.lastAddonNote = now
    print("|cff00ff00FlyTravelTimes:|r Need a summon, food & water or a locked box opened? Check out our new addon, |cffFFD700WubEx|r (a fork of Wuber), on CurseForge!")
end

-- Start flight timer
function FTT:StartFlightTimer(duration, fromNode, toNode, approx)
    if not FlyTravelTimesDB.enabled then return end
    
    flightStartTime = GetTime()
    flightDuration = duration
    flightApprox = approx and true or false
    alertFired = false
    sourceNode = fromNode
    destNode = toNode
    
    timerFrame.bar:SetMinMaxValues(0, duration)
    
    -- Set route label
    timerFrame.routeLabel:SetText(string.format("%s > %s", fromNode or "?", toNode or "?"))
    
    ShowBar()
    
    if FlyTravelTimesDB.showEstimate then
        local L = FTT.L or {}
        print(string.format("|cff00ff00FlyTravelTimes:|r %s",
            string.format(L["FLIGHT_TIME"] or "Estimated flight time: %s", (flightApprox and "~" or "") .. FormatTime(duration))))
    end
end

-- Stop flight timer
function FTT:StopFlightTimer()
    alertFired = false
    flightStartTime = nil
    flightDuration = nil
    sourceNode = nil
    destNode = nil
    HideBar()
end

-- Update the timer bar
timerFrame:SetScript("OnUpdate", function(self, elapsed)
    if not flightStartTime or not flightDuration then
        return
    end
    
    updateTimer = updateTimer + elapsed
    if updateTimer < 0.05 then return end
    updateTimer = 0
    
    local currentTime = GetTime()
    local elapsedTime = currentTime - flightStartTime
    local remaining = flightDuration - elapsedTime
    
    if remaining <= 0 then
        if UnitOnTaxi("player") then
            -- Still flying (estimate was too short): keep the bar full until control is regained
            local L = FTT.L or {}
            self.bar:SetValue(flightDuration)
            self.text:SetText(BuildBarText(0, 100))
            self.bar.spark:SetPoint("CENTER", self.bar, "RIGHT", 0, 0)
        else
            FTT:StopFlightTimer()
        end
        return
    end
    
    -- Landing alert (only for flights longer than the alert window)
    if not alertFired and FlyTravelTimesDB.landingAlert then
        local window = FlyTravelTimesDB.alertSeconds or 10
        if flightDuration > window and remaining <= window then
            alertFired = true
            FireLandingAlert(remaining)
        end
    end

    -- Update bar
    self.bar:SetValue(elapsedTime)
    
    -- Update text
    local percentage = (elapsedTime / flightDuration) * 100
    local L = FTT.L or {}
    self.text:SetText(BuildBarText(remaining, percentage))
    
    -- Update spark position
    local progress = elapsedTime / flightDuration
    local width = self.bar:GetWidth()
    self.bar.spark:SetPoint("CENTER", self.bar, "LEFT", width * progress, 0)
end)

-- Hook into taxi system
local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("TAXIMAP_OPENED")
eventFrame:RegisterEvent("TAXIMAP_CLOSED")
eventFrame:RegisterEvent("PLAYER_CONTROL_LOST")
eventFrame:RegisterEvent("PLAYER_CONTROL_GAINED")
eventFrame:RegisterEvent("ADDON_LOADED")
eventFrame:RegisterEvent("PLAYER_LOGIN")

-- True unless we clearly landed in a different zone than the destination node
-- ("Name, Zone" node names). Used to skip learning partial legs of multi-stop flights.
local function LandedNearDestination(destName)
    -- Chinese clients use a full-width comma
    local suffix = destName and destName:gsub("，", ","):match(",%s*(.+)$")
    if not suffix or not GetZoneText then return true end
    suffix = suffix:lower()
    local zones = { (GetZoneText() or ""):lower() }
    if GetRealZoneText then zones[#zones + 1] = (GetRealZoneText() or ""):lower() end
    for _, zone in ipairs(zones) do
        if zone ~= "" and (zone:sub(1, #suffix) == suffix or suffix:sub(1, #zone) == zone) then
            return true
        end
    end
    -- No zone information at all: do not block learning
    return zones[1] == "" and (zones[2] or "") == ""
end

local lastTaxiNodeName = nil
local selectedDestinationName = nil

-- Hook TakeTaxiNode to capture destination NAME (no global override -> no taint)
hooksecurefunc("TakeTaxiNode", function(destinationSlot)
    if TaxiNodeName then
        selectedDestinationName = TaxiNodeName(destinationSlot)
    end
end)

eventFrame:SetScript("OnEvent", function(self, event, ...)
    if event == "ADDON_LOADED" then
        local addonName = ...
        if addonName == "FlyTravelTimes" then
            local L = FTT.L or {}
            print(string.format("|cff00ff00%s|r %s", L["ADDON_NAME"] or "FlyTravelTimes", L["LOADED"] or "loaded! Use /ftt for options."))
            
            -- Apply saved bar style
            if FlyTravelTimesDB.barStyle and FTT.BarStyles then
                FTT.BarStyles:ApplyStyle(FlyTravelTimesDB.barStyle, timerFrame)
            end
            -- Apply saved texture, font size and size
            ApplyBarTexture()
            ApplyFontSize(FlyTravelTimesDB.fontSize or 13)
            ApplySize(FlyTravelTimesDB.barWidth or 300, FlyTravelTimesDB.barHeight or 30)
        end

    elseif event == "PLAYER_LOGIN" then
        -- All addons are loaded now, so media from LibSharedMedia packs is available
        ApplyBarTexture()
        ApplyFontSize(FlyTravelTimesDB.fontSize or 13)
        
    elseif event == "TAXIMAP_OPENED" then
        -- Store the current node NAME when taxi map opens
        selectedDestinationName = nil
        lastTaxiNodeName = nil
        if FTT.Scan then FTT.Scan:OnTaxiMapOpened() end
        
        if NumTaxiNodes and TaxiNodeGetType and TaxiNodeName then
            local numNodes = NumTaxiNodes()
            for i = 1, numNodes do
                if TaxiNodeGetType(i) == "CURRENT" then
                    lastTaxiNodeName = TaxiNodeName(i)
                    break
                end
            end
        end
        
    elseif event == "PLAYER_CONTROL_LOST" then
        local controlLostTime = GetTime()
        -- Check if we're on a flight path
        C_Timer.After(0.2, function()
            if UnitOnTaxi("player") and lastTaxiNodeName and selectedDestinationName then
                local duration, approx = FTT:GetFlightTime(lastTaxiNodeName, selectedDestinationName)
                -- Always measure the real flight time so the next flight on this route is exact
                learnFrom, learnTo, learnStart = lastTaxiNodeName, selectedDestinationName, controlLostTime
                learnExpected = duration
                if duration then
                    FTT:StartFlightTimer(duration, lastTaxiNodeName, selectedDestinationName, approx)
                else
                    -- Flight path not in database: measured below for next time
                    local L = FTT.L or {}
                    if FlyTravelTimesDB.showEstimate then
                        local version = GetGameVersion()
                        local faction = GetPlayerFaction()
                        print(string.format("|cff00ff00%s:|r Flight path not in database [%s/%s]: %s -> %s",
                            L["ADDON_NAME"] or "FlyTravelTimes",
                            version, faction,
                            tostring(lastTaxiNodeName), tostring(selectedDestinationName)))
                        local loc = GetLocale()
                        if not FTT.scanHintShown and loc ~= "enUS" and loc ~= "enGB"
                            and FTT:TranslateNodeName(lastTaxiNodeName) == lastTaxiNodeName then
                            FTT.scanHintShown = true
                            print("|cff00ff00FlyTravelTimes:|r Your client language is not fully supported yet. "
                                .. "Help add it: visit flight masters with /ftt scan auto, then /ftt scan export.")
                        end
                    end
                end
                ShowAddonNote()   -- real flights only, after the flight message
                selectedDestinationName = nil
            end
        end)
        
    elseif event == "PLAYER_CONTROL_GAINED" then
        -- Flight ended
        if flightStartTime then
            FTT:StopFlightTimer()
        end
        if learnStart and learnFrom and learnTo then
            local cFrom, cTo, cExpected = learnFrom, learnTo, learnExpected
            local measured = math.floor(GetTime() - learnStart + 0.5)
            -- Only ignore really short measurements. A live time that differs a lot from the
            -- database is exactly what we want to catch, so there is no upper/lower ratio limit.
            if measured >= LEARN_MIN_SECONDS then
                -- Wait a moment so the zone text is settled, then make sure we really
                -- landed at the chosen destination (not at an intermediate stop)
                C_Timer.After(0.5, function()
                    if not LandedNearDestination(cTo) then return end
                    if FTT.Stats then FTT.Stats:Record(cFrom, cTo, measured) end
                    FlyTravelTimesDB.learned = FlyTravelTimesDB.learned or {}
                    local key = LearnKey(cFrom, cTo)
                    local dbTime = FTT:GetFlightTime(cFrom, cTo, true)
                    if dbTime and math.abs(dbTime - measured) <= LEARN_SAME_SECONDS then
                        -- Same as the database: nothing to remember (drop an older, different measurement)
                        FlyTravelTimesDB.learned[key] = nil
                        return
                    end
                    local previous = FlyTravelTimesDB.learned[key] or cExpected
                    FlyTravelTimesDB.learned[key] = measured
                    -- Only announce when it is new or differs noticeably from what we had
                    if not previous or math.abs(previous - measured) >= LEARN_ANNOUNCE_DIFF then
                        local L = FTT.L or {}
                        print(string.format("|cff00ff00%s:|r %s", L["ADDON_NAME"] or "FlyTravelTimes",
                            string.format(L["FLIGHT_LEARNED"] or "Learned flight time: %s > %s = %s",
                                cFrom, cTo, FormatTime(measured))))
                    end
                end)
            end
        end
        learnFrom, learnTo, learnStart, learnExpected = nil, nil, nil, nil
        selectedDestinationName = nil
        lastTaxiNodeName = nil
    end
end)

-- Hook taxi map tooltips to show flight times
if TaxiNodeOnButtonEnter then
    hooksecurefunc("TaxiNodeOnButtonEnter", function(button)
        if not button or not GameTooltip then return end
        
        local buttonID = button:GetID()
        if not buttonID or TaxiNodeGetType(buttonID) ~= "REACHABLE" then
            return
        end
        
        -- Get current node name
        local fromName = lastTaxiNodeName
        if not fromName and NumTaxiNodes and TaxiNodeGetType and TaxiNodeName then
            local numNodes = NumTaxiNodes()
            for i = 1, numNodes do
                if TaxiNodeGetType(i) == "CURRENT" then
                    fromName = TaxiNodeName(i)
                    break
                end
            end
        end
        
        -- Get destination node name
        local toName = TaxiNodeName and TaxiNodeName(buttonID)
        
        if fromName and toName then
            local duration, approx = FTT:GetFlightTime(fromName, toName)
            if duration then
                -- Add flight time to tooltip with clock icon
                GameTooltip:AddLine(string.format("|TInterface\\Icons\\INV_Misc_PocketWatch_02:16|t %s", (approx and "~" or "") .. FormatTime(duration)), 1, 1, 1)
                GameTooltip:Show()
            end
        end
    end)
end

-- Slash commands
SLASH_FLYTRAVELTIMES1 = "/ftt"
SLASH_FLYTRAVELTIMES2 = "/flytraveltimes"

SlashCmdList["FLYTRAVELTIMES"] = function(msg)
    msg = string.lower(msg or "")
    local L = FTT.L or {}
    
    -- Handle "style" commands
    if msg:match("^style") then
        local styleName = msg:match("^style%s+(.+)")
        
        if styleName == "list" then
            -- Show all available styles
            print(string.format("|cff00ff00%s|r Available bar styles:", L["ADDON_NAME"] or "FlyTravelTimes"))
            local styles = FTT.BarStyles:GetStyleList()
            for _, style in ipairs(styles) do
                local current = (FlyTravelTimesDB.barStyle == style.key) and " |cff00ff00(current)|r" or ""
                print(string.format("  |cffFFD700%s|r - %s%s", style.name, style.description, current))
                print(string.format("    Usage: /ftt style %s", style.key))
            end
            return
            
        elseif styleName then
            -- Apply a style
            if FTT.BarStyles.styles[styleName] then
                FlyTravelTimesDB.barStyle = styleName
                FTT.BarStyles:ApplyStyle(styleName, timerFrame)
                local styleDef = FTT.BarStyles.styles[styleName]
                print(string.format("|cff00ff00%s:|r Bar style changed to |cffFFD700%s|r", L["ADDON_NAME"] or "FlyTravelTimes", styleDef.name))
            else
                print(string.format("|cff00ff00%s:|r Unknown style '%s'. Use /ftt style list to see all styles.", L["ADDON_NAME"] or "FlyTravelTimes", styleName))
            end
            return
        else
            print(string.format("|cff00ff00%s:|r Usage: /ftt style <name> or /ftt style list", L["ADDON_NAME"] or "FlyTravelTimes"))
            return
        end
    end
    
    if msg == "toggle" then
        FlyTravelTimesDB.enabled = not FlyTravelTimesDB.enabled
        print(string.format("|cff00ff00%s:|r %s", 
            L["ADDON_NAME"] or "FlyTravelTimes",
            FlyTravelTimesDB.enabled and (L["ENABLED"] or "Enabled") or (L["DISABLED"] or "Disabled")))
            
    elseif msg == "estimate" then
        FlyTravelTimesDB.showEstimate = not FlyTravelTimesDB.showEstimate
        print(string.format("|cff00ff00%s:|r %s", 
            L["ADDON_NAME"] or "FlyTravelTimes",
            FlyTravelTimesDB.showEstimate and (L["ESTIMATE_ON"] or "Estimate messages enabled") or (L["ESTIMATE_OFF"] or "Estimate messages disabled")))
            
    elseif msg == "test" then
        FTT:StartFlightTimer(120, "Test Location A", "Test Location B")
        print(string.format("|cff00ff00%s:|r %s", L["ADDON_NAME"] or "FlyTravelTimes", L["TESTING"] or "Testing 2 minute flight"))
        
    elseif msg == "reset" then
        timerFrame:ClearAllPoints()
        timerFrame:SetPoint("CENTER", 0, 200)
        FlyTravelTimesDB.posX = 0
        FlyTravelTimesDB.posY = 200
        print(string.format("|cff00ff00%s:|r %s", L["ADDON_NAME"] or "FlyTravelTimes", L["POSITION_RESET"] or "Position reset"))
        
    elseif msg == "lock" then
        FlyTravelTimesDB.barLocked = not FlyTravelTimesDB.barLocked
        local statusMsg = FlyTravelTimesDB.barLocked and (L["BAR_LOCKED"] or "Bar locked") or (L["BAR_UNLOCKED"] or "Bar unlocked")
        print(string.format("|cff00ff00%s:|r %s", L["ADDON_NAME"] or "FlyTravelTimes", statusMsg))

    elseif msg == "config" or msg == "options" or msg == "settings" then
        if FTT.OpenOptions then
            FTT:OpenOptions()
        end

    elseif msg == "stats" then
        if FTT.Stats then FTT.Stats:Toggle() end

    elseif msg == "minimap" then
        if FTT.Stats then
            local shown = FTT.Stats:ToggleMinimap()
            print(string.format("|cff00ff00%s:|r %s", L["ADDON_NAME"] or "FlyTravelTimes",
                shown and (L["MINIMAP_SHOWN"] or "Minimap button shown") or (L["MINIMAP_HIDDEN"] or "Minimap button hidden")))
        end

    elseif msg == "alert" then
        FlyTravelTimesDB.landingAlert = not FlyTravelTimesDB.landingAlert
        print(string.format("|cff00ff00%s:|r %s", L["ADDON_NAME"] or "FlyTravelTimes",
            FlyTravelTimesDB.landingAlert and (L["ALERT_ON"] or "Landing alert enabled") or (L["ALERT_OFF"] or "Landing alert disabled")))

    elseif msg:match("^scan") then
        if FTT.Scan then FTT.Scan:Command(msg:match("^scan%s*(%a*)")) end

    elseif msg == "fade" then
        FlyTravelTimesDB.fadeAnimation = not (FlyTravelTimesDB.fadeAnimation ~= false)
        print(string.format("|cff00ff00%s:|r %s: %s", L["ADDON_NAME"] or "FlyTravelTimes",
            L["OPT_FADE"] or "Fade animation",
            FlyTravelTimesDB.fadeAnimation and (L["ENABLED"] or "Enabled") or (L["DISABLED"] or "Disabled")))

    elseif msg:match("^timeformat") then
        local fmt = msg:match("^timeformat%s+(%a+)")
        local order = { "colon", "words", "seconds" }
        if fmt ~= "colon" and fmt ~= "words" and fmt ~= "seconds" then
            -- no / unknown argument: cycle to the next format
            local idx = 1
            for i, v in ipairs(order) do
                if v == (FlyTravelTimesDB.timeFormat or "colon") then idx = i end
            end
            fmt = order[idx % #order + 1]
        end
        FlyTravelTimesDB.timeFormat = fmt
        print(string.format("|cff00ff00%s:|r %s: %s", L["ADDON_NAME"] or "FlyTravelTimes",
            L["OPT_TIME_FORMAT"] or "Time format", FormatTime(105)))

    elseif msg == "learned" then
        if FTT.Scan then FTT.Scan:ExportLearned() end

    elseif msg == "resettimes" then
        FlyTravelTimesDB.learned = {}
        print(string.format("|cff00ff00%s:|r %s", L["ADDON_NAME"] or "FlyTravelTimes",
            L["TIMES_RESET"] or "Learned flight times cleared"))

    elseif msg:match("^fontsize") then
        local sizeStr = msg:match("^fontsize%s+(%d+)")
        if sizeStr then
            local size = tonumber(sizeStr)
            if size and size >= 6 and size <= 32 then
                FlyTravelTimesDB.fontSize = size
                ApplyFontSize(size)
                print(string.format("|cff00ff00%s:|r %s", L["ADDON_NAME"] or "FlyTravelTimes",
                    string.format(L["FONT_SIZE_SET"] or "Font size set to %d", size)))
            else
                print(string.format("|cff00ff00%s:|r %s", L["ADDON_NAME"] or "FlyTravelTimes",
                    L["FONT_SIZE_RANGE"] or "Font size must be between 6 and 32"))
            end
        else
            print(string.format("|cff00ff00%s:|r %s", L["ADDON_NAME"] or "FlyTravelTimes",
                string.format(L["FONT_SIZE_CURRENT"] or "Current font size: %d. Usage: /ftt fontsize <6-32>", FlyTravelTimesDB.fontSize or 13)))
        end

    else
        print(string.format("|cff00ff00%s|r %s", L["ADDON_NAME"] or "FlyTravelTimes", L["CMD_HEADER"] or "commands:"))
        print("  " .. (L["CMD_CONFIG"] or "/ftt config - Open the options panel"))
        print("  " .. (L["CMD_ALERT"] or "/ftt alert - Toggle landing alert"))
        print("  " .. (L["CMD_TOGGLE"] or "/ftt toggle - Enable/disable addon"))
        print("  " .. (L["CMD_ESTIMATE"] or "/ftt estimate - Toggle estimate messages"))
        print("  " .. (L["CMD_TEST"] or "/ftt test - Test the timer bar"))
        print("  " .. (L["CMD_RESET"] or "/ftt reset - Reset bar position"))
        print("  " .. (L["CMD_LOCK"] or "/ftt lock - Lock/unlock the bar position"))
        print("  " .. (L["CMD_FONTSIZE"] or "/ftt fontsize <6-32> - Set font size"))
        print("  " .. (L["CMD_LEARNED"] or "/ftt learned - Show learned flight times"))
        print("  " .. (L["CMD_RESETTIMES"] or "/ftt resettimes - Clear learned flight times"))
        print("  " .. ((L["CMD_SCAN"] or "/ftt scan [auto|export|clear] - Record flight node names (help translate the addon)"):gsub("|+", "||")))
        print("  " .. (L["CMD_STATS"] or "/ftt stats - Show flight statistics"))
        print("  " .. (L["CMD_MINIMAP"] or "/ftt minimap - Show/hide the minimap button"))
        print("  " .. ((L["CMD_FADE"] or "/ftt fade - Toggle fade animation"):gsub("|+", "||")))
        print("  " .. ((L["CMD_TIMEFORMAT"] or "/ftt timeformat [colon|words|seconds] - Change time format"):gsub("|+", "||")))
        print("  " .. ((L["CMD_STYLE"] or "/ftt style <name> - Change bar style"):gsub("|+", "||")))
        print("  " .. ((L["CMD_STYLELIST"] or "/ftt style list - Show all available styles"):gsub("|+", "||")))
        print("  " .. (L["CMD_HELP"] or "Drag the bar to move it"))
    end
end

-- ---------------------------------------------------------------------------
-- Update notice: addons of different players tell each other their version.
-- When someone runs a newer FlyTravelTimes you get a one-time chat message.
-- ---------------------------------------------------------------------------
local VERSION_PREFIX = "FlyTravelTimes"

local function GetMyVersion()
    local getMeta = (C_AddOns and C_AddOns.GetAddOnMetadata) or GetAddOnMetadata
    return getMeta and getMeta("FlyTravelTimes", "Version") or nil
end

-- "1.2.10" -> {1, 2, 10}
local function ParseVersion(v)
    local parts = {}
    for n in tostring(v or ""):gmatch("%d+") do
        parts[#parts + 1] = tonumber(n)
    end
    return parts
end

-- true when version a is newer than version b
local function IsNewerVersion(a, b)
    local x, y = ParseVersion(a), ParseVersion(b)
    if #x == 0 then return false end
    for i = 1, math.max(#x, #y) do
        local p, q = x[i] or 0, y[i] or 0
        if p ~= q then return p > q end
    end
    return false
end

local function SendVersion(kind, channel, target)
    local version = GetMyVersion()
    if not version or not C_ChatInfo or not C_ChatInfo.SendAddonMessage then return end
    pcall(C_ChatInfo.SendAddonMessage, VERSION_PREFIX, kind .. ":" .. version, channel, target)
end

local function BroadcastVersion()
    if IsInGuild and IsInGuild() then
        SendVersion("V", "GUILD")
    end
    if IsInRaid and IsInRaid() then
        SendVersion("V", "RAID")
    elseif IsInGroup and IsInGroup() then
        SendVersion("V", (LE_PARTY_CATEGORY_INSTANCE and IsInGroup(LE_PARTY_CATEGORY_INSTANCE)) and "INSTANCE_CHAT" or "PARTY")
    end
end

local versionFrame = CreateFrame("Frame")
versionFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
versionFrame:RegisterEvent("GROUP_ROSTER_UPDATE")
versionFrame:RegisterEvent("CHAT_MSG_ADDON")

if C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix then
    C_ChatInfo.RegisterAddonMessagePrefix(VERSION_PREFIX)
elseif RegisterAddonMessagePrefix then
    RegisterAddonMessagePrefix(VERSION_PREFIX)
end

local broadcastPending = false
local function ScheduleBroadcast(delay)
    if broadcastPending then return end
    broadcastPending = true
    C_Timer.After(delay, function()
        broadcastPending = false
        BroadcastVersion()
    end)
end

versionFrame:SetScript("OnEvent", function(self, event, ...)
    if event == "PLAYER_ENTERING_WORLD" then
        ScheduleBroadcast(10)
    elseif event == "GROUP_ROSTER_UPDATE" then
        ScheduleBroadcast(5)
    elseif event == "CHAT_MSG_ADDON" then
        local prefix, message, channel, sender = ...
        if prefix ~= VERSION_PREFIX or type(message) ~= "string" then return end
        local kind, remote = message:match("^(%a):(.+)$")
        if not remote then return end
        local mine = GetMyVersion()
        if not mine then return end

        if IsNewerVersion(remote, mine) then
            -- Tell the player once per newer version
            local seen = FlyTravelTimesDB.updateNoticeVersion
            if not seen or IsNewerVersion(remote, seen) then
                FlyTravelTimesDB.updateNoticeVersion = remote
                local L = FTT.L or {}
                print(string.format("|cff00ff00%s:|r %s", L["ADDON_NAME"] or "FlyTravelTimes",
                    string.format(L["UPDATE_AVAILABLE"] or "Version %s is available (you have %s). Update on CurseForge.", remote, mine)))
            end
        elseif kind == "V" and IsNewerVersion(mine, remote) and sender then
            -- The other player is behind: answer once so they hear about our version
            -- (kind "R" never triggers a reply, so this cannot loop)
            SendVersion("R", "WHISPER", sender)
        end
    end
end)
