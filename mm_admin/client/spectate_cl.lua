local ESX = exports['es_extended']:getSharedObject()
local InSpectectorMode = false
local TargetSpectate
local TargetCoords
local LastPosition
local polarAngleDeg = 0
local azimuthAngleDeg = 90
local radius = -3.5
local cam
local specThreadStarted = false

function polar3DToWorld3D(entityPosition, radius, polarAngleDeg, azimuthAngleDeg)
    local polarAngleRad   = polarAngleDeg * math.pi / 180.0
    local azimuthAngleRad = azimuthAngleDeg * math.pi / 180.0
    local pos             = {
        x = entityPosition.x + radius * (math.sin(azimuthAngleRad) * math.cos(polarAngleRad)),
        y = entityPosition.y - radius * (math.sin(azimuthAngleRad) * math.sin(polarAngleRad)),
        z = entityPosition.z - radius * math.cos(azimuthAngleRad)
    }
    return pos
end

function spectate(target, targetCoords)
    if not InSpectatorMode then
        local coords = GetEntityCoords(PlayerPedId())
        LastPosition = vector3(coords.x, coords.y, coords.z - 0.96)
    end
    local playerPed = PlayerPedId()
    SetEntityCollision(playerPed, false, false)
    SetEntityVisible(playerPed, false)
    specThreadStarted = false
    InSpectatorMode = false
    Citizen.CreateThread(function()
        if not DoesCamExist(cam) then
            cam = CreateCam('DEFAULT_SCRIPTED_CAMERA', true)
        end
        SetCamActive(cam, true)
        RenderScriptCams(true, true, 0, false, false)
        TargetSpectate = target
        firstp(target)
    end)
end

function resetNormalCamera()
    InSpectatorMode   = false
    TargetSpectate    = nil
    TargetCoords      = nil
    specThreadStarted = false
    local playerPed   = PlayerPedId()
    SetPedMaxTimeUnderwater(playerPed, 10.0)
    SetCamActive(cam, false)
    RenderScriptCams(false, false, 0, true, true)

    SetEntityCollision(playerPed, true, true)
    SetEntityVisible(playerPed, true)
    if not LastPosition then return end
    RequestCollisionAtCoord(LastPosition.x, LastPosition.y, LastPosition.z)
    Citizen.Wait(20)
    SetEntityCoords(playerPed, LastPosition.x, LastPosition.y, LastPosition.z)
end

RegisterNetEvent('nw_admin:spectate')
AddEventHandler('nw_admin:spectate', function(target, coords)
    ESX.TriggerServerCallback("nw_admin:hasPermission", function(IsAuthorized)
        if IsAuthorized then
            if target == nil then
                resetNormalCamera()
            else
                if tonumber(target) == GetPlayerServerId(PlayerId()) then return end
                spectate(tonumber(target), coords)
            end
        end
    end, 'spectate')
end)

AddEventHandler('onResourceStop', function(resourceName)
    if (GetCurrentResourceName() ~= resourceName) then
        return
    end
    resetNormalCamera()
end)

function firstp(target)
    ESX.TriggerServerCallback('nw_admin:coords', function(TargetCoords, xTarget)
        if not xTarget then return end
        local playerPed = PlayerPedId()
        for i = 0, 32, 1 do
            if i ~= PlayerId() then
                local otherPlayerPed = GetPlayerPed(i)
                SetEntityNoCollisionEntity(playerPed, otherPlayerPed, true)
            end
        end

        if IsControlPressed(2, 241) then
            radius = radius + 2.0
        end

        if IsControlPressed(2, 242) then
            radius = radius - 2.0
        end

        if radius > -1 then
            radius = -1
        end

        local xMagnitude = GetDisabledControlNormal(0, 1)
        local yMagnitude = GetDisabledControlNormal(0, 2)

        polarAngleDeg = polarAngleDeg + xMagnitude * 18     
        azimuthAngleDeg = azimuthAngleDeg - yMagnitude * 18

        if polarAngleDeg >= 360 then
            polarAngleDeg = 0
        elseif polarAngleDeg < 0 then
            polarAngleDeg = 360
        end

        if azimuthAngleDeg >= 89 then
            azimuthAngleDeg = 89
        elseif azimuthAngleDeg <= 5 then
            azimuthAngleDeg = 5
        end

        local targetPlayerId = GetPlayerFromServerId(target)
        local targetPed = GetPlayerPed(targetPlayerId)
        local nextCamLocation = polar3DToWorld3D(TargetCoords, radius, polarAngleDeg, azimuthAngleDeg)

        SetCamCoord(cam, nextCamLocation.x, nextCamLocation.y, nextCamLocation.z)
        PointCamAtEntity(cam, targetPed)
        SetEntityCoords(playerPed, TargetCoords.x, TargetCoords.y, TargetCoords.z - 5)
        Citizen.Wait(500)
        InSpectatorMode = true
        startSpecThread()
    end, target)
end

startSpecThread = function()
    if specThreadStarted then return end
    specThreadStarted = true
    Citizen.CreateThread(function()
        local lastCoords
        while InSpectatorMode do
            Citizen.Wait(8)
            local targetPlayerId = GetPlayerFromServerId(TargetSpectate)
            local playerPed = PlayerPedId()
            local targetPed = GetPlayerPed(targetPlayerId)
            local coords = GetEntityCoords(targetPed)
            SetPedMaxTimeUnderwater(playerPed, 1000.0)

            if lastCoords then
                if coords.x == lastCoords.x and coords.y == lastCoords.y and math.abs(coords.z - lastCoords.z) > 10.0 then
                    return firstp(TargetSpectate)
                end
            end

            lastCoords = coords

            for i = 0, 32, 1 do
                if i ~= PlayerId() then
                    local otherPlayerPed = GetPlayerPed(i)
                    SetEntityNoCollisionEntity(playerPed, otherPlayerPed, true)
                end
            end

            if not playerListActive then
                if IsControlPressed(2, 241) then
                    radius = radius + 2.0
                end

                if IsControlPressed(2, 242) then
                    radius = radius - 2.0
                end

                if radius > -1 then
                    radius = -1
                end

                local xMagnitude = GetDisabledControlNormal(0, 1)
                local yMagnitude = GetDisabledControlNormal(0, 2)

          
                polarAngleDeg = polarAngleDeg + xMagnitude * 18    
                azimuthAngleDeg = azimuthAngleDeg - yMagnitude * 18

                if polarAngleDeg >= 360 then
                    polarAngleDeg = 0
                elseif polarAngleDeg < 0 then
                    polarAngleDeg = 360
                end

                if azimuthAngleDeg >= 89 then
                    azimuthAngleDeg = 89
                elseif azimuthAngleDeg <= 5 then
                    azimuthAngleDeg = 5
                end
            end

            local nextCamLocation = polar3DToWorld3D(coords, radius, polarAngleDeg, azimuthAngleDeg)

            SetCamCoord(cam, nextCamLocation.x, nextCamLocation.y, nextCamLocation.z)
            PointCamAtEntity(cam, targetPed)
            SetEntityCoords(playerPed, coords.x, coords.y, coords.z - 5)
        end
        specThreadStarted = false
    end)
end
