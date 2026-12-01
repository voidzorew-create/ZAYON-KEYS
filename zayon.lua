--// ZAYON HUB V5 PREMIUM | SEM GOD MODE | INVISIVEL
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

getgenv().ZAYON = getgenv().ZAYON or {
    ESP_Sheriff=true, ESP_Murderer=true, ESP_Players=true, ESP_Gun=true, ESP_Name=true, ESP_Dist=true, ESP_Health=true, ESP_Tracer=true, ESP_Chams=true, ESP_Role=true,
    Color_Sheriff=Color3.fromRGB(0,150,255), Color_Murderer=Color3.fromRGB(255,0,0), Color_Player=Color3.fromRGB(255,255,255), Color_Gun=Color3.fromRGB(255,255,0), Color_Innocent=Color3.fromRGB(0,255,100),
    Aimbot=false, SilentAim=false, Triggerbot=false, AimFOV=120, AimTarget="Murderer", ShowFOV=true, Smooth=0.30, AimPart="Head", Prediction=0.14, WallCheck=true, AimThroughWall=false, FOVColor=Color3.fromRGB(0,200,255),
    Speed=false, SpeedValue=32, Jump=false, Fly=false, FlySpeed=50, InfJump=false, Noclip=false, FakeLag=false, AntiAFK=true,
    Invisible=false, InvisibleMurderer=false, InvisibleSheriff=false, InvisibleWhenIdle=false, InvisibleLevel=1,
    AutoGrabGun=false, AutoCoin=false, AutoFarm=false, AutoWin=false, ShowRole=true,
    SheriffAim=false, SheriffAutoShoot=false, SheriffSpeed=false, SheriffInvisible=false,
    MurdererAura=false, MurdererSpeed=false, MurdererKillAll=false, MurdererInvisible=false, MurdererNoCooldown=false, MurdererSilentKill=false,
}
local C = getgenv().ZAYON
if game.CoreGui:FindFirstChild("ZAYON_HUB") then game.CoreGui.ZAYON_HUB:Destroy() end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name="ZAYON_HUB"; ScreenGui.ResetOnSpawn=false; ScreenGui.Parent=game.CoreGui; ScreenGui.IgnoreGuiInset=true

local FloatBtn = Instance.new("TextButton")
FloatBtn.Size=UDim2.new(0,60,0,60); FloatBtn.Position=UDim2.new(0,20,0.4,0)
FloatBtn.BackgroundColor3=Color3.fromRGB(255,255,255); FloatBtn.Text="Z"; FloatBtn.TextColor3=Color3.fromRGB(0,200,255)
FloatBtn.TextSize=32; FloatBtn.Font=Enum.Font.GothamBlack; FloatBtn.TextStrokeTransparency=1; FloatBtn.Parent=ScreenGui
Instance.new("UICorner",FloatBtn).CornerRadius=UDim.new(1,0)
local FloatStroke=Instance.new("UIStroke",FloatBtn); FloatStroke.Color=Color3.fromRGB(0,200,255); FloatStroke.Thickness=3
local dragging,dragInput,dragStart,startPos
FloatBtn.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragging=true; dragStart=i.Position; startPos=FloatBtn.Position end end)
FloatBtn.InputChanged:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch then dragInput=i end end)
UserInputService.InputChanged:Connect(function(i) if i==dragInput and dragging then local d=i.Position-dragStart; FloatBtn.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y) end end)
UserInputService.InputEnded:Connect(function() dragging=false end)

