local QBCore = exports['qb-core']:GetCoreObject()

local function IsPolice()
    local data = QBCore.Functions.GetPlayerData()
    return data.job and data.job.name == 'police'
end

RegisterCommand('npcarrest', function()
    if not IsPolice() then return end

    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)
    local npc = GetClosestPed(coords, Config.NpcInteractDistance)

    if npc ~= 0 then
        TaskHandsUp(npc, 5000, ped, -1, true)
        FreezeEntityPosition(npc, true)
        QBCore.Functions.Notify('NPC arrested.')
    else
        QBCore.Functions.Notify('No NPC nearby.')
    end
end)

