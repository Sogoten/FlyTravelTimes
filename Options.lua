-- FlyTravelTimes Options panel
-- Checkboxes, live sliders (width / height / font size), style picker, buttons.
-- Loaded after Core.lua (see TOC)

FlyTravelTimes = FlyTravelTimes or {}
local FTT = FlyTravelTimes
local L = FTT.L or {}

local function Print(msg)
    print(string.format("|cff00ff00%s:|r %s", L["ADDON_NAME"] or "FlyTravelTimes", msg))
end

-- Panel -------------------------------------------------------------------
local panel = CreateFrame("Frame", "FlyTravelTimesOptionsPanel", UIParent)
panel.name = "FlyTravelTimes"

local title = panel:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
title:SetPoint("TOPLEFT", 16, -16)
title:SetText("FlyTravelTimes")

local subtitle = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
subtitle:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -6)
subtitle:SetText(L["OPT_SUBTITLE"] or "Flight progress bar settings")

-- Preview: show a demo bar while the panel is open so changes are visible live
local previewing = false

local function StartPreview()
    FTT:StartFlightTimer(120, "Test Location A", "Test Location B")
    previewing = true
end

local function EnsurePreview()
    local f = FTT.timerFrame
    if f and not f:IsShown() and not UnitOnTaxi("player") then
        StartPreview()
    end
end

-- Checkboxes ----------------------------------------------------------------
local checkboxes = {}

local function MakeCheckbox(labelText, x, y, key)
    local cb = CreateFrame("CheckButton", nil, panel, "UICheckButtonTemplate")
    cb:SetPoint("TOPLEFT", x, y)
    cb.label = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
    cb.label:SetPoint("LEFT", cb, "RIGHT", 4, 0)
    cb.label:SetText(labelText)
    cb.key = key
    cb:SetScript("OnClick", function(self)
        FlyTravelTimesDB[self.key] = self:GetChecked() and true or false
    end)
    table.insert(checkboxes, cb)
    return cb
end

MakeCheckbox(L["OPT_ENABLED"]      or "Enable addon",                       16, -60,  "enabled")
MakeCheckbox(L["OPT_ESTIMATE"]     or "Show flight time in chat",           16, -88,  "showEstimate")
MakeCheckbox(L["OPT_LOCK"]         or "Lock bar position",                  16, -116, "barLocked")
MakeCheckbox(L["OPT_SHOW_PERCENT"] or "Show percentage on bar",             16, -144, "showPercent")
MakeCheckbox(L["OPT_SHOW_ARRIVAL"] or "Show arrival time (clock)",          16, -172, "showArrival")
MakeCheckbox(L["OPT_ALERT"]        or "Landing alert (sound + taskbar flash)", 16, -200, "landingAlert")

-- Sliders (no templates, so they work on every client) -----------------------
local sliders = {}

local function MakeSlider(labelText, y, key, minV, maxV, step, default, onChange, noPreview)
    local lbl = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
    lbl:SetPoint("TOPLEFT", 16, y)
    lbl:SetText(labelText)

    local s = CreateFrame("Slider", nil, panel)
    s:SetPoint("TOPLEFT", 20, y - 24)
    s:SetSize(240, 16)
    s:EnableMouse(true)
    s:SetOrientation("HORIZONTAL")
    s:SetMinMaxValues(minV, maxV)
    s:SetValueStep(step)
    if s.SetObeyStepOnDrag then s:SetObeyStepOnDrag(true) end

    local track = s:CreateTexture(nil, "BACKGROUND")
    track:SetPoint("LEFT", s, "LEFT", 0, 0)
    track:SetPoint("RIGHT", s, "RIGHT", 0, 0)
    track:SetHeight(4)
    track:SetColorTexture(0.35, 0.35, 0.35, 0.9)

    s:SetThumbTexture("Interface\\Buttons\\UI-SliderBar-Button-Horizontal")
    local thumb = s:GetThumbTexture()
    if thumb then thumb:SetSize(16, 24) end

    local valueText = panel:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    valueText:SetPoint("LEFT", s, "RIGHT", 12, 0)

    s.key, s.default, s.valueText, s.noPreview = key, default, valueText, noPreview
    s:SetScript("OnValueChanged", function(self, v)
        v = math.floor(v / step + 0.5) * step
        self.valueText:SetText(v)
        if self.refreshing then return end
        FlyTravelTimesDB[self.key] = v
        onChange(v)
        if not self.noPreview then EnsurePreview() end
    end)
    table.insert(sliders, s)
    return s
end

local function CurrentSize()
    return FlyTravelTimesDB.barWidth or 300, FlyTravelTimesDB.barHeight or 30
end

