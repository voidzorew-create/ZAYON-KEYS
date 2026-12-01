--// ZAYON HUB | MM2 | by ZAYON
--// Menu Branco Neon + Borda Azul Neon Claro

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

--// CONFIG
getgenv().ZAYON = getgenv().ZAYON or {
    MenuColor = Color3.fromRGB(255,255,255),
    BorderColor = Color3.fromRGB(0, 200, 255),
    ESP_Sheriff = true,
    ESP_Murderer = true,
    ESP_Players = true,
    Color_Sheriff = Color3.fromRGB(0, 150, 255),
    Color_Murderer = Color3.fromRGB(255, 0, 0),
    Color_Player = Color3.fromRGB(255, 255, 255),
    Aimbot = false,
    AimFOV = 120,
    AimTarget = "Murderer",
    ShowFOV = true,
    Speed = false,
    SpeedValue = 32,
    Jump = false,
    NoClip = false,
    AutoGrabGun = false,
    TeleportGun = false,
}
local C = getgenv().ZAYON

--// GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ZAYON_HUB"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game.CoreGui

--// BOLA FLUTUANTE COM Z
local FloatBtn = Instance.new("TextButton")
FloatBtn.Size = UDim2.new(0, 55, 0, 55)
FloatBtn.Position = UDim2.new(0, 20, 0.4, 0)
FloatBtn.BackgroundColor3 = Color3.fromRGB(255,255,255)
FloatBtn.Text = "Z"
FloatBtn.TextColor3 = Color3.fromRGB(0, 200, 255)
FloatBtn.TextSize = 30
FloatBtn.Font = Enum.Font.GothamBlack
FloatBtn.Parent = ScreenGui
local FloatCorner = Instance.new("UICorner", FloatBtn)
FloatCorner.CornerRadius = UDim.new(1,0)
local FloatStroke = Instance.new("UIStroke", FloatBtn)
FloatStroke.Color = Color3.fromRGB(0,200,255)
FloatStroke.Thickness = 3
FloatStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

-- Arrastar bola
local dragging, dragInput, dragStart, startPos
FloatBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true; dragStart = input.Position; startPos = FloatBtn.Position
        input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
    end
end)
FloatBtn.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
end)
UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        FloatBtn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

--// MENU PRINCIPAL
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 520, 0, 340)
Main.Position = UDim2.new(0.5, -260, 0.5, -170)
Main.BackgroundColor3 = Color3.fromRGB(255,255,255)
Main.Visible = true
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 14)
local MainStroke = Instance.new("UIStroke", Main)
MainStroke.Color = C.BorderColor
MainStroke.Thickness = 3

local Top = Instance.new("Frame")
Top.Size = UDim2.new(1,0,0,45)
Top.BackgroundColor3 = Color3.fromRGB(245,245,245)
Top.Parent = Main
Instance.new("UICorner", Top).CornerRadius = UDim.new(0,14)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,-60,1,0)
Title.Position = UDim2.new(0,15,0,0)
Title.BackgroundTransparency = 1
Title.Text = "  ZAYON HUB  |  MM2"
Title.TextColor3 = Color3.fromRGB(0,180,255)
Title.TextSize = 20
Title.Font = Enum.Font.GothamBlack
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Top

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0,32,0,32)
CloseBtn.Position = UDim2.new(1,-40,0,6)
CloseBtn.Text = "X"
CloseBtn.BackgroundColor3 = Color3.fromRGB(255,80,80)
CloseBtn.TextColor3 = Color3.fromRGB(255,255,255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 16
CloseBtn.Parent = Top
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0,8)

-- Abas
local TabButtons = Instance.new("Frame")
TabButtons.Size = UDim2.new(0,130,1,-60)
TabButtons.Position = UDim2.new(0,10,0,55)
TabButtons.BackgroundTransparency = 1
TabButtons.Parent = Main

local Pages = Instance.new("Frame")
Pages.Size = UDim2.new(1,-155,1,-60)
Pages.Position = UDim2.new(0,145,0,55)
Pages.BackgroundColor3 = Color3.fromRGB(250,250,250)
Pages.Parent = Main
Instance.new("UICorner", Pages).CornerRadius = UDim.new(0,10)

