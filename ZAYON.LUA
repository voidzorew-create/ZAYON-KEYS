-- language: Lua, file: ZAYON_HUB_v11.lua, target: Roblox / MM2, executor com Drawing + hookmetamethod
-- ZAYON HUB v1.1 — glass + neon gradient, Z flutuante com pulse/drag, abas animadas, toasts, search
--=============================================================

local Players           = game:GetService("Players")
local RunService        = game:GetService("RunService")
local UserInputService  = game:GetService("UserInputService")
local TweenService      = game:GetService("TweenService")
local Workspace         = game:GetService("Workspace")
local Lighting          = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser       = game:GetService("VirtualUser")
local CoreGui           = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
local Camera      = Workspace.CurrentCamera

--=============================================================
-- PALETTE
--=============================================================
local C = {
    NEON      = Color3.fromRGB(0, 255, 136),
    NEON_SOFT = Color3.fromRGB(80, 255, 180),
    NEON_DEEP = Color3.fromRGB(0, 180, 100),
    BG        = Color3.fromRGB(6, 8, 10),
    BG_GLASS  = Color3.fromRGB(14, 18, 22),
    BG_CARD   = Color3.fromRGB(20, 26, 30),
    BG_HOVER  = Color3.fromRGB(28, 36, 42),
    TEXT      = Color3.fromRGB(235, 240, 240),
    MUTED     = Color3.fromRGB(110, 125, 135),
    DANGER    = Color3.fromRGB(255, 70, 90),
    FONT_B    = Enum.Font.GothamBold,
    FONT_M    = Enum.Font.GothamMedium,
    FONT_R    = Enum.Font.Gotham,
}

local State = {
    aimbot = { enabled=false, silent=false, fov=120, smooth=0.15, team=true, wall=false, part="Head" },
    esp    = { murderer=false, sheriff=false, innocent=false, names=false, tracers=false, roles=false },
    farm   = { coins=false, events=false, rounds=false, rejoin=false },
    combat = { kill_all=false, aura=false, range=15 },
    misc   = { speed=false, speed_val=32, jump=false, jump_val=80, inf_jump=false, noclip=false, anti_afk=false, fullbright=false },
}

local Conn, ESPCache = {}, {}

local function add_conn(c) table.insert(Conn, c) end
local function notify(title, msg, color)
    color = color or C.NEON
    local toast = Instance.new("Frame")
    toast.Size = UDim2.new(0, 260, 0, 56)
    toast.Position = UDim2.new(1, 40, 1, -80)
    toast.BackgroundColor3 = C.BG_CARD
    toast.BorderSizePixel = 0
    toast.ZIndex = 50
    toast.Parent = ScreenGui
    Instance.new("UICorner", toast).CornerRadius = UDim.new(0, 10)
    local s = Instance.new("UIStroke", toast); s.Color = color; s.Thickness = 1.5
    local accent = Instance.new("Frame", toast)
    accent.Size = UDim2.new(0, 3, 1, -12); accent.Position = UDim2.new(0, 0, 0, 6)
    accent.BackgroundColor3 = color; accent.BorderSizePixel = 0
    Instance.new("UICorner", accent).CornerRadius = UDim.new(1, 0)
    local t1 = Instance.new("TextLabel", toast)
    t1.Size = UDim2.new(1, -20, 0, 20); t1.Position = UDim2.new(0, 14, 0, 6)
    t1.BackgroundTransparency = 1; t1.Text = title
    t1.Font = C.FONT_B; t1.TextSize = 13; t1.TextColor3 = color
    t1.TextXAlignment = Enum.TextXAlignment.Left
    local t2 = Instance.new("TextLabel", toast)
    t2.Size = UDim2.new(1, -20, 0, 20); t2.Position = UDim2.new(0, 14, 0, 26)
    t2.BackgroundTransparency = 1; t2.Text = msg
    t2.Font = C.FONT_R; t2.TextSize = 11; t2.TextColor3 = C.MUTED
    t2.TextXAlignment = Enum.TextXAlignment.Left
    TweenService:Create(toast, TweenInfo.new(0.3, Enum.EasingStyle.Quart), { Position = UDim2.new(1, -280, 1, -80) }):Play()
    task.delay(3, function()
        TweenService:Create(toast, TweenInfo.new(0.3), { Position = UDim2.new(1, 40, 1, -80), BackgroundTransparency = 1 }):Play()
        task.wait(0.4); toast:Destroy()
    end)
end

local function make_gradient(parent, c1, c2, rot)
    local g = Instance.new("UIGradient", parent)
    g.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, c1), ColorSequenceKeypoint.new(1, c2) })
    g.Rotation = rot or 90
    return g
end

--=============================================================
-- ROOT
--=============================================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ZAYON_HUB"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.IgnoreGuiInset = true
pcall(function() ScreenGui.Parent = CoreGui end)
if not ScreenGui.Parent then ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

