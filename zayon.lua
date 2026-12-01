-- // ZAYON HUB V2 | 40 FUNÇÕES | MM2
getgenv().ZAYON = true
local Players = game:GetService("Players")
local RS = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local LP = Players.LocalPlayer
local Cam = workspace.CurrentCamera
local C = {
 ESP_Sheriff=true, ESP_Murderer=true, ESP_Innocent=false, ESP_Gun=true, ESP_Knife=true, ESP_Coin=false, ESP_Name=true, ESP_Box=true, ESP_Line=false, ESP_Dist=true,
 Aim=false, FOV=120, ShowFOV=true, Smooth=2, AutoShoot=false, Silent=false,
 Speed=false, SpeedV=50, Jump=false, JumpV=80, Fly=false, Noclip=false, Invis=false, InfJump=false, God=false, NoFall=false, AntiAFK=true, Reset=false,
 Farm=false, FarmAFK=false, TP_Coin=false, Collect=false,
 SheriffShoot=false, AutoGun=false, SheriffAim=false, SheriffESP=true, WallShoot=false,
 KillAura=false, MurdererSpeed=false, TP_Player=false, PerfectThrow=false, HideKnife=false
}

-- GUI
local Gui = Instance.new("ScreenGui", game:GetService("CoreGui")); Gui.Name="ZAYON_V2"; Gui.ResetOnSpawn=false
local Float = Instance.new("TextButton", Gui); Float.Size=UDim2.new(0,55,0,55); Float.Position=UDim2.new(0,20,0.5,0); Float.BackgroundColor3=Color3.fromRGB(0,0,0); Float.Text="Z"; Float.TextColor3=Color3.fromRGB(255,0,0); Float.Font=Enum.Font.GothamBlack; Float.TextSize=24; Instance.new("UICorner",Float).CornerRadius=UDim.new(1,0); local FS=Instance.new("UIStroke",Float); FS.Color=Color3.fromRGB(255,0,0); FS.Thickness=2
local Main = Instance.new("Frame", Gui); Main.Size=UDim2.new(0,620,0,420); Main.Position=UDim2.new(0.5,-310,0.5,-210); Main.BackgroundColor3=Color3.fromRGB(5,5,5); Main.BorderSizePixel=0; Instance.new("UICorner",Main).CornerRadius=UDim.new(0,12); local MS=Instance.new("UIStroke",Main); MS.Color=Color3.fromRGB(255,0,0); MS.Thickness=2
local Top = Instance.new("Frame", Main); Top.Size=UDim2.new(1,0,0,45); Top.BackgroundColor3=Color3.fromRGB(15,0,0); Top.BorderSizePixel=0; Instance.new("UICorner",Top).CornerRadius=UDim.new(0,12)
local Title = Instance.new("TextLabel", Top); Title.Size=UDim2.new(1,-60,1,0); Title.Position=UDim2.new(0,15,0,0); Title.BackgroundTransparency=1; Title.Text="ZAYON HUB V2 • 40 FUNÇÕES • MM2"; Title.TextColor3=Color3.fromRGB(255,0,0); Title.Font=Enum.Font.GothamBlack; Title.TextSize=16; Title.TextXAlignment=Enum.TextXAlignment.Left
local X = Instance.new("TextButton", Top); X.Size=UDim2.new(0,30,0,30); X.Position=UDim2.new(1,-38,0,7); X.BackgroundColor3=Color3.fromRGB(255,0,0); X.Text="X"; X.TextColor3=Color3.new(1,1,1); X.Font=Enum.Font.GothamBold; Instance.new("UICorner",X).CornerRadius=UDim.new(0,8)

local TabsF = Instance.new("Frame", Main); TabsF.Size=UDim2.new(0,135,1,-55); TabsF.Position=UDim2.new(0,10,0,50); TabsF.BackgroundColor3=Color3.fromRGB(12,12,12); TabsF.BorderSizePixel=0; Instance.new("UICorner",TabsF).CornerRadius=UDim.new(0,10)
local Content = Instance.new("Frame", Main); Content.Size=UDim2.new(1,-160,1,-55); Content.Position=UDim2.new(0,150,0,50); Content.BackgroundColor3=Color3.fromRGB(12,12,12); Content.BorderSizePixel=0; Instance.new("UICorner",Content).CornerRadius=UDim.new(0,10)
local Pages={}
local function Page(name)
 local f=Instance.new("ScrollingFrame", Content); f.Size=UDim2.new(1,-10,1,-10); f.Position=UDim2.new(0,5,0,5); f.BackgroundTransparency=1; f.ScrollBarThickness=3; f.ScrollBarImageColor3=Color3.fromRGB(255,0,0); f.AutomaticCanvasSize=Enum.AutomaticSize.Y; f.Visible=false
 local l=Instance.new("UIListLayout", f); l.Padding=UDim.new(0,5); Pages[name]=f; return f
