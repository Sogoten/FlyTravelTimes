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
MakeCheckbox(L["OPT_FADE"]         or "Fade animation",                     16, -228, "fadeAnimation")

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

MakeSlider(L["OPT_WIDTH"]    or "Bar width",  -278, "barWidth",  150, 600, 10, 300, function() FTT.ApplySize(CurrentSize()) end)
MakeSlider(L["OPT_HEIGHT"]   or "Bar height", -328, "barHeight",  16,  60,  2,  30, function() FTT.ApplySize(CurrentSize()) end)
MakeSlider(L["OPT_FONTSIZE"] or "Font size",  -378, "fontSize",    6,  32,  1,  13, function(v) FTT.ApplyFontSize(v) end)
MakeSlider(L["OPT_ALERT_SECONDS"] or "Alert seconds before landing", -428, "alertSeconds", 3, 30, 1, 10, function() end, true)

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

-- Time format (click to cycle) -------------------------------------------------
local TIME_FORMATS = { "colon", "words", "seconds" }
local timeFormatButton

local function RefreshTimeFormatButton()
    if not timeFormatButton then return end
    timeFormatButton:SetText(string.format("%s: %s",
        L["OPT_TIME_FORMAT"] or "Time format",
        FTT.FormatTime(105, FlyTravelTimesDB.timeFormat or "colon")))
end