--=============================================================
-- FLOATING Z (criado antes pra notify ter parent)
--=============================================================
local Float = Instance.new("TextButton")
Float.Name = "ZFloating"
Float.Size = UDim2.new(0, 56, 0, 56)
Float.Position = UDim2.new(0, 30, 0.5, -28)
Float.BackgroundColor3 = C.BG_GLASS
Float.Text = ""
Float.AutoButtonColor = false
Float.Active = true
Float.ZIndex = 100
Float.Parent = ScreenGui
Instance.new("UICorner", Float).CornerRadius = UDim.new(1, 0)
local fStroke = Instance.new("UIStroke", Float); fStroke.Color = C.NEON; fStroke.Thickness = 2
local fGrad = make_gradient(Float, C.NEON, C.NEON_DEEP, 45)
fGrad.Transparency = NumberSequence.new(0.85)

local FloatLetter = Instance.new("TextLabel", Float)
FloatLetter.Size = UDim2.new(1, 0, 1, 0)
FloatLetter.BackgroundTransparency = 1
FloatLetter.Text = "Z"
FloatLetter.Font = C.FONT_B
FloatLetter.TextSize = 26
FloatLetter.TextColor3 = C.NEON
FloatLetter.ZIndex = 101
local letterStroke = Instance.new("UIStroke", FloatLetter)
letterStroke.Color = C.NEON; letterStroke.Thickness = 1; letterStroke.Transparency = 0.5

-- Pulse loop
task.spawn(function()
    while Float.Parent do
        TweenService:Create(fStroke, TweenInfo.new(1.2, Enum.EasingStyle.Sine), { Transparency = 0.4 }):Play()
        TweenService:Create(letterStroke, TweenInfo.new(1.2, Enum.EasingStyle.Sine), { Transparency = 0.9 }):Play()
        task.wait(1.2)
        TweenService:Create(fStroke, TweenInfo.new(1.2, Enum.EasingStyle.Sine), { Transparency = 0 }):Play()
        TweenService:Create(letterStroke, TweenInfo.new(1.2, Enum.EasingStyle.Sine), { Transparency = 0.3 }):Play()
        task.wait(1.2)
    end
end)

-- Hover
Float.MouseEnter:Connect(function()
    TweenService:Create(Float, TweenInfo.new(0.2), { Size = UDim2.new(0, 62, 0, 62), Position = Float.Position - UDim2.new(0, 3, 0, 3) }):Play()
end)
Float.MouseLeave:Connect(function()
    TweenService:Create(Float, TweenInfo.new(0.2), { Size = UDim2.new(0, 56, 0, 56), Position = Float.Position + UDim2.new(0, 3, 0, 3) }):Play()
end)

-- Drag
do
    local drag, startPos, startMouse
    Float.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            drag = true; startPos = Float.Position; startMouse = i.Position
        end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            local delta = i.Position - startMouse
            Float.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    UserInputService.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag = false end
    end)
end

--=============================================================
-- MAIN WINDOW
--=============================================================
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 620, 0, 420)
Main.Position = UDim2.new(0.5, -310, 0.5, -210)
Main.BackgroundColor3 = C.BG_GLASS
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Active = true
Main.ZIndex = 2
Main.Parent = ScreenGui
Main.Visible = false
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 14)
local mStroke = Instance.new("UIStroke", Main); mStroke.Color = C.NEON_DEEP; mStroke.Thickness = 1.2; mStroke.Transparency = 0.3
make_gradient(Main, C.BG_GLASS, C.BG, 120).Transparency = NumberSequence.new(0.6)

-- Shadow
local shadow = Instance.new("ImageLabel", Main)
shadow.Size = UDim2.new(1, 80, 1, 80); shadow.Position = UDim2.new(0, -40, 0, -40)
shadow.BackgroundTransparency = 1
shadow.Image = "rbxassetid://5028857084"
shadow.ImageColor3 = Color3.new(0, 0, 0)
shadow.ImageTransparency = 0.55
shadow.ScaleType = Enum.ScaleType.Slice
shadow.SliceCenter = Rect.new(24, 24, 276, 276)
shadow.ZIndex = 1

-- Title bar
local TB = Instance.new("Frame", Main)
TB.Size = UDim2.new(1, 0, 0, 48)
TB.BackgroundColor3 = C.BG_CARD
TB.BorderSizePixel = 0
TB.ZIndex = 3
Instance.new("UICorner", TB).CornerRadius = UDim.new(0, 14)
-- mask bottom corners
local tbMask = Instance.new("Frame", TB)
tbMask.Size = UDim2.new(1, 0, 0, 14); tbMask.Position = UDim2.new(0, 0, 1, -14)
tbMask.BackgroundColor3 = C.BG_CARD; tbMask.BorderSizePixel = 0; tbMask.ZIndex = 3
local tbStroke = Instance.new("UIStroke", TB); tbStroke.Color = C.NEON_DEEP; tbStroke.Thickness = 1; tbStroke.Transparency = 0.5

