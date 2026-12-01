-- ZAYON HUB V1 | ROUBE UM OVO | VERDE NEON + PRETO | ESTILO CHILLI HUB
local Players = game:GetService("Players")
local RS = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local LP = Players.LocalPlayer
local Cam = workspace.CurrentCamera

local C = {
 AutoSteal=false, StealBest=true, StealName="", OnlySecret=false, OnlyMythic=false,
 AutoHatch=false, HatchName="", AutoPlace=false, AutoSell=false, SellCommon=true,
 ESP_Egg=false, ESP_Player=false, ESP_Value=true,
 Speed=false, SpeedV=70, Fly=false, Noclip=false, InfJump=false, God=false,
 AutoTreadmill=false, AntiAFK=true, AutoRebirth=false, ShowFOV=false
}

-- GUI
local Gui
pcall(function() Gui = Instance.new("ScreenGui", game:GetService("CoreGui")) end)
if not Gui then Gui = Instance.new("ScreenGui", LP:WaitForChild("PlayerGui")) end
Gui.Name = "ZAYON_EGG"; Gui.ResetOnSpawn = false; Gui.IgnoreGuiInset = true; Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local NEON = Color3.fromRGB(0,255,136)
local BLACK = Color3.fromRGB(8,12,10)
local DARK = Color3.fromRGB(14,20,17)
local GRAY = Color3.fromRGB(22,30,26)

local Float = Instance.new("TextButton", Gui)
Float.Size = UDim2.new(0,62,0,62); Float.Position = UDim2.new(0,18,0.5,-31)
Float.BackgroundColor3 = BLACK; Float.Text = "Z"; Float.TextColor3 = NEON
Float.Font = Enum.Font.GothamBlack; Float.TextSize = 28; Float.ZIndex = 999
Instance.new("UICorner", Float).CornerRadius = UDim.new(1,0)
local FS = Instance.new("UIStroke", Float); FS.Color = NEON; FS.Thickness = 3

local Main = Instance.new("Frame", Gui)
Main.Size = UDim2.new(0,600,0,420); Main.Position = UDim2.new(0.5,-300,0.5,-210)
Main.BackgroundColor3 = BLACK; Main.BorderSizePixel = 0; Main.ZIndex = 998; Main.Active = true; Main.Draggable = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0,16)
local MS = Instance.new("UIStroke", Main); MS.Color = NEON; MS.Thickness = 2

-- TOPO
local Top = Instance.new("Frame", Main); Top.Size = UDim2.new(1,0,0,58); Top.BackgroundColor3 = DARK; Top.BorderSizePixel = 0
Instance.new("UICorner", Top).CornerRadius = UDim.new(0,16)
local Title = Instance.new("TextLabel", Top); Title.Size = UDim2.new(1,-110,1,0); Title.Position = UDim2.new(0,16,0,0); Title.BackgroundTransparency = 1
Title.Text = "ZAYON HUB  •  ROUBE UM OVO"; Title.TextColor3 = NEON; Title.Font = Enum.Font.GothamBlack; Title.TextSize = 18; Title.TextXAlignment = Enum.TextXAlignment.Left
local Sub = Instance.new("TextLabel", Top); Sub.Size = UDim2.new(1,-110,0,16); Sub.Position = UDim2.new(0,16,0,34); Sub.BackgroundTransparency = 1
Sub.Text = "v1.0  •  Premium  •  Verde Neon"; Sub.TextColor3 = Color3.fromRGB(160,255,200); Sub.Font = Enum.Font.Gotham; Sub.TextSize = 11; Sub.TextXAlignment = Enum.TextXAlignment.Left
local XBtn = Instance.new("TextButton", Top); XBtn.Size = UDim2.new(0,36,0,36); XBtn.Position = UDim2.new(1,-46,0,11); XBtn.BackgroundColor3 = NEON; XBtn.Text = "X"; XBtn.TextColor3 = Color3.new(0,0,0); XBtn.Font = Enum.Font.GothamBlack; XBtn.TextSize = 15
Instance.new("UICorner", XBtn).CornerRadius = UDim.new(0,10)

-- ABAS
local TabsF = Instance.new("Frame", Main); TabsF.Size = UDim2.new(0,135,1,-70); TabsF.Position = UDim2.new(0,10,0,64); TabsF.BackgroundColor3 = DARK; TabsF.BorderSizePixel = 0
Instance.new("UICorner", TabsF).CornerRadius = UDim.new(0,12)
local Content = Instance.new("Frame", Main); Content.Size = UDim2.new(1,-155,1,-70); Content.Position = UDim2.new(0,150,0,64); Content.BackgroundColor3 = DARK; Content.BorderSizePixel = 0
Instance.new("UICorner", Content).CornerRadius = UDim.new(0,12)

