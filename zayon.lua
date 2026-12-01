--// ZAYON HUB V3 | MM2 | MEGA
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

getgenv().ZAYON = getgenv().ZAYON or {
    ESP_Sheriff=true, ESP_Murderer=true, ESP_Players=true, ESP_Gun=true, ESP_Name=true, ESP_Dist=true, ESP_Health=true, ESP_Tracer=false, ESP_Box=true,
    Color_Sheriff=Color3.fromRGB(0,150,255), Color_Murderer=Color3.fromRGB(255,0,0), Color_Player=Color3.fromRGB(255,255,255), Color_Gun=Color3.fromRGB(255,255,0),
    Aimbot=false, AimFOV=120, AimTarget="Murderer", ShowFOV=true, Smooth=0.25, AimPart="Head", Prediction=0.12, WallCheck=false, AimKey=false,
    Speed=false, SpeedValue=32, Jump=false, Fly=false, InfJump=false, Noclip=false, NoClipKey=false,
    AutoGrabGun=false, TeleportGun=false, AutoCoin=false, ShowRole=true,
    SheriffAim=false, SheriffAutoShoot=false, SheriffTeleport=false, SheriffSpeed=false,
    MurdererAura=false, MurdererSpeed=false, MurdererTeleport=false, MurdererInvisible=false, KillAll=false,
}
local C = getgenv().ZAYON
if game.CoreGui:FindFirstChild("ZAYON_HUB") then game.CoreGui.ZAYON_HUB:Destroy() end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name="ZAYON_HUB"; ScreenGui.ResetOnSpawn=false; ScreenGui.Parent=game.CoreGui; ScreenGui.IgnoreGuiInset=true

-- BOLA Z
local FloatBtn = Instance.new("TextButton")
FloatBtn.Size=UDim2.new(0,55,0,55); FloatBtn.Position=UDim2.new(0,20,0.4,0)
FloatBtn.BackgroundColor3=Color3.fromRGB(255,255,255); FloatBtn.Text="Z"; FloatBtn.TextColor3=Color3.fromRGB(0,200,255)
FloatBtn.TextSize=30; FloatBtn.Font=Enum.Font.GothamBlack; FloatBtn.TextStrokeTransparency=1; FloatBtn.Parent=ScreenGui
Instance.new("UICorner",FloatBtn).CornerRadius=UDim.new(1,0)
local FloatStroke=Instance.new("UIStroke",FloatBtn); FloatStroke.Color=Color3.fromRGB(0,200,255); FloatStroke.Thickness=3
local dragging,dragInput,dragStart,startPos
FloatBtn.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragging=true; dragStart=i.Position; startPos=FloatBtn.Position end end)
FloatBtn.InputChanged:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch then dragInput=i end end)
UserInputService.InputChanged:Connect(function(i) if i==dragInput and dragging then local d=i.Position-dragStart; FloatBtn.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y) end end)
UserInputService.InputEnded:Connect(function() dragging=false end)

-- MENU
local Main=Instance.new("Frame"); Main.Size=UDim2.new(0,560,0,380); Main.Position=UDim2.new(0.5,-280,0.5,-190); Main.BackgroundColor3=Color3.fromRGB(255,255,255); Main.BorderSizePixel=0; Main.Parent=ScreenGui
Instance.new("UICorner",Main).CornerRadius=UDim.new(0,14)
local MainStroke=Instance.new("UIStroke",Main); MainStroke.Color=Color3.fromRGB(0,200,255); MainStroke.Thickness=3
local Top=Instance.new("Frame"); Top.Size=UDim2.new(1,0,0,45); Top.BackgroundColor3=Color3.fromRGB(245,245,245); Top.BorderSizePixel=0; Top.Parent=Main
Instance.new("UICorner",Top).CornerRadius=UDim.new(0,14)
local Title=Instance.new("TextLabel"); Title.Size=UDim2.new(1,-60,1,0); Title.Position=UDim2.new(0,15,0,0); Title.BackgroundTransparency=1; Title.Text="ZAYON HUB | MM2 - V3"; Title.TextColor3=Color3.fromRGB(0,180,255); Title.TextSize=20; Title.Font=Enum.Font.GothamBlack; Title.TextXAlignment=Enum.TextXAlignment.Left; Title.TextStrokeTransparency=1; Title.Parent=Top
local CloseBtn=Instance.new("TextButton"); CloseBtn.Size=UDim2.new(0,32,0,32); CloseBtn.Position=UDim2.new(1,-40,0,6); CloseBtn.Text="X"; CloseBtn.BackgroundColor3=Color3.fromRGB(255,80,80); CloseBtn.TextColor3=Color3.fromRGB(255,255,255); CloseBtn.Font=Enum.Font.GothamBold; CloseBtn.TextSize=16; CloseBtn.TextStrokeTransparency=1; CloseBtn.BorderSizePixel=0; CloseBtn.Parent=Top
Instance.new("UICorner",CloseBtn).CornerRadius=UDim.new(0,8)

