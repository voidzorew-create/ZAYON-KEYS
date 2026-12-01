-- // ZAYON HUB | Murder Mystery 2 | v1.0 - NIVEL 1 BILHAO
-- // By ZAYON

getgenv().ZAYON = getgenv().ZAYON or {}
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- // CONFIG
local Config = {
    ESP = {Enabled = false, Sheriff = true, Murderer = true, Players = false, ColorSheriff = Color3.fromRGB(0,170,255), ColorMurderer = Color3.fromRGB(255,0,0), ColorPlayer = Color3.fromRGB(255,255,255)},
    Aimbot = {Enabled = false, FOV = 120, ShowFOV = true, Target = "Murderer", Smoothness = 1},
    Player = {Speed = false, SpeedValue = 32, InfJump = false, Invisible = false, Noclip = false},
    Farm = {AutoFarm = false},
    Sheriff = {AutoShoot = false, AimGun = false},
    Murderer = {KillAura = false, AuraRange = 15, SpeedBoost = false},
    MenuOpen = true
}

-- // GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ZAYON_HUB"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = game:GetService("CoreGui")

-- BOLINHA FLUTUANTE
local FloatBtn = Instance.new("TextButton")
FloatBtn.Size = UDim2.new(0,55,0,55)
FloatBtn.Position = UDim2.new(0,20,0.5,0)
FloatBtn.BackgroundColor3 = Color3.fromRGB(0,0,0)
FloatBtn.Text = "Z"
FloatBtn.TextColor3 = Color3.fromRGB(255,0,0)
FloatBtn.Font = Enum.Font.GothamBlack
FloatBtn.TextSize = 24
FloatBtn.Parent = ScreenGui
local FloatCorner = Instance.new("UICorner"); FloatCorner.CornerRadius = UDim.new(1,0); FloatCorner.Parent = FloatBtn
local FloatStroke = Instance.new("UIStroke"); FloatStroke.Color = Color3.fromRGB(255,0,0); FloatStroke.Thickness = 2; FloatStroke.Parent = FloatBtn
FloatStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

-- Arrastar bolinha
local dragging, dragStart, startPos
FloatBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true; dragStart = input.Position; startPos = FloatBtn.Position
        input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        FloatBtn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- MENU PRINCIPAL
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0,560,0,360)
Main.Position = UDim2.new(0.5,-280,0.5,-180)
Main.BackgroundColor3 = Color3.fromRGB(5,5,5)
Main.BorderSizePixel = 0
Main.Visible = true
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0,12)
local MainStroke = Instance.new("UIStroke"); MainStroke.Color = Color3.fromRGB(255,0,0); MainStroke.Thickness = 2; MainStroke.Parent = Main

-- Topo
local Top = Instance.new("Frame"); Top.Size = UDim2.new(1,0,0,45); Top.BackgroundColor3 = Color3.fromRGB(10,0,0); Top.BorderSizePixel = 0; Top.Parent = Main
Instance.new("UICorner", Top).CornerRadius = UDim.new(0,12)
local Title = Instance.new("TextLabel"); Title.Size = UDim2.new(1,-60,1,0); Title.Position = UDim2.new(0,15,0,0); Title.BackgroundTransparency = 1; Title.Text = "ZAYON  HUB  •  MM2"; Title.TextColor3 = Color3.fromRGB(255,0,0); Title.Font = Enum.Font.GothamBlack; Title.TextSize = 18; Title.TextXAlignment = Enum.TextXAlignment.Left; Title.Parent = Top
local CloseBtn = Instance.new("TextButton"); CloseBtn.Size = UDim2.new(0,30,0,30); CloseBtn.Position = UDim2.new(1,-38,0,7); CloseBtn.BackgroundColor3 = Color3.fromRGB(255,0,0); CloseBtn.Text = "X"; CloseBtn.TextColor3 = Color3.new(1,1,1); CloseBtn.Font = Enum.Font.GothamBold; CloseBtn.TextSize = 14; CloseBtn.Parent = Top; Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0,8)

-- Arrastar menu
local mDrag, mStart, mPos
Top.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then mDrag=true; mStart=i.Position; mPos=Main.Position end end)
UserInputService.InputChanged:Connect(function(i) if mDrag and i.UserInputType==Enum.UserInputType.MouseMovement then local d=i.Position-mStart; Main.Position=UDim2.new(mPos.X.Scale,mPos.X.Offset+d.X,mPos.Y.Scale,mPos.Y.Offset+d.Y) end end)
UserInputService.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then mDrag=false end end)

