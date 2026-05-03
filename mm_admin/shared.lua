Config = {}

Config.AdminRanks = {
    ['owner'] = {
        ['label'] = 'Tulajdonos',
        ['color'] = '#aa0000',
    },
    ['foadmin'] = {
        ['label'] = 'Fo admin',
        ['color'] = '#FF0446AA',
    },
    ['sadmin'] = {
        ['label'] = 'SuperAdmin',
        ['color'] = '#FFFFAD76',
    },
    ['admin4'] = {
        ['label'] = 'Admin 4',
        ['color'] = '#a80bdd',
    },
    ['admin3'] = {
        ['label'] = 'Admin 3',
        ['color'] = '#00efff',
    },
    ['admin2'] = {
        ['label'] = 'Admin 2',
        ['color'] = '#1195fc',
    },
    ['administrator'] = {
        ['label'] = 'Admin',
        ['color'] = '#d35820',
    },
    ['adminseged'] = {
        ['label'] = 'Admin Segéd',
        ['color'] = '#FF63C30A',
    },
}

Config.StaffManagerAccess = {
    ['owner'] = true,
    ['servermanager'] = true,
    ['operator'] = true,
    ['developer'] = true,
    ['admincontroller'] = true
}

Config.Alert = function(target, msg)
    if IsDuplicityVersion() then
        TriggerClientEvent('esx:showNotification', target, msg)
    else
        ESX.ShowNotification(msg)
    end
end

Config.IdentifierToLog = {
    ['steam'] = true,
    ['license'] = true,
    ['discord'] = true,
    ['fivem'] = true,
    ['ip'] = false,
}

Config['noclip_settings'] = {
    ['speed'] = {
        ['default'] = 1.2,
        ['fast'] = 3.0,
        ['slow'] = 0.15,
    },
    ['cam_fov'] = 50.0,
    ['sensitivity'] = 5,
    ['updateFrequency'] = 10
}