local TabButtons=Instance.new("Frame"); TabButtons.Size=UDim2.new(0,130,1,-60); TabButtons.Position=UDim2.new(0,10,0,55); TabButtons.BackgroundTransparency=1; TabButtons.Parent=Main
local TabLayout=Instance.new("UIListLayout",TabButtons); TabLayout.Padding=UDim.new(0,6)
local Pages=Instance.new("Frame"); Pages.Size=UDim2.new(1,-155,1,-60); Pages.Position=UDim2.new(0,145,0,55); Pages.BackgroundColor3=Color3.fromRGB(248,248,248); Pages.BorderSizePixel=0; Pages.Parent=Main
Instance.new("UICorner",Pages).CornerRadius=UDim.new(0,10)

local function MakePage(name)
    local f=Instance.new("ScrollingFrame"); f.Name=name; f.Size=UDim2.new(1,0,1,0); f.BackgroundTransparency=1; f.ScrollBarThickness=4; f.CanvasSize=UDim2.new(0,0,0,900); f.Visible=false; f.BorderSizePixel=0; f.Parent=Pages
    local l=Instance.new("UIListLayout",f); l.Padding=UDim.new(0,8)
    local p=Instance.new("UIPadding",f); p.PaddingTop=UDim.new(0,10); p.PaddingLeft=UDim.new(0,10); p.PaddingRight=UDim.new(0,10)
    return f
end
local PageMain=MakePage("Main"); local PageESP=MakePage("ESP"); local PageAim=MakePage("Aimbot"); local PagePlayer=MakePage("Player"); local PageSheriff=MakePage("Sheriff"); local PageMurderer=MakePage("Murderer"); local PageVisual=MakePage("Visual")
PageMain.Visible=true

local function MakeTabBtn(txt,page)
    local b=Instance.new("TextButton"); b.Size=UDim2.new(1,0,0,34); b.BackgroundColor3=Color3.fromRGB(255,255,255); b.Text=txt; b.TextColor3=Color3.fromRGB(30,30,30); b.Font=Enum.Font.GothamBold; b.TextSize=13; b.TextStrokeTransparency=1; b.BorderSizePixel=0; b.Parent=TabButtons
    Instance.new("UICorner",b).CornerRadius=UDim.new(0,8)
    local s=Instance.new("UIStroke",b); s.Color=Color3.fromRGB(0,200,255); s.Thickness=1
    b.MouseButton1Click:Connect(function() for _,v in pairs(Pages:GetChildren()) do if v:IsA("ScrollingFrame") then v.Visible=false end end; page.Visible=true end)
end
MakeTabBtn("Principal",PageMain); MakeTabBtn("ESP",PageESP); MakeTabBtn("Aimbot",PageAim); MakeTabBtn("Player",PagePlayer); MakeTabBtn("Sherife",PageSheriff); MakeTabBtn("Assassino",PageMurderer); MakeTabBtn("Visual / Cor",PageVisual)

