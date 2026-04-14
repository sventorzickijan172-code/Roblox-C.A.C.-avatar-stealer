-- МОБИЛЬНАЯ ВЕРСИЯ ДЛЯ DELTA X / ARCEUS X (ANDROID/IOS)
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

console:Clear()

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MobileSkinStealer"
screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 300, 0, 450)
mainFrame.Position = UDim2.new(0.5, -150, 0.5, -225)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
mainFrame.BackgroundTransparency = 0.05
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

local corners = Instance.new("UICorner")
corners.CornerRadius = UDim.new(0, 16)
corners.Parent = mainFrame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundColor3 = Color3.fromRGB(0, 180, 80)
title.Text = "💀 MOBILE SKIN STEALER 💀"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.BorderSizePixel = 0
title.Parent = mainFrame

local playerList = Instance.new("ScrollingFrame")
playerList.Size = UDim2.new(1, -16, 0, 280)
playerList.Position = UDim2.new(0, 8, 0, 55)
playerList.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
playerList.BackgroundTransparency = 0.4
playerList.BorderSizePixel = 0
playerList.CanvasSize = UDim2.new(0, 0, 0, 0)
playerList.ScrollBarThickness = 6
playerList.Parent = mainFrame

local listLayout = Instance.new("UIListLayout")
listLayout.SortOrder = Enum.SortOrder.Name
listLayout.Padding = UDim.new(0, 6)
listLayout.Parent = playerList

local stealBtn = Instance.new("TextButton")
stealBtn.Size = UDim2.new(0.85, 0, 0, 55)
stealBtn.Position = UDim2.new(0.075, 0, 0, 350)
stealBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
stealBtn.Text = "💉 СТАЩИТЬ СКИН"
stealBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
stealBtn.TextScaled = true
stealBtn.Font = Enum.Font.GothamBold
stealBtn.BorderSizePixel = 0
stealBtn.Parent = mainFrame

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 12)
btnCorner.Parent = stealBtn

local status = Instance.new("TextLabel")
status.Size = UDim2.new(0.9, 0, 0, 35)
status.Position = UDim2.new(0.05, 0, 0, 415)
status.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
status.BackgroundTransparency = 0.7
status.Text = "🟢 Выбери жертву"
status.TextColor3 = Color3.fromRGB(100, 255, 100)
status.TextSize = 13
status.Font = Enum.Font.Code
status.BorderSizePixel = 0
status.Parent = mainFrame

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 35, 0, 35)
closeBtn.Position = UDim2.new(1, -42, 0, 5)
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = 22
closeBtn.Font = Enum.Font.GothamBold
closeBtn.BorderSizePixel = 0
closeBtn.Parent = mainFrame

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(1, 0)
closeCorner.Parent = closeBtn

local selectedTarget = nil
local playerButtons = {}

local function refreshList()
    for _, btn in pairs(playerButtons) do
        btn:Destroy()
    end
    playerButtons = {}
    
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(1, -12, 0, 45)
            btn.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
            btn.Text = "👤 " .. plr.Name
            btn.TextColor3 = Color3.fromRGB(220, 220, 220)
            btn.TextSize = 15
            btn.TextXAlignment = Enum.TextXAlignment.Left
            btn.Font = Enum.Font.Gotham
            btn.BorderSizePixel = 0
            btn.Parent = playerList
            
            local btnCorner2 = Instance.new("UICorner")
            btnCorner2.CornerRadius = UDim.new(0, 8)
            btnCorner2.Parent = btn
            
            btn.TouchTap:Connect(function()
                selectedTarget = plr
                status.Text = "🎯 ЦЕЛЬ: " .. plr.Name
                status.TextColor3 = Color3.fromRGB(255, 200, 50)
                stealBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
                wait(0.5)
                stealBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
            end)
            
            table.insert(playerButtons, btn)
        end
    end
    
    playerList.CanvasSize = UDim2.new(0, 0, 0, #playerButtons * 52 + 10)
end

local function stealSkin(target)
    if not target then
        status.Text = "❌ Сначала выбери жертву!"
        status.TextColor3 = Color3.fromRGB(255, 50, 50)
        return
    end
    
    status.Text = "🔧 Взламываю " .. target.Name .. "..."
    status.TextColor3 = Color3.fromRGB(255, 200, 100)
    
    local character = target.Character or target.CharacterAdded:Wait()
    local stolen = {}
    
    for _, v in pairs(character:GetChildren()) do
        if v:IsA("Accessory") or v:IsA("Shirt") or v:IsA("Pants") then
            local clone = v:Clone()
            clone.Archivable = true
            table.insert(stolen, clone)
        end
    end
    
    for _, item in pairs(stolen) do
        pcall(function()
            item.Parent = LocalPlayer.Character
        end)
    end
    
    if #stolen > 0 then
        status.Text = "✅ УКРАДЕНО " .. #stolen .. " предметов!"
        status.TextColor3 = Color3.fromRGB(100, 255, 100)
        stealBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
        wait(1)
        stealBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
    else
        status.Text = "⚠️ У " .. target.Name .. " нет одежды!"
        status.TextColor3 = Color3.fromRGB(255, 150, 50)
    end
end

stealBtn.TouchTap:Connect(function()
    stealSkin(selectedTarget)
end)

closeBtn.TouchTap:Connect(function()
    screenGui:Destroy()
end)

Players.PlayerAdded:Connect(refreshList)
Players.PlayerRemoving:Connect(refreshList)
refreshList()

local dragging = false
local dragStart = nil
local startPos = nil

mainFrame.TouchBegan:Connect(function(touch)
    dragging = true
    dragStart = touch.Position
    startPos = mainFrame.Position
end)

mainFrame.TouchMoved:Connect(function(touch)
    if dragging then
        local delta = touch.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

mainFrame.TouchEnded:Connect(function()
    dragging = false
end)

print("💀 MOBILE GUI LOADED | Delta/Arceus X Ready")