local function MakePage(name)
    local f = Instance.new("ScrollingFrame")
    f.Name = name
    f.Size = UDim2.new(1,0,1,0)
    f.BackgroundTransparency = 1
    f.ScrollBarThickness = 4
    f.CanvasSize = UDim2.new(0,0,0,600)
    f.Visible = false
    f.Parent = Pages
    local layout = Instance.new("UIListLayout", f)
    layout.Padding = UDim.new(0,8)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    local pad = Instance.new("UIPadding", f)
    pad.PaddingTop = UDim.new(0,10); pad.PaddingLeft = UDim.new(0,10); pad.PaddingRight = UDim.new(0,10)
    return f
end

local PageMain = MakePage("Main")
local PageESP = MakePage("ESP")
local PageAim = MakePage("Aimbot")
local PagePlayer = MakePage("Player")
local PageVisual = MakePage("Visual")
PageMain.Visible = true

local function MakeTabBtn(txt, page)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,0,0,38)
    b.BackgroundColor3 = Color3.fromRGB(255,255,255)
    b.Text = txt
    b.TextColor3 = Color3.fromRGB(0,150,255)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.Parent = TabButtons
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,8)
    local s = Instance.new("UIStroke", b); s.Color = Color3.fromRGB(0,200,255); s.Thickness = 1.5
    b.MouseButton1Click:Connect(function()
        for _,v in pairs(Pages:GetChildren()) do if v:IsA("ScrollingFrame") then v.Visible = false end end
        page.Visible = true
    end)
    return b
end
MakeTabBtn("🏠  Principal", PageMain)
MakeTabBtn("👁️  ESP", PageESP)
MakeTabBtn("🎯  Aimbot", PageAim)
MakeTabBtn("🏃  Player", PagePlayer)
MakeTabBtn("🎨  Visual / Cor", PageVisual)

local function MakeToggle(parent, txt, default, callback)
    local f = Instance.new("Frame"); f.Size = UDim2.new(1,0,0,36); f.BackgroundColor3 = Color3.fromRGB(255,255,255); f.Parent = parent
    Instance.new("UICorner", f).CornerRadius = UDim.new(0,8)
    local st = Instance.new("UIStroke", f); st.Color = Color3.fromRGB(0,200,255); st.Thickness = 1
    local l = Instance.new("TextLabel"); l.Size = UDim2.new(1,-60,1,0); l.Position = UDim2.new(0,10,0,0); l.BackgroundTransparency = 1; l.Text = txt; l.TextColor3 = Color3.fromRGB(40,40,40); l.Font = Enum.Font.GothamBold; l.TextSize = 13; l.TextXAlignment = Enum.TextXAlignment.Left; l.Parent = f
    local btn = Instance.new("TextButton"); btn.Size = UDim2.new(0,45,0,22); btn.Position = UDim2.new(1,-55,0.5,-11); btn.Text = default and "ON" or "OFF"; btn.BackgroundColor3 = default and Color3.fromRGB(0,200,100) or Color3.fromRGB(180,180,180); btn.TextColor3 = Color3.fromRGB(255,255,255); btn.Font = Enum.Font.GothamBold; btn.TextSize = 12; btn.Parent = f
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0,10)
    local on = default
    btn.MouseButton1Click:Connect(function() on = not on; btn.Text = on and "ON" or "OFF"; btn.BackgroundColor3 = on and Color3.fromRGB(0,200,100) or Color3.fromRGB(180,180,180); callback(on) end)
end

local function MakeSlider(parent, txt, min, max, default, callback)
    local f = Instance.new("Frame"); f.Size = UDim2.new(1,0,0,50); f.BackgroundColor3 = Color3.fromRGB(255,255,255); f.Parent = parent
    Instance.new("UICorner", f).CornerRadius = UDim.new(0,8)
    local st = Instance.new("UIStroke", f); st.Color = Color3.fromRGB(0,200,255); st.Thickness = 1
    local l = Instance.new("TextLabel"); l.Size = UDim2.new(1,0,0,22); l.Position = UDim2.new(0,10,0,2); l.BackgroundTransparency = 1; l.Text = txt.." : "..default; l.TextColor3 = Color3.fromRGB(40,40,40); l.Font = Enum.Font.GothamBold; l.TextSize = 13; l.TextXAlignment = Enum.TextXAlignment.Left; l.Parent = f
    local bar = Instance.new("TextButton"); bar.Size = UDim2.new(1,-20,0,12); bar.Position = UDim2.new(0,10,0,30); bar.BackgroundColor3 = Color3.fromRGB(230,230,230); bar.Text = ""; bar.Parent = f
    Instance.new("UICorner", bar).CornerRadius = UDim.new(0,6)
    local fill = Instance.new("Frame"); fill.Size = UDim2.new((default-min)/(max-min),0,1,0); fill.BackgroundColor3 = Color3.fromRGB(0,200,255); fill.Parent = bar
    Instance.new("UICorner", fill).CornerRadius = UDim.new(0,6)
    bar.MouseButton1Click:Connect(function()
        local m = UserInputService:GetMouseLocation()
        local pct = math.clamp((m.X - bar.AbsolutePosition.X)/bar.AbsoluteSize.X, 0, 1)
        local val = math.floor(min + (max-min)*pct)
        fill.Size = UDim2.new(pct,0,1,0); l.Text = txt.." : "..val; callback(val)
    end)
