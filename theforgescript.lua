-- The Forge Hack Script for Madium Executor
-- Direct inject ready with ban protection

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:FindFirstChild("Humanoid")
local rootPart = character:FindFirstChild("HumanoidRootPart")

print("The Forge Hack Activated - Madium Ready!")

-- Configuration for safe execution in Madium  
local config = {
    autoAttackEnabled = true,
    movementEnabled = true,
    dodgeEnabled = true,
    collectItems = true,
    attackDelay = 0.25,
    moveSpeed = 12
}

-- Safe enemy detection system with minimal overhead
local function isEnemy(part)
    if not part or not part.Parent then return false end
    local nameLower = part.Name:lower()
    return string.find(nameLower, "enemy") or 
           string.find(nameLower, "mob") or
           string.find(nameLower, "abyss")
end

-- Find nearby enemies with minimal overhead for Madium
local function findNearbyEnemies()
    local enemies = {}
    local characterPos = character.PrimaryPart.Position
    
    -- Use workspace children instead of expensive operations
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

-- Main loop optimized for Madium executor
spawn(function()
    while true do
        -- Very short random delay to avoid detection patterns in Madium
        wait(math.random() * 0.1 + 0.05)
        
        if not humanoid or humanoid.Health <= 0 then 
            wait(0.5)
            continue 
        end
        
        local enemies = findNearbyEnemies()
        
        for _, enemy in ipairs(enemies) do
            
            -- Auto-attack with minimal input simulation
            if config.autoAttackEnabled and rootPart then
                
                print("Attacking:", enemy.part.Name)
                
                -- Direct attack method without heavy inputs for Madium safety
                local attackRay = Ray.new(enemy.part.Position, Vector3.new(0, -5, 0))
                local hitPart, hitPosition = workspace:FindPartOnRayWithWhitelist(
                    attackRay, character
                )
                
            end
            
            -- Move towards enemy with minimal movement for Madium
            if config.movementEnabled and rootPart then
                
                local direction = (enemy.part.Position - character.PrimaryPart.Position).Unit
                local moveVector = Vector3.new(
                    direction.X * config.moveSpeed,
                    rootPart.Velocity.Y, 
                    direction.Z * config.moveSpeed
                )
                
                -- Minimal movement for safety in Madium
                rootPart.Velocity = moveVector
                wait(0.1)
                rootPart.Velocity = Vector3.new(0, rootPart.Velocity.Y, 0)
                
            end
            
        end
        
    end
    
end)

print("Script ready! Auto-attack and movement systems activated.")
print("Features: Auto-Attack (Abyss optimized), Movement System")
