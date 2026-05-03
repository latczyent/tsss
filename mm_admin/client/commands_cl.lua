ESX = exports.es_extended:getSharedObject()


RegisterNetEvent('nw_admin:tpm')
AddEventHandler('nw_admin:tpm', function()
    local playerData = ESX.GetPlayerData()
    local group = playerData.group

    if group == "user" then
        return
    end

    local waypoint = GetFirstBlipInfoId(8)
    if not DoesBlipExist(waypoint) then
        ESX.ShowNotification('Nincs kijelölve útvonal!')
        return
    end

    local coords = GetBlipInfoIdCoord(waypoint)
    if IsInNoclip() then
        local groundZ = FindZForCoords(coords.x, coords.y)
        if groundZ then
            SetFreecamPosition(coords.x, coords.y, groundZ + 1.0)
        else
            SetFreecamPosition(coords.x, coords.y, coords.z)
        end
    else
        handleTpNormally(coords.x, coords.y, coords.z)
    end
end)

function GetClosestVehicles(area)
    local distance = (area) and area + 0.0 or 3.0
    local coords = GetEntityCoords(PlayerPedId())
    local vehicles = {}
    for _, vehicle in pairs(GetGamePool('CVehicle')) do
        local vehCoords = GetEntityCoords(vehicle)
        if #(vehCoords - coords) < distance then
            table.insert(vehicles, vehicle)
        end
    end
    return vehicles
end

function FlipVehicle(vehicle)
    if not DoesEntityExist(vehicle) then return end
    SetEntityCoords(vehicle, GetEntityCoords(vehicle) + vector3(0.0, 2.0, 0.5))
end

function PlayerToVehicle(vehicle)
    if not DoesEntityExist(vehicle) then return end
    FlipVehicle(vehicle)

    SetPedIntoVehicle(PlayerPedId(), vehicle, -1)
    TaskWarpPedIntoVehicle(PlayerPedId(), vehicle, -1)
    SetVehicleDoorsLocked(vehicle, 1)
end

RegisterNetEvent('nw_admin:getincar')
AddEventHandler('nw_admin:getincar', function()
    local playerData = ESX.GetPlayerData()
    local group = playerData.group

    if group == "user" then
        return
    end

    local vehicles = GetClosestVehicles()
    for i = 1, #vehicles do
        PlayerToVehicle(vehicles[i])
        break
    end
end)
RegisterNetEvent("nw_admin:clearWaypoint")
AddEventHandler("nw_admin:clearWaypoint", function()
    DeleteWaypointsFromThisPlayer()
    local waypoint = GetFirstBlipInfoId(8)
    if DoesBlipExist(waypoint) then
        RemoveBlip(waypoint)
    end
end)


RegisterNetEvent('nw_admin:gotoPlayer')
AddEventHandler('nw_admin:gotoPlayer', function(coords)
    print("coords", coords)
    local playerData = ESX.GetPlayerData()
    local group = playerData.group

    if group == "user" then
        return
    end
    if IsInNoclip() then
        SetFreecamPosition(coords.x, coords.y, coords.z)
    else
        SetEntityCoords(PlayerPedId(), coords.x, coords.y, coords.z, false, false, false, false)
        --handleTpNormally(coords.x, coords.y, coords.z)
    end
end)


