--// LocalScript inside StarterGui
local Players = game:GetService("Players")
local player = Players.LocalPlayer

--// Create ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MakuScriptsGUI"
ScreenGui.Parent = player:WaitForChild("PlayerGui")

--// Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 350, 0, 200)
MainFrame.Position = UDim2.new(0.5, -175, 0.5, -100)
MainFrame.BackgroundColor3 = Color3.fromRGB(40, 0, 0)
MainFrame.BorderSizePixel = 0
MainFrame.BackgroundTransparency = 0.15
MainFrame.Parent = ScreenGui

--// UI Corner
local UICorner = Instance.new("UICorner", MainFrame)
UICorner.CornerRadius = UDim.new(0, 8)

--// Title
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundTransparency = 1
Title.Text = "MakuScripts"
Title.Font = Enum.Font.GothamBold
Title.TextSize = 24
Title.TextColor3 = Color3.fromRGB(255, 0, 0)
Title.Parent = MainFrame

--// Close Button
local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0, 30, 0, 30)
Close.Position = UDim2.new(1, -35, 0, 5)
Close.Text = "X"
Close.Font = Enum.Font.GothamBold
Close.TextSize = 20
Close.TextColor3 = Color3.fromRGB(255, 255, 255)
Close.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
Close.Parent = MainFrame

Close.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

--// Player Selection Label
local SelectLabel = Instance.new("TextLabel")
SelectLabel.Size = UDim2.new(1, 0, 0, 30)
SelectLabel.Position = UDim2.new(0, 0, 0, 45)
SelectLabel.BackgroundTransparency = 1
SelectLabel.Text = "Select Player"
SelectLabel.Font = Enum.Font.GothamSemibold
SelectLabel.TextSize = 20
SelectLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
SelectLabel.Parent = MainFrame

--// Player Button
local PlayerButton = Instance.new("TextButton")
PlayerButton.Size = UDim2.new(1, -20, 0, 40)
PlayerButton.Position = UDim2.new(0, 10, 0, 80)
PlayerButton.Text = "Player: " .. player.Name
PlayerButton.Font = Enum.Font.GothamBold
PlayerButton.TextSize = 18
PlayerButton.TextColor3 = Color3.fromRGB(255, 255, 255)
PlayerButton.BackgroundColor3 = Color3.fromRGB(120, 0, 0)
PlayerButton.Parent = MainFrame

local UICorner2 = Instance.new("UICorner", PlayerButton)
UICorner2.CornerRadius = UDim.new(0, 6)

--// Freeze Button
local FreezeButton = Instance.new("TextButton")
FreezeButton.Size = UDim2.new(1, -20, 0, 40)
FreezeButton.Position = UDim2.new(0, 10, 0, 130)
FreezeButton.Text = "Freeze Trade: OFF"
FreezeButton.Font = Enum.Font.GothamBold
FreezeButton.TextSize = 18
FreezeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
FreezeButton.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
FreezeButton.Parent = MainFrame

local UICorner3 = Instance.new("UICorner", FreezeButton)
UICorner3.CornerRadius = UDim.new(0, 6)

--// Toggle Freeze ON/OFF
local frozen = false
FreezeButton.MouseButton1Click:Connect(function()
    frozen = not frozen
    if frozen then
        FreezeButton.Text = "Freeze Trade: ON"
        FreezeButton.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
    else
        FreezeButton.Text = "Freeze Trade: OFF"
        FreezeButton.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
    end
end)