local function Label(parent,txt)
    local l=Instance.new("TextLabel"); l.Size=UDim2.new(1,0,0,22); l.BackgroundTransparency=1; l.Text=txt; l.TextColor3=Color3.fromRGB(0,150,255); l.Font=Enum.Font.GothamBlack; l.TextSize=14; l.TextXAlignment=Enum.TextXAlignment.Left; l.TextStrokeTransparency=1; l.Parent=parent; return l
end
local function MakeToggle(parent,txt,default,callback)
    local f=Instance.new("Frame"); f.Size=UDim2.new(1,0,0,36); f.BackgroundColor3=Color3.fromRGB(255,255,255); f.BorderSizePixel=0; f.Parent=parent
    Instance.new("UICorner",f).CornerRadius=UDim.new(0,8)
    local l=Instance.new("TextLabel"); l.Size=UDim2.new(1,-60,1,0); l.Position=UDim2.new(0,10,0,0); l.BackgroundTransparency=1; l.Text=txt; l.TextColor3=Color3.fromRGB(30,30,30); l.Font=Enum.Font.GothamBold; l.TextSize=13; l.TextXAlignment=Enum.TextXAlignment.Left; l.TextStrokeTransparency=1; l.Parent=f
    local btn=Instance.new("TextButton"); btn.Size=UDim2.new(0,45,0,22); btn.Position=UDim2.new(1,-55,0.5,-11); btn.Text=default and "ON" or "OFF"; btn.BackgroundColor3=default and Color3.fromRGB(0,200,100) or Color3.fromRGB(180,180,180); btn.TextColor3=Color3.fromRGB(255,255,255); btn.Font=Enum.Font.GothamBold; btn.TextSize=12; btn.TextStrokeTransparency=1; btn.BorderSizePixel=0; btn.Parent=f
    Instance.new("UICorner",btn).CornerRadius=UDim.new(0,10)
    local on=default
    btn.MouseButton1Click:Connect(function() on=not on; btn.Text=on and "ON" or "OFF"; btn.BackgroundColor3=on and Color3.fromRGB(0,200,100) or Color3.fromRGB(180,180,180); callback(on) end)
    return btn
end
local function MakeSlider(parent,txt,min,max,default,callback)
    local f=Instance.new("Frame"); f.Size=UDim2.new(1,0,0,50); f.BackgroundColor3=Color3.fromRGB(255,255,255); f.BorderSizePixel=0; f.Parent=parent
    Instance.new("UICorner",f).CornerRadius=UDim.new(0,8)
    local l=Instance.new("TextLabel"); l.Size=UDim2.new(1,0,0,22); l.Position=UDim2.new(0,10,0,2); l.BackgroundTransparency=1; l.Text=txt.." : "..default; l.TextColor3=Color3.fromRGB(30,30,30); l.Font=Enum.Font.GothamBold; l.TextSize=13; l.TextXAlignment=Enum.TextXAlignment.Left; l.TextStrokeTransparency=1; l.Parent=f
    local bar=Instance.new("TextButton"); bar.Size=UDim2.new(1,-20,0,12); bar.Position=UDim2.new(0,10,0,30); bar.BackgroundColor3=Color3.fromRGB(230,230,230); bar.Text=""; bar.BorderSizePixel=0; bar.Parent=f
    Instance.new("UICorner",bar).CornerRadius=UDim.new(0,6)
    local fill=Instance.new("Frame"); fill.Size=UDim2.new((default-min)/(max-min),0,1,0); fill.BackgroundColor3=Color3.fromRGB(0,200,255); fill.BorderSizePixel=0; fill.Parent=bar
    Instance.new("UICorner",fill).CornerRadius=UDim.new(0,6)
    bar.MouseButton1Click:Connect(function() local m=UserInputService:GetMouseLocation(); local pct=math.clamp((m.X-bar.AbsolutePosition.X)/bar.AbsoluteSize.X,0,1); local val=math.floor(min+(max-min)*pct); fill.Size=UDim2.new(pct,0,1,0); l.Text=txt.." : "..val; callback(val) end)
