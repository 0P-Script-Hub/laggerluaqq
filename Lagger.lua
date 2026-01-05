--// TRUE SINGLE BOX ONLY Loader (30s)

local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

pcall(function()
    CoreGui:FindFirstChild("ZZZZ_Loader"):Destroy()
end)

local gui = Instance.new("ScreenGui")
gui.Name = "ZZZZ_Loader"
gui.ResetOnSpawn = false
gui.Parent = CoreGui

-- 🔲 ONLY ONE BOX (no background frame at all)
local box = Instance.new("Frame")
box.AnchorPoint = Vector2.new(0.5, 0.5)
box.Position = UDim2.fromScale(0.5, 0.5)
box.Size = UDim2.fromOffset(420, 190) -- smaller size
box.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
box.BackgroundTransparency = 1
box.BorderSizePixel = 0
box.Parent = gui

Instance.new("UICorner", box).CornerRadius = UDim.new(0, 18)

-- Title
local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Size = UDim2.fromScale(1, 0.45)
title.Text = "Loading zzzz's lagger\nPlease Wait"
title.Font = Enum.Font.GothamBold
title.TextColor3 = Color3.fromRGB(245,245,245)
title.TextScaled = true
title.TextTransparency = 1
title.Parent = box

-- Counter
local counter = Instance.new("TextLabel")
counter.BackgroundTransparency = 1
counter.Position = UDim2.fromScale(0, 0.48)
counter.Size = UDim2.fromScale(1, 0.18)
counter.Font = Enum.Font.GothamMedium
counter.TextColor3 = Color3.fromRGB(200,200,200)
counter.TextScaled = true
counter.TextTransparency = 1
counter.Parent = box

-- Progress Bar
local barBG = Instance.new("Frame")
barBG.Position = UDim2.fromScale(0.08, 0.78)
barBG.Size = UDim2.fromScale(0.84, 0.08)
barBG.BackgroundColor3 = Color3.fromRGB(45,45,45)
barBG.BorderSizePixel = 0
barBG.Parent = box
Instance.new("UICorner", barBG).CornerRadius = UDim.new(1,0)

local bar = Instance.new("Frame")
bar.Size = UDim2.fromScale(0, 1)
bar.BackgroundColor3 = Color3.fromRGB(255,0,0)
bar.BorderSizePixel = 0
bar.Parent = barBG
Instance.new("UICorner", bar).CornerRadius = UDim.new(1,0)

-- Fade In (BOX ONLY)
TweenService:Create(box, TweenInfo.new(0.6), {BackgroundTransparency = 0}):Play()
TweenService:Create(title, TweenInfo.new(0.6), {TextTransparency = 0}):Play()
TweenService:Create(counter, TweenInfo.new(0.6), {TextTransparency = 0}):Play()

task.wait(0.7)

-- Countdown
local total = 30
for i = total, 0, -1 do
    counter.Text = "Starting in " .. i .. " seconds"

    local p = (total - i) / total
    bar:TweenSize(
        UDim2.fromScale(p, 1),
        Enum.EasingDirection.Out,
        Enum.EasingStyle.Linear,
        1,
        true
    )

    bar.BackgroundColor3 = Color3.fromRGB(
        math.floor(255 * (1 - p)),
        math.floor(255 * p),
        0
    )

    task.wait(1)
end

-- Fade Out
TweenService:Create(box, TweenInfo.new(0.6), {BackgroundTransparency = 1}):Play()
TweenService:Create(title, TweenInfo.new(0.6), {TextTransparency = 1}):Play()
TweenService:Create(counter, TweenInfo.new(0.6), {TextTransparency = 1}):Play()

task.wait(0.7)
gui:Destroy()

-- Run Script
loadstring(game:HttpGet("https://raw.githubusercontent.com/0P-Script-Hub/Desync.Hub/refs/heads/main/desync.hub"))()