end

--// ABA PRINCIPAL
MakeToggle(PageMain, "Auto Pegar Arma", C.AutoGrabGun, function(v) C.AutoGrabGun = v end)
MakeToggle(PageMain, "Teleportar p/ Arma", C.TeleportGun, function(v) C.TeleportGun = v end)
MakeToggle(PageMain, "Coletar Moedas (Auto)", false, function(v) C.AutoCoin = v end)
MakeToggle(PageMain, "Ver Papel (Inocente)", false, function(v) C.ShowRole = v end)

--// ABA ESP
MakeToggle(PageESP, "ESP Sherife", C.ESP_Sheriff, function(v) C.ESP_Sheriff = v end)
MakeToggle(PageESP, "ESP Assassino", C.ESP_Murderer, function(v) C.ESP_Murderer = v end)
MakeToggle(PageESP, "ESP Players", C.ESP_Players, function(v) C.ESP_Players = v end)
MakeToggle(PageESP, "ESP Caixa / Nome", true, function(v) C.ESP_Name = v end)
MakeToggle(PageESP, "ESP Através da Parede", true, function(v) C.ESP_Wall = v end)

--// ABA AIMBOT
MakeToggle(PageAim, "Aimbot ON/OFF", C.Aimbot, function(v) C.Aimbot = v end)
MakeToggle(PageAim, "Mostrar FOV", C.ShowFOV, function(v) C.ShowFOV = v end)
MakeSlider(PageAim, "Aim FOV", 20, 400, C.AimFOV, function(v) C.AimFOV = v end)
MakeToggle(PageAim, "Aim só no Assassino", true, function(v) C.AimTarget = v and "Murderer" or "All" end)
MakeToggle(PageAim, "Aim Suave (Smooth)", true, function(v) C.Smooth = v end)

--// ABA PLAYER
MakeToggle(PagePlayer, "Speed", C.Speed, function(v) C.Speed = v end)
MakeSlider(PagePlayer, "Velocidade", 16, 120, C.SpeedValue, function(v) C.SpeedValue = v end)
MakeToggle(PagePlayer, "Pulo Alto", C.Jump, function(v) C.Jump = v end)
MakeToggle(PagePlayer, "Noclip", C.NoClip, function(v) C.NoClip = v end)
MakeToggle(PagePlayer, "Invisível (Fake)", false, function(v) C.Invisible = v end)

--// ABA VISUAL / CORES
local function ThemeBtn(txt, menuC, borderC)
    local b = Instance.new("TextButton"); b.Size = UDim2.new(1,0,0,36); b.BackgroundColor3 = menuC; b.Text = txt; b.TextColor3 = Color3.fromRGB(30,30,30); b.Font = Enum.Font.GothamBold; b.TextSize = 13; b.Parent = PageVisual
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,8)
    local s = Instance.new("UIStroke", b); s.Color = borderC; s.Thickness = 2
    b.MouseButton1Click:Connect(function()
        Main.BackgroundColor3 = menuC; MainStroke.Color = borderC; FloatStroke.Color = borderC; FloatBtn.TextColor3 = borderC
        for _,v in pairs(Main:GetDescendants()) do if v:IsA("UIStroke") then v.Color = borderC end end
    end)