local Main=Instance.new("Frame"); Main.Size=UDim2.new(0,600,0,420); Main.Position=UDim2.new(0.5,-300,0.5,-210); Main.BackgroundColor3=Color3.fromRGB(255,255,255); Main.BorderSizePixel=0; Main.Parent=ScreenGui
Instance.new("UICorner",Main).CornerRadius=UDim.new(0,16)
local MainStroke=Instance.new("UIStroke",Main); MainStroke.Color=Color3.fromRGB(0,200,255); MainStroke.Thickness=3
local Top=Instance.new("Frame"); Top.Size=UDim2.new(1,0,0,50); Top.BackgroundColor3=Color3.fromRGB(240,250,255); Top.BorderSizePixel=0; Top.Parent=Main
Instance.new("UICorner",Top).CornerRadius=UDim.new(0,16)
local Title=Instance.new("TextLabel"); Title.Size=UDim2.new(1,-120,1,0); Title.Position=UDim2.new(0,15,0,0); Title.BackgroundTransparency=1; Title.Text="ZAYON HUB | MM2 - V5 INVISIVEL"; Title.TextColor3=Color3.fromRGB(0,180,255); Title.TextSize=19; Title.Font=Enum.Font.GothamBlack; Title.TextXAlignment=Enum.TextXAlignment.Left; Title.TextStrokeTransparency=1; Title.Parent=Top
local Status=Instance.new("TextLabel"); Status.Size=UDim2.new(0,100,0,30); Status.Position=UDim2.new(1,-150,0,10); Status.BackgroundColor3=Color3.fromRGB(0,200,100); Status.Text="PREMIUM"; Status.TextColor3=Color3.fromRGB(255,255,255); Status.Font=Enum.Font.GothamBlack; Status.TextSize=11; Status.TextStrokeTransparency=1; Status.Parent=Top
Instance.new("UICorner",Status).CornerRadius=UDim.new(0,10)
local CloseBtn=Instance.new("TextButton"); CloseBtn.Size=UDim2.new(0,32,0,32); CloseBtn.Position=UDim2.new(1,-40,0,9); CloseBtn.Text="X"; CloseBtn.BackgroundColor3=Color3.fromRGB(255,80,80); CloseBtn.TextColor3=Color3.fromRGB(255,255,255); CloseBtn.Font=Enum.Font.GothamBold; CloseBtn.TextSize=16; CloseBtn.TextStrokeTransparency=1; CloseBtn.BorderSizePixel=0; CloseBtn.Parent=Top
Instance.new("UICorner",CloseBtn).CornerRadius=UDim.new(0,8)

local TabButtons=Instance.new("Frame"); TabButtons.Size=UDim2.new(0,135,1,-65); TabButtons.Position=UDim2.new(0,10,0,60); TabButtons.BackgroundTransparency=1; TabButtons.Parent=Main
local TabLayout=Instance.new("UIListLayout",TabButtons); TabLayout.Padding=UDim.new(0,5)
local Pages=Instance.new("Frame"); Pages.Size=UDim2.new(1,-160,1,-65); Pages.Position=UDim2.new(0,150,0,60); Pages.BackgroundColor3=Color3.fromRGB(248,248,248); Pages.BorderSizePixel=0; Pages.Parent=Main
Instance.new("UICorner",Pages).CornerRadius=UDim.new(0,12)

local function MakePage(name)
    local f=Instance.new("ScrollingFrame"); f.Name=name; f.Size=UDim2.new(1,0,1,0); f.BackgroundTransparency=1; f.ScrollBarThickness=4; f.CanvasSize=UDim2.new(0,0,0,1300); f.Visible=false; f.BorderSizePixel=0; f.Parent=Pages
    local l=Instance.new("UIListLayout",f); l.Padding=UDim.new(0,8)
    local p=Instance.new("UIPadding",f); p.PaddingTop=UDim.new(0,10); p.PaddingLeft=UDim.new(0,10); p.PaddingRight=UDim.new(0,10)
    return f
end
local PageMain=MakePage("Main"); local PageESP=MakePage("ESP"); local PageAim=MakePage("Aimbot"); local PagePlayer=MakePage("Player"); local PageSheriff=MakePage("Sheriff"); local PageMurderer=MakePage("Murderer"); local PageFarm=MakePage("Farm"); local PageTP=MakePage("TP"); local PageMisc=MakePage("Misc"); local PageVisual=MakePage("Visual")
PageMain.Visible=true
local function MakeTabBtn(txt,page)
    local b=Instance.new("TextButton"); b.Size=UDim2.new(1,0,0,32); b.BackgroundColor3=Color3.fromRGB(255,255,255); b.Text=txt; b.TextColor3=Color3.fromRGB(30,30,30); b.Font=Enum.Font.GothamBold; b.TextSize=12; b.TextStrokeTransparency=1; b.BorderSizePixel=0; b.Parent=TabButtons
    Instance.new("UICorner",b).CornerRadius=UDim.new(0,8)
    local s=Instance.new("UIStroke",b); s.Color=Color3.fromRGB(0,200,255); s.Thickness=1
    b.MouseButton1Click:Connect(function() for _,v in pairs(Pages:GetChildren()) do if v:IsA("ScrollingFrame") then v.Visible=false end end; page.Visible=true end)
end
MakeTabBtn("Principal",PageMain); MakeTabBtn("ESP",PageESP); MakeTabBtn("Aimbot",PageAim); MakeTabBtn("Player",PagePlayer); MakeTabBtn("Sherife",PageSheriff); MakeTabBtn("Assassino",PageMurderer); MakeTabBtn("Farm",PageFarm); MakeTabBtn("Teleport",PageTP); MakeTabBtn("Misc",PageMisc); MakeTabBtn("Visual",PageVisual)

