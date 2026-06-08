-- ========================================================
-- 🌌 BEYOND HUB - RAYFIELD-STYLE (INTERFACE INTERNA DIRETA)
-- ========================================================

-- Deleta interfaces antigas se você reexecutar o script
if game:GetService("CoreGui"):FindFirstChild("BeyondHubUI") then
    game:GetService("CoreGui").BeyondHubUI:Destroy()
end

-- Criação da Estrutura Física (Tema Escuro Moderno)
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local StatusLabel = Instance.new("TextLabel")
local UIListLayout = Instance.new("UIListLayout")
local ScrollFrame = Instance.new("ScrollingFrame")
local UICornerMain = Instance.new("UICorner")

ScreenGui.Name = "BeyondHubUI"
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ResetOnSpawn = false

-- Painel Principal (Estilo Janela Rayfield)
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20) -- Fundo escuro azulado
MainFrame.Position = UDim2.new(0.5, -125, 0.4, -150)
MainFrame.Size = UDim2.new(0, 250, 0, 310)
MainFrame.Active = true
MainFrame.Draggable = true 

UICornerMain.CornerRadius = UDim.new(0, 12)
UICornerMain.Parent = MainFrame

-- Título (Estilo Minimalista)
Title.Name = "Title"
Title.Parent = MainFrame
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 15, 0, 5)
Title.Size = UDim2.new(1, -30, 0, 35)
Title.Font = Enum.Font.GothamBold
Title.Text = "BEYOND HUB 🌌"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.TextSize = 15

-- Container de Rolagem para os Botões
ScrollFrame.Name = "ScrollFrame"
ScrollFrame.Parent = MainFrame
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.Position = UDim2.new(0, 10, 0, 45)
ScrollFrame.Size = UDim2.new(1, -20, 0, 235)
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 250)
ScrollFrame.ScrollBarThickness = 2
ScrollFrame.ScrollBarImageColor3 = Color3.fromRGB(80, 80, 100)

UIListLayout.Parent = ScrollFrame
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 6)

-- Informações do Rodapé
StatusLabel.Name = "StatusLabel"
StatusLabel.Parent = MainFrame
StatusLabel.BackgroundTransparency = 1
StatusLabel.Position = UDim2.new(0, 15, 0, 285)
StatusLabel.Size = UDim2.new(1, -30, 0, 20)
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.Text = "Delta Mobile Otimizado • Rayfield Style"
StatusLabel.TextColor3 = Color3.fromRGB(100, 100, 120)
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
StatusLabel.TextSize = 9

-- ========================================================
-- 🛠️ FUNÇÃO PARA CRIAR BOTÕES ESTILO TOGGLE RAYFIELD
-- ========================================================
local function CreateToggle(name, order)
    local Frame = Instance.new("Frame")
    local Button = Instance.new("TextButton")
    local Indicator = Instance.new("Frame")
    local UICornerF = Instance.new("UICorner")
    local UICornerB = Instance.new("UICorner")
    local UICornerI = Instance.new("UICorner")

    Frame.Name = name .. "Frame"
    Frame.Parent = ScrollFrame
    Frame.BackgroundColor3 = Color3.fromRGB(22, 22, 30) -- Caixa interna do botão
    Frame.Size = UDim2.new(1, 0, 0, 40)
    Frame.LayoutOrder = order
    UICornerF.CornerRadius = UDim.new(0, 6)
    UICornerF.Parent = Frame

    Button.Name = "Toggle"
    Button.Parent = Frame
    Button.BackgroundTransparency = 1
    Button.Position = UDim2.new(0, 12, 0, 0)
    Button.Size = UDim2.new(1, -50, 1, 0)
    Button.Font = Enum.Font.GothamSemibold
    Button.Text = name .. ": OFF"
    Button.TextColor3 = Color3.fromRGB(180, 180, 200)
    Button.TextSize = 11
    Button.TextXAlignment = Enum.TextXAlignment.Left

    Indicator.Name = "Indicator"
    Indicator.Parent = Frame
    Indicator.BackgroundColor3 = Color3.fromRGB(40, 40, 50) -- Cor quando desligado
    Indicator.Position = UDim2.new(1, -32, 0.5, -8)
    Indicator.Size = UDim2.new(0, 20, 0, 16)
    UICornerI.CornerRadius = UDim.new(0, 4)
    UICornerI.Parent = Indicator

    return Button, Indicator
end

-- ========================================================
-- ⚙️ DISPARADORES DE REDE (REMOTE EVENTS)
-- ========================================================
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared", 3)
local Network = Shared and Shared:WaitForChild("Network", 3)
local Remotes = Network and Network:WaitForChild("Remotes", 3)

local Building = Remotes and Remotes:WaitForChild("Building", 3)
local PlayerData = Remotes and Remotes:WaitForChild("PlayerData", 3)
local Plot = Remotes and Remotes:WaitForChild("Plot", 3)

