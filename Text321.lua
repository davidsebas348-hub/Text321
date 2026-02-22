local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer

-- =========================
-- TOGGLE REAL
-- =========================
if _G.AutoFakeBomb then
	_G.AutoFakeBomb = false
	return
end

_G.AutoFakeBomb = true

-- =========================

local remote = ReplicatedStorage:WaitForChild("Remotes")
	:WaitForChild("Extras")
	:WaitForChild("ReplicateToy")

local requesting = false

local function hasFakeBomb()
	local character = LocalPlayer.Character
	if character and character:FindFirstChild("FakeBomb") then
		return true
	end
	
	if LocalPlayer.Backpack:FindFirstChild("FakeBomb") then
		return true
	end
	
	return false
end

local function tryGetFakeBomb()
	if hasFakeBomb() then return end
	if requesting then return end
	
	requesting = true
	
	local args = {
		[1] = "FakeBomb"
	}
	
	remote:InvokeServer(unpack(args))
	
	task.wait(1)
	requesting = false
end

task.spawn(function()
	while _G.AutoFakeBomb do
		if not hasFakeBomb() then
			tryGetFakeBomb()
		end
		task.wait(2)
	end
end)

LocalPlayer.CharacterAdded:Connect(function()
	if not _G.AutoFakeBomb then return end
	task.wait(1)
	tryGetFakeBomb()
end)
