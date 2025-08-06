-- Made by itzzleandroyt

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local hrp = character:WaitForChild("HumanoidRootPart")
local humanoid = character:WaitForChild("Humanoid")

-- Create UI
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.Name = "ItzzUI"

-- Key UI
local keyFrame = Instance.new("Frame", gui)
keyFrame.Size = UDim2.new(0, 300, 0, 180)
keyFrame.Position = UDim2.new(0.5, -150, 0.5, -90)
keyFrame.BackgroundColor3 = Color3.fromRGB(10, 70, 200)

local keyBox = Instance.new("TextBox", keyFrame)
keyBox.PlaceholderText = "Enter Key"
keyBox.Text = ""
keyBox.Size = UDim2.new(0.8, 0, 0, 40)
keyBox.Position = UDim2.new(0.1, 0, 0, 60)
keyBox.BackgroundColor3 = Color3.new(1,1,1)
keyBox.TextColor3 = Color3.new(0,0,0)

local submit = Instance.new("TextButton", keyFrame)
submit.Text = "Submit"
submit.Size = UDim2.new(0.8, 0, 0, 40)
submit.Position = UDim2.new(0.1, 0, 0, 110)

-- Main Menu (hidden by default)
local menu = Instance.new("Frame", gui)
menu.Size = UDim2.new(0, 300, 0, 350)
menu.Position = UDim2.new(0.5, -150, 0.5, -175)
menu.BackgroundColor3 = Color3.fromRGB(10, 70, 200)
menu.Visible = false

-- Button generator
local function createButton(name, posY)
    local btn = Instance.new("TextButton", menu)
    btn.Text = name
    btn.Size = UDim2.new(0.8, 0, 0, 40)
    btn.Position = UDim2.new(0.1, 0, 0, posY)
    btn.BackgroundColor3 = Color3.fromRGB(255,255,255)
    btn.TextColor3 = Color3.fromRGB(0,0,0)
    return btn
end

-- Features
local speedOn = false
local jumpOn = false
local flyOn = false
local espOn = false

-- SPEED BOOST
local function toggleSpeed()
    speedOn = not speedOn
end

-- JUMP BOOST
local function toggleJump()
    jumpOn = not jumpOn
end

-- FLY (velocity fly)
local flyVelocity = Instance.new("BodyVelocity")
flyVelocity.MaxForce = Vector3.new(1e5, 1e5, 1e5)
flyVelocity.Velocity = Vector3.zero

local function toggleFly()
    flyOn = not flyOn
    if not flyOn then
        flyVelocity.Parent = nil
    else
        flyVelocity.Parent = hrp
    end
end

-- LAG TELEPORT
local function lagTeleport()
    hrp.CFrame = hrp.CFrame + hrp.CFrame.LookVector * 3
end

-- ESP
local function toggleESP()
    espOn = not espOn
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= player and p.Character and p.Character:FindFirstChild("Head") then
            if espOn then
                local tag = Instance.new("BillboardGui", p.Character.Head)
                tag.Name = "ESPTag"
                tag.Size = UDim2.new(0, 100, 0, 40)
                tag.AlwaysOnTop = true
                local label = Instance.new("TextLabel", tag)
                label.Size = UDim2.new(1,0,1,0)
                label.Text = p.Name
                label.TextColor3 = Color3.new(1,1,1)
                label.BackgroundTransparency = 1
            else
                if p.Character.Head:FindFirstChild("ESPTag") then
                    p.Character.Head.ESPTag:Destroy()
                end
            end
        end
    end
end

-- Key Check
submit.MouseButton1Click:Connect(function()
    if keyBox.Text == "itzzleandroyt" then
        keyFrame.Visible = false
        menu.Visible = true
    else
        keyBox.Text = "Wrong Key!"
    end
end)

-- Buttons
local b1 = createButton("Toggle Speed", 20)
b1.MouseButton1Click:Connect(toggleSpeed)

local b2 = createButton("Toggle Jump", 70)
b2.MouseButton1Click:Connect(toggleJump)

local b3 = createButton("Toggle Fly", 120)
b3.MouseButton1Click:Connect(toggleFly)

local b4 = createButton("Lag Teleport", 170)
b4.MouseButton1Click:Connect(lagTeleport)

local b5 = createButton("Toggle ESP", 220)
b5.MouseButton1Click:Connect(toggleESP)

-- Loop
RunService.RenderStepped:Connect(function()
    if speedOn then
        local bv = Instance.new("BodyVelocity")
        bv.Velocity = hrp.CFrame.LookVector * 50
        bv.MaxForce = Vector3.new(100000, 0, 100000)
        bv.P = 1250
        bv.Parent = hrp
        game.Debris:AddItem(bv, 0.1)
    end
    if jumpOn then
        humanoid.JumpPower = 120
    else
        humanoid.JumpPower = 50
    end
    if flyOn then
        local dir = Vector3.zero
        if UIS:IsKeyDown(Enum.KeyCode.W) then dir = dir + hrp.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.S) then dir = dir - hrp.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.A) then dir = dir - hrp.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.D) then dir = dir + hrp.CFrame.RightVector end
        flyVelocity.Velocity = dir.Unit * 50
    end
end)
