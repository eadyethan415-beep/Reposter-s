-- Roblox FE Exploit Script: SMOOTH R6 BANG WITH HAND IN THE AIR (No Glitch Edition)
-- 100% Filtering Enabled - works in EVERY Roblox game
-- Paste into any executor (Fluxus, Solara, Wave, Hydrogen, etc.)
-- WARNING: Troll/cheat script. Can get you banned. Use at your own risk.
-- R6 only - torso thrust + right hand held high in the air (victory-style pose while banging)

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

-- Create clean GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "R6BangHandAir"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 260, 0, 320)
mainFrame.Position = UDim2.new(0, 20, 0, 20)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
title.Text = "🔞 R6 BANG + HAND IN AIR"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

-- Variables
local banging = false
local bangConnection
local originalRootC0, originalRightShoulderC0

-- R6 BANG WITH HAND IN AIR BUTTON
local bangBtn = Instance.new("TextButton")
bangBtn.Size = UDim2.new(0.9, 0, 0, 60)
bangBtn.Position = UDim2.new(0.05, 0, 0, 70)
bangBtn.BackgroundColor3 = Color3.fromRGB(170, 0, 170)
bangBtn.Text = "🔞 BANG + HAND UP: OFF"
bangBtn.TextColor3 = Color3.new(1, 1, 1)
bangBtn.TextScaled = true
bangBtn.Font = Enum.Font.GothamBold
bangBtn.Parent = mainFrame

bangBtn.MouseButton1Click:Connect(function()
	banging = not banging
	bangBtn.Text = "🔞 BANG + HAND UP: " .. (banging and "ON ✅" or "OFF")
	bangBtn.BackgroundColor3 = banging and Color3.fromRGB(255, 0, 255) or Color3.fromRGB(170, 0, 170)

	local char = player.Character
	if not char then return end

	local hrp = char:FindFirstChild("HumanoidRootPart")
	local torso = char:FindFirstChild("Torso")
	if not hrp or not torso then 
		print("❌ R6 parts not found! Set your avatar to R6 in Settings → Avatar.")
		return 
	end

	local rootJoint = hrp:FindFirstChild("RootJoint")
	local rightShoulder = torso:FindFirstChild("RightShoulder")
	if not rootJoint or not rightShoulder then return end

	if banging then
		originalRootC0 = rootJoint.C0
		originalRightShoulderC0 = rightShoulder.C0

		bangConnection = RunService.RenderStepped:Connect(function()
			if not banging or not rootJoint or not rightShoulder then return end

			-- SMOOTH torso thrust (same buttery tuning as before)
			local thrust = math.sin(tick() * 28) * 0.85
			rootJoint.C0 = originalRootC0 * CFrame.Angles(thrust, 0, 0)

			-- HAND IN THE AIR: right arm held high + tiny victory bob (zero glitch, no physics fight)
			local armRaise = -1.4 + math.sin(tick() * 22) * 0.12   -- -1.4 radians = straight up in the air
			rightShoulder.C0 = originalRightShoulderC0 * CFrame.Angles(armRaise, 0, 0.3) -- slight outward tilt for natural "hand up"
		end)
	else
		if bangConnection then bangConnection:Disconnect() end
		if rootJoint and originalRootC0 then
			rootJoint.C0 = originalRootC0
		end
		if rightShoulder and originalRightShoulderC0 then
			rightShoulder.C0 = originalRightShoulderC0
		end
	end
end)

-- Bonus: Quick Fly (fly while banging with hand in the air for max troll)
local flyBtn = Instance.new("TextButton")
flyBtn.Size = UDim2.new(0.9, 0, 0, 50)
flyBtn.Position = UDim2.new(0.05, 0, 0, 140)
flyBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
flyBtn.Text = "🦅 QUICK FLY: OFF"
flyBtn.TextColor3 = Color3.new(1, 1, 1)
flyBtn.TextScaled = true
flyBtn.Font = Enum.Font.GothamBold
flyBtn.Parent = mainFrame

local flying = false
local flyBV, flyBG, flyConnection

flyBtn.MouseButton1Click:Connect(function()
	flying = not flying
	flyBtn.Text = "🦅 QUICK FLY: " .. (flying and "ON" or "OFF")
	flyBtn.BackgroundColor3 = flying and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(0, 170, 0)

	local char = player.Character
	if not char or not char:FindFirstChild("HumanoidRootPart") then return end
	local root = char.HumanoidRootPart

	if flying then
		flyBV = Instance.new("BodyVelocity")
		flyBV.MaxForce = Vector3.new(999999, 999999, 999999)
		flyBV.Velocity = Vector3.new(0, 0, 0)
		flyBV.Parent = root

		flyBG = Instance.new("BodyGyro")
		flyBG.MaxTorque = Vector3.new(999999, 999999, 999999)
		flyBG.P = 9000
		flyBG.Parent = root

		flyConnection = RunService.RenderStepped:Connect(function()
			if not flying then return end
			local moveDir = Vector3.new(0, 0, 0)
			if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir += camera.CFrame.LookVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir -= camera.CFrame.LookVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir -= camera.CFrame.RightVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir += camera.CFrame.RightVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDir += Vector3.new(0,1,0) end
			if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then moveDir -= Vector3.new(0,1,0) end

			local speed = 70
			if moveDir.Magnitude > 0 then moveDir = moveDir.Unit * speed end
			flyBV.Velocity = moveDir
			flyBG.CFrame = camera.CFrame
		end)
	else
		if flyConnection then flyConnection:Disconnect() end
		if flyBV then flyBV:Destroy() end
		if flyBG then flyBG:Destroy() end
	end
end)

-- Info label
local info = Instance.new("TextLabel")
info.Size = UDim2.new(0.9, 0, 0, 80)
info.Position = UDim2.new(0.05, 0, 1, -90)
info.BackgroundTransparency = 1
info.Text = "Torso thrusts smoothly\nRight hand stays high in the air (victory pose)\nZero glitch/jitter - tuned sine waves\nBoth animations run perfectly together\nR6 only - re-execute after death"
info.TextColor3 = Color3.new(1, 1, 1)
info.TextScaled = true
info.Font = Enum.Font.Gotham
info.Parent = mainFrame

print("✅ SMOOTH R6 BANG + HAND IN AIR script loaded!")
print("Make sure your avatar is set to R6 in Roblox Settings → Avatar")
