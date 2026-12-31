local _, api = ...
local modern = GetNumGroupMembers and (IsInRaid or not GetNumRaidMembers)
api.rosterEvents = modern and {"GROUP_ROSTER_UPDATE"} or {"RAID_ROSTER_UPDATE", "PARTY_MEMBERS_CHANGED"}

local function inRaid()
    if IsInRaid then return IsInRaid() end
    return UnitInRaid("player")
end

api.raidCount = GetNumRaidMembers or function()
    return inRaid() and GetNumGroupMembers() or 0
end

api.partyCount = GetNumPartyMembers or function()
    if inRaid() then return 0 end
    if GetNumSubgroupMembers then return GetNumSubgroupMembers() end
    return math.max(0, GetNumGroupMembers() - 1)
end

function api.combatFields(timestamp, event, a, b, c, d, e, f, g, h, i, ...)
    if type(c) == "number" and type(f) == "number" then
        return timestamp, event, a, b, c, c, d, e, f, f, g, h, i, ...
    elseif type(c) == "number" and type(d) == "number" and type(g) == "number" then
        return timestamp, event, a, b, c, d, e, f, g, h, i, ...
    elseif type(d) == "number" and type(g) ~= "number" and type(h) == "number" then
        return timestamp, event, b, c, d, e, f, g, h, i, ...
    elseif type(d) == "number" and type(g) == "number" then
        return timestamp, event, b, c, d, 0, e, f, g, 0, h, i, ...
    end
end
