local noclipEnabled = false
local noclipSpeed = 1.0
local noclipCam = nil
local originalCoords = nil
local originalHeading = nil
local originalVehicle = nil
local isInVehicle = false
local teleporting = false

function IsInNoclip()
    return noclipEnabled
end

function SetFreecamPosition(x, y, z, heading)
    if noclipEnabled and noclipCam then
        teleporting = true
        SetCamCoord(noclipCam, x, y, z)
        if heading then
            local currentRot = GetCamRot(noclipCam, 2)
            SetCamRot(noclipCam, currentRot.x, currentRot.y, heading, 2)
        end
        local ped = PlayerPedId()
        local entity = isInVehicle and originalVehicle or ped
        
        if DoesEntityExist(entity) then
            SetEntityCoords(entity, x, y, z - 2.0, false, false, false, true)
            if heading then
                SetEntityHeading(entity, heading)
            end
        end
        RequestCollisionAtCoord(x, y, z)
        NewLoadSceneStart(x, y, z, x, y, z, 50.0, 0)
        CreateThread(function()
            local targetX, targetY, targetZ = x, y, z
            local targetHeading = heading
            
            for i = 1, 10 do
                SetCamCoord(noclipCam, targetX, targetY, targetZ)
                if targetHeading then
                    local currentRot = GetCamRot(noclipCam, 2)
                    SetCamRot(noclipCam, currentRot.x, currentRot.y, targetHeading, 2)
                end
                Wait(50)
            end
        
            teleporting = false
        end)
    end
end

function toggleNoclip()
    noclipEnabled = not noclipEnabled
    local ped = PlayerPedId()
    
    if noclipEnabled then
        isInVehicle = IsPedInAnyVehicle(ped, false)
        if isInVehicle then
            originalVehicle = GetVehiclePedIsIn(ped, false)
        end
        
        originalCoords = GetEntityCoords(ped)
        originalHeading = GetEntityHeading(ped)
        
        local coords = GetEntityCoords(ped)
        noclipCam = CreateCamWithParams("DEFAULT_SCRIPTED_CAMERA", coords.x, coords.y, coords.z + 2.0, 0.0, 0.0, GetEntityHeading(ped), 50.0, false, 0)
        SetCamActive(noclipCam, true)
        RenderScriptCams(true, true, 500, true, true)
        
        local entity = isInVehicle and originalVehicle or ped
        SetEntityVisible(entity, false, false)
        SetEntityCollision(entity, false, false)
        FreezeEntityPosition(entity, true)
        
        CreateThread(function()
            while noclipEnabled do
                if DoesEntityExist(entity) then
                    local camCoords = GetCamCoord(noclipCam)
                    SetEntityCoords(entity, camCoords.x, camCoords.y, camCoords.z - 2.0, false, false, false, true)
                    
                    RequestCollisionAtCoord(camCoords.x, camCoords.y, camCoords.z)
                    NewLoadSceneStart(camCoords.x, camCoords.y, camCoords.z, camCoords.x, camCoords.y, camCoords.z, 50.0, 0)
                end
                Wait(2000)
            end
        end)
        
        CreateThread(function()
            while noclipEnabled do
                noclipTick()
                Wait(0)
            end
        end)
    else
        local coords = GetCamCoord(noclipCam)
        local heading = GetCamRot(noclipCam, 2).z
        
        RenderScriptCams(false, true, 500, true, true)
        SetCamActive(noclipCam, false)
        DestroyCam(noclipCam, true)
        noclipCam = nil
        
        local entity = isInVehicle and originalVehicle or ped
        if DoesEntityExist(entity) then
            SetEntityCoords(entity, coords.x, coords.y, coords.z - 1.0, false, false, false, true)
            SetEntityHeading(entity, heading)
            SetEntityVisible(entity, true, false)
            SetEntityCollision(entity, true, true)
            FreezeEntityPosition(entity, false)
            
            if isInVehicle and DoesEntityExist(originalVehicle) then
                SetVehicleOnGroundProperly(originalVehicle)
                SetEntityVelocity(originalVehicle, 0.0, 0.0, 0.0)
                SetEntityAngularVelocity(originalVehicle, 0.0, 0.0, 0.0)
            end
        end
        
        SetGameplayCamRelativeHeading(0.0)
        SetGameplayCamRelativePitch(0.0, 1.0)
        
        CreateThread(function()
            Wait(100)
            local finalHeading = GetEntityHeading(isInVehicle and originalVehicle or ped)
            SetGameplayCamRelativeHeading(finalHeading - GetEntityHeading(isInVehicle and originalVehicle or ped))
        end)
        
        originalVehicle = nil
        isInVehicle = false
    end 
