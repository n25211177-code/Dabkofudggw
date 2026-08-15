--[[
	TOUCH FLING для Ragdoll Engine - DELTA EXECUTOR VERSION
	Касаешься врага - он летит
]]

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local playerGui = LocalPlayer:WaitForChild("PlayerGui")

-- НАСТРОЙКИ
local Settings = {
	TouchFlingEnabled = false,
	FlingPower = 150,
	FlingUpPower = 120,
	FlingRange = 5,
}

print("✓ TOUCH FLING STARTING")

-- GUI (совместима с Delta)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TouchFlingGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = playerGui

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 280, 0, 200)
Main.Position = UDim2.new(0.5, -140, 0.5, -100)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = Main

-- ЗАГОЛОВОК
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 40)
TitleBar.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = Main

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 10)
titleCorner.Parent = TitleBar

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 1, 0)
Title.BackgroundTransparency = 1
Title.Text = "⚡ TOUCH FLING"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.Parent = TitleBar

-- КНОПКА ВКЛ/ВЫКЛ
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Name = "ToggleBtn"
ToggleBtn.Size = UDim2.new(0, 240, 0, 40)
ToggleBtn.Position = UDim2.new(0, 20, 0, 50)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
ToggleBtn.Text = "OFF"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextSize = 18
ToggleBtn.BorderSizePixel = 0
ToggleBtn.Parent = Main

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 8)
toggleCorner.Parent = ToggleBtn

-- СЛАЙДЕР МОЩНОСТИ
local PowerLabel = Instance.new("TextLabel")
PowerLabel.Size = UDim2.new(0, 240, 0, 20)
PowerLabel.Position = UDim2.new(0, 20, 0, 100)
PowerLabel.BackgroundTransparency = 1
PowerLabel.Text = "Fling Power: " .. Settings.FlingPower
PowerLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
PowerLabel.Font = Enum.Font.Gotham
PowerLabel.TextSize = 12
PowerLabel.TextXAlignment = Enum.TextXAlignment.Left
PowerLabel.Parent = Main

local PowerTrack = Instance.new("Frame")
PowerTrack.Size = UDim2.new(0, 240, 0, 6)
PowerTrack.Position = UDim2.new(0, 20, 0, 125)
PowerTrack.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
PowerTrack.BorderSizePixel = 0
PowerTrack.Parent = Main

local trackCorner = Instance.new("UICorner")
trackCorner.CornerRadius = UDim.new(0, 3)
trackCorner.Parent = PowerTrack

local PowerFill = Instance.new("Frame")
PowerFill.Size = UDim2.new((Settings.FlingPower - 50) / (300 - 50), 0, 1, 0)
PowerFill.BackgroundColor3 = Color3.fromRGB(100, 180, 255)
PowerFill.BorderSizePixel = 0
PowerFill.Parent = PowerTrack

local fillCorner = Instance.new("UICorner")
fillCorner.CornerRadius = UDim.new(0, 3)
fillCorner.Parent = PowerFill

-- СЛАЙДЕР ВЫСОТЫ
local UpLabel = Instance.new("TextLabel")
UpLabel.Size = UDim2.new(0, 240, 0, 20)
UpLabel.Position = UDim2.new(0, 20, 0, 140)
UpLabel.BackgroundTransparency = 1
UpLabel.Text = "Fling Height: " .. Settings.FlingUpPower
UpLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
UpLabel.Font = Enum.Font.Gotham
UpLabel.TextSize = 12
UpLabel.TextXAlignment = Enum.TextXAlignment.Left
UpLabel.Parent = Main

local UpTrack = Instance.new("Frame")
UpTrack.Size = UDim2.new(0, 240, 0, 6)
UpTrack.Position = UDim2.new(0, 20, 0, 165)
UpTrack.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
UpTrack.BorderSizePixel = 0
UpTrack.Parent = Main

local upCorner = Instance.new("UICorner")
upCorner.CornerRadius = UDim.new(0, 3)
upCorner.Parent = UpTrack

local UpFill = Instance.new("Frame")
UpFill.Size = UDim2.new((Settings.FlingUpPower - 50) / (250 - 50), 0, 1, 0)
UpFill.BackgroundColor3 = Color3.fromRGB(100, 180, 255)
UpFill.BorderSizePixel = 0
UpFill.Parent = UpTrack

local upFillCorner = Instance.new("UICorner")
upFillCorner.CornerRadius = UDim.new(0, 3)
upFillCorner.Parent = UpFill

-- ОБРАБОТКА КЛИКА НА КНОПКУ
local TouchedPlayers = {}

ToggleBtn.MouseButton1Click:Connect(function()
	Settings.TouchFlingEnabled = not Settings.TouchFlingEnabled
	
	if Settings.TouchFlingEnabled then
		ToggleBtn.Text = "ON"
		ToggleBtn.BackgroundColor3 = Color3.fromRGB(100, 255, 100)
		print("✓ TOUCH FLING ВКЛЮЧЁН")
	else
		ToggleBtn.Text = "OFF"
		ToggleBtn.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
		print("✗ TOUCH FLING ОТКЛЮЧЕН")
	end
end)