local function Label(parent,txt)
    local l=Instance.new("TextLabel"); l.Size=UDim2.new(1,0,0,24); l.BackgroundTransparency=1; l.Text=txt; l.TextColor3=Color3.fromRGB(0,150,255); l.Font=Enum.Font.GothamBlack; l.TextSize=14; l.TextXAlignment=Enum.TextXAlignment.Left; l.TextStrokeTransparency=1; l.Parent=parent; return l
end
local function MakeToggle(parent,txt,default,callback)
    local f=Instance.new("Frame"); f.Size=UDim2.new(1,0,0,36); f.BackgroundColor3=Color3.fromRGB(255,255,255); f.BorderSizePixel=0; f.Parent=parent
    Instance.new("UICorner",f).CornerRadius=UDim.new(0,8)
    local l=Instance.new("TextLabel"); l.Size=UDim2.new(1,-60,1,0); l.Position=UDim2.new(0,10,0,0); l.BackgroundTransparency=1; l.Text=txt; l.TextColor3=Color3.fromRGB(30,30,30); l.Font=Enum.Font.GothamBold; l.TextSize=13; l.TextXAlignment=Enum.TextXAlignment.Left; l.TextStrokeTransparency=1; l.Parent=f
    local btn=Instance.new("TextButton"); btn.Size=UDim2.new(0,45,0,22); btn.Position=UDim2.new(1,-55,0.5,-11); btn.Text=default and "ON" or "OFF"; btn.BackgroundColor3=default and Color3.fromRGB(0,200,100) or Color3.fromRGB(180,180,180); btn.TextColor3=Color3.fromRGB(255,255,255); btn.Font=Enum.Font.GothamBold; btn.TextSize=12; btn.TextStrokeTransparency=1; btn.BorderSizePixel=0; btn.Parent=f
    Instance.new("UICorner",btn).CornerRadius=UDim.new(0,10)
    local on=default
    btn.MouseButton1Click:Connect(function() on=not on; btn.Text=on and "ON" or "OFF"; btn.BackgroundColor3=on and Color3.fromRGB(0,200,100) or Color3.fromRGB(180,180,180); callback(on) end)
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
local COLORS={{"Vermelho",Color3.fromRGB(255,0,0)},{"Azul",Color3.fromRGB(0,150,255)},{"Verde",Color3.fromRGB(0,255,0)},{"Amarelo",Color3.fromRGB(255,255,0)},{"Roxo",Color3.fromRGB(180,0,255)},{"Rosa",Color3.fromRGB(255,0,180)},{"Branco",Color3.fromRGB(255,255,255)},{"Laranja",Color3.fromRGB(255,120,0)},{"Ciano",Color3.fromRGB(0,255,255)}}
local function ColorPicker(parent,txt,callback)
    Label(parent,txt)
    local holder=Instance.new("Frame"); holder.Size=UDim2.new(1,0,0,32); holder.BackgroundTransparency=1; holder.Parent=parent
    local lay=Instance.new("UIListLayout",holder); lay.FillDirection=Enum.FillDirection.Horizontal; lay.Padding=UDim.new(0,5)
    for _,c in ipairs(COLORS) do local b=Instance.new("TextButton"); b.Size=UDim2.new(0,30,0,30); b.BackgroundColor3=c[2]; b.Text=""; b.BorderSizePixel=0; b.Parent=holder; Instance.new("UICorner",b).CornerRadius=UDim.new(1,0); b.MouseButton1Click:Connect(function() callback(c[2]) end) end
end

-- PRINCIPAL
Label(PageMain,"PRINCIPAL - PREMIUM")
MakeToggle(PageMain,"Auto Pegar Arma",C.AutoGrabGun,function(v) C.AutoGrabGun=v end)
MakeToggle(PageMain,"Teleportar p/ Arma",C.TeleportGun,function(v) C.TeleportGun=v end)
MakeToggle(PageMain,"Auto Coletar Moedas",C.AutoCoin,function(v) C.AutoCoin=v end)
MakeToggle(PageMain,"Auto Farm",C.AutoFarm,function(v) C.AutoFarm=v end)
MakeToggle(PageMain,"Auto Win",C.AutoWin,function(v) C.AutoWin=v end)
MakeToggle(PageMain,"Mostrar Meu Papel",C.ShowRole,function(v) C.ShowRole=v end)
MakeToggle(PageMain,"Anti-AFK",C.AntiAFK,function(v) C.AntiAFK=v end)
MakeButton(PageMain,"Ver Quem e Assassino",function() for _,p in pairs(Players:GetPlayers()) do if p.Character and p.Character:FindFirstChild("Knife") then game.StarterGui:SetCore("SendNotification",{Title="ZAYON",Text="Assassino: "..p.Name,Duration=5}) end end end)