local Logo = Instance.new("Frame", TB)
Logo.Size = UDim2.new(0, 28, 0, 28); Logo.Position = UDim2.new(0, 16, 0.5, -14)
Logo.BackgroundColor3 = C.NEON; Logo.BorderSizePixel = 0; Logo.ZIndex = 4
Instance.new("UICorner", Logo).CornerRadius = UDim.new(1, 0)
local logoTxt = Instance.new("TextLabel", Logo)
logoTxt.Size = UDim2.new(1, 0, 1, 0); logoTxt.BackgroundTransparency = 1
logoTxt.Text = "Z"; logoTxt.Font = C.FONT_B; logoTxt.TextSize = 16; logoTxt.TextColor3 = C.BG; logoTxt.ZIndex = 5

local TitleLbl = Instance.new("TextLabel", TB)
TitleLbl.Size = UDim2.new(0, 200, 0, 20); TitleLbl.Position = UDim2.new(0, 54, 0, 8)
TitleLbl.BackgroundTransparency = 1
TitleLbl.Text = "ZAYON HUB"
TitleLbl.Font = C.FONT_B; TitleLbl.TextSize = 15; TitleLbl.TextColor3 = C.TEXT
TitleLbl.TextXAlignment = Enum.TextXAlignment.Left; TitleLbl.ZIndex = 4

local VersionLbl = Instance.new("TextLabel", TB)
VersionLbl.Size = UDim2.new(0, 200, 0, 14); VersionLbl.Position = UDim2.new(0, 54, 0, 26)
VersionLbl.BackgroundTransparency = 1
VersionLbl.Text = "v1.1  •  MM2"
VersionLbl.Font = C.FONT_R; VersionLbl.TextSize = 10; VersionLbl.TextColor3 = C.NEON_SOFT
VersionLbl.TextXAlignment = Enum.TextXAlignment.Left; VersionLbl.ZIndex = 4

-- Buttons top right
local function top_btn(text, xoff, color, cb)
    local b = Instance.new("TextButton", TB)
    b.Size = UDim2.new(0, 28, 0, 28); b.Position = UDim2.new(1, xoff, 0.5, -14)
    b.BackgroundColor3 = C.BG; b.Text = text
    b.Font = C.FONT_B; b.TextSize = 14; b.TextColor3 = color; b.AutoButtonColor = false
    b.ZIndex = 4
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
    local st = Instance.new("UIStroke", b); st.Color = color; st.Thickness = 1; st.Transparency = 0.6
    b.MouseEnter:Connect(function() TweenService:Create(b, TweenInfo.new(0.15), { BackgroundColor3 = C.BG_CARD }):Play() end)
    b.MouseLeave:Connect(function() TweenService:Create(b, TweenInfo.new(0.15), { BackgroundColor3 = C.BG }):Play() end)
    b.MouseButton1Click:Connect(cb)
    return b
end

top_btn("✕", -42, C.DANGER, function()
    TweenService:Create(Main, TweenInfo.new(0.2), { Size = UDim2.new(0, 0, 0, 0), Position = UDim2.new(0.5, 0, 0.5, 0) }):Play()
    task.wait(0.2); Main.Visible = false
    Float.Visible = true
end)
top_btn("—", -78, C.NEON, function()
    Main.Visible = false; Float.Visible = true
end)

-- Dragging
do
    local drag, startPos, startMouse
    TB.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then
            drag = true; startPos = Main.Position; startMouse = i.Position
        end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if drag and i.UserInputType == Enum.UserInputType.MouseMovement then
            local d = i.Position - startMouse
            Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end)
    UserInputService.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then drag = false end
    end)
end

--=============================================================
-- SIDEBAR
--=============================================================
local Sidebar = Instance.new("Frame", Main)
Sidebar.Size = UDim2.new(0, 150, 1, -60); Sidebar.Position = UDim2.new(0, 10, 0, 56)
Sidebar.BackgroundColor3 = C.BG_CARD; Sidebar.BorderSizePixel = 0; Sidebar.ZIndex = 3
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 10)

local SideLbl = Instance.new("TextLabel", Sidebar)
SideLbl.Size = UDim2.new(1, -20, 0, 20); SideLbl.Position = UDim2.new(0, 14, 0, 8)
SideLbl.BackgroundTransparency = 1; SideLbl.Text = "NAVEGAR"
SideLbl.Font = C.FONT_B; SideLbl.TextSize = 10; SideLbl.TextColor3 = C.MUTED
SideLbl.TextXAlignment = Enum.TextXAlignment.Left; SideLbl.ZIndex = 4

local TabList = Instance.new("Frame", Sidebar)
TabList.Size = UDim2.new(1, -12, 1, -40); TabList.Position = UDim2.new(0, 6, 0, 34)
TabList.BackgroundTransparency = 1; TabList.ZIndex = 4
local tl = Instance.new("UIListLayout", TabList); tl.Padding = UDim.new(0, 4)
local tp = Instance.new("UIPadding", TabList); tp.PaddingTop = UDim.new(0, 2)

