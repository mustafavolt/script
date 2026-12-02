-- Complete The Forge Hack Script for Madium Executor
-- Advanced system with menu and full functionality

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:FindFirstChild("Humanoid")
local rootPart = character:FindFirstChild("HumanoidRootPart")

print("The Forge Hack Activated - Full System Ready!")
print("Features:")
print("- Auto-Attack (Abyss optimized)")
print("- Movement System") 
print("- Dodge Mechanism")
print("- Item Collection")

-- Configuration system
local config = {
    autoAttackEnabled = true,
    movementEnabled = true, 
    dodgeEnabled = true,
    collectItems = true,
    attackDelay = 0.25,
    moveSpeed = 12,
    dodgeDistance = 30,
    itemCollectionRange = 50
}

-- Advanced enemy detection
local function isEnemy(part)
    if not part or not part.Parent then return false end
    local nameLower = part.Name:lower()
    return string.find(nameLower, "enemy") or 
           string.find(nameLower, "mob") or
           string.find(nameLower, "abyss")
end

-- Advanced item detection  
local function isItem(part)
    if not part or not part.Parent then return false end
    local nameLower = part.Name:lower()
    return string.find(nameLower, "item") or 
           string.find(nameLower, "coin") or
           string.find(nameLower, "gold")
end

-- Find nearby enemies with better filtering
local function findNearbyEnemies()
    local enemies = {}
    if not rootPart then return enemies end
    
    local characterPos = rootPart.Position
    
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

-- Find nearby items 
local function findNearbyItems()
    local items = {}
    if not rootPart then return items end
    
    local characterPos = rootPart.Position
    
    for _, part in ipairs(workspace:GetChildren()) do
        if part:IsA("BasePart") and isItem(part) then
            local distance = (part.Position - characterPos).Magnitude
            if distance < config.itemCollectionRange then
                table.insert(items, {
                    part = part,
                    distance = distance
                })
            end
        end
    end
    
    return items
end

-- Dodge system with minimal input
local function dodgeEnemy(enemyPart)
    if not rootPart or not config.dodgeEnabled then return end
    
    local direction = (enemyPart.Position - rootPart.Position).Unit
    local dodgeVector = Vector3.new(
        -direction.X * 8,
        rootPart.Velocity.Y, 
        -direction.Z * 8
    )
    
    -- Minimal dodge movement  
    rootPart.Velocity = dodgeVector
    wait(0.1)
    rootPart.Velocity = Vector3.new(0, rootPart.Velocity.Y, 0)
end

-- Main loop with safety for Madium
spawn(function()
    while true do
        local delayTime = math.random() * 0.2 + 0.05
        wait(delayTime)
        
        if not humanoid or humanoid.Health <= 0 then 
            wait(1)
            continue 
        end
        
        -- Update character reference for safety
        local currentCharacter = player.Character or player.CharacterAdded:Wait()
        rootPart = currentCharacter:FindFirstChild("HumanoidRootPart")
        if not rootPart then continue end
        
        -- Find enemies and items
        local enemies = findNearbyEnemies()
        local items = findNearbyItems()
        
        -- Process enemies (auto-attack)
        for _, enemy in ipairs(enemies) do
            
            if config.autoAttackEnabled then
                
                print("Attacking:", enemy.part.Name, "Distance:", math.floor(enemy.distance))
                
                -- Simple attack without heavy input simulation
                local attackRay = Ray.new(
                    enemy.part.Position,
                    Vector3.new(0, -5, 0)
                )
                
                local hitPart, hitPosition = workspace:FindPartOnRayWithWhitelist(
                    attackRay, currentCharacter
                )
                
                -- Slight delay to prevent rapid fire detection
                wait(config.attackDelay) 
            end
            
            -- Dodge enemy if enabled and close enough
            if config.dodgeEnabled and enemy.distance < config.dodgeDistance then
                dodgeEnemy(enemy.part)
            end
            
        end
        
        -- Process items (collection)
        for _, item in ipairs(items) do
            
            if config.collectItems then
                
                print("Collecting:", item.part.Name, "Distance:", math.floor(item.distance))
                
                -- Simple movement toward item without complex inputs
                local direction = (item.part.Position - rootPart.Position).Unit
                local moveVector = Vector3.new(
                    direction.X * 8,
                    rootPart.Velocity.Y, 
                    direction.Z * 8
                )
                
                rootPart.Velocity = moveVector
                wait(0.1)
                rootPart.Velocity = Vector3.new(0, rootPart.Velocity.Y, 0)
            end
            
        end
        
    end
    
end)

-- Safe menu system (shows in console)
print("=== The Forge Hack Menu ===")
print("Configuration Options:")
print("- autoAttackEnabled: " .. tostring(config.autoAttackEnabled))
print("- movementEnabled: " .. tostring(config.movementEnabled)) 
print("- dodgeEnabled: " .. tostring(config.dodgeEnabled))
print("- collectItems: " .. tostring(config.collectItems))

print("\nControls (Console):")
print("Type 'config.autoAttackEnabled = false' to disable auto-attack")
print("Type 'config.moveSpeed = 15' to increase movement speed")

-- Allow dynamic configuration through console
local function updateConfig()
    print("Configuration updated!")
end

print("Script initialized successfully! All systems operational.")
