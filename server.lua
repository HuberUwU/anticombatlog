-- Server.lua para manejar el evento anticombatlog

RegisterNetEvent('playerDropped')
AddEventHandler('playerDropped', function(reason)
    local src = source -- Obtener ID del jugador
    local playerCoords = GetEntityCoords(GetPlayerPed(src)) -- Obtener coordenadas del jugador
    
    if playerCoords then
        -- Notificar a todos los clientes sobre la desconexión
        TriggerClientEvent('anticombatlog:showText', -1, playerCoords, src, reason)
    end
end)