-- User info footer
local UInfo = Instance.new("Frame", Sidebar)
UInfo.Size = UDim2.new(1, -12, 0, 44); UInfo.Position = UDim2.new(0, 6, 1, -50)
UInfo.BackgroundColor3 = C.BG; UInfo.BorderSizePixel = 0; UInfo.ZIndex = 4
Instance.new("UICorner", UInfo).CornerRadius = UDim.new(0, 8)
local avatar = Instance.new("ImageLabel", UInfo)
avatar.Size = UDim2.new(0, 32, 0, 32); avatar.Position = UDim2.new(0, 6, 0.5, -16)
avatar.BackgroundColor3 = C.BG_CARD; avatar.BorderSizePixel = 0; avatar.ZIndex = 5
avatar.Image = "rbxthumb://type=AvatarHeadShot&id="..LocalPlayer.UserId.."&w=48&h=48"
Instance.new("UICorner", avatar).CornerRadius = UDim.new(1, 0)
local uname = Instance.new("TextLabel", UInfo)
uname.Size = UDim2.new(1, -48, 0, 16); uname.Position = UDim2.new(0, 44, 0, 6)
uname.BackgroundTransparency = 1; uname.Text = LocalPlayer.Name
uname.Font = C.FONT_B; uname.TextSize = 11; uname.TextColor3 = C.TEXT
uname.TextXAlignment = Enum.TextXAlignment.Left; uname.ZIndex = 5
local ustat = Instance.new("TextLabel", UInfo)
ustat.Size = UDim2.new(1, -48, 0, 12); ustat.Position = UDim2.new(0, 44, 0, 24)
ustat.BackgroundTransparency = 1; ustat.Text = "Conectado"
ustat.Font = C.FONT_R; ustat.TextSize = 9; ustat.TextColor3 = C.NEON
ustat.TextXAlignment = Enum.TextXAlignment.Left; ustat.ZIndex = 5

--=============================================================
-- CONTENT
--=============================================================
local Content = Instance.new("Frame", Main)
Content.Size = UDim2.new(1, -180, 1, -70); Content.Position = UDim2.new(0, 168, 0, 58)
Content.BackgroundColor3 = C.BG; Content.BorderSizePixel = 0; Content.ZIndex = 3
Instance.new("UICorner", Content).CornerRadius = UDim.new(0, 10)

local Pages, Tabs, CurrentTab = {}, {}, nil
local page_order = {}

local function switch(name)
    for n, p in pairs(Pages) do
        if n == name then
            p.Visible = true
            p.Position = UDim2.new(0, 10, 0, 10)
            p.BackgroundTransparency = 1
        else p.Visible = false end
    end
    for n, t in pairs(Tabs) do
        local isOn = (n == name)
        TweenService:Create(t, TweenInfo.new(0.15), {
            BackgroundColor3 = isOn and C.BG or C.BG_CARD,
            TextColor3       = isOn and C.NEON or C.MUTED,
        }):Play()
        local acc = t:FindFirstChild("Accent")
        if acc then acc.Visible = isOn end
    end
    CurrentTab = name
end

local function make_tab(name)
    local btn = Instance.new("TextButton", TabList)
    btn.Size = UDim2.new(1, 0, 0, 32)
    btn.BackgroundColor3 = C.BG_CARD; btn.BorderSizePixel = 0
    btn.Text = "  " .. name; btn.Font = C.FONT_M; btn.TextSize = 12
    btn.TextColor3 = C.MUTED; btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.AutoButtonColor = false; btn.ZIndex = 5
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)
    local pad = Instance.new("UIPadding", btn); pad.PaddingLeft = UDim.new(0, 10)

    local acc = Instance.new("Frame", btn)
    acc.Name = "Accent"
    acc.Size = UDim2.new(0, 3, 0.7, 0); acc.Position = UDim2.new(0, -1, 0.15, 0)
    acc.BackgroundColor3 = C.NEON; acc.BorderSizePixel = 0
    acc.ZIndex = 6; acc.Visible = false
    Instance.new("UICorner", acc).CornerRadius = UDim.new(1, 0)

    btn.MouseEnter:Connect(function()
        if CurrentTab ~= name then TweenService:Create(btn, TweenInfo.new(0.12), { BackgroundColor3 = C.BG_HOVER }):Play() end
    end)
    btn.MouseLeave:Connect(function()
        if CurrentTab ~= name then TweenService:Create(btn, TweenInfo.new(0.12), { BackgroundColor3 = C.BG_CARD }):Play() end
    end)
    btn.MouseButton1Click:Connect(function() switch(name) end)

    local page = Instance.new("ScrollingFrame", Content)
    page.Size = UDim2.new(1, -20, 1, -20)
    page.Position = UDim2.new(0, 10, 0, 10)
    page.BackgroundTransparency = 1; page.BorderSizePixel = 0
    page.ScrollBarThickness = 3; page.ScrollBarImageColor3 = C.NEON_DEEP
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.ZIndex = 4; page.Visible = false
    local l = Instance.new("UIListLayout", page); l.Padding = UDim.new(0, 8)

    Pages[name] = page; Tabs[name] = btn
    table.insert(page_order, name)
    return page