end
local P_ESP=Page("ESP"); local P_AIM=Page("AIMBOT"); local P_PLR=Page("PLAYER"); local P_FARM=Page("FARM"); local P_SHER=Page("SHERIFF"); local P_MURD=Page("MURDERER")
local function Show(n) for k,v in pairs(Pages) do v.Visible=(k==n) end end
local function Tab(name,y)
 local b=Instance.new("TextButton", TabsF); b.Size=UDim2.new(1,-16,0,38); b.Position=UDim2.new(0,8,0,y); b.BackgroundColor3=Color3.fromRGB(20,20,20); b.Text=name; b.TextColor3=Color3.new(1,1,1); b.Font=Enum.Font.GothamBold; b.TextSize=12; Instance.new("UICorner",b).CornerRadius=UDim.new(0,8)
 b.MouseButton1Click:Connect(function() Show(name) for _,o in pairs(TabsF:GetChildren()) do if o:IsA("TextButton") then o.BackgroundColor3=Color3.fromRGB(20,20,20) end end b.BackgroundColor3=Color3.fromRGB(255,0,0) end)
end
Tab("ESP",10); Tab("AIMBOT",54); Tab("PLAYER",98); Tab("FARM",142); Tab("SHERIFF",186); Tab("MURDERER",230); Show("ESP")

local function Toggle(parent, text, key, def)
 local f=Instance.new("Frame", parent); f.Size=UDim2.new(1,0,0,34); f.BackgroundColor3=Color3.fromRGB(18,18,18); f.BorderSizePixel=0; Instance.new("UICorner",f).CornerRadius=UDim.new(0,8)
 local l=Instance.new("TextLabel", f); l.Size=UDim2.new(1,-70,1,0); l.Position=UDim2.new(0,10,0,0); l.BackgroundTransparency=1; l.Text=text; l.TextColor3=Color3.new(1,1,1); l.Font=Enum.Font.Gotham; l.TextSize=12; l.TextXAlignment=Enum.TextXAlignment.Left
 local btn=Instance.new("TextButton", f); btn.Size=UDim2.new(0,45,0,22); btn.Position=UDim2.new(1,-55,0.5,-11); btn.BackgroundColor3=def and Color3.fromRGB(255,0,0) or Color3.fromRGB(60,60,60); btn.Text=""; Instance.new("UICorner",btn).CornerRadius=UDim.new(1,0)
 local s=def; C[key]=def
 btn.MouseButton1Click:Connect(function() s=not s; btn.BackgroundColor3=s and Color3.fromRGB(255,0,0) or Color3.fromRGB(60,60,60); C[key]=s
  if key=="Reset" and s then LP.Character.Humanoid.Health=0; C.Reset=false; btn.BackgroundColor3=Color3.fromRGB(60,60,60) end
  if key=="Collect" and s then for _,v in pairs(workspace:GetDescendants()) do if v.Name=="Coin" and v:IsA("BasePart") then LP.Character.HumanoidRootPart.CFrame=v.CFrame end task.wait(0.05) end end
 end)
end
local function Slider(parent, text, key, min, max, def)
 local f=Instance.new("Frame", parent); f.Size=UDim2.new(1,0,0,42); f.BackgroundColor3=Color3.fromRGB(18,18,18); f.BorderSizePixel=0; Instance.new("UICorner",f).CornerRadius=UDim.new(0,8)
 local l=Instance.new("TextLabel", f); l.Size=UDim2.new(1,0,0,20); l.Position=UDim2.new(0,10,0,2); l.BackgroundTransparency=1; l.Text=text..": "..def; l.TextColor3=Color3.new(1,1,1); l.Font=Enum.Font.Gotham; l.TextSize=12; l.TextXAlignment=Enum.TextXAlignment.Left
 local bar=Instance.new("TextButton", f); bar.Size=UDim2.new(1,-20,0,8); bar.Position=UDim2.new(0,10,0,28); bar.BackgroundColor3=Color3.fromRGB(50,50,50); bar.Text=""; Instance.new("UICorner",bar).CornerRadius=UDim.new(1,0)
 local fill=Instance.new("Frame", bar); fill.Size=UDim2.new((def-min)/(max-min),0,1,0); fill.BackgroundColor3=Color3.fromRGB(255,0,0); fill.BorderSizePixel=0; Instance.new("UICorner",fill).CornerRadius=UDim.new(1,0)
 bar.MouseButton1Click:Connect(function() local x=math.clamp((UIS:GetMouseLocation().X-bar.AbsolutePosition.X)/bar.AbsoluteSize.X,0,1); local val=math.floor(min+(max-min)*x); fill.Size=UDim2.new(x,0,1,0); l.Text=text..": "..val; C[key]=val end)
