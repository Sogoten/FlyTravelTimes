-- FlyTravelTimes Stats + minimap button (1.3.0)
-- Records every completed flight and shows totals in a small window / minimap tooltip.

FlyTravelTimes = FlyTravelTimes or {}
local FTT = FlyTravelTimes
FTT.Stats = {}
local Stats = FTT.Stats

local function T(key, default)
    return (FTT.L and FTT.L[key]) or default
end

local function DB()
    FlyTravelTimesDB.stats = FlyTravelTimesDB.stats or {}
    local s = FlyTravelTimesDB.stats
    s.flights = s.flights or 0
    s.seconds = s.seconds or 0
    s.routes = s.routes or {}
    s.since = s.since or (time and time() or 0)
    return s
end

local function Fmt(seconds)
    seconds = math.floor(seconds or 0)
    local d = math.floor(seconds / 86400)
    local h = math.floor((seconds % 86400) / 3600)
    local m = math.floor((seconds % 3600) / 60)
    local s = seconds % 60
    if d > 0 then return string.format("%dd %dh %dm", d, h, m) end
    if h > 0 then return string.format("%dh %dm %ds", h, m, s) end
    return string.format("%dm %ds", m, s)
end

local function RouteKey(from, to)
    return tostring(from) .. ">" .. tostring(to)
end

local function RouteLabel(key)
    local from, to = key:match("^(.-)>(.+)$")
    return string.format("%s > %s", from or "?", to or "?")
end

-- Called when a flight was completed (landed at the chosen destination)
function Stats:Record(from, to, seconds)
    if not from or not to or not seconds or seconds <= 0 then return end
    local s = DB()
    s.flights = s.flights + 1
    s.seconds = s.seconds + seconds
    local key = RouteKey(from, to)
    local r = s.routes[key]
    if not r then
        r = { n = 0, t = 0 }
        s.routes[key] = r
    end
    r.n = r.n + 1
    r.t = r.t + seconds
    if not s.longest or seconds > s.longest.t then
        s.longest = { t = seconds, key = key }
    end
    self:Refresh()
    self:UpdateBroker()
end

function Stats:Reset()
    FlyTravelTimesDB.stats = nil
    DB()
    self:Refresh()
    self:UpdateBroker()
end