end

--=============================================================
-- WIDGETS
--=============================================================
local function section(parent, text)
    local f = Instance.new("Frame", parent)
    f.Size = UDim2.new(1, 0, 0, 24); f.BackgroundTransparency = 1
    local bar = Instance.new("Frame", f)
    bar.Size = UDim2.new(0, 3, 0, 12); bar.Position = UDim2.new(0, 0, 0.5, -6)
    bar.BackgroundColor3 = C.NEON; bar.BorderSizePixel = 0
    Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)
    local t = Instance.new("TextLabel", f)
    t.Size = UDim2.new(1, -14, 1, 0); t.Position = UDim2.new(0, 12, 0, 0)
    t.BackgroundTransparency = 1; t.Text = string.upper(text)
    t.Font = C.FONT_B; t.TextSize = 10; t.TextColor3 = C.NEON_SOFT
    t.TextXAlignment = Enum.TextXAlignment.Left
    return f
end

local function toggle(parent, label, default, cb)
    local h = Instance.new("Frame", parent)
    h.Size = UDim2.new(1, 0, 0, 36)
    h.BackgroundColor3 = C.BG_CARD; h.BorderSizePixel = 0
    Instance.new("UICorner", h).CornerRadius = UDim.new(0, 8)
    local s = Instance.new("UIStroke", h); s.Color = C.BG_HOVER; s.Thickness = 1

    local lbl = Instance.new("TextLabel", h)
    lbl.Size = UDim2.new(1, -70, 1, 0); lbl.Position = UDim2.new(0, 14, 0, 0)
    lbl.BackgroundTransparency = 1; lbl.Text = label
    lbl.Font = C.FONT_M; lbl.TextSize = 12; lbl.TextColor3 = C.TEXT
    lbl.TextXAlignment = Enum.TextXAlignment.Left

    local pill = Instance.new("TextButton", h)
    pill.Size = UDim2.new(0, 42, 0, 20); pill.Position = UDim2.new(1, -56, 0.5, -10)
    pill.BackgroundColor3 = default and C.NEON or C.BG
    pill.Text = ""; pill.AutoButtonColor = false
    Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)
    local ps = Instance.new("UIStroke", pill); ps.Color = C.NEON_DEEP; ps.Thickness = 1

    local knob = Instance.new("Frame", pill)
    knob.Size = UDim2.new(0, 14, 0, 14)
    knob.Position = default and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7)
    knob.BackgroundColor3 = default and C.BG or C.NEON
    knob.BorderSizePixel = 0
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local on = default
    pill.MouseButton1Click:Connect(function()
        on = not on
        TweenService:Create(pill, TweenInfo.new(0.18, Enum.EasingStyle.Quart), { BackgroundColor3 = on and C.NEON or C.BG }):Play()
        TweenService:Create(knob, TweenInfo.new(0.18, Enum.EasingStyle.Quart), {
            Position = on and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7),
            BackgroundColor3 = on and C.BG or C.NEON,
        }):Play()
        if cb then pcall(cb, on) end
    end)

    h.MouseEnter:Connect(function() TweenService:Create(s, TweenInfo.new(0.12), { Color = C.NEON_DEEP, Transparency = 0.3 }):Play() end)
    h.MouseLeave:Connect(function() TweenService:Create(s, TweenInfo.new(0.12), { Color = C.BG_HOVER, Transparency = 0 }):Play() end)
    return h
end