-- ABAS LATERAIS
local TabsFrame = Instance.new("Frame"); TabsFrame.Size = UDim2.new(0,130,1,-55); TabsFrame.Position = UDim2.new(0,10,0,50); TabsFrame.BackgroundColor3 = Color3.fromRGB(12,12,12); TabsFrame.BorderSizePixel=0; TabsFrame.Parent = Main; Instance.new("UICorner", TabsFrame).CornerRadius = UDim.new(0,10)
local Content = Instance.new("Frame"); Content.Size = UDim2.new(1,-155,1,-55); Content.Position = UDim2.new(0,145,0,50); Content.BackgroundColor3 = Color3.fromRGB(12,12,12); Content.BorderSizePixel=0; Content.Parent = Main; Instance.new("UICorner", Content).CornerRadius = UDim.new(0,10)

local Pages = {}
local function CreatePage(name)
    local f = Instance.new("ScrollingFrame"); f.Size=UDim2.new(1,-10,1,-10); f.Position=UDim2.new(0,5,0,5); f.BackgroundTransparency=1; f.ScrollBarThickness=3; f.ScrollBarImageColor3=Color3.fromRGB(255,0,0); f.CanvasSize=UDim2.new(0,0,0,0); f.AutomaticCanvasSize=Enum.AutomaticSize.Y; f.Visible=false; f.Parent=Content
    local layout = Instance.new("UIListLayout"); layout.Padding=UDim.new(0,6); layout.Parent=f
    Pages[name]=f; return f
end
local ESPPage = CreatePage("ESP"); local AimPage = CreatePage("AIMBOT"); local PlayerPage = CreatePage("PLAYER"); local FarmPage = CreatePage("FARM"); local SheriffPage = CreatePage("SHERIFF"); local MurdererPage = CreatePage("MURDERER")
local function ShowPage(name) for k,v in pairs(Pages) do v.Visible=(k==name) end end

local function TabBtn(name, y)
    local b = Instance.new("TextButton"); b.Size=UDim2.new(1,-16,0,38); b.Position=UDim2.new(0,8,0,y); b.BackgroundColor3=Color3.fromRGB(20,20,20); b.Text=name; b.TextColor3=Color3.fromRGB(255,255,255); b.Font=Enum.Font.GothamBold; b.TextSize=12; b.Parent=TabsFrame; Instance.new("UICorner", b).CornerRadius=UDim.new(0,8)
    local s=Instance.new("UIStroke"); s.Color=Color3.fromRGB(255,0,0); s.Thickness=1; s.Transparency=0.7; s.Parent=b
    b.MouseButton1Click:Connect(function() ShowPage(name) for _,o in pairs(TabsFrame:GetChildren()) do if o:IsA("TextButton") then o.BackgroundColor3=Color3.fromRGB(20,20,20) end end b.BackgroundColor3=Color3.fromRGB(255,0,0) end)
    return b
end
TabBtn("ESP", 10); TabBtn("AIMBOT", 54); TabBtn("PLAYER", 98); TabBtn("FARM", 142); TabBtn("SHERIFF", 186); TabBtn("MURDERER", 230)
ShowPage("ESP")

-- COMPONENTES
local function Toggle(parent, text, default, callback)
    local f = Instance.new("Frame"); f.Size=UDim2.new(1,0,0,36); f.BackgroundColor3=Color3.fromRGB(18,18,18); f.BorderSizePixel=0; f.Parent=parent; Instance.new("UICorner", f).CornerRadius=UDim.new(0,8)
    local l = Instance.new("TextLabel"); l.Size=UDim2.new(1,-70,1,0); l.Position=UDim2.new(0,10,0,0); l.BackgroundTransparency=1; l.Text=text; l.TextColor3=Color3.new(1,1,1); l.Font=Enum.Font.Gotham; l.TextSize=13; l.TextXAlignment=Enum.TextXAlignment.Left; l.Parent=f
    local btn = Instance.new("TextButton"); btn.Size=UDim2.new(0,45,0,22); btn.Position=UDim2.new(1,-55,0.5,-11); btn.BackgroundColor3=default and Color3.fromRGB(255,0,0) or Color3.fromRGB(60,60,60); btn.Text=""; btn.Parent=f; Instance.new("UICorner", btn).CornerRadius=UDim.new(1,0)
    local state=default
    btn.MouseButton1Click:Connect(function() state=not state; btn.BackgroundColor3=state and Color3.fromRGB(255,0,0) or Color3.fromRGB(60,60,60); callback(state) end)
    return f