end
local function MakeButton(parent,txt,callback)
    local b=Instance.new("TextButton"); b.Size=UDim2.new(1,0,0,36); b.BackgroundColor3=Color3.fromRGB(0,200,255); b.Text=txt; b.TextColor3=Color3.fromRGB(255,255,255); b.Font=Enum.Font.GothamBold; b.TextSize=13; b.TextStrokeTransparency=1; b.BorderSizePixel=0; b.Parent=parent
    Instance.new("UICorner",b).CornerRadius=UDim.new(0,8)
    b.MouseButton1Click:Connect(callback)
end
-- CORES ESP
local COLORS = {{"Vermelho",Color3.fromRGB(255,0,0)},{"Azul",Color3.fromRGB(0,150,255)},{"Verde",Color3.fromRGB(0,255,0)},{"Amarelo",Color3.fromRGB(255,255,0)},{"Roxo",Color3.fromRGB(180,0,255)},{"Rosa",Color3.fromRGB(255,0,180)},{"Branco",Color3.fromRGB(255,255,255)},{"Laranja",Color3.fromRGB(255,120,0)},{"Ciano",Color3.fromRGB(0,255,255)}}
local function ColorPicker(parent,txt,current,callback)
    Label(parent,txt)
    local holder=Instance.new("Frame"); holder.Size=UDim2.new(1,0,0,32); holder.BackgroundTransparency=1; holder.Parent=parent
    local lay=Instance.new("UIListLayout",holder); lay.FillDirection=Enum.FillDirection.Horizontal; lay.Padding=UDim.new(0,5)
    for _,c in ipairs(COLORS) do
        local b=Instance.new("TextButton"); b.Size=UDim2.new(0,30,0,30); b.BackgroundColor3=c[2]; b.Text=""; b.BorderSizePixel=0; b.Parent=holder
        Instance.new("UICorner",b).CornerRadius=UDim.new(1,0)
        local s=Instance.new("UIStroke",b); s.Color=Color3.fromRGB(0,0,0); s.Thickness=1
        b.MouseButton1Click:Connect(function() callback(c[2]) end)
    end
end

--// PRINCIPAL
Label(PageMain,"PRINCIPAL")
MakeToggle(PageMain,"Auto Pegar Arma",C.AutoGrabGun,function(v) C.AutoGrabGun=v end)
MakeToggle(PageMain,"Teleportar p/ Arma",C.TeleportGun,function(v) C.TeleportGun=v end)
MakeToggle(PageMain,"Auto Coletar Moedas",C.AutoCoin,function(v) C.AutoCoin=v end)
MakeToggle(PageMain,"Mostrar Meu Papel",C.ShowRole,function(v) C.ShowRole=v end)
MakeButton(PageMain,"Teleportar p/ Arma AGORA",function()
    for _,v in pairs(workspace:GetDescendants()) do if v.Name=="GunDrop" or v.Name=="Gun" and v:IsA("BasePart") then if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then LocalPlayer.Character.HumanoidRootPart.CFrame=v.CFrame end end end
end)
MakeButton(PageMain,"Teleportar p/ Assassino",function()
    for _,p in pairs(Players:GetPlayers()) do if p~=LocalPlayer and p.Character and p.Character:FindFirstChild("Knife") then LocalPlayer.Character.HumanoidRootPart.CFrame=p.Character.HumanoidRootPart.CFrame+Vector3.new(0,3,0) end end
end)

