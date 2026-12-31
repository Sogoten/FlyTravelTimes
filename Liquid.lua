-- FlyTravelTimes "Liquid" bar styles
-- Layers (bottom to top): glow, dark track, liquid body, pattern, bubbles,
-- glass reflection, metal frame. Progress is read from the existing StatusBar,
-- so the flight timer itself is not touched.

FlyTravelTimes = FlyTravelTimes or {}
local FTT = FlyTravelTimes
local styles = FTT.BarStyles.styles

local PATH = "Interface\\AddOns\\FlyTravelTimes\\Textures\\"

-- main = one or more colour stops (left to right). The frame has its own
-- texture and is never tinted by these.
local order = 1
local function Define(key, name, description, liquid)
    order = order + 1
    styles[key] = {
        name = name, description = description, liquid = liquid, order = order,
        barColor = {0, 0, 0, 0}, barBgColor = {0, 0, 0, 0}, frameColor = {0, 0, 0, 0},
        textColor = {1, 1, 1}, hasGlow = false, hasBorder = false,
    }
end

Define("liquid", "Liquid", "Cyan liquid with spiral pattern", {
    main      = { {0.00, 0.80, 0.92}, {0.05, 0.96, 0.97} },
    secondary = {0.00, 0.30, 0.42},   -- pattern
    highlight = {0.80, 1.00, 1.00},   -- glass tint
    bubble    = {0.85, 1.00, 1.00},
    glow      = {0.00, 0.90, 1.00},
    pattern   = "spiral",
})

Define("liquidfire", "Liquid Fire", "Yellow, orange and red liquid", {
    main      = { {1.00, 0.90, 0.05}, {1.00, 0.45, 0.00}, {0.80, 0.02, 0.02} },
    secondary = {0.45, 0.08, 0.00},
    highlight = {1.00, 0.95, 0.80},
    bubble    = {1.00, 0.93, 0.45},
    glow      = {1.00, 0.45, 0.05},
})

-- Same layers as Liquid / Liquid Fire, each with its own colours and pattern
Define("gold", "Gold", "Golden liquid", {
    main      = { {1.00, 0.86, 0.00}, {0.72, 0.55, 0.00} },
    secondary = {0.30, 0.18, 0.00},
    highlight = {1.00, 0.97, 0.97},
    bubble    = {1.00, 0.97, 0.92},
    glow      = {1.00, 0.82, 0.10},
    pattern   = "pat_gold",
})

Define("violet", "Violet", "Violet liquid", {
    main      = { {0.66, 0.05, 0.86}, {0.42, 0.00, 0.66} },
    secondary = {0.18, 0.00, 0.28},
    highlight = {1.00, 0.97, 0.97},
    bubble    = {1.00, 0.97, 0.92},
    glow      = {0.70, 0.10, 1.00},
    pattern   = "pat_violet",
})

Define("bubblegum", "Bubblegum", "Pink to purple liquid", {
    main      = { {1.00, 0.28, 0.86}, {0.64, 0.20, 1.00} },
    secondary = {0.30, 0.05, 0.55},
    highlight = {1.00, 0.97, 0.97},
    bubble    = {1.00, 0.97, 0.92},
    glow      = {1.00, 0.35, 0.95},
    pattern   = "pat_bubblegum",
})

Define("ocean", "Ocean", "Bright blue liquid", {
    main      = { {0.00, 0.84, 1.00}, {0.00, 0.38, 1.00} },
    secondary = {0.70, 0.96, 1.00},
    highlight = {1.00, 0.97, 0.97},
    bubble    = {1.00, 0.97, 0.92},
    glow      = {0.00, 0.60, 1.00},
    pattern   = "pat_ocean",
})

Define("emerald", "Emerald", "Green liquid", {
    main      = { {0.55, 0.95, 0.00}, {0.00, 0.82, 0.08} },
    secondary = {0.00, 0.28, 0.00},
    highlight = {1.00, 0.97, 0.97},
    bubble    = {1.00, 0.97, 0.92},
    glow      = {0.20, 1.00, 0.20},
    pattern   = "pat_emerald",
})

Define("ruby", "Ruby", "Red liquid", {
    main      = { {1.00, 0.20, 0.05}, {0.82, 0.00, 0.00} },
    secondary = {0.35, 0.00, 0.00},
    highlight = {1.00, 0.97, 0.97},
    bubble    = {1.00, 0.97, 0.92},
    glow      = {1.00, 0.15, 0.05},
    pattern   = "pat_ruby",
})