end
local function Slider(parent, text, min, max, default, callback)
    local f = Instance.new("Frame"); f.Size=UDim2.new(1,0,0,45); f.BackgroundColor3=Color3.fromRGB(18,18,18); f.BorderSizePixel=0; f.Parent=parent; Instance.new("UICorner", f).CornerRadius=UDim.new(0,8)
    local l = Instance.new("TextLabel"); l.Size=UDim2.new(1,0,0,20); l.Position=UDim2.new(0,10,0,2); l.BackgroundTransparency=1; l.Text=text..": "..default; l.TextColor3=Color3.new(1,1,1); l.Font=Enum.Font.Gotham; l.TextSize=12; l.TextXAlignment=Enum.TextXAlignment.Left; l.Parent=f
    local bar = Instance.new("TextButton"); bar.Size=UDim2.new(1,-20,0,8); bar.Position=UDim2.new(0,10,0,30); bar.BackgroundColor3=Color3.fromRGB(50,50,50); bar.Text=""; bar.Parent=f; Instance.new("UICorner", bar).CornerRadius=UDim.new(1,0)
    local fill = Instance.new("Frame"); fill.Size=UDim2.new((default-min)/(max-min),0,1,0); fill.BackgroundColor3=Color3.fromRGB(255,0,0); fill.BorderSizePixel=0; fill.Parent=bar; Instance.new("UICorner", fill).CornerRadius=UDim.new(1,0)
    bar.MouseButton1Click:Connect(function()
        local x = math.clamp((UserInputService:GetMouseLocation().X - bar.AbsolutePosition.X)/bar.AbsoluteSize.X,0,1)
        local val = math.floor(min + (max-min)*x)
        fill.Size=UDim2.new(x,0,1,0); l.Text=text..": "..val; callback(val)
    end)