local Pages = {}
local function MakePage(name)
 local f = Instance.new("ScrollingFrame", Content); f.Size = UDim2.new(1,-10,1,-10); f.Position = UDim2.new(0,5,0,5); f.BackgroundTransparency = 1; f.ScrollBarThickness = 4; f.ScrollBarImageColor3 = NEON; f.AutomaticCanvasSize = Enum.AutomaticSize.Y; f.Visible = false
 local l = Instance.new("UIListLayout", f); l.Padding = UDim.new(0,7); Pages[name]=f; return f
end
local P_FARM=MakePage("FARM"); local P_EGG=MakePage("OVOS"); local P_ESP=MakePage("ESP"); local P_PLR=MakePage("PLAYER"); local P_MISC=MakePage("MISC")
local function Show(n) for k,v in pairs(Pages) do v.Visible=(k==n) end end
local function Tab(name,icon,y)
 local b=Instance.new("TextButton", TabsF); b.Size=UDim2.new(1,-16,0,40); b.Position=UDim2.new(0,8,0,y); b.BackgroundColor3=GRAY; b.Text=icon.."  "..name; b.TextColor3=Color3.new(1,1,1); b.Font=Enum.Font.GothamBold; b.TextSize=12; b.TextXAlignment=Enum.TextXAlignment.Left
 Instance.new("UICorner",b).CornerRadius=UDim.new(0,10)
 b.MouseButton1Click:Connect(function() Show(name) for _,o in pairs(TabsF:GetChildren()) do if o:IsA("TextButton") then o.BackgroundColor3=GRAY; o.TextColor3=Color3.new(1,1,1) end end b.BackgroundColor3=NEON; b.TextColor3=Color3.new(0,0,0) end)
 return b
end
local t1=Tab("FARM","🥚",10); Tab("OVOS","🐣",56); Tab("ESP","👁️",102); Tab("PLAYER","🏃",148); Tab("MISC","⚙️",194); Show("FARM"); t1.BackgroundColor3=NEON; t1.TextColor3=Color3.new(0,0,0)

local function Toggle(parent, text, key, def)
 local f=Instance.new("Frame", parent); f.Size=UDim2.new(1,0,0,38); f.BackgroundColor3=GRAY; f.BorderSizePixel=0; Instance.new("UICorner",f).CornerRadius=UDim.new(0,10)
 local l=Instance.new("TextLabel", f); l.Size=UDim2.new(1,-70,1,0); l.Position=UDim2.new(0,12,0,0); l.BackgroundTransparency=1; l.Text=text; l.TextColor3=Color3.new(1,1,1); l.Font=Enum.Font.Gotham; l.TextSize=13; l.TextXAlignment=Enum.TextXAlignment.Left
 local btn=Instance.new("TextButton", f); btn.Size=UDim2.new(0,52,0,24); btn.Position=UDim2.new(1,-62,0.5,-12); btn.BackgroundColor3=def and NEON or Color3.fromRGB(70,80,75); btn.Text=""; Instance.new("UICorner",btn).CornerRadius=UDim.new(1,0)
 local dot=Instance.new("Frame", btn); dot.Size=UDim2.new(0,18,0,18); dot.Position=def and UDim2.new(1,-21,0.5,-9) or UDim2.new(0,3,0.5,-9); dot.BackgroundColor3=Color3.new(1,1,1); dot.BorderSizePixel=0; Instance.new("UICorner",dot).CornerRadius=UDim.new(1,0)
 local s=def; C[key]=def
 btn.MouseButton1Click:Connect(function() s=not s; btn.BackgroundColor3=s and NEON or Color3.fromRGB(70,80,75); dot.Position=s and UDim2.new(1,-21,0.5,-9) or UDim2.new(0,3,0.5,-9); C[key]=s end)
 return btn