local function slider(parent, label, min, max, default, cb)
    local h = Instance.new("Frame", parent)
    h.Size = UDim2.new(1, 0, 0, 48)
    h.BackgroundColor3 = C.BG_CARD; h.BorderSizePixel = 0
    Instance.new("UICorner", h).CornerRadius = UDim.new(0, 8)

    local lbl = Instance.new("TextLabel", h)
    lbl.Size = UDim2.new(1, -30, 0, 16); lbl.Position = UDim2.new(0, 14, 0, 6)
    lbl.BackgroundTransparency = 1; lbl.Text = label
    lbl.Font = C.FONT_M; lbl.TextSize = 11; lbl.TextColor3 = C.TEXT
    lbl.TextXAlignment = Enum.TextXAlignment.Left

    local val = Instance.new("TextLabel", h)
    val.Size = UDim2.new(0, 60, 0, 16); val.Position = UDim2.new(1, -74, 0, 6)
    val.BackgroundTransparency = 1; val.Text = string.format("%.1f", default)
    val.Font = C.FONT_B; val.TextSize = 11; val.TextColor3 = C.NEON
    val.TextXAlignment = Enum.TextXAlignment.Right

    local bar = Instance.new("Frame", h)
    bar.Size = UDim2.new(1, -28, 0, 6); bar.Position = UDim2.new(0, 14, 0, 30)
    bar.BackgroundColor3 = C.BG; bar.BorderSizePixel = 0
    Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame", bar)
    fill.Size = UDim2.new((default-min)/(max-min), 0, 1, 0)
    fill.BackgroundColor3 = C.NEON; fill.BorderSizePixel = 0
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)
    local fg = make_gradient(fill, C.NEON, C.NEON_DEEP, 0)

    local knob = Instance.new("Frame", bar)
    knob.Size = UDim2.new(0, 12, 0, 12); knob.AnchorPoint = Vector2.new(0.5, 0.5)
    knob.Position = UDim2.new(fill.Size.X.Scale, 0, 0.5, 0)
    knob.BackgroundColor3 = C.NEON_SOFT; knob.BorderSizePixel = 0
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)
    local kStroke = Instance.new("UIStroke", knob); kStroke.Color = C.BG; kStroke.Thickness = 2

    local dragging = false
    local function setFromX(x)
        local t = math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        local v = min + (max - min) * t
        fill.Size = UDim2.new(t, 0, 1, 0)
        knob.Position = UDim2.new(t, 0, 0.5, 0)
        val.Text = string.format("%.1f", v)
        if cb then pcall(cb, v) end
    end
    bar.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = true; setFromX(i.Position.X) end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then setFromX(i.Position.X) end
    end)
    UserInputService.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)
    return h
end

local function keybind_row(parent, label, keyname)
    local h = Instance.new("Frame", parent)
    h.Size = UDim2.new(1, 0, 0, 36); h.BackgroundColor3 = C.BG_CARD; h.BorderSizePixel = 0
    Instance.new("UICorner", h).CornerRadius = UDim.new(0, 8)
    local lbl = Instance.new("TextLabel", h)
    lbl.Size = UDim2.new(1, -100, 1, 0); lbl.Position = UDim2.new(0, 14, 0, 0)
    lbl.BackgroundTransparency = 1; lbl.Text = label
    lbl.Font = C.FONT_M; lbl.TextSize = 12; lbl.TextColor3 = C.TEXT
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    local key = Instance.new("TextLabel", h)
    key.Size = UDim2.new(0, 70, 0, 22); key.Position = UDim2.new(1, -84, 0.5, -11)
    key.BackgroundColor3 = C.BG; key.Text = keyname
    key.Font = C.FONT_B; key.TextSize = 11; key.TextColor3 = C.NEON
    Instance.new("UICorner", key).CornerRadius = UDim.new(0, 6)
    local ks = Instance.new("UIStroke", key); ks.Color = C.NEON_DEEP; ks.Thickness = 1; ks.Transparency = 0.5
    return h
end

--=============================================================
-- BUILD TABS
--=============================================================
local pAim = make_tab("Aimbot")
section(pAim, "Mira")
toggle(pAim, "Ativar Aimbot", false, function(v) State.aimbot.enabled = v; notify("Aimbot", v and "Ativado" or "Desativado") end)
toggle(pAim, "Silent Aim", false, function(v) State.aimbot.silent = v end)
toggle(pAim, "Verificar time", true, function(v) State.aimbot.team = v end)
toggle(pAim, "Verificar parede", false, function(v) State.aimbot.wall = v end)
section(pAim, "Ajustes")
slider(pAim, "FOV", 10, 400, 120, function(v) State.aimbot.fov = v end)
slider(pAim, "Suavidade", 0.01, 1, 0.15, function(v) State.aimbot.smooth = v end)
keybind_row(pAim, "Toggle menu", "RShift")

local pESP = make_tab("ESP")
section(pESP, "Roles")
toggle(pESP, "Murderer", false, function(v) State.esp.murderer = v end)
toggle(pESP, "Sheriff", false, function(v) State.esp.sheriff = v end)
toggle(pESP, "Innocent", false, function(v) State.esp.innocent = v end)
section(pESP, "Visual")
toggle(pESP, "Nomes", false, function(v) State.esp.names = v end)
toggle(pESP, "Tracers", false, function(v) State.esp.tracers = v end)
toggle(pESP, "Labels de role", false, function(v) State.esp.roles = v end)

local pFarm = make_tab("Auto Farm")
section(pFarm, "Farm")
toggle(pFarm, "Moedas", false, function(v) State.farm.coins = v; notify("Farm", v and "Farmando moedas" or "Parado") end)
toggle(pFarm, "Eventos", false, function(v) State.farm.events = v end)
toggle(pFarm, "Auto Rounds", false, function(v) State.farm.rounds = v end)
toggle(pFarm, "Auto Rejoin", false, function(v) State.farm.rejoin = v end)

