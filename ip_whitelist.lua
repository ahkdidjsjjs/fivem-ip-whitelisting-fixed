AddEventHandler('playerConnecting', function(name, setCallback, deferrals)
    deferrals.defer()
    local player = source
    local ip = GetPlayerEndpoint(player)

    if not ip then
        deferrals.done("Unable to determine your IP address.")
        return
    end

    -- Query the database to check if the IP is whitelisted
    exports.oxmysql:scalar('SELECT COUNT(*) FROM ip_whitelist WHERE ip = ?', {ip}, function(result)
        if result and result > 0 then
            deferrals.done()
        else
            deferrals.done("Your IP is not whitelisted.")
        end
    end)
end)
