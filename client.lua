local textsToDraw = {} -- Tabla para almacenar los textos activos

-- Evento para agregar un texto flotante a la lista de textos activos
RegisterNetEvent('anticombatlog:showText')
AddEventHandler('anticombatlog:showText', function(coords, serverId, reason)
    local duration = 15 -- Duración en segundos
    local endTime = GetGameTimer() + (duration * 1000) -- Tiempo en el que se eliminará el texto

    -- Agregar el texto a la lista con su información
    table.insert(textsToDraw, {
        coords = coords,
        text = "~r~🔌 Jugador Desconectado~w~\nID: ~g~" .. serverId .. " ~w~\nRazón: ~r~" .. reason,
        endTime = endTime
    })
end)

-- Bucle continuo para dibujar textos sin parpadeo
Citizen.CreateThread(function()
    while true do
        Wait(0) -- Se ejecuta en cada frame para asegurar fluidez
        local currentTime = GetGameTimer()
        local playerCoords = GetEntityCoords(PlayerPedId())

        for i = #textsToDraw, 1, -1 do
            local data = textsToDraw[i]
            local distance = #(playerCoords - data.coords)

            -- Dibuja solo si el texto no ha expirado y el jugador está cerca
            if currentTime <= data.endTime and distance <= 35.0 then
                DrawText3D(data.coords.x, data.coords.y, data.coords.z + 0.5, data.text)
            else
                table.remove(textsToDraw, i) -- Eliminar texto expirado
            end
        end
    end
end)

-- Función para mostrar texto flotante continuo sin parpadeo
function DrawText3D(x, y, z, text)
    local scale = 0.5 -- Tamaño del texto
    SetDrawOrigin(x, y, z, 0)
    SetTextFont(4)
    SetTextProportional(1)
    SetTextScale(scale, scale)
    SetTextEdge(1, 0, 0, 0, 255) -- Sombra negra
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(1)
    SetTextEntry("STRING")
    AddTextComponentString(text)
    DrawText(0.0, 0.0)
    ClearDrawOrigin()
end
