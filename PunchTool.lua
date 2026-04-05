local tool = script.Parent
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local remoteEvent = game.ReplicatedStorage:WaitForChild("CombatEvent")

local db = false
local cooldown = 0.5

tool.Activated:Connect(function()
    if db == false then
        db = true
        remoteEvent:FireServer()
        task.wait(cooldown)
        db = false
    end
end)
