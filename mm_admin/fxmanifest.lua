shared_script '@xeroshieldv3/init.lua'
fx_version 'cerulean'
game 'gta5'
lua54 'yes'
description 'DroxenRP AdminDuty'
author 'CSANYIBA'
version '1.0.0'
shared_scripts {
    'shared.lua',
    'shared_commands.lua',
    '@es_extended/imports.lua',
    '@ox_lib/init.lua'
}
client_scripts {
    'client/*.lua'
}
server_scripts {
    'server/*.lua',
    '@oxmysql/lib/MySQL.lua'
}
ui_page 'html/index.html'
files {
   'html/index.html',
   'html/script.js',
    'html/style.css',
    'html/assets/logo.png'
}
export {
    "tempNoclipBypass"
}
