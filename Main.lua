-- 🍫 NESCAU HUB - VOIDWARE STYLE
-- Game: 99 Nights
-- Criador: Nescau

if game.CoreGui:FindFirstChild("NescauHub") then
    game.CoreGui.NescauHub:Destroy()
end

local Players = game:GetService("Players")
local LP = Players.LocalPlayer
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

-- GUI
local Gui = Instance.new("ScreenGui", game.CoreGui)
Gui.Name = "NescauHub"
Gui.ResetOnSpawn = false

-- MAIN FRAME
local Main = Instance.new("Frame", Gui)
Main.Size = UDim2.fromScale(0.9, 0.85)
Main.Position = UDim2.fromScale(0.05, 0.07)
Main.BackgroundColor3 = Color3.fromRGB(15,15,15)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true

-- TOP
local Top = Instance.new("TextLabel", Main)
Top.Size = UDim2.new(1,0,0,45)
Top.BackgroundColor3 = Color3.fromRGB(25,25,25)
Top.Text = "NESCAU HUB 🍫  |  Farm Days + Games"
Top.TextColor3 = Color3.fromRGB(255,255,255)
Top.Font = Enum.Font.GothamBold
Top.TextSize = 16

-- CONTAINER
local Container = Instance.new("Frame", Main)
Container.Size = UDim2.new(1,0,1,-45)
Container.Position = UDim2.new(0,0,0,45)
Container.BackgroundTransparency = 1

local UIList = Instance.new("UIListLayout", Container)
UIList.Padding = UDim.new(0,8)

-- FUNÇÃO BOTÃO
local function CreateButton(text, callback)
    local B = Instance.new("TextButton", Container)
    B.Size = UDim2.new(1,-20,0,45)
    B.Position = UDim2.new(0,10,0,0)
    B.BackgroundColor3 = Color3.fromRGB(30,30,30)
    B.Text = text
    B.TextColor3 = Color3.fromRGB(255,255,255)
    B.Font = Enum.Font.Gotham
    B.TextSize = 14
    B.BorderSizePixel = 0

    B.MouseButton1Click:Connect(callback)
end

-- FUNÇÃO TOGGLE
local function CreateToggle(text, callback)
    local on = false
    CreateButton(text.." [OFF]", function()
        on = not on
        callback(on)
    end)
end

-- =========================
--        FUNÇÕES
-- =========================

-- ESP PLAYERS (SIMPLES)
CreateToggle("ESP Players", function(state)
    if state then
        for _,plr in pairs(Players:GetPlayers()) do
            if plr ~= LP and plr.Character and not plr.Character:FindFirstChild("ESP") then
                local box = Instance.new("BoxHandleAdornment", plr.Character)
                box.Name = "ESP"
                box.Size = Vector3.new(4,6,4)
                box.Color3 = Color3.fromRGB(255,0,0)
                box.AlwaysOnTop = true
                box.Adornee = plr.Character:FindFirstChild("HumanoidRootPart")
            end
        end
    else
        for _,plr in pairs(Players:GetPlayers()) do
            if plr.Character and plr.Character:FindFirstChild("ESP") then
                plr.Character.ESP:Destroy()
            end
        end
    end
end)

-- INFINITE JUMP
CreateToggle("Infinite Jump", function(state)
    _G.InfJump = state
end)

UIS.JumpRequest:Connect(function()
    if _G.InfJump then
        LP.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
    end
end)

-- SPEED
CreateButton("Speed 50", function()
    LP.Character:FindFirstChildOfClass("Humanoid").WalkSpeed = 50
end)

-- NOCLIP
CreateToggle("Noclip", function(state)
    _G.Noclip = state
end)

RunService.Stepped:Connect(function()
    if _G.Noclip and LP.Character then
        for _,v in pairs(LP.Character:GetDescendants()) do
            if v:IsA("BasePart") then
                v.CanCollide = false
            end
        end
    end
end)

-- AUTO STRONGHOLD (BASE)
CreateToggle("Auto Stronghold (BETA)", function(state)
    _G.AutoStronghold = state
end)

task.spawn(function()
    while task.wait(1) do
        if _G.AutoStronghold then
            pcall(function()
                LP.Character.Humanoid.Health = math.huge
            end)
        end
    end
end)

-- FECHAR
CreateButton("❌ Fechar Hub", function()
    Gui:Destroy()
end)
