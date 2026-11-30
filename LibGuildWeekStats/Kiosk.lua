-- LibGuildWeekStats - trader (kiosk) names and locations

local lib = LibGuildWeekStats
local internal = lib.internal

--- Name of the trader the guild currently hires (or nil)
function lib:GetCurrentKioskName(guildId)
    local name = GetGuildOwnedKioskInfo(guildId)
    return internal.NormalizeName(name)
end

--- Remembers the currently hired trader for the running week.
function internal.RecordCurrentKiosk(guildId)
    local data = internal.GetGuildData(guildId, true)
    if not data then return end
    local name = lib:GetCurrentKioskName(guildId)
    if name then
        local key = lib:GetWeekKey(GetTimeStamp())
        data.kioskByWeek[key] = name
    end
end

--- Manually stores a location for a trader (location = nil removes it)
function lib:SetKioskLocation(kioskName, location)
    local key = internal.NormalizeKey(kioskName)
    if not key then return false end
    if location == "" then location = nil end
    internal.sv.kioskLocations[key] = location
    return true
end

local function FormatName(name)
    if not name or name == "" then return nil end
    return zo_strformat("<<C:1>>", name)
end

local function FindAGSKiosk(kioskName)
    local ags = AwesomeGuildStore and AwesomeGuildStore.internal and AwesomeGuildStore.internal.storeList
    if not ags or not ags.kioskList or not ags.storeList then return nil end
    local kioskList = ags.kioskList
    local kiosk = kioskList:GetKiosk(kioskName)
    if not kiosk then
        local wanted = internal.NormalizeKey(kioskName)
        for name, candidate in pairs(kioskList:GetAllKiosks()) do
            if internal.NormalizeKey(name) == wanted then
                kiosk = candidate
                break
            end
        end
    end
    if not kiosk or not kiosk.storeIndex or kiosk.storeIndex == "" then return nil end
    return kiosk, ags.storeList:GetStore(kiosk.storeIndex)
end

--- Splits "Tar-Shehs in Stormhold" into NPC name and place.
--- GetGuildOwnedKioskInfo returns the name including the place, AwesomeGuildStore only stores the NPC name.
--- @return string npcName
--- @return string|nil place
function lib:SplitKioskName(kioskName)
    local name = internal.NormalizeName(kioskName)
    if not name then return nil, nil end
    local npc, place = name:match("^(.-)%s+in%s+(.+)$")
    if npc and npc ~= "" then
        return npc, place
    end
    return name, nil
end

--- Location of a trader as text, e.g. "Stormhold, Shadowfen".
--- Sources: manual entries, the AwesomeGuildStore trader list (filled when visiting traders),
--- and finally the place contained in the trader name itself.
--- @return string|nil location
--- @return string|nil source "manual", "AGS" or "name"
function lib:GetKioskLocation(kioskName)
    local key = internal.NormalizeKey(kioskName)
    if not key then return nil end
    local npcName, placeFromName = self:SplitKioskName(kioskName)
    local npcKey = internal.NormalizeKey(npcName)

    local manualLocations = internal.sv and internal.sv.kioskLocations or {}
    local manual = manualLocations[key] or (npcKey and manualLocations[npcKey])
    if manual then return manual, "manual" end

    local ok, kiosk, store = pcall(FindAGSKiosk, kioskName)
    if (not ok or not kiosk or not store) and npcName and npcName ~= kioskName then
        ok, kiosk, store = pcall(FindAGSKiosk, npcName)
    end
    if not ok or not kiosk or not store then
        if placeFromName then return FormatName(placeFromName), "name" end
        return nil
    end

    local zoneName = (store.zoneId and store.zoneId > 0) and FormatName(GetZoneNameById(store.zoneId)) or nil
    local place
    if store.index and not store.index:find("%.%d+$") then
        place = FormatName(store.index) -- named place
    else
        place = FormatName(store.mapName)
    end

    if place and zoneName and zo_strlower(place) ~= zo_strlower(zoneName) then
        return string.format("%s, %s", place, zoneName), "AGS"
    end
    return place or zoneName, "AGS"
end
