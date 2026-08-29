-- [[ made by @pryncypalka on dc ]] --
-- [[ velocycle v2]] --

local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local LocalPlayer = game:GetService("Players").LocalPlayer
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

-- Configuration
local intens = 10000
local isEnabled = true
local currentBind = Enum.KeyCode.F
local isDestroyed = false

-- GUI Creation
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "VelocycleGUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 380, 0, 250)
mainFrame.Position = UDim2.new(0.5, -190, 0.5, -125)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
mainFrame.BackgroundTransparency = 0.05
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui

-- Main background with gradient
local gradient = Instance.new("UIGradient")
gradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(25, 20, 35)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(20, 15, 30)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 10, 25))
})
gradient.Rotation = 135
gradient.Parent = mainFrame

-- Accent gradient overlay (top bar)
local accentGradient = Instance.new("Frame")
accentGradient.Size = UDim2.new(1, 0, 0, 3)
accentGradient.Position = UDim2.new(0, 0, 0, 0)
accentGradient.BackgroundColor3 = Color3.fromRGB(150, 50, 200)
accentGradient.BorderSizePixel = 0
accentGradient.Parent = mainFrame

local accentGrad = Instance.new("UIGradient")
accentGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(150, 50, 200)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(200, 50, 150)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 50, 200))
})
accentGrad.Rotation = 90
accentGrad.Parent = accentGradient

-- Title Bar (for dragging)
local titleBar = Instance.new("Frame")
titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, 40)
titleBar.BackgroundColor3 = Color3.fromRGB(20, 18, 28)
titleBar.BackgroundTransparency = 0.3
titleBar.BorderSizePixel = 0
titleBar.Parent = mainFrame

-- Title gradient
local titleGrad = Instance.new("UIGradient")
titleGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(25, 20, 35)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(18, 15, 28))
})
titleGrad.Rotation = 180
titleGrad.Parent = titleBar

-- Title Text
local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -60, 1, 0)
titleLabel.Position = UDim2.new(0, 15, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "velocycle"
titleLabel.TextColor3 = Color3.fromRGB(230, 220, 255)
titleLabel.TextSize = 18
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Font = Enum.Font.GothamBold
titleLabel.Parent = titleBar

-- Subtitle
local subtitleLabel = Instance.new("TextLabel")
subtitleLabel.Size = UDim2.new(1, -60, 1, 0)
subtitleLabel.Position = UDim2.new(0, 15, 0, 0)
subtitleLabel.BackgroundTransparency = 1
subtitleLabel.Text = "@pryncypalka"
subtitleLabel.TextColor3 = Color3.fromRGB(150, 100, 200)
subtitleLabel.TextSize = 11
subtitleLabel.TextXAlignment = Enum.TextXAlignment.Right
subtitleLabel.Font = Enum.Font.Gotham
subtitleLabel.Parent = titleBar

-- Minimize Button
local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size = UDim2.new(0, 30, 0, 30)
minimizeBtn.Position = UDim2.new(1, -40, 0, 5)
minimizeBtn.BackgroundTransparency = 1
minimizeBtn.Text = "-"
minimizeBtn.TextColor3 = Color3.fromRGB(200, 180, 220)
minimizeBtn.TextSize = 22
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.Parent = titleBar

-- Main Content
local contentFrame = Instance.new("Frame")
contentFrame.Name = "Content"
contentFrame.Size = UDim2.new(1, 0, 1, -40)
contentFrame.Position = UDim2.new(0, 0, 0, 40)
contentFrame.BackgroundTransparency = 1
contentFrame.Parent = mainFrame

-- Toggle Section
local toggleFrame = Instance.new("Frame")
toggleFrame.Size = UDim2.new(1, -24, 0, 42)
toggleFrame.Position = UDim2.new(0, 12, 0, 10)
toggleFrame.BackgroundColor3 = Color3.fromRGB(25, 22, 35)
toggleFrame.BackgroundTransparency = 0.3
toggleFrame.BorderSizePixel = 0
toggleFrame.Parent = contentFrame

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 10)
toggleCorner.Parent = toggleFrame

local toggleStroke = Instance.new("UIStroke")
toggleStroke.Color = Color3.fromRGB(80, 50, 120)
toggleStroke.Thickness = 0.5
toggleStroke.Transparency = 0.5
toggleStroke.Parent = toggleFrame

local toggleGrad = Instance.new("UIGradient")
toggleGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 25, 40)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(22, 18, 32))
})
toggleGrad.Rotation = 90
toggleGrad.Parent = toggleFrame

