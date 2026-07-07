RegisterNetEvent('anti_afk:kickPlayer')
AddEventHandler('anti_afk:kickPlayer', function()
    local src = source
    DropPlayer(src, "You were kicked for being AFK for 20 minutes.")
end)