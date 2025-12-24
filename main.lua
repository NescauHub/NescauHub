-- NESCAU HUB 🍫 | UI Própria (Sem Rayfield)
-- Criador: dilanzx
-- Farm days +Games (Em breve 🔐)

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- ===== GUI =====
local ScreenGui = Instance.new("ScreenGui", PlayerGui)
ScreenGui.Name = "NescauHub"
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.fromScale(0.85, 0.75)
MainFrame.Position = UDim2.fromScale(0.075, 0.12)
MainFrame.BackgroundColor3 = Color3.fromRGB(25,25,25)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true

local UICorner = Instance.new("UICorner", MainFrame)
UICorner.CornerRadius = UDim.new(0,16)

-- ===== HEADER =====
local Header = Instance.new("TextLabel", MainFrame)
Header.Size = UDim2.new(1,0,0,50)
Header.Text = "🍫 NESCAU HUB"
Header.TextColor3 = Color3.fromRGB(255,170,60)
Header.BackgroundTransparency = 1
Header.Font = Enum.Font.GothamBold
Header.TextSize = 22

-- ===== CONTAINER =====
local Container = Instance.new("Frame", MainFrame)
Container.Position = UDim2.fromOffset(10,60)
Container.Size = UDim2.new(1,-20,1,-70)
Container.BackgroundTransparency = 1

local UIList = Instance.new("UIListLayout", Container)
UIList.Padding = UDim.new(0,8)

-- ===== FUNÇÃO BOTÃO =====
local function MakeButton(text, callback)
	local btn = Instance.new("TextButton", Container)
	btn.Size = UDim2.new(1,0,0,44)
	btn.BackgroundColor3 = Color3.fromRGB(40,40,40)
	btn.TextColor3 = Color3.fromRGB(235,235,235)
	btn.Font = Enum.Font.Gotham
	btn.TextSize = 16
	btn.Text = text
	btn.AutoButtonColor = true
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0,12)
	btn.MouseButton1Click:Connect(function()
		if callback then callback() end
	end)
	return btn
end

-- ===== ESTADO =====
local State = {
	ESP_Kids = false,
	ESP_Players = false,
	ESP_Food = false,
	ESP_Items = false,
	ESP_Chests = false,
	AutoFuel = false,
}

-- ===== MAIN =====
MakeButton("📢 Anúncio: NESCAU HUB 🍫", function()
	warn("NESCAU HUB 🍫 - Ativo")
end)

MakeButton("ℹ️ Criador: dilanzx", function() end)
MakeButton("🔒 Farm days +Games (Em breve)", function() end)

-- ===== ESP (um embaixo do outro) =====
MakeButton("👁️ ESP Kids", function()
	State.ESP_Kids = not State.ESP_Kids
	warn("ESP Kids:", State.ESP_Kids)
end)

MakeButton("👁️ ESP Players", function()
	State.ESP_Players = not State.ESP_Players
	warn("ESP Players:", State.ESP_Players)
end)

MakeButton("👁️ ESP Food", function()
	State.ESP_Food = not State.ESP_Food
	warn("ESP Food:", State.ESP_Food)
end)

MakeButton("👁️ ESP Itens", function()
	State.ESP_Items = not State.ESP_Items
	warn("ESP Itens:", State.ESP_Items)
end)

MakeButton("👁️ ESP Chests", function()
	State.ESP_Chests = not State.ESP_Chests
	warn("ESP Chests:", State.ESP_Chests)
end)

-- ===== FARM =====
MakeButton("🔥 Auto Fuel Campfire", function()
	State.AutoFuel = not State.AutoFuel
	warn("Auto Fuel:", State.AutoFuel)
end)

MakeButton("⛽ Fuel: Coal / Oil Barrel / Biofuel / Log", function()
	warn("Selecionado: Fuel geral")
end)

MakeButton("🔩 Scrap / Gears (Todos do jogo)", function()
	warn("Scraps/Gears selecionados")
end)

-- ===== PLAYER =====
MakeButton("🏃 Speed +", function()
	local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	if hum then hum.WalkSpeed = 60 end
end)

MakeButton("🦘 Jump +", function()
	local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	if hum then hum.JumpPower = 120 end
end)

-- ===== FECHAR =====
MakeButton("❌ Fechar UI", function()
	ScreenGui:Destroy()
end)