local toggleLabel = Instance.new("TextLabel")
toggleLabel.Size = UDim2.new(0.5, -10, 1, 0)
toggleLabel.Position = UDim2.new(0, 12, 0, 0)
toggleLabel.BackgroundTransparency = 1
toggleLabel.Text = "ACTIVE"
toggleLabel.TextColor3 = Color3.fromRGB(120, 255, 120)
toggleLabel.TextSize = 14
toggleLabel.TextXAlignment = Enum.TextXAlignment.Left
toggleLabel.Font = Enum.Font.Gotham
toggleLabel.Parent = toggleFrame

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, 70, 0, 32)
toggleBtn.Position = UDim2.new(1, -80, 0, 5)
toggleBtn.BackgroundColor3 = Color3.fromRGB(80, 200, 80)
toggleBtn.BackgroundTransparency = 0.2
toggleBtn.Text = "ON"
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.TextSize = 14
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.Parent = toggleFrame

local toggleCorner2 = Instance.new("UICorner")
toggleCorner2.CornerRadius = UDim.new(0, 8)
toggleCorner2.Parent = toggleBtn

-- Speed Input Section
local inputFrame = Instance.new("Frame")
inputFrame.Size = UDim2.new(1, -24, 0, 42)
inputFrame.Position = UDim2.new(0, 12, 0, 60)
inputFrame.BackgroundColor3 = Color3.fromRGB(25, 22, 35)
inputFrame.BackgroundTransparency = 0.3
inputFrame.BorderSizePixel = 0
inputFrame.Parent = contentFrame

local inputCorner = Instance.new("UICorner")
inputCorner.CornerRadius = UDim.new(0, 10)
inputCorner.Parent = inputFrame

local inputStroke = Instance.new("UIStroke")
inputStroke.Color = Color3.fromRGB(80, 50, 120)
inputStroke.Thickness = 0.5
inputStroke.Transparency = 0.5
inputStroke.Parent = inputFrame

local inputGrad = Instance.new("UIGradient")
inputGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 25, 40)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(22, 18, 32))
})
inputGrad.Rotation = 90
inputGrad.Parent = inputFrame

local inputLabel = Instance.new("TextLabel")
inputLabel.Size = UDim2.new(0.35, -10, 1, 0)
inputLabel.Position = UDim2.new(0, 12, 0, 0)
inputLabel.BackgroundTransparency = 1
inputLabel.Text = "SPEED:"
inputLabel.TextColor3 = Color3.fromRGB(200, 180, 220)
inputLabel.TextSize = 13
inputLabel.TextXAlignment = Enum.TextXAlignment.Left
inputLabel.Font = Enum.Font.Gotham
inputLabel.Parent = inputFrame

local inputBox = Instance.new("TextBox")
inputBox.Size = UDim2.new(0.3, -10, 1, -10)
inputBox.Position = UDim2.new(0.35, 5, 0, 5)
inputBox.BackgroundColor3 = Color3.fromRGB(20, 18, 30)
inputBox.BackgroundTransparency = 0.3
inputBox.Text = tostring(intens)
inputBox.TextColor3 = Color3.fromRGB(255, 255, 255)
inputBox.TextSize = 14
inputBox.Font = Enum.Font.Gotham
inputBox.PlaceholderText = "10000"
inputBox.Parent = inputFrame

local inputCorner2 = Instance.new("UICorner")
inputCorner2.CornerRadius = UDim.new(0, 8)
inputCorner2.Parent = inputBox

local applyBtn = Instance.new("TextButton")
applyBtn.Size = UDim2.new(0, 60, 1, -10)
applyBtn.Position = UDim2.new(0.7, 5, 0, 5)
applyBtn.BackgroundColor3 = Color3.fromRGB(120, 60, 180)
applyBtn.BackgroundTransparency = 0.2
applyBtn.Text = "SET"
applyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
applyBtn.TextSize = 13
applyBtn.Font = Enum.Font.GothamBold
applyBtn.Parent = inputFrame

local applyCorner = Instance.new("UICorner")
applyCorner.CornerRadius = UDim.new(0, 8)
applyCorner.Parent = applyBtn

-- Bind Section
local bindFrame = Instance.new("Frame")
bindFrame.Size = UDim2.new(1, -24, 0, 42)
bindFrame.Position = UDim2.new(0, 12, 0, 110)
bindFrame.BackgroundColor3 = Color3.fromRGB(25, 22, 35)
bindFrame.BackgroundTransparency = 0.3
bindFrame.BorderSizePixel = 0
bindFrame.Parent = contentFrame

local bindCorner = Instance.new("UICorner")
bindCorner.CornerRadius = UDim.new(0, 10)
bindCorner.Parent = bindFrame

