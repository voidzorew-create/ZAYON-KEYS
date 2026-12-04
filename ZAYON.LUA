-- ZAYON HUB | MM2 | Lua (Roblox exploit) | loader + UI + módulos
-- uso: cole no executor e execute. API: getgenv, game:GetService, hookfunction, etc.
-- nota: offsets/remotes do MM2 mudam por update — os nomes de remote estão listados
--       como constantes no topo pra você trocar sem caçar no código.

--=====================================================================
-- CONFIG
--=====================================================================
local HUB = {
    name    = "ZAYON HUB",
    version = "v1.0",
    color   = Color3.fromRGB(0, 255, 128),   -- verde neon
    bg      = Color3.fromRGB(8, 8, 8),
    accent2 = Color3.fromRGB(0, 200, 100),
}

-- nomes de remote/objetos do MM2 (ajuste se o jogo renomear)
local REMOTES = {
    knifeHit    = "KnifeHit",
    shoot       = "Shoot",
    coinEvent   = "CoinEvent",
    eventEvent  = "EventEvent",
}

local Players    = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS        = game:GetService("UserInputService")
local RS         = game:GetService("ReplicatedStorage")
local LP         = Players.LocalPlayer

--=====================================================================
-- ESTADO
--=====================================================================
local State = {
    autoFarm     = false,
    autoEvents   = false,
    esp          = false,
    aimbot       = false,
    silentAim    = false,
    killAll      = false,
    killAura     = false,
    auraRange    = 12,
    speedHack    = false,
    speedValue   = 60,
    godmode      = false,
    noclip       = false,
    fullbright   = false,
    autoWin      = false,
}

local ESPObjects = {}   -- [player] = {highlight, billboard}
local SilentConns = {}  -- conexões de silent aim

--=====================================================================
-- UTIL
--=====================================================================
local function notify(text, dur)
    local gui = Instance.new("ScreenGui")
    gui.Name = "ZAYON_NOTIFY"
    gui.ResetOnSpawn = false
    gui.Parent = game:GetService("CoreGui")

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 260, 0, 46)
    frame.Position = UDim2.new(0.5, -130, 0, 20)
    frame.BackgroundColor3 = HUB.bg
    frame.BorderSizePixel = 0
    frame.Parent = gui

    local stroke = Instance.new("UIStroke")
    stroke.Color = HUB.color
    stroke.Thickness = 1.5
    stroke.Parent = frame

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -16, 1, -8)
    label.Position = UDim2.new(0, 8, 0, 4)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = HUB.color
    label.Font = Enum.Font.GothamBold
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame

    task.delay(dur or 3, function()
        gui:Destroy()
    end)
end

local function getChar()
    return LP.Character or LP.CharacterAdded:Wait()
end

local function getHRP()
    local c = getChar()
    return c:FindFirstChild("HumanoidRootPart")
end

local function getHum()
    local c = getChar()
    return c:FindFirstChildOfClass("Humanoid")
end

local function isAlive(plr)
    local c = plr and plr.Character
    local h = c and c:FindFirstChildOfClass("Humanoid")
    return h and h.Health > 0
end

