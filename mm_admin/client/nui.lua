superSpeedEnabled = false
invisibleEnabled = false
ids = false
isAdmin = false
ESX = exports.es_extended:getSharedObject()
local gamertags = {}
local onlinePlayers = {}
local clientFactions = {}

RegisterNetEvent('nw_admin:client:updateOnlinePlayers')
AddEventHandler('nw_admin:client:updateOnlinePlayers', function(players, factions)
    onlinePlayers = players
    clientFactions = factions
end)

--[[ Reset restartkor ]]
CreateThread(function()
    SetRunSprintMultiplierForPlayer(PlayerId(), 1.0)
    SetEntityVisible(PlayerPedId(), true, false)
    SetEntityInvincible(PlayerPedId(), false)
    SetEntityProofs(PlayerPedId(), false, false, false, false, false, false, false, false)
    SetPedCanRagdoll(PlayerPedId(), true)
end)


RegisterCommand('adminmenu', function()
    ESX.TriggerServerCallback('nw_admin:checkAdmin', function(admin)

        if admin then
            SetNuiFocus(true, true)
            SendNUIMessage({
                action = 'setAdmin',
                adminName = GetPlayerName(PlayerId()),
                group = ESX.PlayerData.group,
            })
            UpdateUi()
            SendNUIMessage({ action = 'toggleMenu' })
        end
    end)
end, false)

RegisterCommand('noclip', function()
    ESX.TriggerServerCallback('nw_admin:checkAdmin', function(admin)
        if admin then
            TriggerServerEvent('nw_admin:ToggleNoClip')
        end
    end)
end, false)
RegisterKeyMapping('adminmenu', 'Admin Menu', 'keyboard', 'i')
RegisterKeyMapping('noclip', 'Noclip(ADMIN)', 'keyboard', 'Insert')

-- NUI Callbacks
RegisterNUICallback('closeMenu', function(data, cb)
    SetNuiFocus(false, false)
    cb({})
end)



RegisterNUICallback('getPlayerData', function(data, cb)
    ESX.TriggerServerCallback('nw_admin:getPlayerData', function(playerData)
        cb(playerData)
    end, { playerId = data.playerId })
end)

RegisterNUICallback('getPlayers', function(data, cb)
    cb(onlinePlayers)
end)

RegisterNUICallback('getOnlineAdmins', function(data, cb)
    cb(clientAdmins)
end)

RegisterNUICallback('getFactions', function(data, cb)
    cb(clientFactions)
end)

RegisterNUICallback('getCommands', function(data, cb)
    local commands = {}
    local userGroup = ESX.PlayerData.group

    for k, v in pairs(Config.AdminCommands) do
        table.insert(commands, {
            name = k,
            description = v.help,
            usage = v.usage,
            category = v.category,
            groups = v.groups
        })
    end

    cb({ commands = commands, userGroup = userGroup })
end)

RegisterNUICallback('executeSelfAction', function(data, cb)
    local action = data.action
    local state = data.state

    if action == 'aduty' then
        ExecuteCommand('duty')
    elseif action == 'admintag' then
        ToggleTag(state)
    elseif action == 'invisible' then
        ToggleInvisible(state)
    elseif action == 'esp' then
        ToggleIds(state)
    elseif action == 'superspeed' then
        ToggleSuperStamina(state)
    elseif action == 'heal' then
        SetEntityHealth(PlayerPedId(), 200)
    elseif action == 'armor' then
        SetPedArmour(PlayerPedId(), 100)
    elseif action == 'revive' then
        TriggerEvent('ars_ambulancejob:healPlayer', {revive = true})
    elseif action == 'teleport-to-waypoint' then
        TriggerEvent('nw_admin:tpm')
    end

    cb({})
end)

RegisterNUICallback('setAdminRole', function(data, cb)
    if not Config.StaffManagerAccess[ESX.GetPlayerData] then return end
    TriggerServerEvent('nw_admin:server:setgrouptoadmin', data.admin, data.newgroup)
end)


RegisterNUICallback('executePlayerAction', function(data, cb)
    local src = source
    TriggerServerEvent('nw_admin:executePlayerAction', data.playerId, data.action, data.reason)
    SetNuiFocus(false, false)
    cb({})
end)

RegisterNUICallback('getPlayerVehicles', function(data, cb)
    ESX.TriggerServerCallback('nw_admin:getPlayerVehicles', function(vehicles)
        cb(vehicles)
    end, { playerId = data.playerId })
end)

RegisterNUICallback('getPlayerInventory', function(data, cb)
    ESX.TriggerServerCallback('nw_admin:getPlayerInventory', function(inventory)
        cb(inventory)
    end, { playerId = data.playerId })
end)

