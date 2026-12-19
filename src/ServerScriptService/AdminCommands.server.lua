--[[
	AdminCommands.server.lua
	Developer debug/admin commands for testing zombie clearing,
	valuable collection, and chest spawning in Roblox Studio.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Add your Roblox UserId(s) here so only authorized devs can run commands
local ADMIN_USER_IDS = {
	[6220170334] = true, -- Replace with your actual UserId
}

local function isAdmin(player: Player): boolean
	return ADMIN_USER_IDS[player.UserId] == true
end

-- /killzombies: Defeats all active zombies in Workspace.Zombies
local function clearZombies(): number
	local zombiesFolder = workspace:FindFirstChild("Zombies")
	if not zombiesFolder then return 0 end

	local count = 0
	for _, zombie in ipairs(zombiesFolder:GetChildren()) do
		local humanoid = zombie:FindFirstChildOfClass("Humanoid")
		if humanoid and humanoid.Health > 0 then
			humanoid.Health = 0
			count += 1
		end
	end
	return count
end

-- /collect: Collects all items in Workspace.Valuables into leaderstats
local function collectValuables(player: Player)
	local valuablesFolder = workspace:FindFirstChild("Valuables")
	local leaderstats = player:FindFirstChild("leaderstats")
	if not valuablesFolder or not leaderstats then return end

	local cash = leaderstats:FindFirstChild("Cash") or leaderstats:FindFirstChild("Coins")
	if not cash then return end

	for _, item in ipairs(valuablesFolder:GetChildren()) do
		local valueObj = item:FindFirstChild("Value")
		if valueObj and (valueObj:IsA("IntValue") or valueObj:IsA("NumberValue")) then
			cash.Value += valueObj.Value
		else
			cash.Value += 10
		end
		item:Destroy()
	end
end

-- /spawnchest: Spawns a chest 6 studs in front of the player
local function spawnChest(player: Player)
	local character = player.Character
	local rootPart = character and character:FindFirstChild("HumanoidRootPart")
	if not rootPart then return end

	local template = ReplicatedStorage:FindFirstChild("ChestTemplate")
	local chest = if template then template:Clone() else Instance.new("Part")

	if not template then
		chest.Name = "LootChest"
		chest.Size = Vector3.new(4, 2.5, 2.5)
		chest.BrickColor = BrickColor.new("Bright orange")
		chest.Anchored = true
	end

	chest.CFrame = rootPart.CFrame * CFrame.new(0, 0, -6)
	chest.Parent = workspace
end

Players.PlayerAdded:Connect(function(player)
	player.Chatted:Connect(function(message)
		if not isAdmin(player) then return end

		local cmd = string.lower(message)
		if cmd == "/killzombies" then
			local cleared = clearZombies()
			print(`[Admin] {player.Name} cleared {cleared} zombies.`)
		elseif cmd == "/collect" then
			collectValuables(player)
			print(`[Admin] {player.Name} collected all valuables.`)
		elseif cmd == "/spawnchest" then
			spawnChest(player)
			print(`[Admin] {player.Name} spawned a chest.`)
		end
	end)
end)