-- Top routes sorted by number of flights
local function TopRoutes(limit)
    local s = DB()
    local list = {}
    for key, r in pairs(s.routes) do
        list[#list + 1] = { key = key, n = r.n, t = r.t }
    end
    table.sort(list, function(a, b)
        if a.n ~= b.n then return a.n > b.n end
        return a.t > b.t
    end)
    for i = #list, limit + 1, -1 do list[i] = nil end
    return list
end

-- Builds the lines shown in the window (and in the tooltip)
function Stats:GetLines(topCount)
    local s = DB()
    local lines = {}
    lines[#lines + 1] = { T("STATS_FLIGHTS", "Flights taken"), tostring(s.flights) }
    lines[#lines + 1] = { T("STATS_TIME", "Total time in the air"), Fmt(s.seconds) }
    if s.flights > 0 then
        lines[#lines + 1] = { T("STATS_AVG", "Average flight"), Fmt(s.seconds / s.flights) }
    end
    if s.longest then
        lines[#lines + 1] = { T("STATS_LONGEST", "Longest flight"),
            string.format("%s (%s)", Fmt(s.longest.t), RouteLabel(s.longest.key)) }
    end
    local top = TopRoutes(topCount or 5)
    return lines, top
end

--------------------------------------------------------------------
-- Stats window
--------------------------------------------------------------------
local frame
local function BuildFrame()
    if frame then return frame end
    frame = CreateFrame("Frame", "FlyTravelTimesStatsFrame", UIParent, BackdropTemplateMixin and "BackdropTemplate" or nil)
    frame:SetSize(380, 250)
    frame:SetPoint("CENTER")
    frame:SetFrameStrata("DIALOG")
    frame:SetMovable(true)
    frame:EnableMouse(true)
    frame:SetClampedToScreen(true)
    frame:RegisterForDrag("LeftButton")
    frame:SetScript("OnDragStart", frame.StartMoving)
    frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
    if frame.SetBackdrop then
        frame:SetBackdrop({
            bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
            edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
            tile = true, tileSize = 32, edgeSize = 24,
            insets = { left = 6, right = 6, top = 6, bottom = 6 },
        })
    end
    frame:Hide()
    tinsert(UISpecialFrames, "FlyTravelTimesStatsFrame")

    frame.title = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    frame.title:SetPoint("TOP", 0, -14)

    frame.body = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    frame.body:SetPoint("TOPLEFT", 20, -42)
    frame.body:SetWidth(340)
    frame.body:SetJustifyH("LEFT")
    frame.body:SetJustifyV("TOP")
    frame.body:SetSpacing(3)

    local close = CreateFrame("Button", nil, frame, "UIPanelCloseButton")
    close:SetPoint("TOPRIGHT", -2, -2)

    local reset = CreateFrame("Button", nil, frame, "UIPanelButtonTemplate")
    reset:SetSize(110, 22)
    reset:SetPoint("BOTTOM", 0, 14)
    frame.resetBtn = reset
    reset:SetScript("OnClick", function()
        if StaticPopupDialogs and StaticPopup_Show then
            StaticPopup_Show("FLYTRAVELTIMES_RESET_STATS")
        else
            Stats:Reset()
        end
    end)
    return frame
end

if StaticPopupDialogs then
    StaticPopupDialogs["FLYTRAVELTIMES_RESET_STATS"] = {
        text = T("STATS_RESET_CONFIRM", "FlyTravelTimes: reset all flight statistics?"),
        button1 = YES or "Yes",
        button2 = NO or "No",
        OnAccept = function() FTT.Stats:Reset() end,
        timeout = 0,
        whileDead = true,
        hideOnEscape = true,
    }
end

function Stats:Refresh()
    if not frame or not frame:IsShown() then return end
    frame.title:SetText(T("STATS_TITLE", "FlyTravelTimes - Statistics"))
    frame.resetBtn:SetText(T("STATS_RESET_BTN", "Reset stats"))
    local lines, top = self:GetLines(5)
    local out = {}
    for _, l in ipairs(lines) do
        out[#out + 1] = string.format("|cffffd100%s:|r %s", l[1], l[2])
    end
    if #top > 0 then
        out[#out + 1] = ""
        out[#out + 1] = "|cff00ff00" .. T("STATS_TOP", "Most flown routes") .. ":|r"
        for i, r in ipairs(top) do
            out[#out + 1] = string.format("%d. %s  |cffaaaaaa(x%d, %s)|r", i, RouteLabel(r.key), r.n, Fmt(r.t))
        end
    else
        out[#out + 1] = ""
        out[#out + 1] = "|cffaaaaaa" .. T("STATS_EMPTY", "No flights recorded yet. Take a flight!") .. "|r"
    end
    frame.body:SetText(table.concat(out, "\n"))
    -- Grow with the text, so long route names never run under the reset button
    frame:SetHeight(math.max(250, math.ceil(frame.body:GetStringHeight() or 0) + 96))
end

function Stats:Toggle()
    BuildFrame()
    if frame:IsShown() then
        frame:Hide()
    else
        frame:Show()
        self:Refresh()
    end
end

--------------------------------------------------------------------
-- Minimap button (own implementation, no libraries needed)
--------------------------------------------------------------------
local button
local function PositionButton()
    if not button or not Minimap then return end
    local angle = math.rad(FlyTravelTimesDB.minimapAngle or 200)
    local radius = (Minimap:GetWidth() / 2) + 5
    button:ClearAllPoints()
    button:SetPoint("CENTER", Minimap, "CENTER", math.cos(angle) * radius, math.sin(angle) * radius)
end

local function ShowTooltip(self)
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:AddLine("FlyTravelTimes", 0, 1, 0)
    local lines, top = Stats:GetLines(3)
    for _, l in ipairs(lines) do
        GameTooltip:AddDoubleLine(l[1], l[2], 1, 0.82, 0, 1, 1, 1)
    end
    if #top > 0 then
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine(T("STATS_TOP", "Most flown routes"), 0, 1, 0)
        for i, r in ipairs(top) do
            GameTooltip:AddDoubleLine(RouteLabel(r.key), "x" .. r.n, 1, 1, 1, 0.7, 0.7, 0.7)
        end
    end
    GameTooltip:AddLine(" ")
    GameTooltip:AddLine(T("MINIMAP_HINT", "Left-click: statistics | Right-click: options | Drag: move"), 0.6, 0.6, 0.6)
    GameTooltip:Show()
end

local function BuildButton()
    if button or not Minimap then return end
    button = CreateFrame("Button", "FlyTravelTimesMinimapButton", Minimap)
    button:SetSize(31, 31)
    button:SetFrameStrata("MEDIUM")
    button:SetFrameLevel(8)
    button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    button:RegisterForDrag("LeftButton")

    local icon = button:CreateTexture(nil, "ARTWORK")
    icon:SetTexture("Interface\\Icons\\INV_Misc_PocketWatch_02")
    icon:SetSize(20, 20)
    icon:SetPoint("CENTER", 0, 1)
    button.icon = icon

    local border = button:CreateTexture(nil, "OVERLAY")
    border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
    border:SetSize(53, 53)
    border:SetPoint("TOPLEFT")

    button:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")

    button:SetScript("OnClick", function(self, mouse)
        if mouse == "RightButton" then
            if FTT.OpenOptions then FTT:OpenOptions() end
        else
            Stats:Toggle()
        end
    end)
    button:SetScript("OnEnter", ShowTooltip)
    button:SetScript("OnLeave", function() GameTooltip:Hide() end)

    button:SetScript("OnDragStart", function(self)
        self:SetScript("OnUpdate", function()
            local mx, my = Minimap:GetCenter()
            local scale = Minimap:GetEffectiveScale()
            local cx, cy = GetCursorPosition()
            cx, cy = cx / scale, cy / scale
            FlyTravelTimesDB.minimapAngle = math.deg(math.atan2(cy - my, cx - mx)) % 360
            PositionButton()
        end)
    end)
    button:SetScript("OnDragStop", function(self)
        self:SetScript("OnUpdate", nil)
    end)

    PositionButton()
end

function Stats:UpdateMinimapButton()
    BuildButton()
    if not button then return end
    if FlyTravelTimesDB.minimapHide then
        button:Hide()
    else
        button:Show()
        PositionButton()
    end
end

function Stats:ToggleMinimap()
    FlyTravelTimesDB.minimapHide = not FlyTravelTimesDB.minimapHide
    self:UpdateMinimapButton()
    return not FlyTravelTimesDB.minimapHide
end

--------------------------------------------------------------------
-- LibDataBroker support (Titan Panel, ChocolateBar, Bazooka, ...)
-- Uses the library only if another addon already loaded it; nothing is bundled.
--------------------------------------------------------------------
local broker
function Stats:UpdateBroker()
    if broker then
        broker.text = tostring(DB().flights)
    end
end

local function SetupBroker()
    if broker or not LibStub then return end
    local ldb = LibStub("LibDataBroker-1.1", true)
    if not ldb then return end
    broker = ldb:NewDataObject("FlyTravelTimes", {
        type = "data source",
        text = tostring(DB().flights),
        label = "FlyTravelTimes",
        icon = "Interface\\Icons\\INV_Misc_PocketWatch_02",
        OnClick = function(_, mouse)
            if mouse == "RightButton" then
                if FTT.OpenOptions then FTT:OpenOptions() end
            else
                Stats:Toggle()
            end
        end,
        OnTooltipShow = function(tt)
            tt:AddLine("FlyTravelTimes", 0, 1, 0)
            local lines, top = Stats:GetLines(3)
            for _, l in ipairs(lines) do
                tt:AddDoubleLine(l[1], l[2], 1, 0.82, 0, 1, 1, 1)
            end
            if #top > 0 then
                tt:AddLine(" ")
                tt:AddLine(T("STATS_TOP", "Most flown routes"), 0, 1, 0)
                for _, r in ipairs(top) do
                    tt:AddDoubleLine(RouteLabel(r.key), "x" .. r.n, 1, 1, 1, 0.7, 0.7, 0.7)
                end
            end
            tt:AddLine(" ")
            tt:AddLine(T("MINIMAP_HINT", "Left-click: statistics | Right-click: options | Drag: move"), 0.6, 0.6, 0.6)
        end,
    })
end

local init = CreateFrame("Frame")
init:RegisterEvent("PLAYER_LOGIN")
init:SetScript("OnEvent", function()
    DB()
    Stats:UpdateMinimapButton()
    SetupBroker()
end)