RegisterNUICallback('getPlayerSanctions', function(data, cb)
    ESX.TriggerServerCallback('nw_admin:getPlayerSanctions', function(sanctions)
        cb(sanctions)
    end, { playerId = data.playerId })
end)

RegisterNUICallback('getPlayerWarn', function(data, cb)
    ESX.TriggerServerCallback('nw_admin:getPlayerWarn', function(warn)
   --     print(json.encode(warn))
        cb(warn)
    end, data.playerId)--{ playerId = data.playerId })

end)

--[[ Function ]]

RegisterNetEvent('nw_loaded')
AddEventHandler('nw_loaded', function()
    TriggerServerEvent('nw_loadedsv')
end)
UpdateUi = function()
    SendNUIMessage({
        action = 'updateUi',
        adminStuff = {
            aduty = onDuty,
            invisible = invisibleEnabled,
            superspeed = superSpeedEnabled,
            admintag = isAdminTagVisible,
            esp = esp,
            autoRadio = radio,
        }
    })
end

function ToggleSuperStamina(state)
    superSpeedEnabled = state
    if onDuty then
        ESX.ShowNotification(superSpeedEnabled and 'SuperStamina aktiválva!' or 'SuperStamina deaktiválva!')
    end
    SetRunSprintMultiplierForPlayer(PlayerId(), superSpeedEnabled and 1.49 or 1.0)
    CreateThread(function()
        while superSpeedEnabled do
            Wait(1)
            SetSuperJumpThisFrame(PlayerId())
        end
    end)
end

function ToggleInvisible(state)
    invisibleEnabled = state
    SetEntityVisible(PlayerPedId(), not invisibleEnabled, false)
    if onDuty then
        ESX.ShowNotification(invisibleEnabled and 'Láthatatlan lettél!' or 'Láthatóvá váltál!')
    end
end

ToggleTag = function(state)
    isAdminTagVisible = state
    TriggerServerEvent('nw_admin:setTag', state)
    UpdateUi()
end


RegisterNetEvent("nw_admin:kill")
AddEventHandler("nw_admin:kill", function()
    SetEntityHealth(PlayerPedId(), 0)
end)
function ToggleIds(state, usenotify, toglog)
    esp = state
    if not esp then
        for _, v in pairs(gamertags) do
            RemoveMpGamerTag(v.tag)
        end
        gamertags = {}
    end
    UpdateUi()

    if toglog then
        TriggerServerEvent('newway:togid', ids)
    end

    CreateThread(function()
        while esp do
            if not esp then
                break
            end
            for i = 0, 255 do
                if NetworkIsPlayerActive(i) and i ~= PlayerId() then
                    local ped = GetPlayerPed(i)
                    local serverId = GetPlayerServerId(i)
                    local playerCoords = GetEntityCoords(ped)
                    local myCoords = GetEntityCoords(PlayerPedId())
                    local distance = #(playerCoords - myCoords)

                    -- Check if the player is within 400 meters
                    if distance <= 400.0 then
                        local jobLabel = onlinePlayers[tostring(serverId)] and
                        onlinePlayers[tostring(serverId)].job.label or "N/A"
                        local nameTag = ('%s | %s | %s'):format(serverId, GetPlayerName(i), jobLabel)

                        if not gamertags[i] or gamertags[i].ped ~= ped or not IsMpGamerTagActive(gamertags[i].tag) then
                            if gamertags[i] then
                                RemoveMpGamerTag(gamertags[i].tag)
                            end

                            gamertags[i] = {
                                tag = CreateFakeMpGamerTag(ped, nameTag, false, false, '', 0),
                                ped = ped
                            }
                            SetMpGamerTagName(gamertags[i].tag, nameTag)
                            SetMpGamerTagAlpha(gamertags[i].tag, 2, 255)
                            SetMpGamerTagsVisibleDistance(10000.0)
                        end

                        if NetworkIsPlayerTalking(i) then
                            SetMpGamerTagColour(gamertags[i].tag, 0, 7) -- Talking color (e.g., orange)
                        else
                            SetMpGamerTagColour(gamertags[i].tag, 0, 0) -- Default color (white)
                        end

                        SetMpGamerTagVisibility(gamertags[i].tag, 0, true)
                        SetMpGamerTagVisibility(gamertags[i].tag, 2, true)
                    elseif gamertags[i] then
                        RemoveMpGamerTag(gamertags[i].tag)
                        gamertags[i] = nil
                    end
                elseif gamertags[i] then
                    RemoveMpGamerTag(gamertags[i].tag)
                    gamertags[i] = nil
                end
            end
            Wait(300)
        end
    end)
end
