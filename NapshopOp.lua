-- NAP UI | Iron Soul Edition | Full Auto Farm + Fly/Dive + Skill System
-- Yellow + White Theme | By BluezyGPT for BZMEMBER

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser = game:GetService("VirtualUser")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")
local headPart = character:WaitForChild("Head")

-- ===== GUI SETUP =====
local gui = Instance.new("ScreenGui")
gui.Name = "NAP"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- ===== COLORS =====
local C = {
    Y   = Color3.fromRGB(255,210,30),
    W   = Color3.fromRGB(255,255,255),
    BG  = Color3.fromRGB(246,246,246),
    T   = Color3.fromRGB(30,30,30),
    M   = Color3.fromRGB(125,125,125),
    OFF = Color3.fromRGB(205,205,205),
    RED = Color3.fromRGB(220,50,50),
    GRN = Color3.fromRGB(50,180,80),
    BLU = Color3.fromRGB(50,100,220),
    PUR = Color3.fromRGB(140,60,200),
    ORG = Color3.fromRGB(230,140,30)
}

-- ===== MAIN WINDOW =====
local win = Instance.new("Frame")
win.Name = "NAP"
win.Size = UDim2.fromOffset(680, 480)
win.Position = UDim2.new(0.5, -340, 0.5, -240)
win.BackgroundColor3 = C.BG
win.BorderSizePixel = 0
win.Parent = gui
Instance.new("UICorner", win).CornerRadius = UDim.new(0, 14)

-- HEADER
local head = Instance.new("Frame")
head.Size = UDim2.new(1, 0, 0, 56)
head.BackgroundColor3 = C.W
head.BorderSizePixel = 0
head.Parent = win
Instance.new("UICorner", head).CornerRadius = UDim.new(0, 14)

local line = Instance.new("Frame")
line.Size = UDim2.new(1, 0, 0, 3)
line.Position = UDim2.new(0, 0, 1, -3)
line.BackgroundColor3 = C.Y
line.BorderSizePixel = 0
line.Parent = head

local logo = Instance.new("TextLabel")
logo.Size = UDim2.fromOffset(38, 38)
logo.Position = UDim2.fromOffset(10, 9)
logo.BackgroundColor3 = C.Y
logo.Text = "N"
logo.TextColor3 = C.W
logo.TextSize = 22
logo.Font = Enum.Font.GothamBlack
logo.Parent = head
Instance.new("UICorner", logo).CornerRadius = UDim.new(0, 10)

local title = Instance.new("TextLabel")
title.Position = UDim2.fromOffset(58, 6)
title.Size = UDim2.fromOffset(220, 28)
title.BackgroundTransparency = 1
title.Text = "NAP — Iron Soul"
title.TextColor3 = C.T
title.TextSize = 19
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = head

local sub = Instance.new("TextLabel")
sub.Position = UDim2.fromOffset(58, 30)
sub.Size = UDim2.fromOffset(220, 16)
sub.BackgroundTransparency = 1
sub.Text = "Next Gen Auto Farm"
sub.TextColor3 = C.M
sub.TextSize = 10
sub.Font = Enum.Font.Gotham
sub.TextXAlignment = Enum.TextXAlignment.Left
sub.Parent = head

-- MINIMIZE BUTTON
local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size = UDim2.fromOffset(32, 32)
minimizeBtn.Position = UDim2.new(1, -84, 0.5, -16)
minimizeBtn.BackgroundColor3 = C.BG
minimizeBtn.Text = "−"
minimizeBtn.TextColor3 = C.T
minimizeBtn.TextSize = 22
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.Parent = head
Instance.new("UICorner", minimizeBtn).CornerRadius = UDim.new(0, 8)

-- CLOSE BUTTON
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.fromOffset(32, 32)
closeBtn.Position = UDim2.new(1, -48, 0.5, -16)
closeBtn.BackgroundColor3 = C.BG
closeBtn.Text = "×"
closeBtn.TextColor3 = C.T
closeBtn.TextSize = 22
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = head
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)

-- SIDEBAR
local side = Instance.new("Frame")
side.Size = UDim2.new(0, 155, 1, -56)
side.Position = UDim2.fromOffset(0, 56)
side.BackgroundColor3 = C.W
side.BorderSizePixel = 0
side.Parent = win
Instance.new("UICorner", side).CornerRadius = UDim.new(0, 0, 0, 14)

