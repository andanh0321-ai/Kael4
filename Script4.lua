local player = game.Players.LocalPlayer
local mouse = player:GetMouse()
local runService = game:GetService("RunService")

local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player.PlayerGui

local mainButton = Instance.new("TextButton")
mainButton.Size = UDim2.new(0, 150, 0, 50)
mainButton.Position = UDim2.new(0, 50, 0, 50)
mainButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
mainButton.TextColor3 = Color3.fromRGB(255, 255, 255)
mainButton.Text = "Kill Aura: OFF"
mainButton.Parent = screenGui

local active = false
local range = 50

mainButton.MouseButton1Click:Connect(function()
	active = not active
	if active then
		mainButton.Text = "Kill Aura: ON"
		mainButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
	else
		mainButton.Text = "Kill Aura: OFF"
		mainButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
	end
end)

runService.RenderStepped:Connect(function()
	if active then
		for _, model in pairs(workspace:GetChildren()) do
			if model:IsA("Model") and model ~= player.Character then
				local humanoid = model:FindFirstChildOfClass("Humanoid")
				local rootPart = model:FindFirstChild("HumanoidRootPart")
				
				if humanoid and rootPart and humanoid.Health > 0 then
					local isPlayer = game.Players:GetPlayerFromCharacter(model)
					
					if not isPlayer then
						local distance = (player.Character.HumanoidRootPart.Position - rootPart.Position).Magnitude
						if distance <= range then
							humanoid.Health = 0
						end
					end
				end
			end
		end
	end
end)