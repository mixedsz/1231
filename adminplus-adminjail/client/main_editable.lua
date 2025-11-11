if Config.Framework == 1 then
    TriggerEvent('chat:addSuggestion', '/adminjail', 'Sends a player to admin-jail for x amount of time.', {
        { name = 'id', help = 'The id of the specified person you would like to admin jail.'},
        { name = 'reason', help = 'The reason of admin jailing a player.'},
        { name = 'time', help = 'The amount of time to admin-jail.'}
    })
    TriggerEvent('chat:addSuggestion', '/adminjailrelease', 'Removes a player from admin jail.', {
        { name = 'id', help = 'The id of the specified person to remove from admin jail.'},
    })
    TriggerEvent('chat:addSuggestion', '/ck', 'CK an individual (disable character)', {
        { name = 'id', help = 'The id of the specified person to CK.'},
    })
    TriggerEvent('chat:addSuggestion', '/unck', 'Un-CK an individual (enable character)', {
        { name = 'id', help = 'The id of the specified person to unCK.'},
    })
    TriggerEvent('chat:addSuggestion', '/adminjaillist', 'Open admin-jail-list menu', {
    })
    TriggerEvent('chat:addSuggestion', '/adminjailtime', 'View the remaining time you have inside admin-jail', {
    })
end