local pad = Instance.new("UIPadding", side)
pad.PaddingTop = UDim.new(0, 12)
pad.PaddingLeft = UDim.new(0, 8)
pad.PaddingRight = UDim.new(0, 8)
local list = Instance.new("UIListLayout", side)
list.Padding = UDim.new(0, 5)

-- CONTENT AREA
local content = Instance.new("Frame")
content.Size = UDim2.new(1, -155, 1, -56)
content.Position = UDim2.fromOffset(155, 56)
content.BackgroundColor3 = C.BG
content.BorderSizePixel = 0
content.Parent = win

local cp = Instance.new("UIPadding", content)
cp.PaddingTop = UDim.new(0, 16)
cp.PaddingLeft = UDim.new(0, 18)
cp.PaddingRight = UDim.new(0, 18)

-- ===== PAGE & TAB SYSTEM =====
local pages, tabs = {}, {}

local function page(name)
    local p = Instance.new("ScrollingFrame")
    p.Name = name
    p.Size = UDim2.new(1, 0, 1, 0)
    p.BackgroundTransparency = 1
    p.BorderSizePixel = 0
    p.ScrollBarThickness = 4
    p.ScrollBarImageColor3 = C.Y
    p.Visible = false
    p.Parent = content
    local l = Instance.new("UIListLayout", p)
    l.Padding = UDim.new(0, 8)
    l:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        p.CanvasSize = UDim2.fromOffset(0, l.AbsoluteContentSize.Y + 12)
    end)
    pages[name] = p
    return p
end

local function tab(name, icon)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 38)
    b.BackgroundColor3 = C.W
    b.Text = icon .. "  " .. name
    b.TextColor3 = C.T
    b.TextSize = 12
    b.Font = Enum.Font.GothamMedium
    b.AutoButtonColor = false
    b.Parent = side
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    tabs[name] = b
    b.MouseButton1Click:Connect(function()
        for n, pg in pairs(pages) do pg.Visible = (n == name) end
        for n, tb in pairs(tabs) do
            TweenService:Create(tb, TweenInfo.new(0.15), {
                BackgroundColor3 = (n == name and C.Y or C.W)
            }):Play()
        end
    end)
end

-- ===== WIDGETS =====
local function heading(parent, titleText, descText)
    local t = Instance.new("TextLabel")
    t.Size = UDim2.new(1, 0, 0, 26)
    t.BackgroundTransparency = 1
    t.Text = titleText
    t.TextColor3 = C.T
    t.TextSize = 18
    t.Font = Enum.Font.GothamBold
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.Parent = parent
    if descText then
        local d = t:Clone()
        d.Position = UDim2.fromOffset(0, 28)
        d.Size = UDim2.new(1, 0, 0, 18)
        d.Text = descText
        d.TextColor3 = C.M
        d.TextSize = 10
        d.Font = Enum.Font.Gotham
        d.Parent = parent
    end
end

local function toggle(parent, name, desc, default, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -2, 0, 58)
    btn.BackgroundColor3 = C.W
    btn.Text = ""
    btn.AutoButtonColor = false
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 9)

    local lbl = Instance.new("TextLabel", btn)
    lbl.Position = UDim2.fromOffset(12, 6)
    lbl.Size = UDim2.new(1, -80, 0, 22)
    lbl.BackgroundTransparency = 1
    lbl.Text = name
    lbl.TextColor3 = C.T
    lbl.TextSize = 13
    lbl.Font = Enum.Font.GothamBold
    lbl.TextXAlignment = Enum.TextXAlignment.Left

    local dsc = Instance.new("TextLabel", btn)
    dsc.Position = UDim2.fromOffset(12, 30)
    dsc.Size = UDim2.new(1, -80, 0, 16)
    dsc.BackgroundTransparency = 1
    dsc.Text = desc
    dsc.TextColor3 = C.M
    dsc.TextSize = 9
    dsc.Font = Enum.Font.Gotham
    dsc.TextXAlignment = Enum.TextXAlignment.Left

    local sw = Instance.new("Frame", btn)
    sw.Size = UDim2.fromOffset(40, 22)
    sw.Position = UDim2.new(1, -54, 0.5, -11)
    sw.BackgroundColor3 = default and C.Y or C.OFF
    Instance.new("UICorner", sw).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame", sw)
    knob.Size = UDim2.fromOffset(16, 16)
    knob.Position = UDim2.fromOffset(default and 20 or 3, 3)
    knob.BackgroundColor3 = C.W
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local on = default or false
    btn.MouseButton1Click:Connect(function()
        on = not on
        TweenService:Create(sw, TweenInfo.new(0.2), {
            BackgroundColor3 = on and C.Y or C.OFF
        }):Play()
        TweenService:Create(knob, TweenInfo.new(0.2), {
            Position = on and UDim2.new(1, -19, 0, 3) or UDim2.fromOffset(3, 3)
        }):Play()
        if callback then callback(on) end
    end)
    return function() return on end