Define("sapphire", "Sapphire", "Deep blue liquid", {
    main      = { {0.12, 0.42, 1.00}, {0.04, 0.08, 0.68} },
    secondary = {0.00, 0.00, 0.22},
    highlight = {1.00, 0.97, 0.97},
    bubble    = {1.00, 0.97, 0.92},
    glow      = {0.15, 0.35, 1.00},
    pattern   = "pat_sapphire",
})

Define("magenta", "Magenta", "Magenta liquid", {
    main      = { {1.00, 0.05, 0.85}, {0.68, 0.00, 0.58} },
    secondary = {0.28, 0.00, 0.24},
    highlight = {1.00, 0.97, 0.97},
    bubble    = {1.00, 0.97, 0.92},
    glow      = {1.00, 0.00, 0.85},
    pattern   = "pat_magenta",
})

Define("lime", "Lime", "Apple green liquid", {
    main      = { {0.45, 0.90, 0.00}, {0.04, 0.55, 0.00} },
    secondary = {0.00, 0.20, 0.00},
    highlight = {1.00, 0.97, 0.97},
    bubble    = {1.00, 0.97, 0.92},
    glow      = {0.45, 1.00, 0.10},
    pattern   = "pat_lime",
})

Define("rose", "Rose", "Rose pink liquid", {
    main      = { {1.00, 0.62, 0.82}, {1.00, 0.22, 0.60} },
    secondary = {0.62, 0.05, 0.30},
    highlight = {1.00, 0.97, 0.97},
    bubble    = {1.00, 0.97, 0.92},
    glow      = {1.00, 0.50, 0.75},
    pattern   = "pat_rose",
})

Define("dragonball", "Dragon Ball", "Super Saiyan energy with aura and discharges", {
    kit = true,                          -- own textures and draw code below
})

Define("christmas", "Christmas", "Candy cane liquid with a snowy red frame", {
    main         = { {1.00, 0.96, 0.96} },
    secondary    = {0.86, 0.03, 0.06},   -- stripes
    highlight    = {1.00, 1.00, 1.00},
    bubble       = {1.00, 1.00, 1.00},
    glow         = {1.00, 0.55, 0.55},
    pattern      = "candy",
    patternAlpha = 0.93,
    frame        = "frame_red",
    track        = "track_red",
    body         = "body_light",
    sleigh       = true,                 -- Santa's sleigh flies ahead of the liquid
    snow         = true,                 -- snow cap and falling flakes, no bubbles
})

-- Widgets ---------------------------------------------------------------------
local timerFrame, root, colors
local art, parts = nil, {}
local bubbles, dots = {}, {}
local clock = 0

local function Tex(layer, sub, file, wrap)
    local t = root:CreateTexture(nil, layer, nil, sub)
    if file then
        if wrap then
            t:SetTexture(PATH .. file, "REPEAT", "REPEAT")
        else
            t:SetTexture(PATH .. file)
        end
    end
    return t
end

local function Place(t, x, y, w, h)
    t:ClearAllPoints()
    t:SetPoint("BOTTOMLEFT", root, "BOTTOMLEFT", x, y)
    t:SetSize(math.max(w, 0.01), math.max(h, 0.01))
end

-- A pill is drawn in 4 slices (cap, 2 middles, cap) so the caps stay round at
-- any width, and so a 3 colour gradient has a middle stop.
local function Pill(layer, sub, file, blend)
    local p = {}
    for i = 1, 4 do
        p[i] = Tex(layer, sub, file)
        if blend then p[i]:SetBlendMode(blend) end
    end
    return p
end

local U = { {0, 0.25}, {0.25, 0.5}, {0.5, 0.75}, {0.75, 1} }

local function Slices(w, h)
    local r = math.min(h / 2, w / 2)
    local mid = w / 2
    return { {0, r}, {r, mid}, {mid, w - r}, {w - r, w} }
end

local function LayoutPill(p, x, y, w, h)
    local s = Slices(w, h)
    for i = 1, 4 do
        Place(p[i], x + s[i][1], y, s[i][2] - s[i][1], h)
        p[i]:SetTexCoord(U[i][1], U[i][2], 0, 1)
    end
end