local bindStroke = Instance.new("UIStroke")
bindStroke.Color = Color3.fromRGB(80, 50, 120)
bindStroke.Thickness = 0.5
bindStroke.Transparency = 0.5
bindStroke.Parent = bindFrame

local bindGrad = Instance.new("UIGradient")
bindGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 25, 40)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(22, 18, 32))
})
bindGrad.Rotation = 90
bindGrad.Parent = bindFrame

local bindLabel = Instance.new("TextLabel")
bindLabel.Size = UDim2.new(0.35, -10, 1, 0)
bindLabel.Position = UDim2.new(0, 12, 0, 0)
bindLabel.BackgroundTransparency = 1
bindLabel.Text = "KEY BIND:"
bindLabel.TextColor3 = Color3.fromRGB(200, 180, 220)
bindLabel.TextSize = 13
bindLabel.TextXAlignment = Enum.TextXAlignment.Left
bindLabel.Font = Enum.Font.Gotham
bindLabel.Parent = bindFrame

local bindDisplay = Instance.new("TextButton")
bindDisplay.Size = UDim2.new(0.4, -10, 1, -10)
bindDisplay.Position = UDim2.new(0.35, 5, 0, 5)
bindDisplay.BackgroundColor3 = Color3.fromRGB(20, 18, 30)
bindDisplay.BackgroundTransparency = 0.3
bindDisplay.Text = "F"
bindDisplay.TextColor3 = Color3.fromRGB(255, 255, 255)
bindDisplay.TextSize = 14
bindDisplay.Font = Enum.Font.GothamBold
bindDisplay.Parent = bindFrame

local bindCorner2 = Instance.new("UICorner")
bindCorner2.CornerRadius = UDim.new(0, 8)
bindCorner2.Parent = bindDisplay

-- Self Destruct Section
local destructFrame = Instance.new("Frame")
destructFrame.Size = UDim2.new(1, -24, 0, 42)
destructFrame.Position = UDim2.new(0, 12, 0, 160)
destructFrame.BackgroundColor3 = Color3.fromRGB(25, 22, 35)
destructFrame.BackgroundTransparency = 0.3
destructFrame.BorderSizePixel = 0
destructFrame.Parent = contentFrame

local destructCorner = Instance.new("UICorner")
destructCorner.CornerRadius = UDim.new(0, 10)
destructCorner.Parent = destructFrame

local destructStroke = Instance.new("UIStroke")
destructStroke.Color = Color3.fromRGB(180, 50, 50)
destructStroke.Thickness = 0.5
destructStroke.Transparency = 0.5
destructStroke.Parent = destructFrame

local destructGrad = Instance.new("UIGradient")
destructGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 25, 25)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 18, 18))
})
destructGrad.Rotation = 90
destructGrad.Parent = destructFrame

local destructLabel = Instance.new("TextLabel")
destructLabel.Size = UDim2.new(0.35, -10, 1, 0)
destructLabel.Position = UDim2.new(0, 12, 0, 0)
destructLabel.BackgroundTransparency = 1
destructLabel.Text = "SELF DESTRUCT"
destructLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
destructLabel.TextSize = 13
destructLabel.TextXAlignment = Enum.TextXAlignment.Left
destructLabel.Font = Enum.Font.Gotham
destructLabel.Parent = destructFrame

local destructBtn = Instance.new("TextButton")
destructBtn.Size = UDim2.new(0.4, -10, 1, -10)
destructBtn.Position = UDim2.new(0.35, 5, 0, 5)
destructBtn.BackgroundColor3 = Color3.fromRGB(40, 20, 20)
destructBtn.BackgroundTransparency = 0.3
destructBtn.Text = "HOLD 3s"
destructBtn.TextColor3 = Color3.fromRGB(255, 150, 150)
destructBtn.TextSize = 13
destructBtn.Font = Enum.Font.GothamBold
destructBtn.Parent = destructFrame

local destructCorner2 = Instance.new("UICorner")
destructCorner2.CornerRadius = UDim.new(0, 8)
destructCorner2.Parent = destructBtn

-- Progress bar for self destruct
local progressBar = Instance.new("Frame")
progressBar.Size = UDim2.new(0, 0, 1, 0)
progressBar.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
progressBar.BackgroundTransparency = 0.3
progressBar.BorderSizePixel = 0
progressBar.Parent = destructBtn

local progressCorner = Instance.new("UICorner")
progressCorner.CornerRadius = UDim.new(0, 8)
progressCorner.Parent = progressBar

-- State variables
local isBinding = false
local isMinimized = false
local destructHold = false
local destructTimer = 0
local destructActive = false