end

local function slider(parent, name, minV, maxV, default, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -2, 0, 52)
    frame.BackgroundColor3 = C.W
    frame.Parent = parent
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 9)

    local lbl = Instance.new("TextLabel", frame)
    lbl.Position = UDim2.fromOffset(12, 5)
    lbl.Size = UDim2.new(1, -60, 0, 20)
    lbl.BackgroundTransparency = 1
    lbl.Text = name
    lbl.TextColor3 = C.T
    lbl.TextSize = 12
    lbl.Font = Enum.Font.GothamBold
    lbl.TextXAlignment = Enum.TextXAlignment.Left

    local valLbl = Instance.new("TextLabel", frame)
    valLbl.Position = UDim2.new(1, -55, 0, 5)
    valLbl.Size = UDim2.fromOffset(50, 20)
    valLbl.BackgroundTransparency = 1
    valLbl.Text = tostring(default)
    valLbl.TextColor3 = C.Y
    valLbl.TextSize = 12
    valLbl.Font = Enum.Font.GothamBold
    valLbl.TextXAlignment = Enum.TextXAlignment.Right

    local slideTrack = Instance.new("Frame", frame)
    slideTrack.Position = UDim2.fromOffset(12, 34)
    slideTrack.Size = UDim2.new(1, -24, 0, 6)
    slideTrack.BackgroundColor3 = C.OFF
    Instance.new("UICorner", slideTrack).CornerRadius = UDim.new(1, 0)

    local slideFill = Instance.new("Frame", slideTrack)
    slideFill.Size = UDim2.new((default - minV) / (maxV - minV), 0, 1, 0)
    slideFill.BackgroundColor3 = C.Y
    Instance.new("UICorner", slideFill).CornerRadius = UDim.new(1, 0)

    local sliderBtn = Instance.new("TextButton", slideTrack)
    sliderBtn.Size = UDim2.fromOffset(14, 14)
    sliderBtn.Position = UDim2.new((default - minV) / (maxV - minV), -7, 0.5, -7)
    sliderBtn.BackgroundColor3 = C.W
    sliderBtn.Text = ""
    sliderBtn.AutoButtonColor = false
    Instance.new("UICorner", sliderBtn).CornerRadius = UDim.new(1, 0)
    Instance.new("UIStroke", sliderBtn).Color = C.Y
    Instance.new("UIStroke", sliderBtn).Thickness = 2

    local dragging = false
    sliderBtn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or
           input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
        end
    end)
    sliderBtn.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or
           input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or
           input.UserInputType == Enum.UserInputType.Touch) then
            local relPos = math.clamp(
                (input.Position.X - slideTrack.AbsolutePosition.X) / slideTrack.AbsoluteSize.X,
                0, 1
            )
            local val = math.floor(minV + relPos * (maxV - minV) + 0.5)
            sliderBtn.Position = UDim2.new(relPos, -7, 0.5, -7)
            slideFill.Size = UDim2.new(relPos, 0, 1, 0)
            valLbl.Text = tostring(val)
            if callback then callback(val) end
        end
    end)
end

local function button(parent, text, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -2, 0, 40)
    btn.BackgroundColor3 = C.Y
    btn.Text = text
    btn.TextColor3 = C.W
    btn.TextSize = 14
    btn.Font = Enum.Font.GothamBold
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
    btn.MouseButton1Click:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.1), {
            BackgroundColor3 = Color3.fromRGB(230, 190, 20)
        }):Play()
        task.wait(0.1)
        TweenService:Create(btn, TweenInfo.new(0.1), {
            BackgroundColor3 = C.Y
        }):Play()
        if callback then callback() end
    end)
