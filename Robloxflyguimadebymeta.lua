local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local camera = workspace.CurrentCamera

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "SmoothSpinGui"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local spinBtn = Instance.new("TextButton")
spinBtn.Size = UDim2.new(0, 80, 0, 80)
spinBtn.Position = UDim2.new(0, 20, 0.5, -40)
spinBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
spinBtn.Text = "360°"
spinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
spinBtn.Font = Enum.Font.SourceSansBold
spinBtn.TextSize = 20
spinBtn.Active = true
spinBtn.Draggable = true
spinBtn.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(1, 0)
corner.Parent = spinBtn

-- Smooth spin
local spinning = false

spinBtn.MouseButton1Click:Connect(function()
    if spinning then return end
    spinning = true
    spinBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
    
    local startCF = camera.CFrame
    local tweenInfo = TweenInfo.new(
        1.5, -- Duration: 1.5 seconds. Make bigger = slower
        Enum.EasingStyle.Linear,
        Enum.EasingDirection.Out
    )
    
    local goal = {CFrame = startCF * CFrame.Angles(0, math.rad(360), 0)}
    local tween = TweenService:Create(camera, tweenInfo, goal)
    
    tween:Play()
    tween.Completed:Connect(function()
        spinning = false
        spinBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    end)
end)