end
local function Slider(parent, text, key, min, max, def)
 local f=Instance.new("Frame", parent); f.Size=UDim2.new(1,0,0,46); f.BackgroundColor3=GRAY; f.BorderSizePixel=0; Instance.new("UICorner",f).CornerRadius=UDim.new(0,10)
 local l=Instance.new("TextLabel", f); l.Size=UDim2.new(1,0,0,20); l.Position=UDim2.new(0,12,0,3); l.BackgroundTransparency=1; l.Text=text..": "..def; l.TextColor3=Color3.new(1,1,1); l.Font=Enum.Font.Gotham; l.TextSize=12; l.TextXAlignment=Enum.TextXAlignment.Left
 local bar=Instance.new("TextButton", f); bar.Size=UDim2.new(1,-24,0,10); bar.Position=UDim2.new(0,12,0,30); bar.BackgroundColor3=Color3.fromRGB(50,60,55); bar.Text=""; Instance.new("UICorner",bar).CornerRadius=UDim.new(1,0)
 local fill=Instance.new("Frame", bar); fill.Size=UDim2.new((def-min)/(max-min),0,1,0); fill.BackgroundColor3=NEON; fill.BorderSizePixel=0; Instance.new("UICorner",fill).CornerRadius=UDim.new(1,0)
 bar.MouseButton1Click:Connect(function() local x=math.clamp((UIS:GetMouseLocation().X-bar.AbsolutePosition.X)/bar.AbsoluteSize.X,0,1); local val=math.floor(min+(max-min)*x); fill.Size=UDim2.new(x,0,1,0); l.Text=text..": "..val; C[key]=val end)
end
local function Label(parent, txt)
 local l=Instance.new("TextLabel", parent); l.Size=UDim2.new(1,0,0,22); l.BackgroundTransparency=1; l.Text=txt; l.TextColor3=NEON; l.Font=Enum.Font.GothamBlack; l.TextSize=13; l.TextXAlignment=Enum.TextXAlignment.Left; return l
end

-- ABAS CONTEUDO
Label(P_FARM,"🥚  AUTO FARM")
Toggle(P_FARM,"Auto Steal - Rouba Sozinho","AutoSteal",false)
Toggle(P_FARM,"Auto Steal Melhor Ovo","StealBest",true)
Toggle(P_FARM,"Só Roubar Secreto / Mítico","OnlySecret",false)
Toggle(P_FARM,"Auto Hatch - Chocar Sozinho","AutoHatch",false)
Toggle(P_FARM,"Auto Place - Colocar na Base","AutoPlace",false)
Toggle(P_FARM,"Auto Sell - Vender Ruins","AutoSell",false)
Toggle(P_FARM,"Auto Treadmill - Upar Esteira","AutoTreadmill",false)
Toggle(P_FARM,"Auto Rebirth","AutoRebirth",false)

Label(P_EGG,"🐣  OVOS")
Toggle(P_EGG,"Hatch Ovos Comuns","HatchName",false)
Toggle(P_EGG,"Ignorar Ovo se Mexendo","IgnoreMoving",true)
Slider(P_EGG,"Velocidade de Roubo","StealSpeed",1,10,5)

Label(P_ESP,"👁️  ESP")
Toggle(P_ESP,"ESP Ovos - Ver Ovos Raros","ESP_Egg",false)
Toggle(P_ESP,"ESP Jogadores","ESP_Player",false)
Toggle(P_ESP,"Mostrar Valor $/s","ESP_Value",true)

Label(P_PLR,"🏃  PLAYER")
Toggle(P_PLR,"Speed","Speed",false); Slider(P_PLR,"Valor Speed","SpeedV",16,150,70)
Toggle(P_PLR,"Fly","Fly",false)
Toggle(P_PLR,"Noclip","Noclip",false)
Toggle(P_PLR,"Inf Jump","InfJump",false)
Toggle(P_PLR,"God Mode","God",false)

Label(P_MISC,"⚙️  MISC")
Toggle(P_MISC,"Anti-AFK","AntiAFK",true)
Toggle(P_MISC,"Anti-Kick Monstro","AntiMonster",false)

Float.MouseButton1Click:Connect(function() Main.Visible = not Main.Visible end)
XBtn.MouseButton1Click:Connect(function() Main.Visible = false end)

-- LOGICA
local function GetHRP() local ch=LP.Character; return ch and ch:FindFirstChild("HumanoidRootPart") end
local function GetEggs()
 local eggs={}
 for _,v in pairs(workspace:GetDescendants()) do
  if v:IsA("Model") and (v.Name:find("Egg") or v.Name:find("Ovo")) and v:FindFirstChildWhichIsA("BasePart") then table.insert(eggs,v) end
 end
 return eggs
