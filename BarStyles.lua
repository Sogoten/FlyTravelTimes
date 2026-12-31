-- FlyTravelTimes Bar Styles
-- Classic is defined here; the layered styles are added by Liquid.lua

FlyTravelTimes = FlyTravelTimes or {}
FlyTravelTimes.BarStyles = {}

-- Style definitions
FlyTravelTimes.BarStyles.styles = {
    
    -- CLASSIC (Original WoW style)
    ["classic"] = {
        order = 1,
        name = "Classic",
        description = "Traditional WoW interface style",
        barColor = {0.2, 0.6, 1.0}, -- Blue
        barBgColor = {0.1, 0.1, 0.1, 0.5},
        frameColor = {0.0, 0.0, 0.0, 0.8},
        borderColor = {0.3, 0.3, 0.3, 1.0},
        textColor = {1.0, 1.0, 1.0},
        glowColor = nil,
        sparkColor = {1.0, 1.0, 1.0},
        hasGlow = false,
        hasBorder = true,
    },
}

-- Apply a style to the timer frame
function FlyTravelTimes.BarStyles:ApplyStyle(styleName, timerFrame)
    local style = self.styles[styleName]
    if not style then
        print("|cff00ff00FlyTravelTimes:|r Unknown style: " .. tostring(styleName))
        return false
    end
    
    -- Apply bar colors
    timerFrame.bar:SetStatusBarColor(unpack(style.barColor))
    timerFrame.bar.bg:SetColorTexture(unpack(style.barBgColor))
    
    -- Apply frame background
    timerFrame.bg:SetColorTexture(unpack(style.frameColor))
    
    -- Apply border
    if style.hasBorder then
        timerFrame.border:Show()
        timerFrame.border:SetColorTexture(unpack(style.borderColor))
    else
        timerFrame.border:Hide()
    end
    
    -- Apply text color
    timerFrame.text:SetTextColor(unpack(style.textColor))
    timerFrame.routeLabel:SetTextColor(unpack(style.textColor))
    
    -- Apply spark color
    if style.sparkColor then
        timerFrame.bar.spark:SetVertexColor(unpack(style.sparkColor))
    end
    
    return true
end

-- Get list of all styles
function FlyTravelTimes.BarStyles:GetStyleList()
    local list = {}
    for key, style in pairs(self.styles) do
        table.insert(list, {
            key = key,
            order = style.order,
            name = style.name,
            description = style.description
        })
    end
    table.sort(list, function(a, b) return a.order < b.order end)
    return list
end
