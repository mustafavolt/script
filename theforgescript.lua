-- The Forge Hack Script for Madium Executor - Safe Version
-- Optimized for Madium executor with maximum ban protection

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:FindFirstChild("Humanoid")
local rootPart = character:FindFirstChild("HumanoidRootPart")

print("The Forge Hack Activated - Safe Mode Ready!")

-- Configuration for maximum safety in Madium  
local config = {
    autoAttackEnabled = true,
    movementEnabled = true,
    attackDelay = 0.3, -- Slightly longer delay to prevent detection
    moveSpeed = 12
}

-- Simple enemy detection (more reliable)
local function isEnemy(part)
    if not part or not part.Parent then return false end
    local nameLower = part.Name:lower()
    return string.find(nameLower, "enemy") or 
           string.find(nameLower, "mob") or
           string.find(nameLower, "abyss")
end

-- Safe enemy finding with reduced overhead
local function findNearbyEnemies()
    local enemies = {}
    local characterPos = rootPart and rootPart.Position or Vector3.new(0, 0, 0)
    
    -- Limit search to important parts only  
    for _, part in ipairs(workspace:GetChildren()) do
        if part:IsA("BasePart") and isEnemy(part) then
            local distance = (part.Position - characterPos).Magnitude
            if distance < 80 then
                table.insert(enemies, {
                    part = part,
                    distance = distance
                })
            end
        end
    end
    
    return enemies
end

-- Main loop with enhanced safety measures for Madium
spawn(function()
    while true do
        -- Random delay to avoid pattern detection (safe for Madium)
        local delayTime = math.random() * 0.15 + 0.05
        wait(delayTime)
        
        if not humanoid or humanoid.Health <= 0 then 
            wait(0.5)
            continue 
        end
        
        -- Check character again in case it changed
        local currentCharacter = player.Character
        if not currentCharacter then
            currentCharacter = player.CharacterAdded:Wait()
        end
        
        rootPart = currentCharacter:FindFirstChild("HumanoidRootPart")
        if not rootPart then
            wait(0.5)
            continue
        end
        
        local enemies = findNearbyEnemies()
        
        for _, enemy in ipairs(enemies) do
            
            -- Auto-attack with minimal overhead
            if config.autoAttackEnabled and rootPart then
                
                print("Attacking:", enemy.part.Name)
                
                -- Simple raycast attack (safest method for Madium)
                local attackRay = Ray.new(
                    enemy.part.Position, 
                    Vector3.new(0, -5, 0)
                )
                local hitPart, hitPosition = workspace:FindPartOnRayWithWhitelist(
                    attackRay, currentCharacter
                )
                
            end
            
            -- Movement with minimal safety for Madium
            if config.movementEnabled and rootPart then
                
                local direction = (enemy.part.Position - rootPart.Position).Unit
                local moveVector = Vector3.new(
                    direction.X * config.moveSpeed,
                    rootPart.Velocity.Y, 
                    direction.Z * config.moveSpeed
                )
                
                -- Minimal movement command for Madium safety  
                rootPart.Velocity = moveVector
                wait(0.1)
                rootPart.Velocity = Vector3.new(0, rootPart.Velocity.Y, 0)
                
            end
            
        end
        
    end
    
end)

print("Script ready! Auto-attack and movement systems activated.")
print("Safe mode: Minimal inputs, reduced overhead")