end

-- 10 ESP
Toggle(P_ESP,"1. ESP Sheriff","ESP_Sheriff",true); Toggle(P_ESP,"2. ESP Murderer","ESP_Murderer",true); Toggle(P_ESP,"3. ESP Inocente","ESP_Innocent",false); Toggle(P_ESP,"4. ESP Arma (Gun)","ESP_Gun",true); Toggle(P_ESP,"5. ESP Faca","ESP_Knife",true); Toggle(P_ESP,"6. ESP Moedas","ESP_Coin",false); Toggle(P_ESP,"7. ESP Nome","ESP_Name",true); Toggle(P_ESP,"8. ESP Caixa (Box)","ESP_Box",true); Toggle(P_ESP,"9. ESP Linha (Tracer)","ESP_Line",false); Toggle(P_ESP,"10. ESP Distância","ESP_Dist",true)
-- 6 AIMBOT
Toggle(P_AIM,"11. Aimbot","Aim",false); Toggle(P_AIM,"12. Mostrar FOV","ShowFOV",true); Slider(P_AIM,"13. FOV","FOV",30,300,120); Slider(P_AIM,"14. Suavidade","Smooth",1,10,2); Toggle(P_AIM,"15. Auto Shoot","AutoShoot",false); Toggle(P_AIM,"16. Silent Aim","Silent",false)
-- 10 PLAYER
Toggle(P_PLR,"17. Speed","Speed",false); Slider(P_PLR,"18. Valor Speed","SpeedV",16,150,50); Toggle(P_PLR,"19. Jump Alto","Jump",false); Slider(P_PLR,"20. Valor Jump","JumpV",50,200,80); Toggle(P_PLR,"21. Fly","Fly",false); Toggle(P_PLR,"22. Noclip","Noclip",false); Toggle(P_PLR,"23. Invisível","Invis",false); Toggle(P_PLR,"24. Infinite Jump","InfJump",false); Toggle(P_PLR,"25. God Mode","God",false); Toggle(P_PLR,"26. No Fall Damage","NoFall",false)
-- FARM + EXTRA PLAYER
Toggle(P_FARM,"27. Auto Farm Moedas","Farm",false); Toggle(P_FARM,"28. Farm AFK","FarmAFK",false); Toggle(P_FARM,"29. Teleport nas Moedas","TP_Coin",false); Toggle(P_FARM,"30. Coletar Tudo de Uma Vez","Collect",false); Toggle(P_FARM,"31. Anti-AFK","AntiAFK",true); Toggle(P_FARM,"32. Reset Rápido","Reset",false)
-- SHERIFF
Toggle(P_SHER,"33. Auto Shoot Murderer","SheriffShoot",false); Toggle(P_SHER,"34. Pegar Arma Automático","AutoGun",false); Toggle(P_SHER,"35. Aim Automático na Arma","SheriffAim",false)
-- MURDERER
Toggle(P_MURD,"36. Kill Aura","KillAura",false); Toggle(P_MURD,"37. Speed Murderer","MurdererSpeed",false); Toggle(P_MURD,"38. Teleport no Player","TP_Player",false); Toggle(P_MURD,"39. Arremesso Perfeito","PerfectThrow",false); Toggle(P_MURD,"40. Esconder Faca","HideKnife",false)

local function ToggleMenu() Main.Visible=not Main.Visible end
Float.MouseButton1Click:Connect(ToggleMenu); X.MouseButton1Click:Connect(ToggleMenu)
UIS.InputBegan:Connect(function(i,gp) if not gp and i.KeyCode==Enum.KeyCode.RightShift then ToggleMenu() end end)
-- Arrastar
local function Drag(gui, handle) local d,s,p; handle.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then d=true; s=i.Position; p=gui.Position end end); UIS.InputChanged:Connect(function(i) if d and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then local dl=i.Position-s; gui.Position=UDim2.new(p.X.Scale,p.X.Offset+dl.X,p.Y.Scale,p.Y.Offset+dl.Y) end end); UIS.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then d=false end end) end
Drag(Float, Float); Drag(Main, Top)