local BeginEvent = Building and Building:WaitForChild("Begin", 3)
local SuccessEvent = Building and Building:WaitForChild("Success", 3)
local UpgradeEvent = PlayerData and PlayerData:WaitForChild("UpgradeFloors", 3)
local RebirthEvent = PlayerData and PlayerData:WaitForChild("RequestRebirth", 3)
local CollectEvent = Plot and Plot:WaitForChild("Collect", 3)

-- ========================================================
-- CREATING THE INTERACTIVE BUTTONS
-- ========================================================

-- 1. Auto Farm
local FarmBtn, FarmInd = CreateToggle("Auto Farm", 1)
_G.AutoFarmAtivo = false
FarmBtn.MouseButton1Click:Connect(function()
    if not BeginEvent or not SuccessEvent then return end
    _G.AutoFarmAtivo = not _G.AutoFarmAtivo
    if _G.AutoFarmAtivo then
        FarmBtn.Text = "Auto Farm: ON"
        FarmBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        FarmInd.BackgroundColor3 = Color3.fromRGB(0, 200, 100) -- Verde Rayfield
        task.spawn(function()
            while _G.AutoFarmAtivo do
                BeginEvent:FireServer()
                task.wait(0.1)
            end
        end)
        task.spawn(function()
            while _G.AutoFarmAtivo do
                SuccessEvent:FireServer(0)
                task.wait()
            end
        end)
    else
        FarmBtn.Text = "Auto Farm: OFF"
        FarmBtn.TextColor3 = Color3.fromRGB(180, 180, 200)
        FarmInd.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    end
end)

-- 2. Auto Combo
local ComboBtn, ComboInd = CreateToggle("Auto Combo", 2)
_G.AutoComboAtivo = false
ComboBtn.MouseButton1Click:Connect(function()
    if not SuccessEvent then return end
    _G.AutoComboAtivo = not _G.AutoComboAtivo
    if _G.AutoComboAtivo then
        ComboBtn.Text = "Auto Combo: ON"
        ComboBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        ComboInd.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
        task.spawn(function()
            while _G.AutoComboAtivo do
                SuccessEvent:FireServer(0)
                task.wait()
            end
        end)
    else
        ComboBtn.Text = "Auto Combo: OFF"
        ComboBtn.TextColor3 = Color3.fromRGB(180, 180, 200)
        ComboInd.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    end
end)

-- 3. Auto Upgrade
local UpgradeBtn, UpgradeInd = CreateToggle("Auto Upgrade", 3)
_G.AutoUpgradeAtivo = false
UpgradeBtn.MouseButton1Click:Connect(function()
    if not UpgradeEvent then return end
    _G.AutoUpgradeAtivo = not _G.AutoUpgradeAtivo
    if _G.AutoUpgradeAtivo then
        UpgradeBtn.Text = "Auto Upgrade: ON"
        UpgradeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        UpgradeInd.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
        task.spawn(function()
            while _G.AutoUpgradeAtivo do
                UpgradeEvent:FireServer()
                task.wait()
            end
        end)
    else
        UpgradeBtn.Text = "Auto Upgrade: OFF"
        UpgradeBtn.TextColor3 = Color3.fromRGB(180, 180, 200)
        UpgradeInd.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    end
end)

-- 4. Auto Rebirth
local RebirthBtn, RebirthInd = CreateToggle("Auto Rebirth", 4)
_G.AutoRebirthAtivo = false
RebirthBtn.MouseButton1Click:Connect(function()
    if not RebirthEvent then return end
    _G.AutoRebirthAtivo = not _G.AutoRebirthAtivo
    if _G.AutoRebirthAtivo then
        RebirthBtn.Text = "Auto Rebirth: ON"
        RebirthBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        RebirthInd.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
        task.spawn(function()
            while _G.AutoRebirthAtivo do
                RebirthEvent:FireServer()
                task.wait(0.5)
            end
        end)
    else
        RebirthBtn.Text = "Auto Rebirth: OFF"
        RebirthBtn.TextColor3 = Color3.fromRGB(180, 180, 200)
        RebirthInd.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    end
end)

-- 5. Auto Collect
local CollectBtn, CollectInd = CreateToggle("Auto Collect", 5)
_G.AutoColetaAtiva = false
CollectBtn.MouseButton1Click:Connect(function()
    if not CollectEvent then return end
    _G.AutoColetaAtiva = not _G.AutoColetaAtiva
    if _G.AutoColetaAtiva then
        CollectBtn.Text = "Auto Collect: ON"
        CollectBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        CollectInd.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
        task.spawn(function()
            while _G.AutoColetaAtiva do
                for slot = 1, 8 do
                    if not _G.AutoColetaAtiva then break end
                    task.spawn(function()
                        CollectEvent:FireServer(slot)
                    end)
                end
                task.wait(0.05)
            end
        end)
    else
        CollectBtn.Text = "Auto Collect: OFF"
        CollectBtn.TextColor3 = Color3.fromRGB(180, 180, 200)
        CollectInd.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    end
end)