local pCombat = make_tab("Combat")
section(pCombat, "Kill")
toggle(pCombat, "Kill All (one-shot)", false, function(v) State.combat.kill_all = v; if v then notify("Combat", "Kill All disparado", C.DANGER) end end)
toggle(pCombat, "Kill Aura", false, function(v) State.combat.aura = v end)
slider(pCombat, "Raio da Aura", 5, 100, 15, function(v) State.combat.range = v end)

local pMisc = make_tab("Misc")
section(pMisc, "Movimento")
toggle(pMisc, "Speed Hack", false, function(v) State.misc.speed = v end)
slider(pMisc, "Velocidade", 16, 200, 32, function(v) State.misc.speed_val = v end)
toggle(pMisc, "Jump Power", false, function(v) State.misc.jump = v end)
slider(pMisc, "Jump", 50, 500, 80, function(v) State.misc.jump_val = v end)
toggle(pMisc, "Infinite Jump", false, function(v) State.misc.inf_jump = v end)
toggle(pMisc, "Noclip", false, function(v) State.misc.noclip = v end)
section(pMisc, "Qualidade")
toggle(pMisc, "Fullbright", false, function(v)
    Lighting.Brightness = v and 2 or 1
    Lighting.Ambient = v and Color3.fromRGB(180,180,180) or Color3.fromRGB(0,0,0)
    Lighting.OutdoorAmbient = v and Color3.fromRGB(180,180,180) or Color3.fromRGB(128,128,128)
end)
toggle(pMisc, "Anti-AFK", false, function(v)
    if v then
        add_conn(LocalPlayer.Idled:Connect(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end))
    end
end)

switch("Aimbot")

--=============================================================
-- TOGGLE MENU
--=============================================================
local function open_menu()
    Main.Visible = true
    Main.Size = UDim2.new(0, 0, 0, 0)
    Main.Position = UDim2.new(0.5, 0, 0.5, 0)
    TweenService:Create(Main, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 620, 0, 420),
        Position = UDim2.new(0.5, -310, 0.5, -210),
    }):Play()
    Float.Visible = false
end
local function close_menu()
    TweenService:Create(Main, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
        Size = UDim2.new(0, 0, 0, 0),
        Position = UDim2.new(0.5, 0, 0.5, 0),
    }):Play()
    task.wait(0.2)
    Main.Visible = false
    Float.Visible = true
end

Float.MouseButton1Click:Connect(open_menu)
UserInputService.InputBegan:Connect(function(i, gp)
    if gp then return end
    if i.KeyCode == Enum.KeyCode.RightShift then
        if Main.Visible then close_menu() else open_menu() end
    end
end)

--=============================================================
-- AIMBOT
--=============================================================
local function alive(p) local h = p.Character and p.Character:FindFirstChildOfClass("Humanoid"); return h and h.Health > 0 end
local function hrp_of(p) return p.Character and p.Character:FindFirstChild("HumanoidRootPart") end

local function get_target()
    local best, bd = nil, State.aimbot.fov
    local center = Camera.ViewportSize / 2
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and alive(p) then
            if not State.aimbot.team or p.Team ~= LocalPlayer.Team then
                local hrp = hrp_of(p)
                if hrp then
                    local part = p.Character:FindFirstChild(State.aimbot.part) or hrp
                    local sp, on = Camera:WorldToViewportPoint(part.Position)
                    if on then
                        local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                        if d < bd then
                            if not State.aimbot.wall then best, bd = part, d
                            else
                                local ray = Ray.new(Camera.CFrame.Position, (part.Position - Camera.CFrame.Position).Unit * (part.Position - Camera.CFrame.Position).Magnitude)
                                local hit = Workspace:FindPartOnRayWithIgnoreList(ray, {LocalPlayer.Character})
                                if hit and hit:IsDescendantOf(p.Character) then best, bd = part, d end
                            end
                        end
                    end
                end
            end
        end
    end
    return best
end

RunService.RenderStepped:Connect(function()
    if not State.aimbot.enabled then return end
    local t = get_target()
    if t then
        local cf = CFrame.new(Camera.CFrame.Position, t.Position)
        Camera.CFrame = Camera.CFrame:Lerp(cf, State.aimbot.smooth)
    end
end)

pcall(function()
    local old
    old = hookmetamethod(game, "__index", function(self, key)
        if key == "Hit" and State.aimbot.silent then
            local t = get_target()
            if t then return CFrame.new(t.Position) end
        end
        return old(self, key)
    end)
end)

--=============================================================
-- ESP
--=============================================================
local function role_of(p)
    local c = p.Character
    if not c then return nil end
    local r = c:FindFirstChild("Role") or c:GetAttribute("Role")
    if r then return tostring(r) end
    return nil
end
local function role_color(r)
    if r == "Murderer" then return Color3.fromRGB(255, 55, 70) end
    if r == "Sheriff"  then return Color3.fromRGB(80, 150, 255) end
    if r == "Innocent" then return C.NEON end
    return C.MUTED