local function ColorAt(stops, t)
    local n = #stops
    if n == 1 then return stops[1][1], stops[1][2], stops[1][3] end
    local f = math.max(0, math.min(1, t)) * (n - 1)
    local i = math.min(n - 1, math.floor(f) + 1)
    local k = f - (i - 1)
    local a, b = stops[i], stops[i + 1]
    return a[1] + (b[1] - a[1]) * k, a[2] + (b[2] - a[2]) * k, a[3] + (b[3] - a[3]) * k
end

-- SetGradient has a different signature on old and new clients
local function Gradient(t, r1, g1, b1, r2, g2, b2, a1, a2)
    a1, a2 = a1 or 1, a2 or 1
    if CreateColor and pcall(t.SetGradient, t, "HORIZONTAL", CreateColor(r1, g1, b1, a1), CreateColor(r2, g2, b2, a2)) then
        return
    end
    if t.SetGradientAlpha then
        t:SetGradientAlpha("HORIZONTAL", r1, g1, b1, a1, r2, g2, b2, a2)
    else
        t:SetVertexColor((r1 + r2) / 2, (g1 + g2) / 2, (b1 + b2) / 2)
    end
end

local function Build()
    root = CreateFrame("Frame", nil, timerFrame)
    root:SetAllPoints(timerFrame)
    art = {
        track = Pill("BACKGROUND", 1, "track"),
        glow  = Pill("BACKGROUND", 2, "glow", "ADD"),
        body  = Pill("BORDER", 1, "body"),
        gloss = Pill("OVERLAY", 1, "gloss"),
        frame = Pill("OVERLAY", 2, "frame"),
    }
    art.snow = Tex("OVERLAY", 3, "snow")
    art.sleigh = Tex("OVERLAY", 5, "sleigh")
    art.trail = {}
    for i = 1, 5 do
        art.trail[i] = Tex("OVERLAY", 4, "dot")
        art.trail[i]:SetBlendMode("ADD")
        art.trail[i]:SetVertexColor(1, 0.85, 0.35)
    end
    -- aura behind the frame: 2 moving layers above and 2 below, 3 pieces each
    art.flames = {}
    for i = 1, 4 do
        art.flames[i] = {}
        for j = 1, 3 do
            local t = Tex("BACKGROUND", 0, "flame", true)
            t:SetBlendMode("ADD")
            art.flames[i][j] = t
        end
    end
    art.aura = Pill("BACKGROUND", -1, "glow", "ADD")
    art.ends = {}
    for i = 1, 2 do
        art.ends[i] = Tex("BACKGROUND", 0, "flame_cap")
        art.ends[i]:SetBlendMode("ADD")
    end
    art.arcs = {}
    for i = 1, 6 do
        art.arcs[i] = Tex("OVERLAY", 6, "arc")
        art.arcs[i]:SetBlendMode("ADD")
        art.arcs[i]:SetVertexColor(1, 0.93, 0.45)
    end
    -- pattern: left cap, middle, right cap. Each cap is cut round by a mask.
    for i = 1, 3 do
        parts[i] = Tex("ARTWORK", 1, "spiral", true)
    end
    if root.CreateMaskTexture and parts[1].AddMaskTexture then
        art.masks = {}
        for i, index in ipairs({1, 3}) do
            local m = root:CreateMaskTexture()
            m:SetTexture(PATH .. "circle", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
            parts[index]:AddMaskTexture(m)
            art.masks[i] = m
        end
    end
    for i = 1, 9 do
        local t = Tex("ARTWORK", 3, "bubble")
        bubbles[i] = { tex = t, x = (i * 0.618) % 1, phase = (i * 0.37) % 1,
                       size = 0.14 + 0.05 * (i % 4), speed = 0.16 + 0.03 * (i % 3) }
    end
    for i = 1, 12 do
        local t = Tex("ARTWORK", 4, "dot")
        t:SetBlendMode("ADD")
        dots[i] = { tex = t, x = (i * 0.381) % 1, y = (i * 0.754) % 1, phase = (i * 0.19) % 1 }
    end
end

-- Sleigh: runs just ahead of the liquid. Once the reindeer reach the end of the
-- bar it takes off along a rising curve and fades out, gone at 100%.
local function DrawSleigh(W, H, pad, iw, ih, progress)
    local sh, sw = ih, ih * 4
    local x = pad + ih + (iw - ih) * progress + ih * 0.35
    -- progress at which the front of the sleigh touches the end of the bar
    local start = (W - pad - sw - pad - ih * 1.35) / math.max(iw - ih, 1)
    start = math.max(0.2, math.min(0.9, start))
    local u = math.max(0, math.min(1, (progress - start) / (1 - start)))
    local lift = H * 2.4 * u * u - H * 0.2 * math.sin(math.min(u * 2.5, 1) * 3.1416)
    local alpha = u < 0.55 and 1 or (1 - u) / 0.45
    local y = pad + lift + math.sin(clock * 3) * ih * 0.06

    local frame = math.floor(clock * 8) % 4      -- galloping legs
    Place(art.sleigh, x, y, sw, sh)
    art.sleigh:SetTexCoord(0, 1, frame / 4, (frame + 1) / 4)
    art.sleigh:SetAlpha(alpha)

    for i, t in ipairs(art.trail) do
        local p = (clock * 0.9 + i * 0.2) % 1
        local size = ih * 0.28 * (1 - p * 0.6)
        Place(t, x + sw * 0.06 - p * ih * 0.9 - size / 2,
                 y + ih * (0.25 + 0.12 * ((i * 3) % 4)) - p * u * H - size / 2, size, size)
        t:SetAlpha(alpha * (1 - p))
    end
end

-- {top edge?, height, tile width, scroll speed, alpha}, in bar heights
local FLAMES = {
    { true,  0.90, 6.0,  0.22, 0.95 },
    { true,  0.60, 4.3,  0.41, 0.45 },
    { false, 0.50, 5.1, -0.24, 0.85 },
    { false, 0.34, 3.7, -0.43, 0.40 },
}

local function Noise(n) return (math.sin(n * 127.1) * 43758.5453) % 1 end

local function DrawAura(W, H)
    local x0, x3 = H * 0.25, W - H * 0.25
    local cuts = { x0, x0 + H * 0.7, x3 - H * 0.7, x3 }
    local fade = { {0.3, 1}, {1, 1}, {1, 0.3} }
    for i, f in ipairs(FLAMES) do
        local top, tile, alpha = f[1], H * f[3], f[5]
        local h = H * f[2] * (1 + 0.08 * math.sin(clock * 9 + i * 2))
        local scroll = (clock * f[4]) % 1
        for j = 1, 3 do
            local t, a, b = art.flames[i][j], cuts[j], cuts[j + 1]
            Place(t, a, top and H * 0.86 or H * 0.14 - h, b - a, h)
            local u1, u2 = a / tile - scroll, b / tile - scroll
            if top then t:SetTexCoord(u1, u2, 0, 1) else t:SetTexCoord(u1, u2, 1, 0) end
            Gradient(t, 1, 1, 1, 1, 1, 1, alpha * fade[j][1], alpha * fade[j][2])
        end
    end

    -- flames around the two rounded ends
    local size = H * 2.4
    for i = 1, 2 do
        local t = art.ends[i]
        local frame = (math.floor(clock * 9) + i * 2) % 4
        local u, v = (frame % 2) * 0.5, math.floor(frame / 2) * 0.5
        Place(t, (i == 1 and H / 2 or W - H / 2) - size / 2, H / 2 - size / 2, size, size)
        if i == 1 then
            t:SetTexCoord(u, u + 0.5, v, v + 0.5)
        else
            t:SetTexCoord(u + 0.5, u, v, v + 0.5)   -- mirrored
        end
    end

    LayoutPill(art.aura, -H * 0.3, -H * 0.3, W + H * 0.6, H * 1.6)
    local pulse = 0.55 + 0.15 * math.sin(clock * 5)
    for i = 1, 4 do art.aura[i]:SetAlpha(pulse) end

    -- discharges jump to a new spot on the frame a few times a second
    for i, t in ipairs(art.arcs) do
        local beat = clock * 7 + i * 0.37
        local n = math.floor(beat) + i * 17
        local w, h = H * (0.8 + 0.8 * Noise(n)), H * 0.55
        local x = (W - w) * Noise(n + 3)
        local y = (i % 2 == 0) and H or 0
        Place(t, x, y - h / 2, w, h)
        local row = math.floor(Noise(n + 7) * 4) % 4
        t:SetTexCoord(0, 1, row / 4, (row + 1) / 4)
        t:SetAlpha(Noise(n + 11) > 0.35 and (1 - (beat % 1) * 0.6) or 0)
    end
end

-- Update ------------------------------------------------------------------------
local function Draw()
    local W, H = timerFrame:GetWidth(), timerFrame:GetHeight()
    local pad = H * 10 / 64                 -- metal ring thickness
    local iw, ih = W - 2 * pad, H - 2 * pad

    LayoutPill(art.track, pad / 2, pad / 2, W - pad, H - pad)
    LayoutPill(art.frame, 0, 0, W, H)

    local lo, hi = timerFrame.bar:GetMinMaxValues()
    local progress = 0
    if hi > lo then progress = math.max(0, math.min(1, (timerFrame.bar:GetValue() - lo) / (hi - lo))) end
    local w = ih + (iw - ih) * progress     -- starts as a round drop, ends full
    local r = ih / 2
    if colors.snow then
        timerFrame.routeLabel:SetPoint("BOTTOM", timerFrame, "TOP", 0, H * 0.4 + 4)
    end

    LayoutPill(art.body, pad, pad, w, ih)
    LayoutPill(art.gloss, pad, pad, w, ih)
    LayoutPill(art.glow, pad - ih * 0.2, pad - ih * 0.2, w + ih * 0.4, ih * 1.4)

    if colors.snow then
        Place(art.snow, H * 0.15, H * 0.72, W - H * 0.3, H * 0.62)
    end

    local s = Slices(w, ih)
    for i = 1, 4 do
        local r1, g1, b1 = ColorAt(colors.main, s[i][1] / w)
        local r2, g2, b2 = ColorAt(colors.main, s[i][2] / w)
        Gradient(art.body[i], r1, g1, b1, r2, g2, b2)
    end

    -- pattern scrolls slowly; texture coordinates stay continuous across pieces
    local cuts = { 0, r, w - r, w }
    local scroll = (clock * 0.07) % 1
    local tile = ih * (colors.tile or 1)
    for i = 1, 3 do
        local t, x1, x2 = parts[i], cuts[i], cuts[i + 1]
        if colors.pattern and x2 - x1 > 0.5 then
            Place(t, pad + x1, pad, x2 - x1, ih)
            t:SetTexCoord(x1 / tile - scroll, x2 / tile - scroll, 0, 1)
            t:Show()
        else
            t:Hide()
        end
    end
    if art.masks then
        Place(art.masks[1], pad, pad, ih, ih)
        Place(art.masks[2], pad + w - ih, pad, ih, ih)
    end

    if colors.flames then DrawAura(W, H) end
    if colors.sleigh then DrawSleigh(W, H, pad, iw, ih, progress) end

    -- bubbles rise and fade in/out, so the loop has no visible jump
    local room = math.max(w - ih, 1)
    for _, b in ipairs(bubbles) do
        local p = (b.phase + clock * b.speed) % 1
        local size = ih * b.size
        local x = r + room * b.x + math.sin((p + b.x) * 6.283) * ih * 0.08
        local y = ih * (0.22 + 0.52 * p)
        Place(b.tex, pad + x - size / 2, pad + y - size / 2, size, size)
        -- on a short fill only a few bubbles are used
        b.tex:SetAlpha(math.sin(p * 3.1416) * 0.75 * math.min(1, w / (iw * 0.25) + 0.3))
    end
    for i, d in ipairs(dots) do
        local p = (d.phase + clock * 0.23) % 1
        local size = ih * 0.16
        local x = r * 0.6 + math.max(w - r * 1.2, 1) * ((d.x + clock * 0.012) % 1)
        local y = ih * (0.25 + 0.5 * d.y) + math.sin(p * 6.283) * ih * 0.04
        Place(d.tex, pad + x - size / 2, pad + y - size / 2, size, size)
        if colors.snow then             -- flakes fall instead of floating
            y = ih * (0.85 - 0.7 * p)
            Place(d.tex, pad + x - size / 2, pad + y - size / 2, size, size)
        end
        if colors.flames then           -- embers rise out of the aura
            y = ih * 0.5 + H * 1.5 * p
            x = W * d.x + math.sin(p * 6.283 + i) * H * 0.2
            Place(d.tex, x - size / 2, pad + y - size / 2, size, size)
        end
        d.tex:SetAlpha(math.sin(p * 3.1416))
    end
end

-- OnUpdate runs only while the frame is visible
local since = 0
local function OnUpdate(_, elapsed)
    clock = clock + elapsed
    since = since + elapsed
    if since < 0.03 then return end
    since = 0
    Draw()
end

local function Paint()
    local sec, hl, bub, glow = colors.secondary, colors.highlight, colors.bubble, colors.glow
    for i = 1, 3 do
        if colors.pattern then parts[i]:SetTexture(PATH .. colors.pattern, "REPEAT", "REPEAT") end
        parts[i]:SetVertexColor(sec[1], sec[2], sec[3], colors.patternAlpha or 0.6)
        parts[i]:SetBlendMode(colors.additive and "ADD" or "BLEND")
    end
    for i = 1, 4 do
        art.frame[i]:SetTexture(PATH .. (colors.frame or "frame"))
        art.track[i]:SetTexture(PATH .. (colors.track or "track"))
        art.body[i]:SetTexture(PATH .. (colors.body or "body"))
    end
    for _, b in ipairs(bubbles) do
        if colors.snow then b.tex:Hide() else b.tex:Show() end
    end
    for _, layer in ipairs(art.flames) do
        for _, t in ipairs(layer) do
            if colors.flames then t:Show() else t:Hide() end
        end
    end
    for _, list in ipairs({ art.ends, art.arcs }) do
        for _, t in ipairs(list) do
            if colors.flames then t:Show() else t:Hide() end
        end
    end
    if colors.snow then art.snow:Show() else art.snow:Hide() end
    if colors.sleigh then art.sleigh:Show() else art.sleigh:Hide() end
    for _, t in ipairs(art.trail) do
        if colors.sleigh then t:Show() else t:Hide() end
    end
    for i = 1, 4 do
        art.gloss[i]:SetVertexColor(hl[1], hl[2], hl[3], 1)
        art.glow[i]:SetVertexColor(glow[1], glow[2], glow[3], 0.55)
        art.aura[i]:SetVertexColor(glow[1], glow[2], glow[3], 1)
        if colors.flames then art.aura[i]:Show() else art.aura[i]:Hide() end
    end
    for _, b in ipairs(bubbles) do b.tex:SetVertexColor(bub[1], bub[2], bub[3]) end
    for _, d in ipairs(dots) do d.tex:SetVertexColor(bub[1], bub[2], bub[3]) end
end

-- Dragon Ball: textures cut from the art kit --------------------------------
-- Layers: aura, track, liquid, frame, discharges/embers. Only the liquid
-- follows the flight progress.
local db, K
local AURA_STEP = 0.14                  -- seconds per aura frame
local AURA = {}
for i = 1, 4 do AURA[i] = PATH .. "db_aura" .. i end

local function DBTex(layer, sub, file, add, wrap)
    local t = db:CreateTexture(nil, layer, nil, sub)
    if wrap then t:SetTexture(PATH .. file, "REPEAT", "CLAMP") else t:SetTexture(PATH .. file) end
    if add then t:SetBlendMode("ADD") end
    return t
end

local function DBPlace(t, x, y, w, h)
    t:ClearAllPoints()
    t:SetPoint("BOTTOMLEFT", db, "BOTTOMLEFT", x, y)
    t:SetSize(math.max(w, 0.01), math.max(h, 0.01))
end

-- 3 slices: the ends keep their shape at any bar width
local function Three(layer, sub, file)
    return { DBTex(layer, sub, file), DBTex(layer, sub, file), DBTex(layer, sub, file) }
end

local function LayoutThree(p, x, y, w, h, capW, capU)
    DBPlace(p[1], x, y, capW, h)
    DBPlace(p[2], x + capW, y, w - 2 * capW, h)
    DBPlace(p[3], x + w - capW, y, capW, h)
    p[1]:SetTexCoord(0, capU, 0, 1)
    p[2]:SetTexCoord(capU, 1 - capU, 0, 1)
    p[3]:SetTexCoord(1 - capU, 1, 0, 1)
end

local function FlowPiece(t, x1, x2, pad, ih, tile, scroll, alpha)
    DBPlace(t, pad + x1, pad, x2 - x1, ih)
    t:SetTexCoord(x1 / tile - scroll, x2 / tile - scroll, 0, 1)
    t:SetAlpha(alpha)
end

local function BuildKit()
    db = CreateFrame("Frame", nil, timerFrame)
    db:SetAllPoints(timerFrame)
    K = { aura = {}, fill = {}, flow = {}, arcs = {}, embers = {}, motes = {} }
    -- current frame and next one (crossfade), each in 3 bands: above the
    -- frame, level with it, below it
    K.aura = {}
    for i = 1, 2 do
        K.aura[i] = {}
        for j = 1, 3 do K.aura[i][j] = DBTex("BACKGROUND", i - 1, "db_aura" .. i) end
    end
    K.frameNo = 1
    K.track = Three("BORDER", 0, "db_track")
    local canMask = db.CreateMaskTexture ~= nil
    for i = 1, 3 do
        K.fill[i] = DBTex("ARTWORK", 1, "db_liquid", false, true)
        K.flow[i] = DBTex("ARTWORK", 2, "db_liquid", true, true)
    end
    if canMask then
        K.masks = {}
        for n, i in ipairs({ 1, 3 }) do
            local m = db:CreateMaskTexture()
            m:SetTexture(PATH .. "circle", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
            K.fill[i]:AddMaskTexture(m)
            K.flow[i]:AddMaskTexture(m)
            K.masks[n] = m
        end
    end
    for i = 1, 8 do K.motes[i] = DBTex("ARTWORK", 3, "db_ember", true) end
    K.edge = DBTex("ARTWORK", 4, "db_ember", true)
    K.frame = Three("OVERLAY", 1, "db_frame")
    for i = 1, 5 do K.arcs[i] = DBTex("ARTWORK", 5, "db_arcs", true) end
    for i = 1, 14 do K.embers[i] = DBTex("OVERLAY", 3, "db_ember", true) end
end

local function DrawKit()
    local W, H = timerFrame:GetWidth(), timerFrame:GetHeight()
    local pad = H * 0.197
    local iw, ih = W - 2 * pad, H - 2 * pad

    -- aura: ONE animation of 4 frames, crossfading 1>2>3>4>1
    local f = (clock / AURA_STEP) % 4
    local n, k = math.floor(f) + 1, f % 1
    if n ~= K.frameNo then
        K.frameNo = n
        for j = 1, 3 do
            K.aura[1][j]:SetTexture(AURA[n])
            K.aura[2][j]:SetTexture(AURA[n % 4 + 1])
        end
    end
    -- The artwork has its own gold rim at x 27..485, y 35..93 (of 512x128).
    -- That rim goes exactly under db_frame, so the border is not doubled.
    -- Only the flames above and below are made taller.
    local x, aw = -W * 27 / 458, W * 512 / 458
    local up, down = H * 0.95, H * 0.8
    for i = 1, 2 do
        local set = K.aura[i]
        local alpha = i == 1 and 1 - k * k or 1 - (1 - k) * (1 - k)
        DBPlace(set[1], x, H, aw, up)
        set[1]:SetTexCoord(0, 1, 0, 35 / 128)
        DBPlace(set[2], x, 0, aw, H)
        set[2]:SetTexCoord(0, 1, 35 / 128, 93 / 128)
        DBPlace(set[3], x, -down, aw, down)
        set[3]:SetTexCoord(0, 1, 93 / 128, 1)
        for j = 1, 3 do set[j]:SetAlpha(alpha) end
    end

    LayoutThree(K.track, 0, 0, W, H, H, 0.124)
    LayoutThree(K.frame, 0, 0, W, H, H, 0.124)

    local lo, hi = timerFrame.bar:GetMinMaxValues()
    local p = 0
    if hi > lo then p = math.max(0, math.min(1, (timerFrame.bar:GetValue() - lo) / (hi - lo))) end
    local w = iw * p                    -- visible width = real progress
    local r = math.min(ih / 2, w / 2)
    local tile = ih * 8.5
    for i = 1, 3 do
        local x1 = (i == 1 and 0) or (i == 2 and r) or (w - r)
        local x2 = (i == 1 and r) or (i == 2 and w - r) or w
        local shown = x2 - x1 > 0.3
        FlowPiece(K.fill[i], x1, x2, pad, ih, tile, (clock * 0.045) % 1, shown and 1 or 0)
        FlowPiece(K.flow[i], x1, x2, pad, ih, tile, (clock * -0.08) % 1, shown and 0.1 or 0)
    end
    if K.masks then
        DBPlace(K.masks[1], pad, pad, ih, ih)
        DBPlace(K.masks[2], pad + w - ih, pad, ih, ih)
    end

    for i, t in ipairs(K.motes) do
        local q = (clock * (0.25 + 0.04 * (i % 3)) + i * 0.37) % 1
        local size = ih * (0.2 + 0.07 * (i % 3))
        local x = r + math.max(w - ih, 0) * ((i * 0.618) % 1)
        DBPlace(t, pad + x - size / 2, pad + ih * (0.1 + 0.6 * q) - size / 2, size, size)
        t:SetAlpha(w > ih and math.sin(q * 3.1416) * 0.8 or 0)
    end
    local es = ih * 0.9
    DBPlace(K.edge, pad + w - r - es / 2, pad + r - es / 2, es, es)
    K.edge:SetAlpha(w > ih and 0.55 + 0.25 * math.sin(clock * 8) or 0)

    for i, t in ipairs(K.arcs) do
        local beat = clock * 6 + i * 0.43
        local n = math.floor(beat) + i * 17
        local aw, ah = H * (2 + Noise(n)), H * 0.95
        local y = (i % 2 == 0) and H * 0.93 or H * 0.07
        DBPlace(t, (W - aw) * Noise(n + 3), y - ah / 2, aw, ah)
        local row = math.floor(Noise(n + 7) * 4) % 4
        t:SetTexCoord(0, 1, row / 4, (row + 1) / 4)
        t:SetAlpha(Noise(n + 11) > 0.35 and 1 - (beat % 1) * 0.6 or 0)
    end

    for i, t in ipairs(K.embers) do
        local q = (clock * (0.45 + 0.05 * (i % 4)) + i * 0.19) % 1
        local size = H * (0.14 + 0.05 * (i % 3)) * (1 - q * 0.5)
        local x = W * ((i * 0.618) % 1) + math.sin(q * 6.283 + i) * H * 0.25
        DBPlace(t, x - size / 2, H * 0.8 + H * 0.9 * q - size / 2, size, size)
        t:SetAlpha(math.sin(q * 3.1416))
    end
end

local kitSince = 0
local function KitOnUpdate(_, elapsed)
    clock = clock + elapsed
    kitSince = kitSince + elapsed
    if kitSince < 0.03 then return end
    kitSince = 0
    DrawKit()
end

-- Hook into the style system ---------------------------------------------------
local ApplyStyle = FTT.BarStyles.ApplyStyle
function FTT.BarStyles:ApplyStyle(styleName, frame)
    if not self.styles[styleName] then
        -- a removed style may still be in the saved variables
        styleName = "classic"
        if FlyTravelTimesDB then FlyTravelTimesDB.barStyle = styleName end
    end
    if not ApplyStyle(self, styleName, frame) then return false end
    local liquid = self.styles[styleName].liquid
    local fill = frame.bar:GetStatusBarTexture()
    local lift = 4
    if liquid and liquid.snow then lift = frame:GetHeight() * 0.4 + 4 end
    if liquid and liquid.kit then lift = frame:GetHeight() * 0.85 + 4 end
    frame.routeLabel:ClearAllPoints()
    frame.routeLabel:SetPoint("BOTTOM", frame, "TOP", 0, lift)
    if db then
        db:Hide()
        db:SetScript("OnUpdate", nil)
    end
    if not liquid then
        if root then
            root:Hide()
            root:SetScript("OnUpdate", nil)
        end
        frame.bg:Show()
        frame.bar.spark:Show()
        if fill then fill:SetAlpha(1) end
        return true
    end

    timerFrame = frame
    if liquid.kit then
        if root then
            root:Hide()
            root:SetScript("OnUpdate", nil)
        end
        if not db then BuildKit() end
        frame.bg:Hide()
        frame.bar.spark:Hide()
        if fill then fill:SetAlpha(0) end
        local level = frame:GetFrameLevel()
        db:SetFrameLevel(level + 1)
        frame.bar:SetFrameLevel(level + 3)
        db:Show()
        db:SetScript("OnUpdate", KitOnUpdate)
        DrawKit()
        return true
    end
    if not root then Build() end
    -- later: a colour picker only has to fill FlyTravelTimesDB.liquidColors[style]
    local custom = FlyTravelTimesDB and FlyTravelTimesDB.liquidColors and FlyTravelTimesDB.liquidColors[styleName]
    colors = {}
    for k, v in pairs(liquid) do colors[k] = v end
    for k, v in pairs(custom or {}) do colors[k] = v end

    frame.bg:Hide()
    frame.bar.spark:Hide()      -- the rounded liquid edge replaces the spark
    if fill then fill:SetAlpha(0) end
    -- liquid under the bar frame, so the countdown text stays on top
    local level = frame:GetFrameLevel()
    root:SetFrameLevel(level + 1)
    frame.bar:SetFrameLevel(level + 3)
    Paint()
    root:Show()
    root:SetScript("OnUpdate", OnUpdate)
    Draw()
    return true
end
