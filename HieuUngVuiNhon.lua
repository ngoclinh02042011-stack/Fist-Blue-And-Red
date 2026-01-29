--// ThanhDuy Smoke Hands + Attack Effect (No Toggle / No Bug)

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local StarterGui = game:GetService("StarterGui")
local Debris = game:GetService("Debris")

local player = Players.LocalPlayer

-- Thông báo
pcall(function()
    StarterGui:SetCore("SendNotification", {
        Title = "Notification",
        Text = "Following TikTok ThanhDuy đẳng cấp",
        Duration = 5
    })
end)

-- Tạo khói tay (luôn tồn tại)
local function createHandSmoke(hand, color)
    if hand:FindFirstChild("ThanhDuySmoke") then return end

    local att = Instance.new("Attachment")
    att.Name = "ThanhDuySmoke"
    att.Parent = hand

    local smoke = Instance.new("ParticleEmitter")
    smoke.Parent = att
    smoke.Color = ColorSequence.new(color)
    smoke.Size = NumberSequence.new{
        NumberSequenceKeypoint.new(0, 0.6),
        NumberSequenceKeypoint.new(1, 1.2)
    }
    smoke.Transparency = NumberSequence.new{
        NumberSequenceKeypoint.new(0, 0.3),
        NumberSequenceKeypoint.new(1, 1)
    }
    smoke.Lifetime = NumberRange.new(1.2, 1.8)
    smoke.Rate = 35
    smoke.Speed = NumberRange.new(0.5, 1.5)
    smoke.SpreadAngle = Vector2.new(360,360)
    smoke.Name = "Smoke"
end

-- Hiệu ứng đánh ra khói (burst)
local function attackSmoke(hand, color)
    if not hand then return end

    local att = Instance.new("Attachment")
    att.Parent = hand

    local burst = Instance.new("ParticleEmitter")
    burst.Parent = att
    burst.Color = ColorSequence.new(color)
    burst.Size = NumberSequence.new{
        NumberSequenceKeypoint.new(0, 0.8),
        NumberSequenceKeypoint.new(1, 2)
    }
    burst.Transparency = NumberSequence.new{
        NumberSequenceKeypoint.new(0, 0.1),
        NumberSequenceKeypoint.new(1, 1)
    }
    burst.Lifetime = NumberRange.new(0.4, 0.7)
    burst.Speed = NumberRange.new(6, 10)
    burst.SpreadAngle = Vector2.new(360,360)
    burst.Rate = 0
    burst:Emit(25)

    Debris:AddItem(att, 1)
end

-- Gắn hiệu ứng cho nhân vật
local function setupCharacter(char)
    local leftHand = char:FindFirstChild("LeftHand") or char:FindFirstChild("Left Arm")
    local rightHand = char:FindFirstChild("RightHand") or char:FindFirstChild("Right Arm")

    if leftHand then
        createHandSmoke(leftHand, Color3.fromRGB(0,170,255)) -- Xanh
    end
    if rightHand then
        createHandSmoke(rightHand, Color3.fromRGB(255,60,60)) -- Đỏ
    end

    -- Khi click chuột trái → đánh ra khói
    UIS.InputBegan:Connect(function(input, gpe)
        if gpe then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            attackSmoke(leftHand, Color3.fromRGB(0,170,255))
            attackSmoke(rightHand, Color3.fromRGB(255,60,60))
        end
    end)
end

-- Spawn lần đầu
if player.Character then
    task.wait(1)
    setupCharacter(player.Character)
end

-- Respawn vẫn còn
player.CharacterAdded:Connect(function(char)
    task.wait(1)
    setupCharacter(char)
end)