-- ОБРАБОТКА СЛАЙДЕРА МОЩНОСТИ
PowerTrack.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		local relativeX = math.clamp((input.Position.X - PowerTrack.AbsolutePosition.X) / PowerTrack.AbsoluteSize.X, 0, 1)
		Settings.FlingPower = math.floor(50 + (300 - 50) * relativeX)
		PowerFill.Size = UDim2.new(relativeX, 0, 1, 0)
		PowerLabel.Text = "Fling Power: " .. Settings.FlingPower
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement then
		if PowerTrack:FindFirstChild("Dragging") or (input.Position.X > PowerTrack.AbsolutePosition.X and input.Position.X < PowerTrack.AbsolutePosition.X + PowerTrack.AbsoluteSize.X and input.Position.Y > PowerTrack.AbsolutePosition.Y and input.Position.Y < PowerTrack.AbsolutePosition.Y + PowerTrack.AbsoluteSize.Y) then
			-- Слайдер работает при нажатии
		end
	end
end)

-- ОБРАБОТКА СЛАЙДЕРА ВЫСОТЫ
UpTrack.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		local relativeX = math.clamp((input.Position.X - UpTrack.AbsolutePosition.X) / UpTrack.AbsoluteSize.X, 0, 1)
		Settings.FlingUpPower = math.floor(50 + (250 - 50) * relativeX)
		UpFill.Size = UDim2.new(relativeX, 0, 1, 0)
		UpLabel.Text = "Fling Height: " .. Settings.FlingUpPower
	end
end)

print("✓ GUI СОЗДАН")

-- =====================================================================
-- ОСНОВНАЯ ЛОГИКА TOUCH FLING
-- =====================================================================

local function FlingCharacter(targetCharacter, myCharacter)
	if not targetCharacter or not myCharacter then return end

	local myRoot = myCharacter:FindFirstChild("HumanoidRootPart")
	local targetRoot = targetCharacter:FindFirstChild("HumanoidRootPart")

	if not myRoot or not targetRoot then return end

	-- ВЕКТОР НАПРАВЛЕНИЯ ОТ МЕНЯ К ВРАГУ
	local direction = (targetRoot.Position - myRoot.Position).Unit

	-- УГОЛ 35 ГРАДУСОВ ВВЕРХ
	local angleRad = math.rad(35)
	local upBoost = math.sin(angleRad)
	local sideBoost = math.cos(angleRad)

	-- ВЫЧИСЛЯЕМ СКОРОСТЬ ПОЛЕТА
	local flingVelocity = (direction * sideBoost * Settings.FlingPower) + Vector3.new(0, upBoost * Settings.FlingUpPower, 0)

	-- ПРИМЕНЯЕМ КО ВСЕМ ЧАСТЯМ
	for _, part in ipairs(targetCharacter:GetDescendants()) do
		if part:IsA("BasePart") then
			pcall(function()
				part.AssemblyLinearVelocity = flingVelocity
			end)
		end
	end

	print("💥 " .. targetCharacter.Name .. " ФЛИНГНУТ!")
end

local function IsNearby(part1, part2, range)
	if not part1 or not part2 then return false end
	return (part1.Position - part2.Position).Magnitude <= range
end

-- MAIN LOOP
RunService.Heartbeat:Connect(function()
	if not Settings.TouchFlingEnabled then return end
	if not LocalPlayer.Character then return end

	local myChar = LocalPlayer.Character
	local myHRP = myChar:FindFirstChild("HumanoidRootPart")

	if not myHRP then return end

	-- ПРОВЕРЯЕМ ВСЕ ЧАСТИ МОЕГО ТЕЛА
	for _, myPart in ipairs(myChar:GetDescendants()) do
		if myPart:IsA("BasePart") then
			-- ПРОВЕРЯЕМ ВСЕХ ИГРОКОВ
			for _, player in ipairs(Players:GetPlayers()) do
				if player ~= LocalPlayer and player.Character then
					local targetChar = player.Character
					local targetHum = targetChar:FindFirstChildOfClass("Humanoid")

					if targetHum and targetHum.Health > 0 then
						-- ПРОВЕРЯЕМ КАСАНИЕ
						for _, targetPart in ipairs(targetChar:GetDescendants()) do
							if targetPart:IsA("BasePart") then
								if IsNearby(myPart, targetPart, Settings.FlingRange) then
									if not TouchedPlayers[player] then
										TouchedPlayers[player] = true
										FlingCharacter(targetChar, myChar)

										task.delay(0.3, function()
											TouchedPlayers[player] = nil
										end)

										return
									end
								end
							end
						end
					end
				end
			end
		end
	end
end)

print("✓✓✓ TOUCH FLING v2.0 DELTA ПОЛНОСТЬЮ ЗАГРУЖЕН ✓✓✓")
print("Включи ON и касайся врагов!")