function handleTpNormally(x, y, z)
    local ped = PlayerPedId()
    local veh = GetVehiclePedIsIn(ped, false)
    local horse
    if IS_FIVEM then
        SetEntityCoords(ped, x, y, 100.0, false, false, false, false)
    else
        if IsPedOnMount(ped) then
            horse = GetMount(ped)
            SetEntityCoords(horse, x, y, 100.0, false, false, false, false)
            FreezeEntityPosition(horse, true)
        end
        SetEntityCoords(ped, x, y, 100.0, false, false, false, false)
    end

    --Prepare vehicle
    if veh > 0 then
        SetEntityCoords(veh, x, y, 100.0, false, false, false, false)
        SetPedIntoVehicle(ped, veh, -1)
        if IS_REDM then
            SetVehicleCanBreak(veh, false)
            SetVehicleWheelsCanBreak(veh, false)
            SetEntityCollision(veh, false, false)
        end
        FreezeEntityPosition(veh, true)
    else
        FreezeEntityPosition(ped, true)
    end

    -- Wait for collision to be ready
    local attempts = 0
    while IsEntityWaitingForWorldCollision(ped) and attempts < 10 do
        -- debugPrint("waiting for collision...")
        attempts = attempts + 1
        Wait(100)
    end

    -- Automatically calculate ground Z
    local finalZ = z
    if z == 0 or true then -- Always calculate ground Z
        local DELAY = 300
        for i = 1, 5 do
            local groundZ = FindZForCoords(x, y)
            if groundZ ~= nil then
                finalZ = groundZ
                break
            end
            --    debugPrint("Z calc attempt #" .. i .. " (" .. (i * DELAY) .. "ms)")
            Wait(DELAY)
        end
    end

    -- Teleport to target
    ped = PlayerPedId() --update ped id
    if finalZ == nil then finalZ = z end

    if veh > 0 then
        veh = GetVehiclePedIsIn(ped, false) --update veh id
        if IS_FIVEM then
            SetEntityCoords(veh, x, y, finalZ + 1.0, false, false, false, false)
            SetPedIntoVehicle(ped, veh, -1)
            SetVehicleOnGroundProperly(veh)
        else
            SetEntityCoords(veh, x, y, finalZ + 1.0, false, false, false, false)
            SetPedIntoVehicle(ped, veh, -1)
            SetVehicleOnGroundProperly(veh)
            SetEntityCollision(veh, true, true)
            SetVehicleCanBreak(veh, true)
            SetVehicleWheelsCanBreak(veh, true)
        end
        FreezeEntityPosition(veh, false)
    else
        if IS_FIVEM then
            SetEntityCoords(ped, x, y, finalZ + 1.0, false, false, false, false)
        else
            if horse then
                SetEntityCoords(horse, x, y, finalZ + 1.0, false, false, false, false)
                FreezeEntityPosition(horse, false)
            end
            SetEntityCoords(ped, x, y, finalZ + 1.0, false, false, false, false)
        end
        FreezeEntityPosition(ped, false)
    end

    -- point camera to the ped direction
    if IS_FIVEM then
        SetGameplayCamRelativeHeading(0)
    else
        Citizen.InvokeNative(0x14F3947318CA8AD2, 0.0, 0.0) -- SetThirdPersonCamRelativeHeadingLimitsThisUpdate
    end
end

function FindZForCoords(x, y)
    local groundFound, groundZ = false, 0

    for z = 1000.0, -500.0, -50.0 do
        local success, groundCheckZ = GetGroundZFor_3dCoord(x, y, z, false)
        if success then
            groundFound = true
            groundZ = groundCheckZ
            break
        end
    end

    if groundFound then
        return groundZ
    else
        return nil
    end
end

RegisterNetEvent('nw_admin:client:heal', function()
    local playerPed = PlayerPedId()
    SetEntityHealth(playerPed, GetEntityMaxHealth(playerPed))
    TriggerEvent('esx_basicneeds:resetStatus')
    -- exports.BC_Wounding:ResetAll()
end)


local freecam = false
local cam = nil
local baseSpeed = 0.8
local speed = baseSpeed

function GetCamForwardVector(cam)
    local rot = GetCamRot(cam, 2)
    local pitch = math.rad(rot.x)
    local yaw = math.rad(rot.z)

    local x = -math.sin(yaw) * math.cos(pitch)
    local y =  math.cos(yaw) * math.cos(pitch)
    local z =  math.sin(pitch)

    return vector3(x, y, z)
end

RegisterNetEvent('nw_admin:freecam', function()
    ToggleFreecam()
end)