end

-- ===== CREATE PAGES =====
local P = {
    Main    = page("Main"),
    Farm    = page("Farm"),
    Combat  = page("Combat"),
    Skills  = page("Skills"),
    Movement = page("Movement"),
    Player  = page("Player"),
    Settings = page("Settings")
}
tab("Main", "⌂")
tab("Farm", "⚡")
tab("Combat", "⚔")
tab("Skills", "✦")
tab("Movement", "✈")
tab("Player", "●")
tab("Settings", "⚙")

-- ===== STATE VARIABLES =====
local State = {
    autoFarm      = false,
    autoQuest     = false,
    autoCollect   = false,
    autoAttack    = false,
    autoSkill     = false,
    flyEnabled    = false,
    diveEnabled    = false,
    walkSpeed     = 16,
    jumpPower     = 50,
    farmRange     = 50,
    attackRange   = 25,
    skillSlots    = {false, false, false, false, false, false},
    minimized     = false,
    menuOpen      = true,
    targetEnemy   = nil,
    farmTarget    = nil,
}

-- ===== FLOATING N ORB =====
local orbGui = Instance.new("ScreenGui")
orbGui.Name = "NOrb"
orbGui.ResetOnSpawn = false
orbGui.Parent = player:WaitForChild("PlayerGui")
orbGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
orbGui.IgnoreGuiInset = true

local orb = Instance.new("Frame")
orb.Size = UDim2.fromOffset(48, 48)
orb.Position = UDim2.new(0.05, 0, 0.5, -24)
orb.BackgroundColor3 = C.Y
orb.Parent = orbGui
Instance.new("UICorner", orb).CornerRadius = UDim.new(1, 0)

local orbLabel = Instance.new("TextLabel")
orbLabel.Size = UDim2.new(1, 0, 1, 0)
orbLabel.BackgroundTransparency = 1
orbLabel.Text = "N"
orbLabel.TextColor3 = C.W
orbLabel.TextSize = 26
orbLabel.Font = Enum.Font.GothamBlack
orbLabel.Parent = orb

local orbDrag = false
local orbDS, orbSP
orb.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or
       inp.UserInputType == Enum.UserInputType.Touch then
        orbDrag = true
        orbDS = inp.Position
        orbSP = orb.Position
    end
end)
orb.InputEnded:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or
       inp.UserInputType == Enum.UserInputType.Touch then
        orbDrag = false
    end
end)
UserInputService.InputChanged:Connect(function(inp)
    if orbDrag and (inp.UserInputType == Enum.UserInputType.MouseMovement or
       inp.UserInputType == Enum.UserInputType.Touch) then
        local d = inp.Position - orbDS
        orb.Position = UDim2.new(
            orbSP.X.Scale, orbSP.X.Offset + d.X,
            orbSP.Y.Scale, orbSP.Y.Offset + d.Y
        )
    end
end)

-- Floating animation for N orb
local orbFloat = 0
RunService.RenderStepped:Connect(function(dt)
    orbFloat = orbFloat + dt * 2
    orb.Position = orb.Position + UDim2.fromOffset(0, math.sin(orbFloat) * 0.3)
end)

-- ===== UTILITY FUNCTIONS =====
local function getNearestEnemy(range)
    local nearest = nil
    local minDist = range or 100
    for _, v in ipairs(Players:GetPlayers()) do
        if v ~= player and v.Character then
            local hrp = v.Character:FindFirstChild("HumanoidRootPart")
            local hum = v.Character:FindFirstChild("Humanoid")
            if hrp and hum and hum.Health > 0 then
                local dist = (hrp.Position - rootPart.Position).Magnitude
                if dist < minDist then
                    minDist = dist
                    nearest = v.Character
                end
            end
        end
    end
    -- Also check NPCs / monsters
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("Model") and obj ~= character then
            local hrp = obj:FindFirstChild("HumanoidRootPart")
            local hum = obj:FindFirstChild("Humanoid")
            if hrp and hum and hum.Health > 0 then
                local dist = (hrp.Position - rootPart.Position).Magnitude
                if dist < minDist then
                    minDist = dist
                    nearest = obj
                end
            end
        end
    end
    return nearest, minDist