-- Functions
local function updateToggleUI()
    if isEnabled then
        toggleBtn.Text = "ON"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(80, 200, 80)
        toggleLabel.Text = "ACTIVE"
        toggleLabel.TextColor3 = Color3.fromRGB(120, 255, 120)
    else
        toggleBtn.Text = "OFF"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(200, 80, 80)
        toggleLabel.Text = "INACTIVE"
        toggleLabel.TextColor3 = Color3.fromRGB(255, 120, 120)
    end
end

local function toggleEnabled()
    isEnabled = not isEnabled
    updateToggleUI()
end

local function updateBindDisplay()
    bindDisplay.Text = currentBind.Name
end

-- Self Destruct function
local function selfDestruct()
    if isDestroyed then return end
    isDestroyed = true
    
    if screenGui then
        screenGui:Destroy()
    end
end

-- Toggle button
toggleBtn.MouseButton1Click:Connect(toggleEnabled)

-- Apply button
applyBtn.MouseButton1Click:Connect(function()
    local newValue = tonumber(inputBox.Text)
    if newValue and newValue > 0 then
        intens = newValue
        inputBox.Text = tostring(intens)
    else
        inputBox.Text = tostring(intens)
    end
end)

-- Bind button
bindDisplay.MouseButton1Click:Connect(function()
    if isBinding then return end
    isBinding = true
    bindDisplay.Text = "..."
    bindDisplay.BackgroundColor3 = Color3.fromRGB(60, 40, 80)
end)

-- Key detection for binding
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if isBinding then
        if input.KeyCode ~= Enum.KeyCode.Unknown then
            currentBind = input.KeyCode
            updateBindDisplay()
            isBinding = false
            bindDisplay.BackgroundColor3 = Color3.fromRGB(20, 18, 30)
        end
    end
end)

-- Self Destruct button events
destructBtn.MouseButton1Down:Connect(function()
    if isDestroyed then return end
    destructActive = true
    destructTimer = 0
    destructHold = true
    progressBar.Size = UDim2.new(0, 0, 1, 0)
end)

destructBtn.MouseButton1Up:Connect(function()
    destructActive = false
    destructHold = false
    destructTimer = 0
    progressBar.Size = UDim2.new(0, 0, 1, 0)
    destructBtn.Text = "HOLD 3s"
    destructBtn.TextColor3 = Color3.fromRGB(255, 150, 150)
end)

destructBtn.MouseLeave:Connect(function()
    if destructActive then
        destructActive = false
        destructHold = false
        destructTimer = 0
        progressBar.Size = UDim2.new(0, 0, 1, 0)
        destructBtn.Text = "HOLD 3s"
        destructBtn.TextColor3 = Color3.fromRGB(255, 150, 150)
    end
end)

-- Minimize functionality
minimizeBtn.MouseButton1Click:Connect(function()
    if isDestroyed then return end
    isMinimized = not isMinimized
    if isMinimized then
        minimizeBtn.Text = "+"
        mainFrame:TweenSize(UDim2.new(0, 380, 0, 40), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.3, true)
    else
        minimizeBtn.Text = "-"
        mainFrame:TweenSize(UDim2.new(0, 380, 0, 250), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.3, true)
    end
end)

-- Dragging functionality
local dragging = false
local dragStart, startPos

titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
    end
end)

titleBar.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

-- Main loop for destruct hold and core functionality
RunService.Stepped:Connect(function()
    -- Handle self destruct hold
    if destructHold and not isDestroyed then
        destructTimer = destructTimer + 0.016
        local progress = math.min(destructTimer / 3, 1)
        progressBar.Size = UDim2.new(progress, 0, 1, 0)
        
        if destructTimer >= 3 then
            destructHold = false
            destructActive = false
            destructBtn.Text = "DESTROYED"
            destructBtn.TextColor3 = Color3.fromRGB(255, 50, 50)
            selfDestruct()
            return
        end
    end
    
    -- Core functionality
    if isDestroyed then return end
    if not isEnabled then return end
    
    if UserInputService:IsKeyDown(currentBind) then
        local Humanoid = workspace.CurrentCamera.CameraSubject
        if Humanoid then
            if Humanoid:IsA("Humanoid") and Humanoid.SeatPart then
                Humanoid.SeatPart:ApplyImpulse(Humanoid.SeatPart.CFrame.LookVector * Vector3.new(intens, intens, intens))
            elseif Humanoid:IsA("BasePart") then
                Humanoid:ApplyImpulse(Humanoid.CFrame.LookVector * Vector3.new(intens, intens, intens))
            end
        end
    end
end)

-- Initialize
updateToggleUI()
updateBindDisplay()

print('made by @pryncypalka')
