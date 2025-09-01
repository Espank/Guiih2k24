loadstring([==[
--// Chilli Hub - Painel compacto de Brainrot Secreto (Delta Ready)
if getgenv().ChilliHubLoaded then
    warn("Chilli Hub já carregado!")
    return
end
getgenv().ChilliHubLoaded = true

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Workspace = game:GetService("Workspace")

local function notify(txt)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "🔥 Chilli Hub",
            Text = txt,
            Duration = 3
        })
    end)
end

local function getSecretBrainrotCarrier()
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            for _, obj in pairs(player.Character:GetChildren()) do
                if obj:IsA("Model") or obj:IsA("Part") then
                    if string.find(obj.Name:lower(), "brainrot") then
                        local rarity = nil
                        pcall(function() rarity = obj:GetAttribute("Rarity") end)
                        if not rarity then
                            local rChild = obj:FindFirstChild("Rarity")
                            if rChild and rChild:IsA("StringValue") then rarity = rChild.Value
                            elseif rChild and rChild:IsA("IntValue") then rarity = tostring(rChild.Value) end
                        end
                        if not rarity and string.find(obj.Name:lower(), "secreto") then rarity = "Secreto" end
                        if rarity and string.lower(rarity) == "secreto" then
                            return obj, player
                        end
                    end
                end
            end
        end
    end
    return nil
end

local function sendToBase(brainrot)
    local spawn = Workspace:FindFirstChild(LocalPlayer.Name .. "_Base") or 
                  Workspace:FindFirstChild("Base_" .. LocalPlayer.Name) or 
                  Workspace:FindFirstChild("SpawnLocation")
    if spawn and brainrot then
        pcall(function()
            if brainrot:IsA("Model") and brainrot.PrimaryPart then
                brainrot:SetPrimaryPartCFrame(spawn.CFrame + Vector3.new(0,3,0))
            elseif brainrot:IsA("Part") then
                brainrot.CFrame = spawn.CFrame + Vector3.new(0,3,0)
            end
        end)
        notify("✅ Brainrot SECRETO roubado para sua base!")
    else
        notify("⚠️ Spawn/base não encontrado!")
    end
end

-- Painel compacto
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ChilliHubCompactUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game.CoreGui

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0,180,0,50)
Frame.Position = UDim2.new(0.85,0,0.02,0)
Frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
Frame.BackgroundTransparency = 0.4
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Draggable = true
Frame.Parent = ScreenGui
Instance.new("UICorner", Frame).CornerRadius = UDim.new(0,8)

local BrainrotLabel = Instance.new("TextLabel")
BrainrotLabel.Size = UDim2.new(1,-10,0,20)
BrainrotLabel.Position = UDim2.new(0,5,0,5)
BrainrotLabel.BackgroundTransparency = 1
BrainrotLabel.TextColor3 = Color3.fromRGB(255,255,0)
BrainrotLabel.Font = Enum.Font.Gotham
BrainrotLabel.TextSize = 13
BrainrotLabel.Text = "Ninguém com Brainrot Secreto"
BrainrotLabel.TextXAlignment = Enum.TextXAlignment.Left
BrainrotLabel.Parent = Frame

local Button = Instance.new("TextButton")
Button.Size = UDim2.new(1,-10,0,20)
Button.Position = UDim2.new(0,5,0,25)
Button.BackgroundColor3 = Color3.fromRGB(50,50,50)
Button.Text = "Roubar"
Button.TextColor3 = Color3.fromRGB(255,255,255)
Button.Font = Enum.Font.Gotham
Button.TextSize = 13
Button.AutoButtonColor = true
Button.Parent = Frame
Instance.new("UICorner", Button).CornerRadius = UDim.new(0,6)

task.spawn(function()
    while task.wait(0.8) do
        local brainrot, owner = getSecretBrainrotCarrier()
        if brainrot and owner then
            BrainrotLabel.Text = owner.Name .. " segurando Brainrot Secreto"
            Button.Visible = true
        else
            BrainrotLabel.Text = "Ninguém com Brainrot Secreto"
            Button.Visible = false
        end
    end
end)

Button.MouseButton1Click:Connect(function()
    local brainrot, owner = getSecretBrainrotCarrier()
    if brainrot then
        sendToBase(brainrot)
    else
        notify("Nenhum Brainrot Secreto detectado!")
    end
end)

notify("🔥 Chilli Hub compacto carregado!")
]==])()