end
ThemeBtn("⚪ Branco Neon + Azul Claro", Color3.fromRGB(255,255,255), Color3.fromRGB(0,200,255))
ThemeBtn("🔴 Vermelho Neon", Color3.fromRGB(255,255,255), Color3.fromRGB(255,0,80))
ThemeBtn("🟣 Roxo Neon", Color3.fromRGB(255,255,255), Color3.fromRGB(180,0,255))
ThemeBtn("🟢 Verde Neon", Color3.fromRGB(255,255,255), Color3.fromRGB(0,255,120))
ThemeBtn("⚫ Preto Neon Azul", Color3.fromRGB(20,20,20), Color3.fromRGB(0,200,255))
ThemeBtn("🌸 Rosa Neon", Color3.fromRGB(255,255,255), Color3.fromRGB(255,0,180))

--// ABRIR / FECHAR
local open = true
local function ToggleMenu()
    open = not open
    Main.Visible = open
end
FloatBtn.MouseButton1Click:Connect(ToggleMenu)
CloseBtn.MouseButton1Click:Connect(ToggleMenu)

--// FOV CIRCLE
local FOVCircle = Drawing.new("Circle")
FOVCircle.Thickness = 2
FOVCircle.Color = Color3.fromRGB(0,200,255)
FOVCircle.Filled = false
FOVCircle.Transparency = 1

--// ESP SYSTEM
local function IsMurderer(plr)
    local bp = plr:FindFirstChild("Backpack")
    if bp and (bp:FindFirstChild("Knife") or bp:FindFirstChild("KnifeScript")) then return true end
    local char = plr.Character
    if char and char:FindFirstChild("Knife") then return true end
    return false
end
local function IsSheriff(plr)
    local bp = plr:FindFirstChild("Backpack")
    if bp and bp:FindFirstChild("Gun") then return true end
    local char = plr.Character
    if char and char:FindFirstChild("Gun") then return true end
    return false
end

local highlights = {}
RunService.RenderStepped:Connect(function()
    -- FOV
    FOVCircle.Position = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
    FOVCircle.Radius = C.AimFOV
    FOVCircle.Visible = C.ShowFOV and C.Aimbot

    for _,plr in pairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local isMur = IsMurderer(plr)
            local isShe = IsSheriff(plr)
            local show = false
            local col = C.Color_Player
            local label = plr.Name
            if isMur and C.ESP_Murderer then show = true; col = C.Color_Murderer; label = "🔪 ASSASSINO | "..plr.Name
            elseif isShe and C.ESP_Sheriff then show = true; col = C.Color_Sheriff; label = "🔫 SHERIFF | "..plr.Name
            elseif C.ESP_Players then show = true; col = C.Color_Player; label = "👤 "..plr.Name end

            if not highlights[plr] then
                local h = Instance.new("Highlight"); h.FillTransparency = 0.6; h.OutlineTransparency = 0; h.Parent = plr.Character
                local bill = Instance.new("BillboardGui"); bill.Size = UDim2.new(0,200,0,30); bill.AlwaysOnTop = true; bill.Parent = plr.Character
                local tl = Instance.new("TextLabel"); tl.Size = UDim2.new(1,0,1,0); tl.BackgroundTransparency = 1; tl.TextScaled = true; tl.Font = Enum.Font.GothamBlack; tl.Parent = bill
                highlights[plr] = {h=h, bill=bill, tl=tl}
            end
            local d = highlights[plr]
            d.h.Parent = plr.Character
            d.h.Enabled = show
            d.h.FillColor = col; d.h.OutlineColor = col
            d.bill.Adornee = plr.Character:FindFirstChild("Head")
            d.bill.Enabled = show
            d.tl.Text = label; d.tl.TextColor3 = col
        end
    end

    -- AIMBOT
    if C.Aimbot then
        local closest, dist = nil, C.AimFOV
        for _,plr in pairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("Head") then
                if C.AimTarget == "Murderer" and not IsMurderer(plr) then continue end
                local pos, onScreen = Camera:WorldToViewportPoint(plr.Character.Head.Position)
                if onScreen then
                    local m = Vector2.new(pos.X, pos.Y) - Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
                    if m.Magnitude < dist then dist = m.Magnitude; closest = plr end
                end
            end
        end
        if closest and closest.Character then
            Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, closest.Character.Head.Position)
        end
    end

    -- SPEED / JUMP
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        local hum = LocalPlayer.Character.Humanoid
        hum.WalkSpeed = C.Speed and C.SpeedValue or 16
        hum.JumpPower = C.Jump and 100 or 50
    end
end)

print("ZAYON HUB CARREGADO!")
