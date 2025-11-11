shared_script '@WaveShield/resource/include.lua'

fx_version 'cerulean'
game 'gta5'
lua54 'yes'
author 'AdminPlus#0001 | AdminPlus'
description 'AdminPlus Admin Jail|CK QB/ESX'

version '1.2.4'

shared_scripts {'@ox_lib/init.lua', 'config.lua'}

ui_page 'nui/index.html'

files {
    'nui/index.html',
	'nui/script.js'
}

client_scripts {
    'client/*.lua'
}

server_scripts {
	'@oxmysql/lib/MySQL.lua',
	'server/*.lua',
}

escrow_ignore {
	'client/main_editable.lua',
	'config.lua',
	'server/webhooks.lua',
}
dependency '/assetpacks'