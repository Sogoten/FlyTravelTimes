-- FlyTravelTimes Scan
-- Lets players record the flight master node names of their client language.
-- Names are stored together with their map position (and node ID on Retail), which is
-- identical in every language, so a scan from a localized client can be paired with a
-- scan from an English client to build the translation tables in LocaleNodeNames.lua.
--
--   /ftt scan          scan the open flight map now
--   /ftt scan auto     toggle: scan automatically every time a flight map opens
--   /ftt scan export   show everything collected in a window to copy
--   /ftt scan clear    delete collected scans

FlyTravelTimes = FlyTravelTimes or {}
local FTT = FlyTravelTimes

local Scan = {}
FTT.Scan = Scan

local taxiMapOpen = false
local PREFIX = "|cff00ff00FlyTravelTimes:|r "

local function Say(text)
    print(PREFIX .. text)
end

local function Round(v)
    if type(v) ~= "number" then return nil end
    return math.floor(v * 10000 + 0.5) / 10000
end

-- Read every node of the open flight map
local function CollectNodes()
    local nodes = {}

    -- Retail: node IDs are language independent
    if C_TaxiMap and C_TaxiMap.GetAllTaxiNodes and C_TaxiMap.GetTaxiMapID then
        local ok, list = pcall(function()
            return C_TaxiMap.GetAllTaxiNodes(C_TaxiMap.GetTaxiMapID())
        end)
        if ok and type(list) == "table" then
            for _, n in ipairs(list) do
                if type(n) == "table" and n.name and n.name ~= "" then
                    local pos = n.position
                    nodes[#nodes + 1] = {
                        name = n.name,
                        id = n.nodeID,
                        x = pos and Round(pos.x),
                        y = pos and Round(pos.y),
                    }
                end
            end
        end
    end

    -- Classic family (and Retail fallback)
    if #nodes == 0 and NumTaxiNodes and TaxiNodeName then
        local posFn = TaxiNodePosition or TaxiNodeCursorPosition
        for i = 1, NumTaxiNodes() do
            local name = TaxiNodeName(i)
            local nodeType = TaxiNodeGetType and TaxiNodeGetType(i)
            if name and name ~= "" and nodeType ~= "NONE" then
                local x, y
                if posFn then
                    local ok, px, py = pcall(posFn, i)
                    if ok then x, y = Round(px), Round(py) end
                end
                nodes[#nodes + 1] = { name = name, x = x, y = y }
            end
        end
    end

    return nodes
end

local function ScanKey()
    local version = FTT.GetGameVersion and FTT.GetGameVersion() or "UNKNOWN"
    local faction = UnitFactionGroup("player") or "Unknown"
    return version .. "/" .. faction .. "/" .. GetLocale()
end

local function NodeKey(node)
    if node.id then return "id" .. node.id end
    if node.x and node.y then return string.format("%.4f,%.4f", node.x, node.y) end
    return "name:" .. node.name
end

-- Returns (newlyAdded, totalInThisScanKey)
function Scan:Run()
    local nodes = CollectNodes()
    if #nodes == 0 then return 0, 0, 0 end

    FlyTravelTimesDB.scans = FlyTravelTimesDB.scans or {}
    local key = ScanKey()
    local store = FlyTravelTimesDB.scans[key]
    if not store then
        store = {}
        FlyTravelTimesDB.scans[key] = store
    end

    local added = 0
    for _, node in ipairs(nodes) do
        local nk = NodeKey(node)
        if not store[nk] then added = added + 1 end
        store[nk] = { name = node.name, x = node.x, y = node.y, id = node.id }
    end

    local total = 0
    for _ in pairs(store) do total = total + 1 end
    return added, total, #nodes
end

function Scan:OnTaxiMapOpened()
    taxiMapOpen = true
    if FlyTravelTimesDB.scanAuto then
        C_Timer.After(0.3, function()
            if not taxiMapOpen then return end
            local added, total, seen = self:Run()
            if seen > 0 then
                Say(string.format("Scan: %d nodes seen, %d new (%d stored for %s). /ftt scan export when you are done.",
                    seen, added, total, ScanKey()))
            end
        end)
    end
end

-- Plain text export, one block per game version / faction / language
function Scan:BuildExport()
    local lines = { "FTT-SCAN 1" }
    local keys = {}
    for key in pairs(FlyTravelTimesDB.scans or {}) do keys[#keys + 1] = key end
    table.sort(keys)
    for _, key in ipairs(keys) do
        local store = FlyTravelTimesDB.scans[key]
        local list = {}
        for _, node in pairs(store) do list[#list + 1] = node end
        table.sort(list, function(a, b) return a.name < b.name end)
        lines[#lines + 1] = "## " .. key
        for _, node in ipairs(list) do
            lines[#lines + 1] = string.format("%s|%s|%s|%s", node.name,
                node.x and string.format("%.4f", node.x) or "",
                node.y and string.format("%.4f", node.y) or "",
                node.id and tostring(node.id) or "")
        end
    end
    return table.concat(lines, "\n"), #keys
end

local exportFrame
local function GetExportFrame()
    if exportFrame then return exportFrame end

    local f = CreateFrame("Frame", "FlyTravelTimesScanExport", UIParent)
    f:SetSize(460, 340)
    f:SetPoint("CENTER")
    f:SetFrameStrata("DIALOG")
    f:EnableMouse(true)
    f:SetMovable(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", f.StopMovingOrSizing)
    f:Hide()

    local border = f:CreateTexture(nil, "BACKGROUND", nil, -1)
    border:SetPoint("TOPLEFT", -1, 1)
    border:SetPoint("BOTTOMRIGHT", 1, -1)
    border:SetColorTexture(0.45, 0.45, 0.45, 1)
    local bg = f:CreateTexture(nil, "BACKGROUND")
    bg:SetAllPoints()
    bg:SetColorTexture(0.04, 0.04, 0.06, 0.97)

    f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    f.title:SetPoint("TOPLEFT", 12, -10)

    f.hint = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    f.hint:SetPoint("TOPLEFT", f.title, "BOTTOMLEFT", 0, -4)
    f.hint:SetText("Ctrl+A, Ctrl+C, then paste it in a CurseForge comment or a GitHub issue.")

    local scroll = CreateFrame("ScrollFrame", nil, f)
    scroll:SetPoint("TOPLEFT", 12, -52)
    scroll:SetPoint("BOTTOMRIGHT", -12, 44)
    local edit = CreateFrame("EditBox", nil, scroll)
    edit:SetMultiLine(true)
    edit:SetAutoFocus(false)
    edit:SetFontObject(ChatFontNormal or GameFontHighlightSmall)
    edit:SetWidth(430)
    edit:SetMaxLetters(0)
    edit:SetScript("OnEscapePressed", function() f:Hide() end)
    edit:SetScript("OnTextChanged", function(self)
        scroll:UpdateScrollChildRect()
    end)
    scroll:SetScrollChild(edit)
    scroll:EnableMouseWheel(true)
    scroll:SetScript("OnMouseWheel", function(self, delta)
        local maxScroll = math.max(self:GetVerticalScrollRange(), 0)
        local v = self:GetVerticalScroll() - delta * 40
        self:SetVerticalScroll(math.max(0, math.min(maxScroll, v)))
    end)
    f.edit = edit
    f.scroll = scroll

    local close = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    close:SetSize(100, 24)
    close:SetPoint("BOTTOM", 0, 12)
    close:SetText(CLOSE or "Close")
    close:SetScript("OnClick", function() f:Hide() end)

    exportFrame = f
    return f
end

function Scan:Export()
    local text, blocks = self:BuildExport()
    if blocks == 0 then
        Say("Nothing scanned yet. Open a flight master and type /ftt scan (or /ftt scan auto).")
        return
    end
    local f = GetExportFrame()
    f.title:SetText(string.format("FlyTravelTimes scan export (%d block%s)", blocks, blocks == 1 and "" or "s"))
    f.edit:SetText(text)
    f.scroll:SetVerticalScroll(0)
    f:Show()
    f.edit:SetFocus()
    f.edit:HighlightText()
end

-- /ftt learned: flight times measured in-game, ready to copy
function Scan:ExportLearned()
    local L = FTT.L or {}
    local lines = {}
    for key, seconds in pairs(FlyTravelTimesDB.learned or {}) do
        lines[#lines + 1] = string.format("%s = %d (%d:%02d)", key, seconds, math.floor(seconds / 60), seconds % 60)
    end
    if #lines == 0 then
        Say(L["LEARNED_EMPTY"] or "No learned flight times yet.")
        return
    end
    table.sort(lines)
    local f = GetExportFrame()
    f.title:SetText(string.format("FlyTravelTimes - %s (%d)", L["LEARNED_TITLE"] or "Learned flight times", #lines))
    f.edit:SetText(table.concat(lines, "\n"))
    f.scroll:SetVerticalScroll(0)
    f:Show()
    f.edit:SetFocus()
    f.edit:HighlightText()
end

function Scan:Clear()
    FlyTravelTimesDB.scans = {}
    Say("Scan data cleared.")
end

-- /ftt scan [auto|export|clear]
function Scan:Command(arg)
    arg = (arg or ""):lower()
    if arg == "export" then
        self:Export()
    elseif arg == "clear" then
        self:Clear()
    elseif arg == "auto" then
        FlyTravelTimesDB.scanAuto = not FlyTravelTimesDB.scanAuto
        Say("Auto-scan " .. (FlyTravelTimesDB.scanAuto and "enabled: every flight map you open is recorded."
            or "disabled."))
    else
        if not taxiMapOpen then
            Say("Open a flight master's map first, then type /ftt scan. Or use /ftt scan auto and just visit flight masters.")
            return
        end
        local added, total, seen = self:Run()
        if seen == 0 then
            Say("No flight nodes could be read from this map.")
        else
            Say(string.format("Scanned %d nodes, %d new (%d stored for %s). Use /ftt scan export to copy them.",
                seen, added, total, ScanKey()))
        end
    end
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("TAXIMAP_CLOSED")
frame:SetScript("OnEvent", function(_, event)
    if event == "TAXIMAP_CLOSED" then taxiMapOpen = false end
end)