--=====================================================================
-- UI BUILDER
--=====================================================================
local function buildUI()
    local screen = Instance.new("ScreenGui")
    screen.Name = "ZAYON_HUB_UI"
    screen.ResetOnSpawn = false
    screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    screen.Parent = game:GetService("CoreGui")

    -- MAIN
    local main = Instance.new("Frame")
    main.Size = UDim2.new(0, 560, 0, 380)
    main.Position = UDim2.new(0.5, -280, 0.5, -190)
    main.BackgroundColor3 = HUB.bg
    main.BorderSizePixel = 0
    main.Active = true
    main.Draggable = true
    main.Parent = screen

    Instance.new("UICorner", main).CornerRadius = UDim.new(0, 8)
    local mainStroke = Instance.new("UIStroke")
    mainStroke.Color = HUB.color
    mainStroke.Thickness = 1.5
    mainStroke.Parent = main

    -- TOP BAR
    local top = Instance.new("Frame")
    top.Size = UDim2.new(1, 0, 0, 44)
    top.BackgroundColor3 = HUB.accent2
    top.BackgroundTransparency = 0.85
    top.BorderSizePixel = 0
    top.Parent = main
    Instance.new("UICorner", top).CornerRadius = UDim.new(0, 8)

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -100, 1, 0)
    title.Position = UDim2.new(0, 14, 0, 0)
    title.BackgroundTransparency = 1
    title.Text = HUB.name .. "  " .. HUB.version
    title.TextColor3 = HUB.color
    title.Font = Enum.Font.GothamBlack
    title.TextSize = 18
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = top

    -- close
    local close = Instance.new("TextButton")
    close.Size = UDim2.new(0, 26, 0, 26)
    close.Position = UDim2.new(1, -34, 0, 9)
    close.BackgroundColor3 = HUB.bg
    close.Text = "×"
    close.TextColor3 = HUB.color
    close.Font = Enum.Font.GothamBold
    close.TextSize = 18
    close.Parent = top
    Instance.new("UICorner", close).CornerRadius = UDim.new(0, 4)
    close.MouseButton1Click:Connect(function() screen:Destroy() end)

    -- TAB LIST
    local tablist = Instance.new("Frame")
    tablist.Size = UDim2.new(0, 130, 1, -52)
    tablist.Position = UDim2.new(0, 8, 0, 48)
    tablist.BackgroundColor3 = HUB.bg
    tablist.BorderSizePixel = 0
    tablist.Parent = main

    local tablistLayout = Instance.new("UIListLayout")
    tablistLayout.Padding = UDim.new(0, 6)
    tablistLayout.Parent = tablist

    -- CONTENT
    local content = Instance.new("Frame")
    content.Size = UDim2.new(1, -152, 1, -52)
    content.Position = UDim2.new(0, 144, 0, 48)
    content.BackgroundColor3 = HUB.bg
    content.BorderSizePixel = 0
    content.Parent = main

    local pages = {}

    local function newTab(name)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, 0, 0, 30)
        btn.BackgroundColor3 = HUB.bg
        btn.Text = name
        btn.TextColor3 = HUB.color
        btn.Font = Enum.Font.GothamSemibold
        btn.TextSize = 13
        btn.TextXAlignment = Enum.TextXAlignment.Left
        btn.Parent = tablist

        local bpad = Instance.new("UIPadding", btn)
        bpad.PaddingLeft = UDim.new(0, 10)
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

        local page = Instance.new("ScrollingFrame")
        page.Size = UDim2.new(1, 0, 1, 0)
        page.BackgroundTransparency = 1
        page.BorderSizePixel = 0
        page.ScrollBarThickness = 3
        page.ScrollBarImageColor3 = HUB.color
        page.CanvasSize = UDim2.new(0, 0, 0, 0)
        page.Visible = false
        page.Parent = content

        local lay = Instance.new("UIListLayout")
        lay.Padding = UDim.new(0, 8)
        lay.Parent = page

        local pad = Instance.new("UIPadding", page)
        pad.PaddingTop = UDim.new(0, 6)

        lay:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            page.CanvasSize = UDim2.new(0, 0, 0, lay.AbsoluteContentSize.Y + 12)
        end)

        pages[name] = page

        btn.MouseButton1Click:Connect(function()
            for n, p in pairs(pages) do p.Visible = (n == name) end
            for _, b in ipairs(tablist:GetChildren()) do
                if b:IsA("TextButton") then
                    b.BackgroundColor3 = (b.Text == name) and HUB.accent2 or HUB.bg
                    b.BackgroundTransparency = (b.Text == name) and 0.7 or 0
                end
            end
        end)

        return page
    end

    local function newToggle(parent, text, key, cb)
        local holder = Instance.new("TextButton")
        holder.Size = UDim2.new(1, -8, 0, 32)
        holder.BackgroundColor3 = HUB.bg
        holder.BackgroundTransparency = 0.4
        holder.Text = ""
        holder.Parent = parent
        Instance.new("UICorner", holder).CornerRadius = UDim.new(0, 6)

        local stroke = Instance.new("UIStroke")
        stroke.Color = HUB.color
        stroke.Thickness = 1
        stroke.Transparency = 0.6
        stroke.Parent = holder

        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(1, -60, 1, 0)
        label.Position = UDim2.new(0, 10, 0, 0)
        label.BackgroundTransparency = 1
        label.Text = text
        label.TextColor3 = Color3.fromRGB(200, 255, 220)
        label.Font = Enum.Font.GothamMedium
        label.TextSize = 13
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.Parent = holder

        local toggle = Instance.new("Frame")
        toggle.Size = UDim2.new(0, 38, 0, 20)
        toggle.Position = UDim2.new(1, -46, 0.5, -10)
        toggle.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        toggle.Parent = holder
        Instance.new("UICorner", toggle).CornerRadius = UDim.new(0, 10)

        local knob = Instance.new("Frame")
        knob.Size = UDim2.new(0, 16, 0, 16)
        knob.Position = UDim2.new(0, 2, 0.5, -8)
        knob.BackgroundColor3 = Color3.fromRGB(120, 120, 120)
        knob.Parent = toggle
        Instance.new("UICorner", knob).CornerRadius = UDim.new(0, 8)

        holder.MouseButton1Click:Connect(function()
            State[key] = not State[key]
            local on = State[key]
            toggle.BackgroundColor3 = on and HUB.color or Color3.fromRGB(30, 30, 30)
            knob.Position = on and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
            knob.BackgroundColor3 = on and HUB.bg or Color3.fromRGB(120, 120, 120)
            if cb then pcall(cb, on) end
        end)
    end

    local function newSlider(parent, text, min, max, default, cb)
        local holder = Instance.new("Frame")
        holder.Size = UDim2.new(1, -8, 0, 44)
        holder.BackgroundColor3 = HUB.bg
        holder.BackgroundTransparency = 0.4
        holder.Parent = parent
        Instance.new("UICorner", holder).CornerRadius = UDim.new(0, 6)

        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(1, -20, 0, 18)
        label.Position = UDim2.new(0, 10, 0, 4)
        label.BackgroundTransparency = 1
        label.Text = text .. ": " .. default
        label.TextColor3 = Color3.fromRGB(200, 255, 220)
        label.Font = Enum.Font.GothamMedium
        label.TextSize = 12
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.Parent = holder

        local bar = Instance.new("Frame")
        bar.Size = UDim2.new(1, -20, 0, 6)
        bar.Position = UDim2.new(0, 10, 0, 28)
        bar.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        bar.Parent = holder
        Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 3)

        local fill = Instance.new("Frame")
        fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
        fill.BackgroundColor3 = HUB.color
        fill.Parent = bar
        Instance.new("UICorner", fill).CornerRadius = UDim.new(0, 3)

        local dragging = false
        bar.InputBegan:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                dragging = true
            end
        end)
        UIS.InputEnded:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                dragging = false
            end
        end)
        UIS.InputChanged:Connect(function(i)
            if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
                local rel = math.clamp((i.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
                local val = math.floor(min + (max - min) * rel)
                fill.Size = UDim2.new(rel, 0, 1, 0)
                label.Text = text .. ": " .. val
                if cb then pcall(cb, val) end
            end
        end)
    end

    --==================== ABAS ====================
    local pFarm = newTab("Farm")
    local pEsp  = newTab("ESP")
    local pAim  = newTab("Aimbot")
    local pCombat = newTab("Combat")
    local pMisc = newTab("Misc")

    -- FARM
    newToggle(pFarm, "Auto Farm — Moedas", "autoFarm", function(on)
        notify(on and "Auto Farm ON" or "Auto Farm OFF")
    end)
    newToggle(pFarm, "Auto Farm — Eventos", "autoEvents", function(on)
        notify(on and "Auto Events ON" or "Auto Events OFF")
    end)
    newToggle(pFarm, "Auto Win (farm round)", "autoWin", function(on)
        notify(on and "Auto Win ON" or "Auto Win OFF")
    end)

    -- ESP
    newToggle(pEsp, "ESP (Murderer / Sheriff / Innocent)", "esp", function(on)
        notify(on and "ESP ON" or "ESP OFF")
    end)
    newToggle(pEsp, "Fullbright", "fullbright", function(on)
        local l = game:GetService("Lighting")
        if on then
            l.Ambient = Color3.fromRGB(255, 255, 255)
            l.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
            l.Brightness = 3
        else
            l.Ambient = Color3.fromRGB(70, 70, 70)
            l.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
            l.Brightness = 1
        end
    end)

    -- AIMBOT
    newToggle(pAim, "Aimbot (camera lock)", "aimbot")
    newToggle(pAim, "Silent Aim (hitbox redirecionado)", "silentAim", function(on)
        if not on and hookmetamethod then
            -- restore não trivial; recarrega o script se necessário
        end
    end)

    -- COMBAT
    newToggle(pCombat, "Kill All", "killAll", function(on)
        if on then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LP and isAlive(plr) then
                    local char = plr.Character
                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                    local hum = char and char:FindFirstChildOfClass("Humanoid")
                    if hrp and hum then
                        pcall(function()
                            local ev = RS:FindFirstChild(REMOTES.knifeHit, true)
                            if ev then
                                ev:FireServer(hrp.Position)
                            end
                            hum.Health = 0
                        end)
                    end
                end
            end
            notify("Kill All fired")
        end
    end)
    newToggle(pCombat, "Kill Aura", "killAura")
    newSlider(pCombat, "Aura Range", 5, 30, 12, function(v) State.auraRange = v end)

    -- MISC
    newToggle(pMisc, "Speed Hack", "speedHack", function(on)
        local hum = getHum()
        if hum then hum.WalkSpeed = on and State.speedValue or 16 end
    end)
    newSlider(pMisc, "Speed", 20, 200, 60, function(v)
        State.speedValue = v
        if State.speedHack then
            local hum = getHum()
            if hum then hum.WalkSpeed = v end
        end
    end)
    newToggle(pMisc, "Godmode", "godmode", function(on)
        local hum = getHum()
        if hum then hum.Health = hum.MaxHealth end
    end)
    newToggle(pMisc, "Noclip", "noclip")
end

--=====================================================================
-- ESP — murderer / sheriff / innocent via highlight + billboard
--=====================================================================
local function roleOf(plr)
    -- MM2 expõe role via StringValue "Role" no character (varia)
    local char = plr.Character
    if not char then return "Innocent" end
    local r = char:FindFirstChild("Role")
    if r and r:IsA("StringValue") then return r.Value end
    -- fallback: nomes/atributos de arma
    if char:FindFirstChild("Knife") or char:FindFirstChild("KnifeTool") then return "Murderer" end
    if char:FindFirstChild("Gun") or char:FindFirstChild("Revolver") then return "Sheriff" end
    return "Innocent"
end

local ROLE_COLORS = {
    Murderer = Color3.fromRGB(255, 60, 60),
    Sheriff  = Color3.fromRGB(80, 180, 255),
    Innocent = Color3.fromRGB(0, 255, 128),
}

local function clearESP(plr)
    local d = ESPObjects[plr]
    if not d then return end
    if d.highlight then d.highlight:Destroy() end
    if d.billboard then d.billboard:Destroy() end
    ESPObjects[plr] = nil
end

local function buildESP(plr)
    if plr == LP then return end
    local char = plr.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    clearESP(plr)

    local role = roleOf(plr)
    local col  = ROLE_COLORS[role] or ROLE_COLORS.Innocent

    local hl = Instance.new("Highlight")
    hl.Name = "ZAYON_ESP"
    hl.Adornee = char
    hl.FillColor = col
    hl.FillTransparency = 0.55
    hl.OutlineColor = col
    hl.OutlineTransparency = 0
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Parent = char

    local bb = Instance.new("BillboardGui")
    bb.Name = "ZAYON_TAG"
    bb.Size = UDim2.new(0, 120, 0, 24)
    bb.StudsOffset = Vector3.new(0, 2.5, 0)
    bb.AlwaysOnTop = true
    bb.Adornee = hrp
    bb.Parent = char

    local txt = Instance.new("TextLabel")
    txt.Size = UDim2.new(1, 0, 1, 0)
    txt.BackgroundTransparency = 1
    txt.Text = role
    txt.TextColor3 = col
    txt.Font = Enum.Font.GothamBold
    txt.TextSize = 14
    txt.TextStrokeTransparency = 0.5
    txt.Parent = bb

    ESPObjects[plr] = { highlight = hl, billboard = bb }
end

local function refreshESP()
    if not State.esp then
        for plr in pairs(ESPObjects) do clearESP(plr) end
        return
    end
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP and isAlive(plr) then buildESP(plr) else clearESP(plr) end
    end
end

Players.PlayerRemoving:Connect(clearESP)

--=====================================================================
-- AIMBOT (camera lock)
--=====================================================================
local function closestToCursor()
    local cam = workspace.CurrentCamera
    local best, bestDist = nil, math.huge
    local mp = UIS:GetMouseLocation()
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP and isAlive(plr) then
            local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                local sp, onScreen = cam:WorldToViewportPoint(hrp.Position)
                if onScreen then
                    local d = (Vector2.new(sp.X, sp.Y) - Vector2.new(mp.X, mp.Y)).Magnitude
                    if d < bestDist then bestDist, best = d, hrp end
                end
            end
        end
    end
    return best
end

--=====================================================================
-- SILENT AIM — hook no mouse.Hit para redirecionar
--=====================================================================
local function enableSilentAim(on)
    if on then
        if not hookmetamethod then notify("executor sem hookmetamethod"); return end
        local old
        old = hookmetamethod(game, "__index", function(self, k)
            if State.silentAim and k == "Hit" and self == game:GetService("Players").LocalPlayer:GetMouse() then
                local t = closestToCursor()
                if t then return CFrame.new(t.Position) end
            end
            return old(self, k)
        end)
        notify("Silent Aim ON")
    else
        notify("Silent Aim OFF (recarregue se hook persistir)")
    end
end

--=====================================================================
-- LOOPS
--=====================================================================
-- auto farm moedas: dispara remote de coin quando perto
RunService.Heartbeat:Connect(function()
    if State.autoFarm then
        local hrp = getHRP()
        if hrp then
            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj.Name == "Coin" and obj:IsA("BasePart") then
                    if (obj.Position - hrp.Position).Magnitude < 20 then
                        pcall(function()
                            local ev = RS:FindFirstChild(REMOTES.coinEvent, true)
                            if ev then ev:FireServer(obj) end
                            obj:Destroy()
                        end)
                    end
                end
            end
        end
    end
end)

-- auto events
RunService.Heartbeat:Connect(function()
    if State.autoEvents then
        pcall(function()
            local ev = RS:FindFirstChild(REMOTES.eventEvent, true)
            if ev then ev:FireServer() end
        end)
    end
end)

-- esp refresh
task.spawn(function()
    while true do
        pcall(refreshESP)
        task.wait(0.5)
    end
end)

-- aimbot
RunService.RenderStepped:Connect(function()
    if State.aimbot then
        local t = closestToCursor()
        if t then
            workspace.CurrentCamera.CFrame = CFrame.new(
                workspace.CurrentCamera.CFrame.Position,
                t.Position
            )
        end
    end
end)

-- kill aura
RunService.Heartbeat:Connect(function()
    if not State.killAura then return end
    local hrp = getHRP()
    if not hrp then return end
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP and isAlive(plr) then
            local thrp = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
            if thrp and (thrp.Position - hrp.Position).Magnitude <= State.auraRange then
                pcall(function()
                    local ev = RS:FindFirstChild(REMOTES.knifeHit, true)
                    if ev then ev:FireServer(thrp.Position) end
                end)
            end
        end
    end
end)

-- noclip
RunService.Stepped:Connect(function()
    if State.noclip then
        local char = LP.Character
        if char then
            for _, p in ipairs(char:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = false end
            end
        end
    end
end)

-- speed sync
RunService.Heartbeat:Connect(function()
    if State.speedHack then
        local hum = getHum()
        if hum and hum.WalkSpeed ~= State.speedValue then
            hum.WalkSpeed = State.speedValue
        end
    end
end)

-- godmode loop
RunService.Heartbeat:Connect(function()
    if State.godmode then
        local hum = getHum()
        if hum and hum.Health < hum.MaxHealth then
            hum.Health = hum.MaxHealth
        end
    end
end)

--=====================================================================
-- BOOT
--=====================================================================
buildUI()
notify(HUB.name .. " " .. HUB.version .. " carregado")
