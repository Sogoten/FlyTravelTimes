-- FlyTravelTimes Media
-- Bar textures and fonts. Uses LibSharedMedia-3.0 when another addon provides it
-- (optional dependency), otherwise a small built-in list.

FlyTravelTimes = FlyTravelTimes or {}
local FTT = FlyTravelTimes

local Media = {}
FTT.Media = Media

local FALLBACK_TEXTURE = "Interface\\TargetingFrame\\UI-StatusBar"
-- Friz Quadrata has no Korean / Chinese glyphs: use the client font there
local locale = GetLocale()
local FALLBACK_FONT = "Fonts\\FRIZQT__.TTF"
if (locale == "koKR" or locale == "zhCN" or locale == "zhTW") and STANDARD_TEXT_FONT then
    FALLBACK_FONT = STANDARD_TEXT_FONT
end

Media.DEFAULT_TEXTURE = "Blizzard"
Media.DEFAULT_FONT = "Friz Quadrata TT"

local builtin = {
    statusbar = {
        ["Blizzard"] = FALLBACK_TEXTURE,
        ["Flat"] = "Interface\\Buttons\\WHITE8X8",
        ["Skills Bar"] = "Interface\\PaperDollInfoFrame\\UI-Character-Skills-Bar",
    },
    font = {
        ["Friz Quadrata TT"] = FALLBACK_FONT,
        ["Arial Narrow"] = "Fonts\\ARIALN.TTF",
        ["Skurri"] = "Fonts\\skurri.ttf",
        ["Morpheus"] = "Fonts\\MORPHEUS.ttf",
        ["Default (client)"] = STANDARD_TEXT_FONT or FALLBACK_FONT,
    },
}

local function GetLSM()
    if LibStub then
        return LibStub("LibSharedMedia-3.0", true)
    end
    return nil
end

-- Sorted list of names: built-in + everything LibSharedMedia knows
function Media:List(mediaType)
    local seen, list = {}, {}
    for name in pairs(builtin[mediaType] or {}) do
        seen[name] = true
        list[#list + 1] = name
    end
    local LSM = GetLSM()
    if LSM then
        for _, name in ipairs(LSM:List(mediaType) or {}) do
            if not seen[name] then
                seen[name] = true
                list[#list + 1] = name
            end
        end
    end
    table.sort(list, function(a, b) return a:lower() < b:lower() end)
    return list
end

-- Resolve a saved name to a file path (nil if it is not available any more)
function Media:Path(mediaType, name)
    if not name then return nil end
    local LSM = GetLSM()
    if LSM then
        local path = LSM:Fetch(mediaType, name, true)
        if path then return path end
    end
    return builtin[mediaType] and builtin[mediaType][name] or nil
end

function Media:TexturePath(name)
    return self:Path("statusbar", name) or FALLBACK_TEXTURE
end

function Media:FontPath(name)
    return self:Path("font", name) or FALLBACK_FONT
end

-- Name shown in the options panel (falls back to the default when a saved
-- media pack was uninstalled)
function Media:Resolve(mediaType, name)
    if name and self:Path(mediaType, name) then return name end
    return mediaType == "font" and self.DEFAULT_FONT or self.DEFAULT_TEXTURE
end

-- SetFont that never leaves a FontString without a working font
function Media:SetFont(fontString, name, size, flags)
    local ok = fontString:SetFont(self:FontPath(name), size, flags)
    if not ok then
        fontString:SetFont(FALLBACK_FONT, size, flags)
    end
end
