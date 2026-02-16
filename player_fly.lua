-- Player Fly Script for Roblox Delta Executor

local player = game.Players.LocalPlayer
local userInputService = game:GetService("UserInputService")
local flying = false
local speed = 50

local function fly()
    local character = player.Character or player.CharacterAdded:Wait()
    local humanoid = character:WaitForChild("Humanoid")
    local rootPart = character:WaitForChild("HumanoidRootPart")

    flying = true

    while flying do
        wait()
        if userInputService:IsKeyDown(Enum.KeyCode.W) then
            rootPart.Position = rootPart.Position + Vector3.new(0, 0, -speed) * game:GetService("RunService").Heartbeat:Wait()
        end
        if userInputService:IsKeyDown(Enum.KeyCode.S) then
            rootPart.Position = rootPart.Position + Vector3.new(0, 0, speed) * game:GetService("RunService").Heartbeat:Wait()
        end
        if userInputService:IsKeyDown(Enum.KeyCode.A) then
            rootPart.Position = rootPart.Position + Vector3.new(-speed, 0, 0) * game:GetService("RunService").Heartbeat:Wait()
        end
        if userInputService:IsKeyDown(Enum.KeyCode.D) then
            rootPart.Position = rootPart.Position + Vector3.new(speed, 0, 0) * game:GetService("RunService").Heartbeat:Wait()
        end
        if userInputService:IsKeyDown(Enum.KeyCode.Space) then
            rootPart.Position = rootPart.Position + Vector3.new(0, speed, 0) * game:GetService("RunService").Heartbeat:Wait()
        end
        if userInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
            rootPart.Position = rootPart.Position + Vector3.new(0, -speed, 0) * game:GetService("RunService").Heartbeat:Wait()
        end
    end
end

userInputService.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Keyboard then
        if input.KeyCode == Enum.KeyCode.F then
            fly()
        end
    end
end)

userInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Keyboard then
        if input.KeyCode == Enum.KeyCode.F then
            flying = false
        end
    end
end)