MakeSlider(L["OPT_WIDTH"]    or "Bar width",  -250, "barWidth",  150, 600, 10, 300, function() FTT.ApplySize(CurrentSize()) end)
MakeSlider(L["OPT_HEIGHT"]   or "Bar height", -300, "barHeight",  16,  60,  2,  30, function() FTT.ApplySize(CurrentSize()) end)
MakeSlider(L["OPT_FONTSIZE"] or "Font size",  -350, "fontSize",    6,  32,  1,  13, function(v) FTT.ApplyFontSize(v) end)
MakeSlider(L["OPT_ALERT_SECONDS"] or "Alert seconds before landing", -400, "alertSeconds", 3, 30, 1, 10, function() end, true)

-- Style picker (button grid) ---------------------------------------------------
local styleLabel = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
styleLabel:SetPoint("TOPLEFT", 330, -60)
styleLabel:SetText(L["OPT_STYLE"] or "Bar style")

local styleButtons = {}

local function RefreshStyleButtons()
    local current = FlyTravelTimesDB.barStyle or "classic"
    for _, b in ipairs(styleButtons) do
        if b.key == current then b:LockHighlight() else b:UnlockHighlight() end
    end
end

if FTT.BarStyles and FTT.BarStyles.GetStyleList then
    for i, style in ipairs(FTT.BarStyles:GetStyleList()) do
        local col = (i - 1) % 2
        local row = math.floor((i - 1) / 2)
        local b = CreateFrame("Button", nil, panel, "UIPanelButtonTemplate")
        b:SetSize(96, 22)
        b:SetPoint("TOPLEFT", 330 + col * 100, -82 - row * 26)
        b:SetText(style.name)
        b.key = style.key
        b:SetScript("OnClick", function(self)
            FlyTravelTimesDB.barStyle = self.key
            FTT.BarStyles:ApplyStyle(self.key, FTT.timerFrame)
            RefreshStyleButtons()
            EnsurePreview()
        end)
        table.insert(styleButtons, b)
    end
end

-- Buttons -------------------------------------------------------------------
local function MakeButton(labelText, x, y, onClick)
    local b = CreateFrame("Button", nil, panel, "UIPanelButtonTemplate")
    b:SetSize(190, 24)
    b:SetPoint("TOPLEFT", x, y)
    b:SetText(labelText)
    b:SetScript("OnClick", onClick)
    return b
end

MakeButton(L["OPT_PREVIEW"] or "Preview bar (2 min)", 330, -230, StartPreview)

MakeButton(L["OPT_RESET_POS"] or "Reset position", 330, -262, function()
    local f = FTT.timerFrame
    f:ClearAllPoints()
    f:SetPoint("CENTER", 0, 200)
    FlyTravelTimesDB.posX = 0
    FlyTravelTimesDB.posY = 200
    Print(L["POSITION_RESET"] or "Position reset")
end)

MakeButton(L["OPT_CLEAR_TIMES"] or "Clear learned times", 330, -294, function()
    FlyTravelTimesDB.learned = {}
    Print(L["TIMES_RESET"] or "Learned flight times cleared")
end)

MakeButton(L["OPT_TEST_ALERT"] or "Test alert", 330, -326, function()
    FTT.FireLandingAlert(FlyTravelTimesDB.alertSeconds or 10)
end)

-- Sync widgets with the saved variables whenever the panel is shown ------------
local function Refresh()
    for _, cb in ipairs(checkboxes) do
        cb:SetChecked(FlyTravelTimesDB[cb.key] and true or false)
    end
    for _, s in ipairs(sliders) do
        local v = FlyTravelTimesDB[s.key] or s.default
        s.refreshing = true
        s:SetValue(v)
        s.refreshing = false
        s.valueText:SetText(v)
    end
    RefreshStyleButtons()
end

panel:SetScript("OnShow", Refresh)
panel:SetScript("OnHide", function()
    -- remove the demo bar when closing the panel (never touch a real flight)
    if previewing and not UnitOnTaxi("player") then
        FTT:StopFlightTimer()
    end
    previewing = false
end)
panel.refresh = Refresh -- old InterfaceOptions API

-- Registration (modern Settings API first, old InterfaceOptions as fallback) ----
if Settings and Settings.RegisterCanvasLayoutCategory then
    local category = Settings.RegisterCanvasLayoutCategory(panel, panel.name)
    Settings.RegisterAddOnCategory(category)
    FTT.optionsCategory = category
elseif InterfaceOptions_AddCategory then
    InterfaceOptions_AddCategory(panel)
end

function FTT:OpenOptions()
    if FTT.optionsCategory and Settings and Settings.OpenToCategory then
        local cat = FTT.optionsCategory
        Settings.OpenToCategory(cat.GetID and cat:GetID() or cat)
    elseif InterfaceOptionsFrame_OpenToCategory then
        -- called twice on purpose: the first call often opens the wrong tab
        InterfaceOptionsFrame_OpenToCategory(panel)
        InterfaceOptionsFrame_OpenToCategory(panel)
    else
        Print("Options panel is not available on this client")
    end
end

FTT.OptionsPanel = panel