-- LOGICA
local function GetRole(plr)
 local bp=plr:FindFirstChild("Backpack"); local ch=plr.Character; local g,k=false,false
 if bp then for _,t in pairs(bp:GetChildren()) do if t.Name=="Gun" then g=true end if t.Name=="Knife" then k=true end end end
 if ch then for _,t in pairs(ch:GetChildren()) do if t.Name=="Gun" then g=true end if t.Name=="Knife" then k=true end end end
 if k then return "Murderer" end if g then return "Sheriff" end return "Innocent"
end
local ESPs={}
local FOVC=Drawing.new("Circle"); FOVC.Thickness=2; FOVC.NumSides=64; FOVC.Color=Color3.fromRGB(255,0,0)
local flyBV, flyBG
RS.RenderStepped:Connect(function()
 FOVC.Visible=C.Aim and C.ShowFOV; FOVC.Position=Vector2.new(Cam.ViewportSize.X/2, Cam.ViewportSize.Y/2); FOVC.Radius=C.FOV
 local char=LP.Character; local hum=char and char:FindFirstChildOfClass("Humanoid"); local hrp=char and char:FindFirstChild("HumanoidRootPart")
 -- ESP
 for _,plr in pairs(Players:GetPlayers()) do
  if plr~=LP and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") and plr.Character:FindFirstChild("Head") then
   local role=GetRole(plr); local show=false; local col=Color3.new(1,1,1)
   if role=="Sheriff" and C.ESP_Sheriff then show=true; col=Color3.fromRGB(0,170,255) end
   if role=="Murderer" and C.ESP_Murderer then show=true; col=Color3.fromRGB(255,0,0) end
   if role=="Innocent" and C.ESP_Innocent then show=true; col=Color3.fromRGB(0,255,0) end
   if show then
    if not ESPs[plr] then local hl=Instance.new("Highlight"); hl.FillTransparency=0.6; hl.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop; hl.Parent=plr.Character; ESPs[plr]=hl
     local bg=Instance.new("BillboardGui"); bg.Size=UDim2.new(0,140,0,35); bg.AlwaysOnTop=true; bg.Parent=plr.Character.Head
     local lb=Instance.new("TextLabel", bg); lb.Size=UDim2.new(1,0,1,0); lb.BackgroundTransparency=1; lb.Font=Enum.Font.GothamBold; lb.TextSize=11; ESPs[plr.."_txt"]=lb; ESPs[plr.."_bg"]=bg end
    local hl=ESPs[plr]; hl.FillColor=col; hl.OutlineColor=col
    local dist=math.floor((hrp and (plr.Character.HumanoidRootPart.Position-hrp.Position).Magnitude or 0))
    local txt=plr.Name; if C.ESP_Name then txt=txt.." | "..role end; if C.ESP_Dist then txt=txt.." ["..dist.."m]" end
    if ESPs[plr.."_txt"] then ESPs[plr.."_txt"].Text=txt; ESPs[plr.."_txt"].TextColor3=col end
   else if ESPs[plr] then ESPs[plr]:Destroy(); ESPs[plr]=nil; if ESPs[plr.."_bg"] then ESPs[plr.."_bg"]:Destroy(); ESPs[plr.."_bg"]=nil end end end
  end
 end
 -- PLAYER
 if hum and hrp then
  hum.WalkSpeed=C.Speed and C.SpeedV or (C.MurdererSpeed and GetRole(LP)=="Murderer" and 55 or 16)
  hum.JumpPower=C.Jump and C.JumpV or 50
  if C.God then hum.MaxHealth=math.huge; hum.Health=math.huge end
  if C.NoFall then hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown,false) end
  if C.Invis then for _,p in pairs(char:GetDescendants()) do if p:IsA("BasePart") then p.Transparency=1 end if p:IsA("Decal") then p.Transparency=1 end end
  else for _,p in pairs(char:GetDescendants()) do if p:IsA("BasePart") and p.Name~="HumanoidRootPart" then p.Transparency=0 end end end
  -- Fly
  if C.Fly then if not flyBV then flyBV=Instance.new("BodyVelocity", hrp); flyBV.MaxForce=Vector3.new(1e9,1e9,1e9); flyBG=Instance.new("BodyGyro", hrp); flyBG.MaxTorque=Vector3.new(1e9,1e9,1e9) end
   local dir=Vector3.new(0,0,0); if UIS:IsKeyDown(Enum.KeyCode.W) then dir=dir+Cam.CFrame.LookVector end if UIS:IsKeyDown(Enum.KeyCode.S) then dir=dir-Cam.CFrame.LookVector end if UIS:IsKeyDown(Enum.KeyCode.Space) then dir=dir+Vector3.new(0,1,0) end if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then dir=dir-Vector3.new(0,1,0) end
   flyBV.Velocity=dir*60; flyBG.CFrame=Cam.CFrame
  else if flyBV then flyBV:Destroy(); flyBV=nil; flyBG:Destroy(); flyBG=nil end end
 end
 -- AIMBOT
 if C.Aim then local best,bd=nil,C.FOV; local myRole=GetRole(LP)
  for _,plr in pairs(Players:GetPlayers()) do if plr~=LP and plr.Character and plr.Character:FindFirstChild("Head") then local r=GetRole(plr); local tgt=false; if myRole=="Sheriff" and r=="Murderer" then tgt=true end if myRole=="Murderer" then tgt=true end if myRole=="Innocent" and r=="Murderer" then tgt=true end
   if tgt then local pos,on=Cam:WorldToViewportPoint(plr.Character.Head.Position); if on then local d=(Vector2.new(pos.X,pos.Y)-Vector2.new(Cam.ViewportSize.X/2,Cam.ViewportSize.Y/2)).Magnitude; if d<bd then bd=d; best=plr end end end end end
  if best then local des=CFrame.lookAt(Cam.CFrame.Position, best.Character.Head.Position); Cam.CFrame=Cam.CFrame:Lerp(des, 1/C.Smooth)
   if (C.AutoShoot or C.SheriffShoot) and char then local tool=char:FindFirstChild("Gun") or char:FindFirstChild("Knife"); if tool then tool:Activate() end end end end
 -- KILL AURA + MURDERER
 if C.KillAura and GetRole(LP)=="Murderer" and hrp then for _,plr in pairs(Players:GetPlayers()) do if plr~=LP and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then if (plr.Character.HumanoidRootPart.Position-hrp.Position).Magnitude<14 then local k=char:FindFirstChild("Knife"); if k then k:Activate() end end end end end
 if C.TP_Player and hrp then local near=nil; local nd=999; for _,plr in pairs(Players:GetPlayers()) do if plr~=LP and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then local d=(plr.Character.HumanoidRootPart.Position-hrp.Position).Magnitude; if d<nd then nd=d; near=plr end end end; if near then hrp.CFrame=near.Character.HumanoidRootPart.CFrame+Vector3.new(0,0,3) end; C.TP_Player=false end
 -- SHERIFF AUTO GUN
 if C.AutoGun and char and GetRole(LP)=="Innocent" then for _,v in pairs(workspace:GetDescendants()) do if v.Name=="GunDrop" and v:IsA("BasePart") then hrp.CFrame=v.CFrame; task.wait(0.2) end end end
 -- FARM
 if (C.Farm or C.FarmAFK) and hrp then for _,v in pairs(workspace:GetDescendants()) do if v.Name=="Coin" and v:IsA("BasePart") then hrp.CFrame=v.CFrame+Vector3.new(0,1,0); task.wait(0.12) break end end end
 if C.TP_Coin and hrp then local c=workspace:FindFirstChild("Coin"); if c then hrp.CFrame=c.CFrame end end
 -- ESP GUN / KNIFE / COIN no mapa
 for _,v in pairs(workspace:GetDescendants()) do
  if v.Name=="GunDrop" and C.ESP_Gun and not v:FindFirstChild("ZAYON_ESP") then local b=Instance.new("BillboardGui", v); b.Name="ZAYON_ESP"; b.Size=UDim2.new(0,80,0,20); b.AlwaysOnTop=true; local l=Instance.new("TextLabel", b); l.Size=UDim2.new(1,0,1,0); l.BackgroundTransparency=1; l.Text="🔫 ARMA"; l.TextColor3=Color3.fromRGB(0,170,255); l.Font=Enum.Font.GothamBold end
 end
end)
UIS.JumpRequest:Connect(function() if C.InfJump and LP.Character then LP.Character:FindFirstChildOfClass("Humanoid"):ChangeState(Enum.HumanoidStateType.Jumping) end end)
RS.Stepped:Connect(function() if C.Noclip and LP.Character then for _,p in pairs(LP.Character:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide=false end end end end)
-- Anti-AFK
if C.AntiAFK then local VU=game:GetService("VirtualUser"); LP.Idled:Connect(function() VU:Button2Down(Vector2.new(0,0), Cam.CFrame); task.wait(1); VU:Button2Up(Vector2.new(0,0), Cam.CFrame) end) end
print("ZAYON HUB V2 - 40 FUNCOES CARREGADO")