timeFormatButton = MakeButton("", 330, -362, function()
    local current = FlyTravelTimesDB.timeFormat or "colon"
    local idx = 1
    for i, v in ipairs(TIME_FORMATS) do
        if v == current then idx = i end
    end
    FlyTravelTimesDB.timeFormat = TIME_FORMATS[idx % #TIME_FORMATS + 1]
    RefreshTimeFormatButton()
    EnsurePreview()
end)

-- Scrollable list picker (own widgets, no dropdown templates -> works on every client) --
local ROW_H, VISIBLE_ROWS, PICKER_W = 20, 12, 200

local picker = CreateFrame("Frame", nil, panel)
picker:SetSize(PICKER_W, ROW_H * VISIBLE_ROWS + 8)
picker:SetFrameStrata("DIALOG")
picker:EnableMouse(true)
picker:Hide()

local pickerBorder = picker:CreateTexture(nil, "BACKGROUND", nil, -1)
pickerBorder:SetPoint("TOPLEFT", -1, 1)
pickerBorder:SetPoint("BOTTOMRIGHT", 1, -1)
pickerBorder:SetColorTexture(0.45, 0.45, 0.45, 1)

local pickerBg = picker:CreateTexture(nil, "BACKGROUND")
pickerBg:SetAllPoints()
pickerBg:SetColorTexture(0.04, 0.04, 0.06, 0.97)

local scroll = CreateFrame("ScrollFrame", nil, picker)
scroll:SetPoint("TOPLEFT", 4, -4)
scroll:SetPoint("BOTTOMRIGHT", -18, 4)
local content = CreateFrame("Frame", nil, scroll)
content:SetSize(PICKER_W - 22, ROW_H)
scroll:SetScrollChild(content)

local bar = CreateFrame("Slider", nil, picker)
bar:SetPoint("TOPRIGHT", -3, -4)
bar:SetPoint("BOTTOMRIGHT", -3, 4)
bar:SetWidth(10)
bar:SetOrientation("VERTICAL")
bar:SetMinMaxValues(0, 1)
bar:SetValueStep(1)
bar:SetValue(0)
local barTrack = bar:CreateTexture(nil, "BACKGROUND")
barTrack:SetAllPoints()
barTrack:SetColorTexture(0.2, 0.2, 0.2, 0.8)
bar:SetThumbTexture("Interface\\Buttons\\WHITE8X8")
local barThumb = bar:GetThumbTexture()
barThumb:SetSize(8, 24)
barThumb:SetVertexColor(0.7, 0.7, 0.7, 1)
bar:SetScript("OnValueChanged", function(_, v)
    scroll:SetVerticalScroll(v * ROW_H)
end)

local function OnWheel(_, delta)
    local v = bar:GetValue() - delta * 3
    local lo, hi = bar:GetMinMaxValues()
    bar:SetValue(math.max(lo, math.min(hi, v)))
end
picker:EnableMouseWheel(true)
picker:SetScript("OnMouseWheel", OnWheel)
scroll:EnableMouseWheel(true)
scroll:SetScript("OnMouseWheel", OnWheel)

local rows = {}
local pickerOwner

local function ClosePicker()
    picker:Hide()
    pickerOwner = nil
end

local function OpenPicker(owner, mediaType, current, onSelect)
    if pickerOwner == owner and picker:IsShown() then
        ClosePicker()
        return
    end
    pickerOwner = owner
    local names = FTT.Media:List(mediaType)
    local currentIndex = 1
    for i, name in ipairs(names) do
        local row = rows[i]
        if not row then
            row = CreateFrame("Button", nil, content)
            row:SetHeight(ROW_H)
            row:SetPoint("TOPLEFT", 0, -(i - 1) * ROW_H)
            row:SetPoint("RIGHT", content, "RIGHT", 0, 0)
            row.hl = row:CreateTexture(nil, "HIGHLIGHT")
            row.hl:SetAllPoints()
            row.hl:SetColorTexture(1, 1, 1, 0.15)
            row.text = row:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
            row.text:SetPoint("LEFT", 6, 0)
            row.text:SetPoint("RIGHT", -4, 0)
            row.text:SetJustifyH("LEFT")
            rows[i] = row
        end
        row.text:SetText(name)
        if name == current then
            row.text:SetTextColor(1, 0.82, 0)
            currentIndex = i
        else
            row.text:SetTextColor(1, 1, 1)
        end
        row:SetScript("OnClick", function()
            onSelect(name)
            ClosePicker()
        end)
        row:Show()
    end
    for i = #names + 1, #rows do rows[i]:Hide() end

    content:SetHeight(math.max(#names * ROW_H, ROW_H))
    local maxScroll = math.max(#names - VISIBLE_ROWS, 0)
    bar:SetMinMaxValues(0, maxScroll)
    bar:SetValue(math.max(0, math.min(maxScroll, currentIndex - 3)))
    if maxScroll == 0 then bar:Hide() else bar:Show() end

    picker:ClearAllPoints()
    picker:SetPoint("BOTTOMLEFT", owner, "TOPLEFT", 0, 2)
    picker:Show()
end

local textureButton, fontButton

local function RefreshMediaButtons()
    if textureButton then
        textureButton:SetText(string.format("%s: %s", L["OPT_TEXTURE"] or "Bar texture",
            FTT.Media:Resolve("statusbar", FlyTravelTimesDB.barTexture)))
    end
    if fontButton then
        fontButton:SetText(string.format("%s: %s", L["OPT_FONT"] or "Font",
            FTT.Media:Resolve("font", FlyTravelTimesDB.barFont)))
    end
end

textureButton = MakeButton("", 330, -394, function(self)
    OpenPicker(self, "statusbar", FTT.Media:Resolve("statusbar", FlyTravelTimesDB.barTexture), function(name)
        FlyTravelTimesDB.barTexture = name
        FTT.ApplyBarTexture()
        RefreshMediaButtons()
        EnsurePreview()
    end)
end)

fontButton = MakeButton("", 330, -426, function(self)
    OpenPicker(self, "font", FTT.Media:Resolve("font", FlyTravelTimesDB.barFont), function(name)
        FlyTravelTimesDB.barFont = name
        FTT.ApplyFontSize(FlyTravelTimesDB.fontSize)
        RefreshMediaButtons()
        EnsurePreview()
    end)
end)

-- Sync widgets with the saved variables whenever the panel is shown ------------
local function Refresh()
    for _, cb in ipairs(checkboxes) do
        local value = FlyTravelTimesDB[cb.key]
        if cb.key == "fadeAnimation" then value = (value ~= false) end
        cb:SetChecked(value and true or false)
    end
    for _, s in ipairs(sliders) do
        local v = FlyTravelTimesDB[s.key] or s.default
        s.refreshing = true
        s:SetValue(v)
        s.refreshing = false
        s.valueText:SetText(v)
    end
    RefreshStyleButtons()
    RefreshTimeFormatButton()
    RefreshMediaButtons()
end

panel:SetScript("OnShow", Refresh)
panel:SetScript("OnHide", function()
    ClosePicker()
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