-- ESP
Label(PageESP,"ESP PREMIUM")
MakeToggle(PageESP,"ESP Sherife",C.ESP_Sheriff,function(v) C.ESP_Sheriff=v end)
MakeToggle(PageESP,"ESP Assassino",C.ESP_Murderer,function(v) C.ESP_Murderer=v end)
MakeToggle(PageESP,"ESP Players",C.ESP_Players,function(v) C.ESP_Players=v end)
MakeToggle(PageESP,"ESP Arma no Chao",C.ESP_Gun,function(v) C.ESP_Gun=v end)
MakeToggle(PageESP,"ESP Nome",C.ESP_Name,function(v) C.ESP_Name=v end)
MakeToggle(PageESP,"ESP Distancia",C.ESP_Dist,function(v) C.ESP_Dist=v end)
MakeToggle(PageESP,"ESP Vida",C.ESP_Health,function(v) C.ESP_Health=v end)
MakeToggle(PageESP,"ESP Linha / Tracer",C.ESP_Tracer,function(v) C.ESP_Tracer=v end)
MakeToggle(PageESP,"ESP Chams",C.ESP_Chams,function(v) C.ESP_Chams=v end)
MakeToggle(PageESP,"ESP Papel",C.ESP_Role,function(v) C.ESP_Role=v end)
ColorPicker(PageESP,"Cor ESP Sherife",function(col) C.Color_Sheriff=col end)
ColorPicker(PageESP,"Cor ESP Assassino",function(col) C.Color_Murderer=col end)
ColorPicker(PageESP,"Cor ESP Players",function(col) C.Color_Player=col end)
ColorPicker(PageESP,"Cor ESP Inocente",function(col) C.Color_Innocent=col end)
ColorPicker(PageESP,"Cor ESP Arma",function(col) C.Color_Gun=col end)

-- AIMBOT
Label(PageAim,"AIMBOT PREMIUM")
MakeToggle(PageAim,"Aimbot Normal",C.Aimbot,function(v) C.Aimbot=v end)
MakeToggle(PageAim,"Silent Aim",C.SilentAim,function(v) C.SilentAim=v end)
MakeToggle(PageAim,"Triggerbot",C.Triggerbot,function(v) C.Triggerbot=v end)
MakeToggle(PageAim,"Mostrar FOV",C.ShowFOV,function(v) C.ShowFOV=v end)
MakeToggle(PageAim,"Aim Atraves da Parede",C.AimThroughWall,function(v) C.AimThroughWall=v end)
MakeToggle(PageAim,"Wall Check",C.WallCheck,function(v) C.WallCheck=v end)
MakeSlider(PageAim,"Aim FOV",20,500,C.AimFOV,function(v) C.AimFOV=v end)
MakeSlider(PageAim,"Suavidade Smooth",1,100,30,function(v) C.Smooth=v/100 end)
MakeSlider(PageAim,"Predicao",0,30,14,function(v) C.Prediction=v/100 end)
MakeButton(PageAim,"Alvo: Assassino",function() C.AimTarget="Murderer" end)
MakeButton(PageAim,"Alvo: Sherife",function() C.AimTarget="Sheriff" end)
MakeButton(PageAim,"Alvo: Todos",function() C.AimTarget="All" end)
MakeButton(PageAim,"Mirar: Cabeca",function() C.AimPart="Head" end)
MakeButton(PageAim,"Mirar: Corpo",function() C.AimPart="HumanoidRootPart" end)
ColorPicker(PageAim,"Cor do FOV",function(col) C.FOVColor=col end)