--// ESP
Label(PageESP,"ESP - LIGA / DESLIGA")
MakeToggle(PageESP,"ESP Sherife",C.ESP_Sheriff,function(v) C.ESP_Sheriff=v end)
MakeToggle(PageESP,"ESP Assassino",C.ESP_Murderer,function(v) C.ESP_Murderer=v end)
MakeToggle(PageESP,"ESP Players",C.ESP_Players,function(v) C.ESP_Players=v end)
MakeToggle(PageESP,"ESP Arma no Chao",C.ESP_Gun,function(v) C.ESP_Gun=v end)
MakeToggle(PageESP,"ESP Nome",C.ESP_Name,function(v) C.ESP_Name=v end)
MakeToggle(PageESP,"ESP Distancia",C.ESP_Dist,function(v) C.ESP_Dist=v end)
MakeToggle(PageESP,"ESP Vida",C.ESP_Health,function(v) C.ESP_Health=v end)
MakeToggle(PageESP,"ESP Linha / Tracer",C.ESP_Tracer,function(v) C.ESP_Tracer=v end)
Label(PageESP,"CORES DO ESP - CLIQUE NA COR")
ColorPicker(PageESP,"Cor ESP Sherife",C.Color_Sheriff,function(col) C.Color_Sheriff=col end)
ColorPicker(PageESP,"Cor ESP Assassino",C.Color_Murderer,function(col) C.Color_Murderer=col end)
ColorPicker(PageESP,"Cor ESP Players",C.Color_Player,function(col) C.Color_Player=col end)
ColorPicker(PageESP,"Cor ESP Arma",C.Color_Gun,function(col) C.Color_Gun=col end)

--// AIMBOT MELHORADO
Label(PageAim,"AIMBOT MELHORADO")
MakeToggle(PageAim,"Aimbot ON/OFF",C.Aimbot,function(v) C.Aimbot=v end)
MakeToggle(PageAim,"Mostrar FOV",C.ShowFOV,function(v) C.ShowFOV=v end)
MakeToggle(PageAim,"Aim Atraves da Parede",C.WallCheck,function(v) C.WallCheck=v end)
MakeSlider(PageAim,"Aim FOV",20,400,C.AimFOV,function(v) C.AimFOV=v end)
MakeSlider(PageAim,"Suavidade (Smooth)",1,100,25,function(v) C.Smooth=v/100 end)
MakeSlider(PageAim,"Predicao",0,30,12,function(v) C.Prediction=v/100 end)
Label(PageAim,"Alvo do Aimbot:")
MakeButton(PageAim,"Alvo: Assassino",function() C.AimTarget="Murderer" end)
MakeButton(PageAim,"Alvo: Todos",function() C.AimTarget="All" end)
MakeButton(PageAim,"Alvo: Sherife",function() C.AimTarget="Sheriff" end)
Label(PageAim,"Onde Mirar:")
MakeButton(PageAim,"Mirar: Cabeca",function() C.AimPart="Head" end)
MakeButton(PageAim,"Mirar: Corpo",function() C.AimPart="HumanoidRootPart" end)
MakeButton(PageAim,"Mirar: Peito",function() C.AimPart="UpperTorso" end)

--// PLAYER
Label(PagePlayer,"PLAYER")
MakeToggle(PagePlayer,"Speed",C.Speed,function(v) C.Speed=v end)
MakeSlider(PagePlayer,"Velocidade",16,150,C.SpeedValue,function(v) C.SpeedValue=v end)
MakeToggle(PagePlayer,"Pulo Alto",C.Jump,function(v) C.Jump=v end)
MakeToggle(PagePlayer,"Pulo Infinito",C.InfJump,function(v) C.InfJump=v end)
MakeToggle(PagePlayer,"Fly (Voar)",C.Fly,function(v) C.Fly=v end)
MakeToggle(PagePlayer,"Noclip (Atravessar Parede)",C.Noclip,function(v) C.Noclip=v end)
MakeButton(PagePlayer,"Resetar Personagem",function() if LocalPlayer.Character then LocalPlayer.Character.Humanoid.Health=0 end end)

