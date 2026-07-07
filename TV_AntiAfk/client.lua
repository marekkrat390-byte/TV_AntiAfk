local maxAfkTime = 1200
local prevPos = nil
local prevHeading = nil
local afkTime = 0

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(1000)
        
        local ped = PlayerPedId()
        if ped and not IsEntityDead(ped) then
            local currentPos = GetEntityCoords(ped)
            local currentHeading = GetEntityHeading(ped)

            if prevPos and prevHeading and (currentPos ~= prevPos or currentHeading ~= prevHeading) then
                afkTime = 0
            else
                afkTime = afkTime + 1
            end

            prevPos = currentPos
            prevHeading = currentHeading

            if afkTime == 300 then
                lib.notify({
                    title = 'AFK Warning',
                    description = 'Watch out, you have been AFK for 5 minutes!',
                    type = 'warning',
                    duration = 10000
                })
            end

            if afkTime == 900 then
                lib.notify({
                    title = 'AFK Warning',
                    description = 'Watch out, you have been AFK for 15 minutes! Kick in 5 minutes.',
                    type = 'error',
                    duration = 15000
                })
            end

            if afkTime >= maxAfkTime then
                TriggerServerEvent('anti_afk:kickPlayer')
            end
        end
    end
end)

RegisterCommand('testafk', function()
    lib.notify({
        title = 'AFK Warning',
        description = 'Watch out, you have been AFK for 5 minutes!',
        type = 'warning',
        duration = 5000
    })

    Citizen.Wait(2000)

    lib.notify({
        title = 'AFK Warning',
        description = 'Watch out, you have been AFK for 15 minutes! Kick in 5 minutes.',
        type = 'error',
        duration = 5000
    })
end, false)

RegisterCommand('testafk1', function()
    TriggerServerEvent('anti_afk:kickPlayer')
end, false)