-- PLAYER + INVISIVEL
Label(PagePlayer,"PLAYER")
MakeToggle(PagePlayer,"Speed",C.Speed,function(v) C.Speed=v end)
MakeSlider(PagePlayer,"Velocidade",16,200,C.SpeedValue,function(v) C.SpeedValue=v end)
MakeToggle(PagePlayer,"Pulo Alto",C.Jump,function(v) C.Jump=v end)
MakeToggle(PagePlayer,"Pulo Infinito",C.InfJump,function(v) C.InfJump=v end)
MakeToggle(PagePlayer,"Fly (Voar)",C.Fly,function(v) C.Fly=v end)
MakeSlider(PagePlayer,"Velocidade Fly",10,150,C.FlySpeed,function(v) C.FlySpeed=v end)
MakeToggle(PagePlayer,"Noclip",C.Noclip,function(v) C.Noclip=v end)
MakeToggle(PagePlayer,"Fake Lag",C.FakeLag,function(v) C.FakeLag=v end)
Label(PagePlayer,"👻 INVISIVEL - NOVO")
MakeToggle(PagePlayer,"Invisivel Total (Ninguem te ve)",C.Invisible,function(v) C.Invisible=v end)
MakeToggle(PagePlayer,"Invisivel Quando Parado",C.InvisibleWhenIdle,function(v) C.InvisibleWhenIdle=v end)
MakeToggle(PagePlayer,"Invisivel So Como Assassino",C.InvisibleMurderer,function(v) C.InvisibleMurderer=v end)
MakeToggle(PagePlayer,"Invisivel So Como Sherife",C.InvisibleSheriff,function(v) C.InvisibleSheriff=v end)
MakeSlider(PagePlayer,"Nivel Invisibilidade",1,10,8,function(v) C.InvisibleLevel=v end)
MakeButton(PagePlayer,"Ficar Invisivel AGORA",function() C.Invisible=true end)
MakeButton(PagePlayer,"Voltar a Aparecer",function() C.Invisible=false; C.InvisibleMurderer=false; C.InvisibleSheriff=false; C.InvisibleWhenIdle=false end)
MakeButton(PagePlayer,"Curar (Full HP)",function() if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then LocalPlayer.Character.Humanoid.Health=100 end end)

-- SHERIFFE
Label(PageSheriff,"SHERIFFE")
MakeToggle(PageSheriff,"Aimbot Sherife",C.SheriffAim,function(v) C.SheriffAim=v; C.Aimbot=v; C.AimTarget="Murderer" end)
MakeToggle(PageSheriff,"Auto Atirar no Assassino",C.SheriffAutoShoot,function(v) C.SheriffAutoShoot=v end)
MakeToggle(PageSheriff,"Speed Sherife",C.SheriffSpeed,function(v) C.SheriffSpeed=v end)
MakeToggle(PageSheriff,"Invisivel Sherife",C.SheriffInvisible,function(v) C.SheriffInvisible=v end)
MakeButton(PageSheriff,"Teleportar p/ Assassino",function() for _,p in pairs(Players:GetPlayers()) do if p~=LocalPlayer and p.Character and p.Character:FindFirstChild("Knife") then LocalPlayer.Character.HumanoidRootPart.CFrame=p.Character.HumanoidRootPart.CFrame+Vector3.new(0,2,5) end end end)
MakeButton(PageSheriff,"Pegar Arma + Matar Assassino",function() for _,v in pairs(workspace:GetDescendants()) do if v.Name=="GunDrop" and v:IsA("BasePart") then LocalPlayer.Character.HumanoidRootPart.CFrame=v.CFrame; task.wait(0.5) end end; for _,p in pairs(Players:GetPlayers()) do if p.Character and p.Character:FindFirstChild("Knife") then LocalPlayer.Character.HumanoidRootPart.CFrame=p.Character.HumanoidRootPart.CFrame+Vector3.new(0,0,5) end end end)

-- ASSASSINO
Label(PageMurderer,"ASSASSINO")
MakeToggle(PageMurderer,"Kill Aura",C.MurdererAura,function(v) C.MurdererAura=v end)
MakeToggle(PageMurderer,"Kill All",C.MurdererKillAll,function(v) C.MurdererKillAll=v end)
MakeToggle(PageMurderer,"Silent Kill",C.MurdererSilentKill,function(v) C.MurdererSilentKill=v end)
MakeToggle(PageMurderer,"Speed Assassino",C.MurdererSpeed,function(v) C.MurdererSpeed=v end)
MakeToggle(PageMurderer,"Invisivel Assassino (Mata sem ver)",C.MurdererInvisible,function(v) C.MurdererInvisible=v end)
MakeToggle(PageMurderer,"Sem Cooldown Faca",C.MurdererNoCooldown,function(v) C.MurdererNoCooldown=v end)
MakeButton(PageMurderer,"Teleportar p/ Sherife",function() for _,p in pairs(Players:GetPlayers()) do if p~=LocalPlayer and p.Character and p.Character:FindFirstChild("Gun") then LocalPlayer.Character.HumanoidRootPart.CFrame=p.Character.HumanoidRootPart.CFrame+Vector3.new(0,0,2) end end end)
MakeButton(PageMurderer,"Teleportar p/ Mais Perto",function() local near,nd=nil,9999; for _,p in pairs(Players:GetPlayers()) do if p~=LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then local d=(p.Character.HumanoidRootPart.Position-LocalPlayer.Character.HumanoidRootPart.Position).Magnitude; if d<nd then nd=d; near=p end end end; if near then LocalPlayer.Character.HumanoidRootPart.CFrame=near.Character.HumanoidRootPart.CFrame+Vector3.new(0,0,2) end end end)
MakeButton(PageMurderer,"Matar Todos (Loop)",function() for _,p in pairs(Players:GetPlayers()) do if p~=LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then LocalPlayer.Character.HumanoidRootPart.CFrame=p.Character.HumanoidRootPart.CFrame+Vector3.new(0,0,1); task.wait(0.3); mouse1click() end end end)
MakeButton(PageMurderer,"Ficar Invisivel + Matar Todos",function() C.MurdererInvisible=true; C.MurdererKillAll=true end)