end
local function GetBestEgg()
 local best, bestVal=nil,-1
 for _,egg in pairs(GetEggs()) do
  local val=0
  local name=egg.Name:lower()
  if name:find("secret") or name:find("secreto") then val=100000
  elseif name:find("mythic") or name:find("mitico") then val=90000
  elseif name:find("legend") or name:find("lendario") then val=80000
  elseif name:find("epic") or name:find("epico") then val=60000
  elseif name:find("rare") or name:find("raro") then val=40000
  else val=1000 end
  if C.OnlySecret and val<90000 then continue end
  if val>bestVal then bestVal=val; best=egg end
 end
 return best
end

-- ESP
local ESPs={}
local function ClearESP() for _,g in pairs(ESPs) do pcall(function() g:Destroy() end) end; ESPs={} end
task.spawn(function()
 while true do task.wait(0.5)
  ClearESP()
  if C.ESP_Egg then
   for _,egg in pairs(GetEggs()) do
    local part=egg:FindFirstChildWhichIsA("BasePart"); if part then
     local bg=Instance.new("BillboardGui", egg); bg.Size=UDim2.new(0,120,0,40); bg.AlwaysOnTop=true; bg.StudsOffset=Vector3.new(0,3,0)
     local lb=Instance.new("TextLabel", bg); lb.Size=UDim2.new(1,0,1,0); lb.BackgroundTransparency=1; lb.Text="🥚 "..egg.Name; lb.TextColor3=NEON; lb.Font=Enum.Font.GothamBold; lb.TextSize=12; lb.TextStrokeTransparency=0
     table.insert(ESPs,bg)
    end
   end
  end
 end
end)

-- FARM LOOP
task.spawn(function()
 while true do task.wait(0.2)
  pcall(function()
   local hrp=GetHRP(); if not hrp then return end
   local ch=LP.Character; local hum=ch and ch:FindFirstChildOfClass("Humanoid")
   if C.Speed and hum then hum.WalkSpeed=C.SpeedV elseif hum then hum.WalkSpeed=16 end
   if C.God and hum then hum.Health=hum.MaxHealth end
   if C.AutoSteal then
    local egg=GetBestEgg()
    if egg and egg:FindFirstChildWhichIsA("BasePart") then
     hrp.CFrame = egg:FindFirstChildWhichIsA("BasePart").CFrame + Vector3.new(0,3,0)
     task.wait(0.35)
     -- volta pra base
     local base=workspace:FindFirstChild(LP.Name) or workspace:FindFirstChild("Bases")
     if base then
      -- tenta achar sua base pelo nome
      for _,v in pairs(workspace:GetDescendants()) do if v.Name==LP.Name and v:IsA("Model") then local p=v:FindFirstChildWhichIsA("BasePart"); if p then hrp.CFrame=p.CFrame+Vector3.new(0,5,0) end break end end
     end
    end
   end
  end)
 end
end)

-- FLY / NOCLIP / INF JUMP
local flyBV
RS.Stepped:Connect(function()
 pcall(function()
  local ch=LP.Character; if not ch then return end
  if C.Noclip then for _,p in pairs(ch:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide=false end end end
  if C.Fly then
   local hrp=GetHRP(); if hrp then if not flyBV then flyBV=Instance.new("BodyVelocity", hrp); flyBV.MaxForce=Vector3.new(4000,4000,4000) end
    local dir=Vector3.new(0,0,0)
    if UIS:IsKeyDown(Enum.KeyCode.W) then dir=dir+Cam.CFrame.LookVector end
    if UIS:IsKeyDown(Enum.KeyCode.S) then dir=dir-Cam.CFrame.LookVector end
    if UIS:IsKeyDown(Enum.KeyCode.A) then dir=dir-Cam.CFrame.RightVector end
    if UIS:IsKeyDown(Enum.KeyCode.D) then dir=dir+Cam.CFrame.RightVector end
    if UIS:IsKeyDown(Enum.KeyCode.Space) then dir=dir+Vector3.new(0,1,0) end
    if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then dir=dir-Vector3.new(0,1,0) end
    flyBV.Velocity=dir*70
   else if flyBV then flyBV:Destroy(); flyBV=nil end end
  end
 end)
end)
UIS.JumpRequest:Connect(function() if C.InfJump then local hum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid"); if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end end end)

-- ANTI AFK
task.spawn(function()
 while true do task.wait(60)
  if C.AntiAFK then pcall(function() local vu=game:GetService("VirtualUser"); vu:CaptureController(); vu:ClickButton2(Vector2.new(0,0)) end) end
 end
end)

print("ZAYON HUB ROUBE UM OVO CARREGADO!")
game:GetService("StarterGui"):SetCore("SendNotification",{Title="ZAYON HUB",Text="Roube um Ovo carregado! 🥚",Duration=5})
