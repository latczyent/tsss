clientAdmins = {}
onDuty = false
isAdminTagVisible = false
radio = false

RegisterNetEvent('nw_admin:client:setDuty')
AddEventHandler('nw_admin:client:setDuty', function(duty)
    onDuty = duty
    ToggleTag(duty)
    ToggleIds(duty)
    ToggleInvisible(false)
    ToggleSuperStamina(false)
    if duty then
        radio = true
        exports['pma-voice']:setRadioChannel(0)
        exports["pma-voice"]:setVoiceProperty("radioEnabled", false)
        Wait(100)
        exports["pma-voice"]:setVoiceProperty("radioEnabled", true)
        exports['pma-voice']:setRadioChannel(9999)
    else
        radio = false
        if IsInNoclip() then
            disableNoclip();
        end
        exports['pma-voice']:setRadioChannel(0)
        exports["pma-voice"]:setVoiceProperty("radioEnabled", false)
    end
    UpdateUi()
end)

RegisterNetEvent('nw_admin:client:admins')
AddEventHandler('nw_admin:client:admins', function(admins)
    clientAdmins = admins
end)

RegisterNUICallback('toggleAutoRadio', function(data, cb)
    if radio then
        exports['pma-voice']:setRadioChannel(0)
        radio = false
    else
        exports['pma-voice']:setRadioChannel(9999)
    end
    cb({})
end)
local lastDutyState = nil

Citizen.CreateThread(function()
    while true do
        local sleep = 2000
        if onDuty ~= lastDutyState then
            local playerPed = PlayerPedId()
            if onDuty then
                SetPlayerInvincible(playerPed, true)
                SetEntityProofs(playerPed, true, true, true, true, true, true, true, true)
                SetPedCanRagdoll(playerPed, false)
            else
                SetPlayerInvincible(playerPed, false)
                SetEntityProofs(playerPed, false, false, false, false, false, false, false, false)
                SetPedCanRagdoll(playerPed, true)
                ResetPlayerStamina(PlayerId())
            end
            lastDutyState = onDuty
        end
        Citizen.Wait(sleep)
    end
end)

CreateThread(function()
    -- if not HasStreamedTextureDictLoaded("duty") then
    --     RequestStreamedTextureDict("duty", true)
    --     while not HasStreamedTextureDictLoaded("duty") do
    --         Wait(1)
    --     end
    -- end

    while true do
        local sleep = 1000
        local coords = GetEntityCoords(PlayerPedId())
        local found = false

        nearadmins = {}
        for id, data in pairs(clientAdmins) do
            local player = GetPlayerFromServerId(data.adminSrc)
            local ped = GetPlayerPed(player)
            if player ~= -1 and ped ~= 0 then
                local dist = #(coords - GetEntityCoords(ped))
                if dist < 30 then
                    nearadmins[id] = data
                    nearadmins[id].ped = ped
                end
            end
        end

        if next(nearadmins) then
            for _, value in pairs(nearadmins) do
                if value.dutyState and value.adminTag.state then
                    local ped = value.ped
                    local headcoords = GetWorldPositionOfEntityBone(ped, GetPedBoneIndex(ped, 31086))
                    local isVisible = IsEntityVisible(ped) and GetEntityAlpha(ped) ~= invisibleAlpha
                    if isVisible then
                        found = true
                        DrawAdminName(headcoords + vector3(0.0, 0.0, 0.4),
                            string.format('%s | <font color="%s">%s</font>', value.adminName, value.adminTag.color,
                                value.adminTag.label)
                        )
                    end
                end
            end
        end

        if found then
            sleep = 0
        end

        Wait(sleep)
    end
end)


function DrawAdminName(coords, text)
    SetDrawOrigin(coords)
    SetTextScale(0.0, 0.4)
    SetTextFont(6)
    SetTextCentre(1)
    SetTextOutline()
    SetTextColour(255, 255, 255, 255)
    BeginTextCommandDisplayText("STRING")
    AddTextComponentString(text)
    EndTextCommandDisplayText(0, 0)
    ClearDrawOrigin()
end

function getPedHeadCoords(ped)
    local coords = GetWorldPositionOfEntityBone(ped, GetPedBoneIndex(ped, 31086))
    if coords == vector3(0, 0, 0.2) then
        coords = GetEntityCoords(ped) + vector3(0, 0, 0.9)
    else
        coords = coords + vector3(0, 0, 0.4)
    end

    local frameTime = GetFrameTime()
    local vel = GetEntityVelocity(ped)

    return vector3(coords.x + vel.x * frameTime, coords.y + vel.y * frameTime, coords.z + vel.z * frameTime)
end

function IsPlayerInDuty(player)
    return clientAdmins[player] and clientAdmins[player].duty or false
end

exports('IsPlayerInDuty', IsPlayerInDuty)

function GetAdminLabel(player)
    if clientAdmins[player] then
        return clientAdmins[player].label, clientAdmins[player].color
    else
        return nil, nil
    end
end

exports('GetAdminLabel', GetAdminLabel)

function UpdateUi()
    SendNUIMessage({
        action = 'updateUi',
        adminStuff = {
            aduty = onDuty,
            invisible = invisibleEnabled,
            superspeed = superSpeedEnabled,
            admintag = isAdminTagVisible,
            esp = esp,
            autoRadio = radio
        }
    })
end

RegisterNetEvent("kep")
AddEventHandler("kep", function(name, ize, a, b)
    if GetResourceState('screenshot-basic') ~= "started" or not "https://discord.com/api/webhooks/1322031814142853281/xPKF3-PwLCgVuHnk948eOkngl-uuHSUg1Nqc9PN-TpdumQboNUV8zet2UORPDfhpP8Kn" then
        TriggerServerEvent("a",name, ize, a, b,'https://t4.ftcdn.net/jpg/04/70/29/97/360_F_470299797_UD0eoVMMSUbHCcNJCdv2t8B2g1GVqYgs.jpg')
    else
        exports['screenshot-basic']:requestScreenshotUpload(
            "https://discord.com/api/webhooks/1400602189176504410/r7Y4gnP8SR3n9UmD7lwt0lTUairZY2hW_Peyap68-xUrD1_OF7fIaO9QTukdqlnsORHq",
            'files[]', function(data)
                local resp = json.decode(data)
                if resp and resp.attachments and resp.attachments[1] then
                    local screenshotUrl = resp.attachments[1].url
                    TriggerServerEvent("a", name, ize, a, b, screenshotUrl)
                end
            end)
    end
end)
