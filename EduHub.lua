-- Admin Panel GUI with Minimize and F1 Toggle
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

local Key = "EduHubOnly"
local AdminVerified = false
local ESPEnabled = false
local XRayEnabled = false
local ESPParts = {}
local XRayParts = {}

-- Functions
local function applyXRay(part)
    if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
        part.Transparency = 0.5
        table.insert(XRayParts, part)
    end
end

local function removeXRay()
    for _, part in pairs(XRayParts) do
        if part and part.Parent then
            part.Transparency = 0
        end
    end
    XRayParts = {}
end

local function toggleESP()
    ESPEnabled = not ESPEnabled
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            if ESPEnabled then
                local box = Instance.new("BoxHandleAdornment")
                box.Adornee = player.Character.HumanoidRootPart
                box.Size = Vector3.new(4,6,2)
                box.AlwaysOnTop = true
                box.Color3 = Color3.new(1,0,0)
                box.Transparency = 0.5
                box.Parent = workspace
                ESPParts[player] = box
            else
                if ESPParts[player] then
                    ESPParts[player]:Destroy()
                    ESPParts[player] = nil
                end
            end
        end
    end
end

local function toggleXRay()
    XRayEnabled = not XRayEnabled
    if XRayEnabled then
        for _, part in pairs(Workspace:GetDescendants()) do
            applyXRay(part)
        end
        print("X-Ray ON")
    else
        removeXRay()
        print("X-Ray OFF")
    end
end

Workspace.DescendantAdded:Connect(function(part)
    if XRayEnabled and AdminVerified then
        applyXRay(part)
    end
end)

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AdminPanelGUI"
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- Key Frame
local KeyFrame = Instance.new("Frame")
KeyFrame.Size = UDim2.new(0,300,0,150)
KeyFrame.Position = UDim2.new(0.5,-150,0.5,-75)
KeyFrame.BackgroundColor3 = Color3.fromRGB(30,30,30)
KeyFrame.BorderSizePixel = 0
KeyFrame.Parent = ScreenGui

local KeyLabel = Instance.new("TextLabel")
KeyLabel.Size = UDim2.new(1,0,0,40)
KeyLabel.Position = UDim2.new(0,0,0,10)
KeyLabel.Text = "Enter Key to Access Panel"
KeyLabel.TextColor3 = Color3.new(1,1,1)
KeyLabel.BackgroundTransparency = 1
KeyLabel.Font = Enum.Font.GothamBold
KeyLabel.TextScaled = true
KeyLabel.Parent = KeyFrame

local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(0,200,0,40)
KeyBox.Position = UDim2.new(0.5,-100,0.5,-20)
KeyBox.PlaceholderText = "Enter Key..."
KeyBox.ClearTextOnFocus = false
KeyBox.TextColor3 = Color3.new(1,1,1)
KeyBox.BackgroundColor3 = Color3.fromRGB(50,50,50)
KeyBox.TextScaled = true
KeyBox.Font = Enum.Font.Gotham
KeyBox.Parent = KeyFrame

local KeyButton = Instance.new("TextButton")
KeyButton.Size = UDim2.new(0,100,0,40)
KeyButton.Position = UDim2.new(0.5,-50,0.8,-20)
KeyButton.Text = "Verify"
KeyButton.TextColor3 = Color3.new(1,1,1)
KeyButton.BackgroundColor3 = Color3.fromRGB(70,70,70)
KeyButton.Font = Enum.Font.GothamBold
KeyButton.TextScaled = true
KeyButton.Parent = KeyFrame

-- Main Admin Panel
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0,200,0,150)
MainFrame.Position = UDim2.new(0.5,-100,0.5,-75)
MainFrame.BackgroundColor3 = Color3.fromRGB(20,20,20)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Parent = ScreenGui

-- Buttons
local ESPButton = Instance.new("TextButton")
ESPButton.Size = UDim2.new(0,180,0,50)
ESPButton.Position = UDim2.new(0,10,0,10)
ESPButton.Text = "Toggle ESP"
ESPButton.TextColor3 = Color3.new(1,1,1)
ESPButton.Font = Enum.Font.GothamBold
ESPButton.TextScaled = true
ESPButton.BackgroundColor3 = Color3.fromRGB(50,50,50)
ESPButton.Parent = MainFrame

local XRayButton = Instance.new("TextButton")
XRayButton.Size = UDim2.new(0,180,0,50)
XRayButton.Position = UDim2.new(0,10,0,70)
XRayButton.Text = "Toggle X-Ray"
XRayButton.TextColor3 = Color3.new(1,1,1)
XRayButton.Font = Enum.Font.GothamBold
XRayButton.TextScaled = true
XRayButton.BackgroundColor3 = Color3.fromRGB(50,50,50)
XRayButton.Parent = MainFrame

local MinimizeButton = Instance.new("TextButton")
MinimizeButton.Size = UDim2.new(0,30,0,30)
MinimizeButton.Position = UDim2.new(1,-35,0,5)
MinimizeButton.Text = "-"
MinimizeButton.TextColor3 = Color3.new(1,1,1)
MinimizeButton.Font = Enum.Font.GothamBold
MinimizeButton.TextScaled = true
MinimizeButton.BackgroundColor3 = Color3.fromRGB(70,70,70)
MinimizeButton.Parent = MainFrame

-- Key verification logic
KeyButton.MouseButton1Click:Connect(function()
    if KeyBox.Text == Key then
        AdminVerified = true
        KeyFrame.Visible = false
        MainFrame.Visible = true
    else
        KeyLabel.Text = "Incorrect Key!"
        KeyLabel.TextColor3 = Color3.new(1,0,0)
    end
end)

-- Button clicks
ESPButton.MouseButton1Click:Connect(function()
    if AdminVerified then toggleESP() end
end)
XRayButton.MouseButton1Click:Connect(function()
    if AdminVerified then toggleXRay() end
end)
MinimizeButton.MouseButton1Click:Connect(function()
    if AdminVerified then
        MainFrame.Visible = false
    end
end)

-- F1 key to reopen
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if input.KeyCode == Enum.KeyCode.F1 and AdminVerified then
        MainFrame.Visible = true
    end
end)