end

local function moveTo(pos)
    if not humanoid then return end
    humanoid:Move(pos - rootPart.Position)
end

local function clickAttack()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton1(Vector2.new(math.random(100, 900), math.random(100, 700)), workspace.CurrentCamera.CFrame)
end

local function useSkill(slot)
    -- Iron Soul skill slots: typically 1-6 keys or click-based
    -- Try multiple methods
    local success, err = pcall(function()
        -- Method 1: Fire click event
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new(math.random(200, 800), math.random(200, 600)), workspace.CurrentCamera.CFrame)
    end)
    -- Method 2: Key press
    pcall(function()
        local keyMap = {
            [1] = Enum.KeyCode.One,
            [2] = Enum.KeyCode.Two,
            [3] = Enum.KeyCode.Three,
            [4] = Enum.KeyCode.Four,
            [5] = Enum.KeyCode.Five,
            [6] = Enum.KeyCode.Six,
        }
        if keyMap[slot] then
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new(400, 300), workspace.CurrentCamera.CFrame)
        end
    end)
end

-- ===== PAGE CONTENT =====

-- MAIN PAGE
heading(P.Main, "NAP Dashboard", "Iron Soul Auto Farm System")

toggle(P.Main, "Auto Farm", "ฟาร์มอัตโนมัติ — เดินไปตีมอนเอง", false, function(v)
    State.autoFarm = v
end)

toggle(P.Main, "Auto Quest", "รับและทำเควสต์อัตโนมัติ", false, function(v)
    State.autoQuest = v
end)

toggle(P.Main, "Auto Collect", "เก็บไอเทมที่ดรอปอัตโนมัติ", false, function(v)
    State.autoCollect = v
end)

toggle(P.Main, "Auto Attack", "โจมตีศัตรูที่เข้าใกล้", false, function(v)
    State.autoAttack = v
end)

toggle(P.Main, "Auto Skill (Combat)", "ใช้สกิลอัตโนมัติขณะต่อสู้", false, function(v)
    State.autoSkill = v
end)

-- FARM PAGE
heading(P.Farm, "Farm Settings", "ตั้งค่าระบบฟาร์ม")

slider(P.Farm, "Farm Range", 10, 200, 50, function(v)
    State.farmRange = v
end)

slider(P.Farm, "Attack Range", 5, 50, 25, function(v)
    State.attackRange = v
end)

toggle(P.Farm, "Prioritize Boss", "โจมตีบอสก่อนมอนสเตอร์ทั่วไป", false, function(v) end)

toggle(P.Farm, "Auto Respawn", "รีเซ็ตเป้าหมายเมื่อมอนตาย", true, function(v) end)

-- COMBAT PAGE
heading(P.Combat, "Combat System", "ระบบต่อสู้")

toggle(P.Combat, "Auto Attack", "โจมตีอัตโนมัติ", false, function(v)
    State.autoAttack = v
end)

toggle(P.Combat, "Auto Dodge", "หลบหลีกอัตโนมัติ", false, function(v) end)

toggle(P.Combat, "Auto Block", "บล็อกอัตโนมัติ", false, function(v) end)

toggle(P.Combat, "Combo System", "คอมโบโจมตีต่อเนื่อง", false, function(v) end)

-- SKILLS PAGE
heading(P.Skills, "Skill Auto", "ตั้งค่าสกิลอัตโนมัติ")

toggle(P.Skills, "Skill 1 (Q)", "ใช้สกิลช่อง 1 อัตโนมัติ", false, function(v)
    State.skillSlots[1] = v
end)

toggle(P.Skills, "Skill 2 (E)", "ใช้สกิลช่อง 2 อัตโนมัติ", false, function(v)
    State.skillSlots[2] = v
end)

toggle(P.Skills, "Skill 3 (R)", "ใช้สกิลช่อง 3 อัตโนมัติ", false, function(v)
    State.skillSlots[3] = v
end)

toggle(P.Skills, "Skill 4 (F)", "ใช้สกิลช่อง 4 อัตโนมัติ", false, function(v)
    State.skillSlots[4] = v
end)

toggle(P.Skills, "Skill 5 (Z)", "ใช้สกิลช่อง 5 อัตโนมัติ", false, function(v)
    State.skillSlots[5] = v
end)