-- FARM / TP / MISC / VISUAL
Label(PageFarm,"FARM")
MakeToggle(PageFarm,"Auto Farm Moedas",C.AutoFarm,function(v) C.AutoFarm=v end)
MakeToggle(PageFarm,"Auto Coletar Tudo",C.AutoCoin,function(v) C.AutoCoin=v end)
MakeButton(PageFarm,"Coletar Todas Moedas AGORA",function() for _,v in pairs(workspace:GetDescendants()) do if v.Name=="Coin" and v:IsA("BasePart") then v.CFrame=LocalPlayer.Character.HumanoidRootPart.CFrame end end end)
Label(PageTP,"TELEPORT")
for _,s in ipairs({{"Lobby",Vector3.new(0,10,0)},{"Meio do Mapa",Vector3.new(0,20,0)},{"Esconderijo 1",Vector3.new(50,20,50)},{"Cima do Mapa",Vector3.new(0,100,0)},{"Fora do Mapa",Vector3.new(200,50,200)}}) do MakeButton(PageTP,"TP: "..s[1],function() if LocalPlayer.Character then LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(s[2]) end end) end
Label(PageMisc,"MISC")
MakeToggle(PageMisc,"Anti-AFK",C.AntiAFK,function(v) C.AntiAFK=v end)
MakeButton(PageMisc,"Rejoin Server",function() game:GetService("TeleportService"):Teleport(game.PlaceId) end)
MakeButton(PageMisc,"Destruir Menu",function() ScreenGui:Destroy() end)
Label(PageVisual,"COR DO MENU")
local function ThemeBtn(txt,borderC)
    local b=Instance.new("TextButton"); b.Size=UDim2.new(1,0,0,36); b.BackgroundColor3=Color3.fromRGB(255,255,255); b.Text=txt; b.TextColor3=Color3.fromRGB(30,30,30); b.Font=Enum.Font.GothamBold; b.TextSize=13; b.TextStrokeTransparency=1; b.BorderSizePixel=0; b.Parent=PageVisual
    Instance.new("UICorner",b).CornerRadius=UDim.new(0,8)
    local s=Instance.new("UIStroke",b); s.Color=borderC; s.Thickness=2
    b.MouseButton1Click:Connect(function() MainStroke.Color=borderC; FloatStroke.Color=borderC; FloatBtn.TextColor3=borderC; Title.TextColor3=borderC; C.FOVColor=borderC end)
end
ThemeBtn("Branco Neon + Azul Claro",Color3.fromRGB(0,200,255))
ThemeBtn("Vermelho Neon",Color3.fromRGB(255,0,80))
ThemeBtn("Roxo Neon",Color3.fromRGB(180,0,255))
ThemeBtn("Verde Neon",Color3.fromRGB(0,255,120))
ThemeBtn("Rosa Neon",Color3.fromRGB(255,0,180))
ThemeBtn("Ouro Premium",Color3.fromRGB(255,200,0))

local open=true
local function ToggleMenu() open=not open; Main.Visible=open end
FloatBtn.MouseButton1Click:Connect(ToggleMenu)
CloseBtn.MouseButton1Click:Connect(ToggleMenu)

local FOVCircle=Drawing.new("Circle"); FOVCircle.Thickness=2; FOVCircle.Color=C.FOVColor; FOVCircle.Filled=false
local Tracers={}
local function IsMurderer(plr) local bp=plr:FindFirstChild("Backpack"); if bp and bp:FindFirstChild("Knife") then return true end; local ch=plr.Character; if ch and ch:FindFirstChild("Knife") then return true end; return false end
local function IsSheriff(plr) local bp=plr:FindFirstChild("Backpack"); if bp and bp:FindFirstChild("Gun") then return true end; local ch=plr.Character; if ch and ch:FindFirstChild("Gun") then return true end; return false end
local function GetRole(plr) if IsMurderer(plr) then return "ASSASSINO",C.Color_Murderer elseif IsSheriff(plr) then return "SHERIFF",C.Color_Sheriff else return "INOCENTE",C.Color_Innocent end end