--// SHERIFFE
Label(PageSheriff,"FUNCOES SHERIFE - SO FUNCIONA SE VOCE FOR SHERIFE")
MakeToggle(PageSheriff,"Aimbot de Sherife (Mira no Assassino)",C.SheriffAim,function(v) C.SheriffAim=v; C.Aimbot=v; C.AimTarget="Murderer" end)
MakeToggle(PageSheriff,"Auto Atirar no Assassino",C.SheriffAutoShoot,function(v) C.SheriffAutoShoot=v end)
MakeToggle(PageSheriff,"Speed de Sherife",C.SheriffSpeed,function(v) C.SheriffSpeed=v end)
MakeButton(PageSheriff,"Teleportar p/ Assassino",function()
    for _,p in pairs(Players:GetPlayers()) do if p~=LocalPlayer and p.Character and p.Character:FindFirstChild("Knife") then LocalPlayer.Character.HumanoidRootPart.CFrame=p.Character.HumanoidRootPart.CFrame+Vector3.new(0,2,5) end end
end)
MakeButton(PageSheriff,"Teleportar p/ Arma",function()
    for _,v in pairs(workspace:GetDescendants()) do if v.Name=="GunDrop" and v:IsA("BasePart") then LocalPlayer.Character.HumanoidRootPart.CFrame=v.CFrame end end
end)
MakeButton(PageSheriff,"Ver Quem e Assassino",function()
    for _,p in pairs(Players:GetPlayers()) do if p.Character and p.Character:FindFirstChild("Knife") then game.StarterGui:SetCore("SendNotification",{Title="ZAYON HUB",Text="Assassino: "..p.Name,Duration=5}) end end
end)

--// ASSASSINO
Label(PageMurderer,"FUNCOES ASSASSINO - SO FUNCIONA SE VOCE FOR ASSASSINO")
MakeToggle(PageMurderer,"Kill Aura (Mata perto)",C.MurdererAura,function(v) C.MurdererAura=v end)
MakeToggle(PageMurderer,"Speed de Assassino",C.MurdererSpeed,function(v) C.MurdererSpeed=v end)
MakeToggle(PageMurderer,"Invisivel Fake",C.MurdererInvisible,function(v) C.MurdererInvisible=v end)
MakeButton(PageMurderer,"Teleportar p/ Sherife",function()
    for _,p in pairs(Players:GetPlayers()) do if p~=LocalPlayer and p.Character and p.Character:FindFirstChild("Gun") then LocalPlayer.Character.HumanoidRootPart.CFrame=p.Character.HumanoidRootPart.CFrame+Vector3.new(0,0,2) end end
end)
MakeButton(PageMurderer,"Teleportar p/ Player Mais Perto",function()
    local near,nilDist=nil,9999
    for _,p in pairs(Players:GetPlayers()) do if p~=LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then local d=(p.Character.HumanoidRootPart.Position-LocalPlayer.Character.HumanoidRootPart.Position).Magnitude; if d<nilDist then nilDist=d; near=p end end end
    if near then LocalPlayer.Character.HumanoidRootPart.CFrame=near.Character.HumanoidRootPart.CFrame+Vector3.new(0,0,2) end
end)
MakeButton(PageMurderer,"Teleportar p/ Todos (1 por 1)",function()
    for _,p in pairs(Players:GetPlayers()) do if p~=LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then LocalPlayer.Character.HumanoidRootPart.CFrame=p.Character.HumanoidRootPart.CFrame; task.wait(0.5) end end
end)

--// VISUAL
Label(PageVisual,"COR DO MENU")
local function ThemeBtn(txt,borderC)
    local b=Instance.new("TextButton"); b.Size=UDim2.new(1,0,0,36); b.BackgroundColor3=Color3.fromRGB(255,255,255); b.Text=txt; b.TextColor3=Color3.fromRGB(30,30,30); b.Font=Enum.Font.GothamBold; b.TextSize=13; b.TextStrokeTransparency=1; b.BorderSizePixel=0; b.Parent=PageVisual
    Instance.new("UICorner",b).CornerRadius=UDim.new(0,8)
    local s=Instance.new("UIStroke",b); s.Color=borderC; s.Thickness=2
    b.MouseButton1Click:Connect(function() MainStroke.Color=borderC; FloatStroke.Color=borderC; FloatBtn.TextColor3=borderC; Title.TextColor3=borderC end)
end
ThemeBtn("Branco Neon + Azul Claro",Color3.fromRGB(0,200,255))
ThemeBtn("Vermelho Neon",Color3.fromRGB(255,0,80))
ThemeBtn("Roxo Neon",Color3.fromRGB(180,0,255))
ThemeBtn("Verde Neon",Color3.fromRGB(0,255,120))
ThemeBtn("Rosa Neon",Color3.fromRGB(255,0,180))
ThemeBtn("Laranja Neon",Color3.fromRGB(255,120,0))

