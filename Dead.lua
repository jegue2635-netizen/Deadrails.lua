local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local plr = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "MiniTrainPanel"
gui.ResetOnSpawn = false
gui.Parent = plr:WaitForChild("PlayerGui")

-- MAIN FRAME
local main = Instance.new("Frame")
main.Parent = gui
main.Size = UDim2.new(0, 360, 0, 150)
main.Position = UDim2.new(0.03,0,0.05,0)
main.BackgroundTransparency = 1
main.Active = true
main.Draggable = true

local layout = Instance.new("UIGridLayout", main)
layout.CellSize = UDim2.new(0,110,0,68)
layout.CellPadding = UDim2.new(0,8,0,8)
layout.FillDirectionMaxCells = 3

local function makeBox(titleText)
	local box = Instance.new("Frame")
	box.Parent = main
	box.BackgroundColor3 = Color3.fromRGB(0,0,0)
	box.BorderSizePixel = 0

	local corner = Instance.new("UICorner", box)
	corner.CornerRadius = UDim.new(0,4)

	local title = Instance.new("TextLabel")
	title.Parent = box
	title.BackgroundTransparency = 1
	title.Position = UDim2.new(0,6,0,2)
	title.Size = UDim2.new(1,-12,0,20)
	title.Font = Enum.Font.SourceSans
	title.TextSize = 16
	title.TextColor3 = Color3.fromRGB(170,170,170)
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Text = titleText

	local value = Instance.new("TextLabel")
	value.Parent = box
	value.BackgroundTransparency = 1
	value.Position = UDim2.new(0,0,0,22)
	value.Size = UDim2.new(1,0,1,-22)
	value.Font = Enum.Font.SourceSansBold
	value.TextSize = 22
	value.TextColor3 = Color3.fromRGB(255,255,255)
	value.Text = "--"

	return value
end

local hora = makeBox("Hora")
local kmp = makeBox("Km/p")
local kmf = makeBox("Km/f")
local fuel = makeBox("Combustível")
local money = makeBox("Money")
local speed = makeBox("Train speed")

-- FUNCTIONS
local startPos = nil

local function getTrain()
	for _,v in pairs(workspace:GetDescendants()) do
		if v:IsA("Model") and v.Name:lower():find("train") then
			return v
		end
	end
end

local function getMoney()
	local ls = plr:FindFirstChild("leaderstats")
	if ls then
		for _,v in pairs(ls:GetChildren()) do
			if v.Name:lower():find("money") or v.Name:lower():find("cash") then
				return v.Value
			end
		end
	end
	return 0
end

RunService.RenderStepped:Connect(function()
	local train = getTrain()
	local dist = 0
	local vel = 0
	local gas = 0

	if train and train.PrimaryPart then
		if not startPos then
			startPos = train.PrimaryPart.Position
		end

		dist = math.floor((train.PrimaryPart.Position - startPos).Magnitude)
		vel = math.floor(train.PrimaryPart.AssemblyLinearVelocity.Magnitude)

		local f = train:FindFirstChild("Fuel", true)
		if f and f:IsA("NumberValue") then
			gas = math.floor(f.Value)
		end
	end

	-- Hora AM PM
	local hr = os.date("%I")
	local mn = os.date("%M")
	local ap = os.date("%p")

	hora.Text = hr .. ":" .. mn .. " " .. ap
	kmp.Text = tostring(dist)
	kmf.Text = tostring(math.max(80000 - dist,0))
	fuel.Text = tostring(gas) .. "%"
	money.Text = "$" .. tostring(getMoney())
	speed.Text = tostring(vel)
end)