end
local function ColorBtn(parent, text, default, callback)
    local colors = {Color3.fromRGB(255,0,0), Color3.fromRGB(0,170,255), Color3.fromRGB(0,255,0), Color3.fromRGB(255,255,0), Color3.fromRGB(255,0,255), Color3.fromRGB(255,255,255)}
    local f = Instance.new("Frame"); f.Size=UDim2.new(1,0,0,36); f.BackgroundColor3=Color3.fromRGB(18,18,18); f.BorderSizePixel=0; f.Parent=parent; Instance.new("UICorner", f).CornerRadius=UDim.new(0,8)
    local l = Instance.new("TextLabel"); l.Size=UDim2.new(0.5,0,1,0); l.Position=UDim2.new(0,10,0,0); l.BackgroundTransparency=1; l.Text=text; l.TextColor3=Color3.new(1,1,1); l.Font=Enum.Font.Gotham; l.TextSize=12; l.TextXAlignment=Enum.TextXAlignment.Left; l.Parent=f
    local idx=1
    local b = Instance.new("TextButton"); b.Size=UDim2.new(0,60,0,22); b.Position=UDim2.new(1,-70,0.5,-11); b.BackgroundColor3=default; b.Text="MUDAR"; b.TextColor3=Color3.new(1,1,1); b.Font=Enum.Font.GothamBold; b.TextSize=10; b.Parent=f; Instance.new("UICorner", b).CornerRadius=UDim.new(0,6)
    b.MouseButton1Click:Connect(function() idx=idx%#colors+1; b.BackgroundColor3=colors[idx]; callback(colors[idx]) end)
end

-- // ABA ESP
Toggle(ESPPage, "ESP Ativado", false, function(v) Config.ESP.Enabled=v end)
Toggle(ESPPage, "ESP Sheriff", true, function(v) Config.ESP.Sheriff=v end)
Toggle(ESPPage, "ESP Murderer", true, function(v) Config.ESP.Murderer=v end)
Toggle(ESPPage, "ESP Players (Inocentes)", false, function(v) Config.ESP.Players=v end)
ColorBtn(ESPPage, "Cor Sheriff", Config.ESP.ColorSheriff, function(c) Config.ESP.ColorSheriff=c end)
ColorBtn(ESPPage, "Cor Murderer", Config.ESP.ColorMurderer, function(c) Config.ESP.ColorMurderer=c end)
ColorBtn(ESPPage, "Cor Players", Config.ESP.ColorPlayer, function(c) Config.ESP.ColorPlayer=c end)

-- // ABA AIMBOT
Toggle(AimPage, "Aimbot Automático", false, function(v) Config.Aimbot.Enabled=v end)
Toggle(AimPage, "Mostrar FOV", true, function(v) Config.Aimbot.ShowFOV=v end)
Slider(AimPage, "Aim FOV", 30, 300, 120, function(v) Config.Aimbot.FOV=v end)
Slider(AimPage, "Suavidade", 1, 10, 1, function(v) Config.Aimbot.Smoothness=v end)

-- // ABA PLAYER
Toggle(PlayerPage, "Velocidade", false, function(v) Config.Player.Speed=v end)
Slider(PlayerPage, "Valor Velocidade", 16, 150, 32, function(v) Config.Player.SpeedValue=v end)
Toggle(PlayerPage, "Infinite Jump", false, function(v) Config.Player.InfJump=v end)
Toggle(PlayerPage, "Invisível", false, function(v) Config.Player.Invisible=v end)
Toggle(PlayerPage, "Noclip", false, function(v) Config.Player.Noclip=v end)

-- // ABA FARM
Toggle(FarmPage, "Auto Farm Moedas", false, function(v) Config.Farm.AutoFarm=v end)

-- // ABA SHERIFF
Toggle(SheriffPage, "Auto Shoot no Murderer", false, function(v) Config.Sheriff.AutoShoot=v end)
Toggle(SheriffPage, "Aim na Arma Automático", false, function(v) Config.Sheriff.AimGun=v end)

-- // ABA MURDERER
Toggle(MurdererPage, "Kill Aura", false, function(v) Config.Murderer.KillAura=v end)
Slider(MurdererPage, "Range Kill Aura", 5, 30, 15, function(v) Config.Murderer.AuraRange=v end)
Toggle(MurdererPage, "Speed Boost Murderer", false, function(v) Config.Murderer.SpeedBoost=v end)

-- ABRIR / FECHAR
local function ToggleMenu()
    Config.MenuOpen = not Config.MenuOpen
    Main.Visible = Config.MenuOpen
end
FloatBtn.MouseButton1Click:Connect(ToggleMenu)
CloseBtn.MouseButton1Click:Connect(ToggleMenu)
UserInputService.InputBegan:Connect(function(i,gp) if not gp and i.KeyCode==Enum.KeyCode.RightShift then ToggleMenu() end end)

-- // LOGICA MM2 - Detectar Sheriff / Murderer
local function GetRole(plr)
    local backpack = plr:FindFirstChild("Backpack")
    local char = plr.Character
    if not backpack and not char then return "Innocent" end
    local hasGun, hasKnife = false, false
    for _,tool in pairs(backpack:GetChildren()) do if tool.Name=="Gun" then hasGun=true end if tool.Name=="Knife" then hasKnife=true end end
    if char then for _,tool in pairs(char:GetChildren()) do if tool.Name=="Gun" then hasGun=true end if tool.Name=="Knife" then hasKnife=true end end end
    if hasKnife then return "Murderer" end
    if hasGun then return "Sheriff" end
    return "Innocent"
end

-- // ESP
local ESPObjects = {}
local function CreateESP(plr, color)
    if ESPObjects[plr] then return end
    local hl = Instance.new("Highlight"); hl.FillColor=color; hl.OutlineColor=color; hl.FillTransparency=0.5; hl.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop; hl.Parent=plr.Character or workspace
    ESPObjects[plr]=hl
    local bill = Instance.new("BillboardGui"); bill.Size=UDim2.new(0,100,0,30); bill.AlwaysOnTop=true; bill.Parent=plr.Character and plr.Character:FindFirstChild("Head")
    local label = Instance.new("TextLabel"); label.Size=UDim2.new(1,0,1,0); label.BackgroundTransparency=1; label.Text=plr.Name.." | "..GetRole(plr); label.TextColor3=color; label.Font=Enum.Font.GothamBold; label.TextSize=12; label.Parent=bill
    ESPObjects[plr.."_bill"]=bill
end
local function ClearESP(plr)
    if ESPObjects[plr] then ESPObjects[plr]:Destroy(); ESPObjects[plr]=nil end
    if ESPObjects[plr.."_bill"] then ESPObjects[plr.."_bill"]:Destroy(); ESPObjects[plr.."_bill"]=nil end
end

-- // FOV CIRCLE
local FOVCircle = Drawing.new("Circle")
FOVCircle.Thickness=2; FOVCircle.NumSides=64; FOVCircle.Filled=false; FOVCircle.Color=Color3.fromRGB(255,0,0)

-- // LOOP PRINCIPAL
RunService.RenderStepped:Connect(function()
    -- FOV
    FOVCircle.Visible = Config.Aimbot.Enabled and Config.Aimbot.ShowFOV
    FOVCircle.Position = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
    FOVCircle.Radius = Config.Aimbot.FOV

    -- ESP Update
    for _,plr in pairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local role = GetRole(plr)
            local show = false; local col = Config.ESP.ColorPlayer
            if role=="Sheriff" and Config.ESP.Sheriff then show=true; col=Config.ESP.ColorSheriff end
            if role=="Murderer" and Config.ESP.Murderer then show=true; col=Config.ESP.ColorMurderer end
            if role=="Innocent" and Config.ESP.Players then show=true; col=Config.ESP.ColorPlayer end
            if Config.ESP.Enabled and show then
                if not ESPObjects[plr] then CreateESP(plr,col) end
                if ESPObjects[plr] then ESPObjects[plr].FillColor=col; ESPObjects[plr].OutlineColor=col end
            else ClearESP(plr) end
        else ClearESP(plr) end
    end

    -- PLAYER
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.WalkSpeed = (Config.Player.Speed or (Config.Murderer.SpeedBoost and GetRole(LocalPlayer)=="Murderer")) and Config.Player.SpeedValue or 16
        if Config.Player.SpeedBoost and GetRole(LocalPlayer)=="Murderer" then hum.WalkSpeed = 45 end
    end

    -- AIMBOT AUTOMATICO - Mira no Murderer se voce for Sheriff, ou no mais proximo se for Murderer
    if Config.Aimbot.Enabled then
        local best, bestDist = nil, Config.Aimbot.FOV
        for _,plr in pairs(Players:GetPlayers()) do
            if plr~=LocalPlayer and plr.Character and plr.Character:FindFirstChild("Head") then
                local role = GetRole(plr)
                local myRole = GetRole(LocalPlayer)
                local isTarget = false
                if myRole=="Sheriff" and role=="Murderer" then isTarget=true end
                if myRole=="Murderer" then isTarget=true end
                if myRole=="Innocent" and role=="Murderer" then isTarget=true end
                if isTarget then
                    local pos, onScreen = Camera:WorldToViewportPoint(plr.Character.Head.Position)
                    if onScreen then
                        local dist = (Vector2.new(pos.X,pos.Y)-Vector2.new(Camera.ViewportSize.X/2,Camera.ViewportSize.Y/2)).Magnitude
                        if dist < bestDist then bestDist=dist; best=plr end
                    end
                end
            end
        end
        if best and best.Character and best.Character:FindFirstChild("Head") then
            local targetPos = best.Character.Head.Position
            local camPos = Camera.CFrame.Position
            local desired = CFrame.lookAt(camPos, targetPos)
            Camera.CFrame = Camera.CFrame:Lerp(desired, 1/Config.Aimbot.Smoothness)
            -- Auto Shoot Sheriff
            if Config.Sheriff.AutoShoot and GetRole(LocalPlayer)=="Sheriff" then
                local tool = char and char:FindFirstChild("Gun")
                if tool then tool:Activate() end
            end
        end
    end

    -- KILL AURA MURDERER
    if Config.Murderer.KillAura and GetRole(LocalPlayer)=="Murderer" and char and char:FindFirstChild("HumanoidRootPart") then
        local knife = char:FindFirstChild("Knife")
        for _,plr in pairs(Players:GetPlayers()) do
            if plr~=LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                if (plr.Character.HumanoidRootPart.Position - char.HumanoidRootPart.Position).Magnitude < Config.Murderer.AuraRange then
                    if knife then knife:Activate() end
                end
            end
        end
    end

    -- AUTO FARM MOEDAS
    if Config.Farm.AutoFarm and char and char:FindFirstChild("HumanoidRootPart") then
        for _,coin in pairs(workspace:GetDescendants()) do
            if coin.Name=="Coin" or coin.Name=="CoinContainer" then
                if coin:IsA("BasePart") then
                    char.HumanoidRootPart.CFrame = coin.CFrame + Vector3.new(0,2,0)
                    task.wait(0.15)
                end
            end
        end
    end

    -- INVISIVEL
    if Config.Player.Invisible and char then
        for _,part in pairs(char:GetDescendants()) do if part:IsA("BasePart") then part.Transparency=1 end if part:IsA("Decal") then part.Transparency=1 end end
    elseif char then
        for _,part in pairs(char:GetDescendants()) do if part:IsA("BasePart") and part.Name~="HumanoidRootPart" then part.Transparency=0 end end
    end
end)

-- INFINITE JUMP
UserInputService.JumpRequest:Connect(function()
    if Config.Player.InfJump and LocalPlayer.Character then
        LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

-- NOCLIP
RunService.Stepped:Connect(function()
    if Config.Player.Noclip and LocalPlayer.Character then
        for _,p in pairs(LocalPlayer.Character:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide=false end end
    end
end)

print("ZAYON HUB CARREGADO - MM2")