end

function noclipTick()
    if not noclipEnabled or not noclipCam or teleporting then
        return
    end

    local coords = GetCamCoord(noclipCam)
    local rot = GetCamRot(noclipCam, 2)

    if IsControlPressed(0, 21) then
        noclipSpeed = 5.0
    elseif IsControlPressed(0, 19) then
        noclipSpeed = 0.1
    else
        noclipSpeed = 1.0
    end
    local rightVector = vector3(0.0, 0.0, 0.0)
    local forwardVector = vector3(0.0, 0.0, 0.0)
    local upVector = vector3(0.0, 0.0, 1.0)

    local pitch = math.rad(rot.x)
    local yaw = math.rad(rot.z)

    forwardVector = vector3(
        -math.sin(yaw) * math.cos(pitch),
        math.cos(yaw) * math.cos(pitch),
        math.sin(pitch)
    )

    rightVector = vector3(
        math.cos(yaw),
        math.sin(yaw),
        0.0
    )

    local moveVector = vector3(0.0, 0.0, 0.0)

    if IsControlPressed(0, 32) then
        moveVector = moveVector + forwardVector
    end
    if IsControlPressed(0, 33) then
        moveVector = moveVector - forwardVector
    end
    if IsControlPressed(0, 34) then
        moveVector = moveVector - rightVector
    end
    if IsControlPressed(0, 35) then
        moveVector = moveVector + rightVector
    end
    if IsControlPressed(0, 38) then
        moveVector = moveVector - upVector
    end
    if IsControlPressed(0, 44) then
        moveVector = moveVector + upVector
    end

    local newCoords = coords + (moveVector * noclipSpeed * 0.5)
    SetCamCoord(noclipCam, newCoords.x, newCoords.y, newCoords.z)

    local mouseX = GetControlNormal(0, 1) * 5.0
    local mouseY = GetControlNormal(0, 2) * 5.0

    local newRot = vector3(
        math.max(-90.0, math.min(90.0, rot.x - mouseY)),
        rot.y,
        rot.z - mouseX
    )

    SetCamRot(noclipCam, newRot.x, newRot.y, newRot.z, 2)

    EnableControlAction(0, 1, true)   -- Mouse look X
    EnableControlAction(0, 2, true)   -- Mouse look Y
    EnableControlAction(0, 32, true)  -- W
    EnableControlAction(0, 33, true)  -- S
    EnableControlAction(0, 34, true)  -- A
    EnableControlAction(0, 35, true)  -- D
    EnableControlAction(0, 44, true)  -- Q
    EnableControlAction(0, 38, true)  -- E
    EnableControlAction(0, 21, true)  -- Shift
    EnableControlAction(0, 36, true)  -- Ctrl
    EnableControlAction(0, 19, true)  -- Alt
    EnableControlAction(0, 249, true) -- Chat
    EnableControlAction(0, 245, true) -- Chat
    EnableControlAction(0, 200, true) -- ESC
end

RegisterNetEvent('nw_admin:ToggleNoClip', function()
    toggleNoclip()
end)

exports('IsInNoclip', IsInNoclip)
exports('SetFreecamPosition', SetFreecamPosition)
exports('toggleNoclip', toggleNoclip)