local open=true
local function ToggleMenu() open=not open; Main.Visible=open end
FloatBtn.MouseButton1Click:Connect(ToggleMenu)
CloseBtn.MouseButton1Click:Connect(ToggleMenu)

local FOVCircle=Drawing.new("Circle"); FOVCircle.Thickness=2; FOVCircle.Color=Color3.fromRGB(0,200,255); FOVCircle.Filled=false
local Tracers={}
local function IsMurderer(plr) local bp=plr:FindFirstChild("Backpack"); if bp and bp:FindFirstChild("Knife") then return true end; local ch=plr.Character; if ch and ch:FindFirstChild("Knife") then return true end; return false end
local function IsSheriff(plr) local bp=plr:FindFirstChild("Backpack"); if bp and bp:FindFirstChild("Gun") then return true end; local ch=plr.Character; if ch and ch:FindFirstChild("Gun") then return true end; return false end

-- FLY / INF JUMP / NOCLIP
local flyBV
UserInputService.JumpRequest:Connect(function() if C.InfJump and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping) end end)

local highlights={}
RunService.RenderStepped:Connect(function()
    FOVCircle.Position=Vector2.new(Camera.ViewportSize.X/2,Camera.ViewportSize.Y/2); FOVCircle.Radius=C.AimFOV; FOVCircle.Visible=C.ShowFOV and (C.Aimbot or C.SheriffAim)
    -- PLAYER
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        local hum=LocalPlayer.Character.Humanoid
        local spd=16
        if C.Speed then spd=C.SpeedValue end
        if C.SheriffSpeed and IsSheriff(LocalPlayer) then spd=45 end
        if C.MurdererSpeed and IsMurderer(LocalPlayer) then spd=45 end
        hum.WalkSpeed=spd; hum.JumpPower=C.Jump and 100 or 50
        if C.Noclip then for _,v in pairs(LocalPlayer.Character:GetDescendants()) do if v:IsA("BasePart") then v.CanCollide=false end end end
        if C.Fly then
            if not flyBV then flyBV=Instance.new("BodyVelocity"); flyBV.MaxForce=Vector3.new(100000,100000,100000); flyBV.Parent=LocalPlayer.Character.HumanoidRootPart end
            local move=Vector3.new(0,0,0)
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then move+=Camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then move-=Camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move+=Vector3.new(0,1,0) end
            flyBV.Velocity=move*50
        elseif flyBV then flyBV:Destroy(); flyBV=nil end
        if C.MurdererInvisible and IsMurderer(LocalPlayer) then for _,v in pairs(LocalPlayer.Character:GetDescendants()) do if v:IsA("BasePart") and v.Name~="HumanoidRootPart" then v.Transparency=0.7 end end end
    end
    -- AUTO COIN / GUN
    if C.AutoCoin and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then for _,v in pairs(workspace:GetDescendants()) do if v.Name=="Coin" and v:IsA("BasePart") then v.CFrame=LocalPlayer.Character.HumanoidRootPart.CFrame end end end
    if C.AutoGrabGun and LocalPlayer.Character then for _,v in pairs(workspace:GetDescendants()) do if v.Name=="GunDrop" and v:IsA("BasePart") then v.CFrame=LocalPlayer.Character.HumanoidRootPart.CFrame end end end
    -- ESP
    for _,plr in pairs(Players:GetPlayers()) do
        if plr~=LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local isMur=IsMurderer(plr); local isShe=IsSheriff(plr); local show=false; local col=C.Color_Player; local label=plr.Name
            if isMur and C.ESP_Murderer then show=true; col=C.Color_Murderer; label="ASSASSINO | "..plr.Name
            elseif isShe and C.ESP_Sheriff then show=true; col=C.Color_Sheriff; label="SHERIFF | "..plr.Name
            elseif C.ESP_Players then show=true; col=C.Color_Player; label=plr.Name end
            if C.ESP_Dist and show then local d=math.floor((plr.Character.HumanoidRootPart.Position-LocalPlayer.Character.HumanoidRootPart.Position).Magnitude); label=label.." ["..d.."m]" end
            if C.ESP_Health and show and plr.Character:FindFirstChild("Humanoid") then label=label.." HP:"..math.floor(plr.Character.Humanoid.Health) end
            if not highlights[plr] then local h=Instance.new("Highlight"); h.FillTransparency=0.6; h.OutlineTransparency=0; h.Parent=plr.Character; local bill=Instance.new("BillboardGui"); bill.Size=UDim2.new(0,220,0,30); bill.AlwaysOnTop=true; bill.Parent=plr.Character; local tl=Instance.new("TextLabel"); tl.Size=UDim2.new(1,0,1,0); tl.BackgroundTransparency=1; tl.TextScaled=true; tl.Font=Enum.Font.GothamBlack; tl.TextStrokeTransparency=1; tl.Parent=bill; highlights[plr]={h=h,bill=bill,tl=tl} end
            local d=highlights[plr]; d.h.Parent=plr.Character; d.h.Enabled=show; d.h.FillColor=col; d.h.OutlineColor=col; d.bill.Adornee=plr.Character:FindFirstChild("Head"); d.bill.Enabled=show and C.ESP_Name; d.tl.Text=label; d.tl.TextColor3=col
            -- TRACER
            if not Tracers[plr] then local line=Drawing.new("Line"); line.Thickness=1; Tracers[plr]=line end
            local line=Tracers[plr]
            if C.ESP_Tracer and show then local pos,on=Camera:WorldToViewportPoint(plr.Character.HumanoidRootPart.Position); line.Visible=on; line.From=Vector2.new(Camera.ViewportSize.X/2,Camera.ViewportSize.Y); line.To=Vector2.new(pos.X,pos.Y); line.Color=col else line.Visible=false end
        end
    end
    -- AIMBOT MELHORADO COM SMOOTH + PREDICAO
    local aimActive=C.Aimbot or C.SheriffAim
    if aimActive then
        local closest,dist=nil,C.AimFOV
        for _,plr in pairs(Players:GetPlayers()) do
            if plr~=LocalPlayer and plr.Character and plr.Character:FindFirstChild("Head") then
                if C.AimTarget=="Murderer" and not IsMurderer(plr) then continue end
                if C.AimTarget=="Sheriff" and not IsSheriff(plr) then continue end
                local part=plr.Character:FindFirstChild(C.AimPart) or plr.Character.Head
                local predict=part.Position + (plr.Character.HumanoidRootPart.Velocity * C.Prediction)
                local pos,onScreen=Camera:WorldToViewportPoint(predict)
                if onScreen then
                    if C.WallCheck then local ray=workspace:Raycast(Camera.CFrame.Position, predict-Camera.CFrame.Position, RaycastParams.new()) if ray and ray.Instance and not ray.Instance:IsDescendantOf(plr.Character) then continue end end
                    local m=Vector2.new(pos.X,pos.Y)-Vector2.new(Camera.ViewportSize.X/2,Camera.ViewportSize.Y/2)
                    if m.Magnitude<dist then dist=m.Magnitude; closest={plr=plr,pos=predict} end
                end
            end
        end
        if closest then
            local targetCF=CFrame.lookAt(Camera.CFrame.Position, closest.pos)
            Camera.CFrame=Camera.CFrame:Lerp(targetCF, C.Smooth)
            if C.SheriffAutoShoot and IsSheriff(LocalPlayer) then mouse1click() end
        end
    end
    -- KILL AURA ASSASSINO
    if C.MurdererAura and IsMurderer(LocalPlayer) and LocalPlayer.Character then
        for _,p in pairs(Players:GetPlayers()) do if p~=LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then local d=(p.Character.HumanoidRootPart.Position-LocalPlayer.Character.HumanoidRootPart.Position).Magnitude; if d<12 then LocalPlayer.Character.HumanoidRootPart.CFrame=p.Character.HumanoidRootPart.CFrame+Vector3.new(0,0,1); mouse1click() end end end
    end
end)
print("ZAYON HUB V3 CARREGADO!")
