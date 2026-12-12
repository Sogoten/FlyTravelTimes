-- FlyTravelTimes Route Sum (WoW Forever)
-- A route with no known time = the sum of the known times of its legs, along the hops
-- the client reports for this character. The taxi map has to be open to read the hops,
-- so they are cached when it opens (the flight itself starts after it has closed).

local FTT = FlyTravelTimes
local routes = {}

local HYJAL = { ["Tainted Foothills"] = true, ["Summit of Eternity"] = true }

-- Node slot at a map position; retired "zzOLD" nodes can sit on top of real ones
local function SlotAt(nodes, x, y)
    local best, bestDist
    for _, n in ipairs(nodes) do
        local dx, dy = n.position.x - x, n.position.y - y
        local dist = dx * dx + dy * dy
        if dist < 0.000004 and not (n.name or ""):find("^zzOLD") and (not best or dist < bestDist) then
            best, bestDist = n.slotIndex, dist
        end
    end
    return best
end

local function CacheRoutes()
    routes = {}
    if not (GetNumRoutes and TaxiGetDestX and TaxiGetDestY and GetTaxiMapID and C_TaxiMap) then return end
    local mapID = GetTaxiMapID()
    local nodes = mapID and C_TaxiMap.GetAllTaxiNodes(mapID)
    if not nodes then return end

    local current
    for i = 1, NumTaxiNodes() do
        if TaxiNodeGetType(i) == "CURRENT" then current = TaxiNodeName(i) break end
    end
    if not current then return end

    for i = 1, NumTaxiNodes() do
        local hops = TaxiNodeGetType(i) == "REACHABLE" and GetNumRoutes(i) or 0
        if hops > 1 then
            local path = { current }
            for hop = 1, hops do
                -- the last hop is the destination itself
                local slot = hop == hops and i or SlotAt(nodes, TaxiGetDestX(i, hop), TaxiGetDestY(i, hop))
                if not slot then path = nil break end
                path[#path + 1] = TaxiNodeName(slot)
            end
            if path then routes[current .. ">" .. TaxiNodeName(i)] = path end
        end
    end
end

-- Hyjal legs measured only by Alliance are the same flight path for Horde
local function HyjalLeg(from, to)
    local db = FTT.FlightDB and FTT.FlightDB.FOREVER and FTT.FlightDB.FOREVER.Alliance
    local a = FTT:TranslateNodeName(from):match("^[^,]+")
    local b = FTT:TranslateNodeName(to):match("^[^,]+")
    if not db or not (HYJAL[a] or HYJAL[b]) then return nil end
    return (db[a] and db[a][b]) or (db[b] and db[b][a])
end

-- Total time of the cached route, or nil if any leg is unknown
function FTT:SumRoute(from, to)
    local path = routes[from .. ">" .. to]
    if not path then return nil end
    local total = 0
    for i = 1, #path - 1 do
        local t, approx = self:GetFlightTime(path[i], path[i + 1])
        if not t or approx then t = HyjalLeg(path[i], path[i + 1]) end
        if not t then return nil end
        total = total + t
    end
    return total
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("TAXIMAP_OPENED")
frame:SetScript("OnEvent", CacheRoutes)