end

RunService.RenderStepped:Connect(function()
    if not (State.esp.murderer or State.esp.sheriff or State.esp.innocent or State.esp.names or State.esp.tracers or State.esp.roles) then return end
    if not Drawing then return end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            local hrp = hrp_of(p)
            local role = role_of(p)
            local show = (role=="Murderer" and State.esp.murderer) or (role=="Sheriff" and State.esp.sheriff) or (role=="Innocent" and State.esp.innocent)
            if hrp and show and alive(p) then
                ESPCache[p] = ESPCache[p] or {}
                local cache = ESPCache[p]
                local col = role_color(role)
                local sp, on = Camera:WorldToViewportPoint(hrp.Position + Vector3.new(0, 2.5, 0))
                if not cache.name and State.esp.names then
                    cache.name = Drawing.new("Text"); cache.name.Size=14; cache.name.Center=true; cache.name.Outline=true; cache.name.Font=2; cache.name.Color=col
                end
                if not cache.role and State.esp.roles then
                    cache.role = Drawing.new("Text"); cache.role.Size=11; cache.role.Center=true; cache.role.Outline=true; cache.role.Font=2; cache.role.Color=col
                end
                if not cache.tracer and State.esp.tracers then
                    cache.tracer = Drawing.new("Line"); cache.tracer.Thickness=1.5; cache.tracer.Color=col
                end
                if cache.name then cache.name.Visible=on; cache.name.Position=Vector2.new(sp.X, sp.Y-22); cache.name.Text=p.Name; cache.name.Color=col end
                if cache.role then cache.role.Visible=on; cache.role.Position=Vector2.new(sp.X, sp.Y-6); cache.role.Text="["..tostring(role).."]"; cache.role.Color=col end
                if cache.tracer then cache.tracer.Visible=on; cache.tracer.From=Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y); cache.tracer.To=Vector2.new(sp.X, sp.Y); cache.tracer.Color=col end
            else
                if ESPCache[p] then
                    for _, d in pairs(ESPCache[p]) do pcall(function() d:Remove() end) end
                    ESPCache[p] = nil
                end
            end
        end
    end
end)

--=============================================================
-- COMBAT
--=============================================================
local function kill_plr(p)
    local c = p.Character
    if not c then return end
    for _, r in ipairs(ReplicatedStorage:GetDescendants()) do
        if r:IsA("RemoteEvent") and (r.Name:lower():find("hit") or r.Name:lower():find("knife") or r.Name:lower():find("damage") or r.Name:lower():find("attack")) then
            pcall(function() r:FireServer(c:FindFirstChild("HumanoidRootPart") or c, "Knife") end)
        end
    end
    pcall(function() c:BreakJoints() end)
end

RunService.Heartbeat:Connect(function()
    if State.combat.kill_all then
        State.combat.kill_all = false
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and alive(p) then kill_plr(p) end
        end
    end
    if State.combat.aura then
        local myH = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if myH then
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and alive(p) then
                    local h = hrp_of(p)
                    if h and (myH.Position - h.Position).Magnitude <= State.combat.range then kill_plr(p) end
                end
            end
        end
    end
end)

--=============================================================
-- FARM
--=============================================================
local function find_remote(frag)
    for _, r in ipairs(ReplicatedStorage:GetDescendants()) do
        if r:IsA("RemoteEvent") and r.Name:lower():find(frag) then return r end
    end
end
local coin_r = find_remote("coin") or find_remote("reward")
local event_r = find_remote("event") or find_remote("pickup")

RunService.Heartbeat:Connect(function()
    if State.farm.coins and coin_r then pcall(function() coin_r:FireServer() end) end
    if State.farm.events and event_r then pcall(function() event_r:FireServer() end) end
    if State.farm.rounds then
        local g = LocalPlayer:FindFirstChild("PlayerGui")
        if g then for _, x in ipairs(g:GetDescendants()) do
            if x:IsA("TextButton") and (x.Text:lower():find("play") or x.Text:lower():find("start")) then
                pcall(function() x:Activate() end)
            end
        end end
    end
end)

LocalPlayer.OnTeleport:Connect(function(s)
    if State.farm.rejoin and s == Enum.TeleportState.Started then
        pcall(function() game:GetService("TeleportService"):Teleport(game.PlaceId, LocalPlayer) end)
    end
end)

--=============================================================
-- MISC
--=============================================================
RunService.Heartbeat:Connect(function()
    local c = LocalPlayer.Character
    local h = c and c:FindFirstChildOfClass("Humanoid")
    if not h then return end
    h.WalkSpeed = State.misc.speed and State.misc.speed_val or 16
    h.JumpPower = State.misc.jump and State.misc.jump_val or 50
    if State.misc.noclip then
        for _, part in ipairs(c:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
    end
end)
UserInputService.JumpRequest:Connect(function()
    if State.misc.inf_jump then
        local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)