local flyBV
UserInputService.JumpRequest:Connect(function() if C.InfJump and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping) end end)
if C.AntiAFK then LocalPlayer.Idled:Connect(function() game:GetService("VirtualUser"):Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame) task.wait(1) game:GetService("VirtualUser"):Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame) end) end

-- SISTEMA INVISIVEL
local function SetInvisible(on, level)
    if not LocalPlayer.Character then return end
    local trans = on and (0.1 * level) or 0
    -- level 8 = quase 0.8 transparente, level 10 = 1 total
    if on and level >= 9 then trans = 1 end
    for _,v in pairs(LocalPlayer.Character:GetDescendants()) do
        if v:IsA("BasePart") and v.Name ~= "HumanoidRootPart" then v.Transparency = trans end
        if v:IsA("Decal") then v.Transparency = trans end
        if v:IsA("Accessory") then for _,p in pairs(v:GetDescendants()) do if p:IsA("BasePart") then p.Transparency = trans end end end
    end
    -- esconde nome
    if LocalPlayer.Character:FindFirstChild("Head") then
        for _,v in pairs(LocalPlayer.Character.Head:GetChildren()) do if v:IsA("BillboardGui") then v.Enabled = not on end end
    end
end

local highlights={}
local lastKill=0
local lastMove=tick()
RunService.RenderStepped:Connect(function()
    FOVCircle.Position=Vector2.new(Camera.ViewportSize.X/2,Camera.ViewportSize.Y/2); FOVCircle.Radius=C.AimFOV; FOVCircle.Visible=C.ShowFOV and (C.Aimbot or C.SheriffAim or C.SilentAim); FOVCircle.Color=C.FOVColor
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        local hum=LocalPlayer.Character.Humanoid
        local spd=16; if C.Speed then spd=C.SpeedValue end; if C.SheriffSpeed and IsSheriff(LocalPlayer) then spd=48 end; if C.MurdererSpeed and IsMurderer(LocalPlayer) then spd=48 end
        hum.WalkSpeed=spd; hum.JumpPower=C.Jump and 100 or 50
        if C.Noclip then for _,v in pairs(LocalPlayer.Character:GetDescendants()) do if v:IsA("BasePart") then v.CanCollide=false end end end
        if C.Fly then if not flyBV then flyBV=Instance.new("BodyVelocity"); flyBV.MaxForce=Vector3.new(100000,100000,100000); flyBV.Parent=LocalPlayer.Character.HumanoidRootPart end; local move=Vector3.new(0,0,0); if UserInputService:IsKeyDown(Enum.KeyCode.W) then move+=Camera.CFrame.LookVector end; if UserInputService:IsKeyDown(Enum.KeyCode.S) then move-=Camera.CFrame.LookVector end; if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move+=Vector3.new(0,1,0) end; if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then move-=Vector3.new(0,1,0) end; flyBV.Velocity=move*C.FlySpeed elseif flyBV then flyBV:Destroy(); flyBV=nil end
        -- LOGICA INVISIVEL
        local shouldInvisible = false
        if C.Invisible then shouldInvisible = true end
        if C.InvisibleMurderer and IsMurderer(LocalPlayer) then shouldInvisible = true end
        if C.InvisibleSheriff and IsSheriff(LocalPlayer) then shouldInvisible = true end
        if C.SheriffInvisible and IsSheriff(LocalPlayer) then shouldInvisible = true end
        if C.MurdererInvisible and IsMurderer(LocalPlayer) then shouldInvisible = true end
        if C.InvisibleWhenIdle then
            if hum.MoveDirection.Magnitude > 0 then lastMove = tick() end
            if tick() - lastMove > 1.5 then shouldInvisible = true end
        end
        SetInvisible(shouldInvisible, C.InvisibleLevel)
        if C.FakeLag then task.wait(0.05) end
    end
    if (C.AutoCoin or C.AutoFarm) and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then for _,v in pairs(workspace:GetDescendants()) do if v.Name=="Coin" and v:IsA("BasePart") then v.CFrame=LocalPlayer.Character.HumanoidRootPart.CFrame end end end
    if C.AutoGrabGun and LocalPlayer.Character then for _,v in pairs(workspace:GetDescendants()) do if v.Name=="GunDrop" and v:IsA("BasePart") then v.CFrame=LocalPlayer.Character.HumanoidRootPart.CFrame end end end
    if C.AutoWin and IsSheriff(LocalPlayer) then C.Aimbot=true; C.AimTarget="Murderer" end
    if C.AutoWin and IsMurderer(LocalPlayer) then C.MurdererKillAll=true end
    for _,plr in pairs(Players:GetPlayers()) do
        if plr~=LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local role,col=GetRole(plr); local show=false
            if IsMurderer(plr) and C.ESP_Murderer then show=true; col=C.Color_Murderer
            elseif IsSheriff(plr) and C.ESP_Sheriff then show=true; col=C.Color_Sheriff
            elseif C.ESP_Players then show=true; col=C.Color_Player end
            local label=plr.Name; if C.ESP_Role then label=role.." | "..plr.Name end
            if C.ESP_Dist and show and LocalPlayer.Character then local d=math.floor((plr.Character.HumanoidRootPart.Position-LocalPlayer.Character.HumanoidRootPart.Position).Magnitude); label=label.." ["..d.."m]" end
            if C.ESP_Health and show and plr.Character:FindFirstChild("Humanoid") then label=label.." HP:"..math.floor(plr.Character.Humanoid.Health) end
            if not highlights[plr] then local h=Instance.new("Highlight"); h.FillTransparency=0.5; h.OutlineTransparency=0; h.Parent=plr.Character; local bill=Instance.new("BillboardGui"); bill.Size=UDim2.new(0,240,0,30); bill.AlwaysOnTop=true; bill.Parent=plr.Character; local tl=Instance.new("TextLabel"); tl.Size=UDim2.new(1,0,1,0); tl.BackgroundTransparency=1; tl.TextScaled=true; tl.Font=Enum.Font.GothamBlack; tl.TextStrokeTransparency=1; tl.Parent=bill; highlights[plr]={h=h,bill=bill,tl=tl} end
            local d=highlights[plr]; d.h.Parent=plr.Character; d.h.Enabled=show and C.ESP_Chams; d.h.FillColor=col; d.h.OutlineColor=col; d.bill.Adornee=plr.Character:FindFirstChild("Head"); d.bill.Enabled=show and C.ESP_Name; d.tl.Text=label; d.tl.TextColor3=col
            if not Tracers[plr] then local line=Drawing.new("Line"); line.Thickness=1; Tracers[plr]=line end
            local line=Tracers[plr]; if C.ESP_Tracer and show then local pos,on=Camera:WorldToViewportPoint(plr.Character.HumanoidRootPart.Position); line.Visible=on; line.From=Vector2.new(Camera.ViewportSize.X/2,Camera.ViewportSize.Y); line.To=Vector2.new(pos.X,pos.Y); line.Color=col else line.Visible=false end
        end
    end
    local aimActive=C.Aimbot or C.SheriffAim or C.SilentAim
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
                    if C.WallCheck and not C.AimThroughWall then local ray=workspace:Raycast(Camera.CFrame.Position, predict-Camera.CFrame.Position, RaycastParams.new()) if ray and ray.Instance and not ray.Instance:IsDescendantOf(plr.Character) then continue end end
                    local m=Vector2.new(pos.X,pos.Y)-Vector2.new(Camera.ViewportSize.X/2,Camera.ViewportSize.Y/2)
                    if m.Magnitude<dist then dist=m.Magnitude; closest={plr=plr,pos=predict} end
                end
            end
        end
        if closest then
            if C.SilentAim then if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then Camera.CFrame=CFrame.lookAt(Camera.CFrame.Position, closest.pos) end
            else local targetCF=CFrame.lookAt(Camera.CFrame.Position, closest.pos); Camera.CFrame=Camera.CFrame:Lerp(targetCF, C.Smooth) end
            if C.Triggerbot and dist<50 then mouse1click() end
            if C.SheriffAutoShoot and IsSheriff(LocalPlayer) then mouse1click() end
        end
    end
    if (C.MurdererAura or C.MurdererKillAll) and IsMurderer(LocalPlayer) and LocalPlayer.Character then
        for _,p in pairs(Players:GetPlayers()) do if p~=LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then local d=(p.Character.HumanoidRootPart.Position-LocalPlayer.Character.HumanoidRootPart.Position).Magnitude; if d<15 then if tick()-lastKill>0.3 then lastKill=tick(); LocalPlayer.Character.HumanoidRootPart.CFrame=p.Character.HumanoidRootPart.CFrame+Vector3.new(0,0,1); mouse1click() end end end end
    end
end)
print("ZAYON HUB V5 INVISIVEL CARREGADO!")