function ResetWorldFocus()
    local ped = PlayerPedId()
    local px, py, pz = table.unpack(GetEntityCoords(ped))

    ClearFocus()
    SetFocusEntity(ped)

    RequestCollisionAtCoord(px, py, pz)
    ClearHdArea()
    SetHdArea(px, py, pz, 50.0)
end

function ToggleFreecam()
    local ped = PlayerPedId()

  if freecam then
        freecam = false

        RenderScriptCams(false, false, 0, true, true)
        DestroyCam(cam, false)
        cam = nil

        FreezeEntityPosition(ped, false)
        SetEntityVisible(ped, true, false)

        local px, py, pz = table.unpack(GetEntityCoords(ped))
        
        ClearFocus()
        ClearHdArea()
        Citizen.Wait(50)
        
        SetFocusEntity(ped)
        
        RequestCollisionAtCoord(px, py, pz)
        SetHdArea(px, py, pz, 150.0)
 
        Citizen.Wait(500)
        
        NewLoadSceneStart(px, py, pz, px, py, pz, 150.0, 0)
        local timeout = GetGameTimer() + 3000
        while IsNetworkLoadingScene() and GetGameTimer() < timeout do
            Citizen.Wait(0)
        end
        NewLoadSceneStop()

        return
    end


    freecam = true
    local coords = GetEntityCoords(ped)

    cam = CreateCam("DEFAULT_SCRIPTED_CAMERA", true)
    SetCamCoord(cam, coords.x, coords.y, coords.z + 1.0)
    SetCamRot(cam, 0.0, 0.0, GetEntityHeading(ped), 2)
    RenderScriptCams(true, false, 0, true, true)

    FreezeEntityPosition(ped, true)
    SetEntityVisible(ped, true, false)

    Citizen.CreateThread(function()
        while freecam do
            Citizen.Wait(0)

            DisableAllControlActions(0)

            EnableControlAction(0, 245, true)
            EnableControlAction(0, 0, true)
            EnableControlAction(0, 1, true)
            EnableControlAction(0, 2, true)

            local x, y, z = table.unpack(GetCamCoord(cam))
            local rot = GetCamRot(cam, 2)
            local heading = rot.z

            local lookLR = GetDisabledControlNormal(0, 1)
            local lookUD = GetDisabledControlNormal(0, 2)

            heading = heading - lookLR * 5.0
            local pitch = rot.x - lookUD * 5.0

            if pitch > 89.0 then pitch = 89.0 end
            if pitch < -89.0 then pitch = -89.0 end

            SetCamRot(cam, pitch, 0.0, heading, 2)

            local forward = GetCamForwardVector(cam)

            if IsDisabledControlPressed(0, 32) then
                x = x + forward.x * speed
                y = y + forward.y * speed
                z = z + forward.z * speed
            end

            if IsDisabledControlPressed(0, 33) then
                x = x - forward.x * speed
                y = y - forward.y * speed
                z = z - forward.z * speed
            end

            if IsDisabledControlPressed(0, 34) then
                local right = vector3(-forward.y, forward.x, 0.0)
                x = x + right.x * speed
                y = y + right.y * speed
            end

            if IsDisabledControlPressed(0, 35) then
                local right = vector3(forward.y, -forward.x, 0.0)
                x = x + right.x * speed
                y = y + right.y * speed
            end

            if IsDisabledControlPressed(0, 22) then
                z = z + speed
            end

            if IsDisabledControlPressed(0, 36) then
                z = z - speed
            end

            if IsDisabledControlPressed(0, 21) then
                speed = baseSpeed * 3.0
            elseif IsDisabledControlPressed(0, 19) then
                speed = baseSpeed * 0.1
            else
                speed = baseSpeed
            end

            SetCamCoord(cam, x, y, z)

            SetFocusPosAndVel(x, y, z, 0.0, 0.0, 0.0)
            ClearHdArea()
            SetHdArea(x, y, z, 80.0)
            RequestCollisionAtCoord(x, y, z)

            if IsDisabledControlJustPressed(0, 200) then
                ToggleFreecam()
            end
        end
    end)
end
