local QBCore = exports['qb-core']:GetCoreObject()

QBCore.Functions.CreateCallback('police-npc:isPolice', function(source, cb)
    local Player = QBCore.Functions.GetPlayer(source)
    cb(Player and Player.PlayerData.job.name == 'police')
end)