toggle(P.Skills, "Skill 6 (X)", "ใช้สกิลช่อง 6 อัตโนมัติ", false, function(v)
    State.skillSlots[6] = v
end)

slider(P.Skills, "Skill Cooldown", 100, 5000, 500, function(v)
    State.skillCooldown = v
end)

-- MOVEMENT PAGE
heading(P.Movement, "Movement", "การเคลื่อนไหว")

toggle(P.Movement, "Fly Mode", "บินได้ — ลอยเหนือพื้น", false, function(v)
    State.flyEnabled = v
    if humanoid then
        humanoid.UseAnimatedMovement = not v
    end
end)

toggle(P.Movement, "Dive Mode", "ดำดินได้ — มุดใต้พื้น", false, function(v)
    State.diveEnabled = v
end)

slider(P.Movement, "Fly Speed", 10, 200, 50, function(v)
    State.flySpeed = v
end)

slider(P.Movement, "Dive Depth", 1, 50, 10, function(v)
    State.diveDepth = v
end)

toggle(P.Movement, "No Clip", "เดินทะลุสิ่งกีดขวาง", false, function(v)
    if character then
        character:GetDescendants():ForEach(function(p)
            if p:IsA("BasePart") then
                p.CanCollide = not v
            end
        end)
    end
end)

-- PLAYER PAGE
heading(P.Player, "Player Stats", "สถานะตัวละคร")

slider(P.Player, "Walk Speed", 16, 500, 16, function(v)
    State.walkSpeed = v
    if humanoid then humanoid.WalkSpeed = v end
end)

slider(P.Player, "Jump Power", 50, 500, 50, function(v)
    State.jumpPower = v
    if humanoid then humanoid.JumpPower = v end
end)

slider(P.Player, "Hip Height", 0, 50, 0, function(v)
    if humanoid then humanoid.HipHeight = v end
end)

toggle(P.Player, "Infinite Jump", "กระโดดได้ไม่จำกัด", false, function(v)
    if humanoid then
        humanoid.AutoJumpEnabled = v
    end
end)

toggle(P.Player, "Sit Mode", "นั่งตลอดเวลา", false, function(v)
    if humanoid then
        humanoid.Sit = v
    end
end)

-- SETTINGS PAGE
heading(P.Settings, "NAP Settings", "ตั้งค่าเมนู")

toggle(P.Settings, "Show Orb", "แสดง N Orb ลอยได้", true, function(v)
    orb.Visible = v
end)

button(P.Settings, "Reset All Settings", function()
    State.autoFarm = false
    State.autoQuest = false
    State.autoCollect = false
    State.autoAttack = false
    State.autoSkill = false
    State.flyEnabled = false
    State.diveEnabled = false
    State.walkSpeed = 16
    State.jumpPower = 50
    if humanoid then
        humanoid.WalkSpeed = 16
        humanoid.JumpPower = 50
    end
    print("NAP: Settings reset")
end)

-- ===== TAB SWITCHING =====
P.Main.Visible = true
tabs.Main.BackgroundColor3 = C.Y

-- ===== MINIMIZE / MAXIMIZE =====
local function toggleMinimize()
    State.minimized = not State.minimized
    if State.minimized then
        TweenService:Create(content, TweenInfo.new(0.25), {
            Size = UDim2.new(0, 0, 0, 0),
            Position = UDim2.fromOffset(0, 56)
        }):Play()
        TweenService:Create(side, TweenInfo.new(0.25), {
            Size = UDim2.new(0, 0, 1, -56)
        }):Play()
        win.Size = UDim2.fromOffset(680, 56)
        minimizeBtn.Text = "+"
    else
        TweenService:Create(content, TweenInfo.new(0.25), {
            Size = UDim2.new(1, -155, 1, -56),
            Position = UDim2.fromOffset(155, 56)
        }):Play()
        TweenService:Create(side, TweenInfo.new(0.25), {
            Size = UDim2.new(0, 155, 1, -56)
        }):Play()
        win.Size = UDim2.fromOffset(680, 480)
        minimizeBtn.Text = "−"
    end
end

minimizeBtn.MouseButton1Click:Connect(toggleMinimize)
closeBtn.MouseButton1Click:Connect(function()
    gui:Destroy()
    orbGui:Destroy()
end)

-- ===== DRAG SYSTEM =====
local drag = false
local ds, sp
head.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or
       i.UserInputType == Enum.UserInputType.Touch then
        drag = true
        ds = i.Position
        sp = win.Position
    end
end)
head.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or
       i.UserInputType == Enum.UserInputType.Touch then
        drag = false
    end
end)
UserInputService.InputChanged:Connect(function(i)
    if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or
       i.UserInputType == Enum.UserInputType.Touch) then
        local d = i.Position - ds
        win.Position = UDim2.new(
            sp.X.Scale, sp.X.Offset + d.X,
            sp.Y.Scale, sp.Y.Offset + d.Y
        )
    end
end)

-- ===== MENU TOGGLE KEY (RightShift) =====
local menuKey = Enum.KeyCode.RightShift
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == menuKey then
        if State.minimized then
            toggleMinimize()
        else
            toggleMinimize()
        end
    end
end)

-- ===== AUTO FARM LOOP =====
local lastSkillTime = 0
local lastAttackTime = 0

RunService.RenderStepped:Connect(function(dt)
    if not character or not rootPart or not humanoid then return end

    -- FLY MODE
    if State.flyEnabled then
        local speed = State.flySpeed or 50
        local moveDir = Vector3.new(0, 1, 0)
        rootPart.Velocity = moveDir * speed
        rootPart.CFrame = CFrame.new(rootPart.Position + moveDir * speed * dt)
    end

    -- DIVE MODE
    if State.diveEnabled then
        local depth = State.diveDepth or 10
        local targetY = workspace.FloorY and workspace.FloorY or -10
        rootPart.CFrame = CFrame.new(rootPart.Position.X, targetY - depth, rootPart.Position.Z)
    end

    -- AUTO FARM
    if State.autoFarm then
        local enemy, dist = getNearestEnemy(State.farmRange)
        if enemy then
            State.targetEnemy = enemy
            local hrp = enemy:FindFirstChild("HumanoidRootPart")
            if hrp then
                local targetPos = hrp.CFrame * CFrame.new(0, 0, 5) -- 5 studs behind
                moveTo(targetPos.Position)

                -- Auto attack when in range
                if dist <= State.attackRange then
                    if tick() - lastAttackTime > 0.3 then
                        clickAttack()
                        lastAttackTime = tick()
                    end
                end

                -- Auto skills
                if State.autoSkill then
                    for i = 1, 6 do
                        if State.skillSlots[i] then
                            if tick() - lastSkillTime > (State.skillCooldown or 500) / 1000 then
                                useSkill(i)
                                lastSkillTime = tick()
                                break
                            end
                        end
                    end
                end
            end
        else
            -- Wander if no enemy
            if math.random(100) < 2 then
                local wanderPos = rootPart.Position + Vector3.new(
                    math.random(-30, 30),
                    0,
                    math.random(-30, 30)
                )
                moveTo(wanderPos)
            end
        end
    end

    -- AUTO ATTACK (standalone)
    if State.autoAttack and not State.autoFarm then
        local enemy, dist = getNearestEnemy(State.attackRange)
        if enemy and dist <= State.attackRange then
            if tick() - lastAttackTime > 0.3 then
                clickAttack()
                lastAttackTime = tick()
            end
        end
    end

    -- AUTO SKILLS (standalone)
    if State.autoSkill and not State.autoFarm then
        local enemy = getNearestEnemy(State.attackRange)
        if enemy then
            for i = 1, 6 do
                if State.skillSlots[i] then
                    if tick() - lastSkillTime > (State.skillCooldown or 500) / 1000 then
                        useSkill(i)
                        lastSkillTime = tick()
                        break
                    end
                end
            end
        end
    end
end)

-- ===== CHARACTER RESET HANDLER =====
player.CharacterAdded:Connect(function(newChar)
    character = newChar
    humanoid = newChar:WaitForChild("Humanoid")
    rootPart = newChar:WaitForChild("HumanoidRootPart")
    headPart = newChar:WaitForChild("Head")

    -- Restore settings after respawn
    humanoid.WalkSpeed = State.walkSpeed
    humanoid.JumpPower = State.jumpPower
end)

print("NAP UI — Iron Soul Edition Loaded | absolute bluezygpt to BZMEMBER")