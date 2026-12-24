--[[ Xnhau hub - Style Redz | Part 1/4 | Logo: 103851320315196 ]]
print("[Xnhau hub] Loading...")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")

local LP = Players.LocalPlayer
local LOGO_ID = "rbxassetid://103851320315196"

local C = {
    bg=Color3.fromRGB(18,18,22), card=Color3.fromRGB(28,28,34),
    card2=Color3.fromRGB(38,38,46), accent=Color3.fromRGB(255,70,70),
    text=Color3.fromRGB(230,230,230), dim=Color3.fromRGB(150,150,160),
    on=Color3.fromRGB(70,160,90),
}
local SEAS = {[2753915549]="Sea 1",[4442272183]="Sea 2",[7449423635]="Sea 3"}
local CurrentSea = SEAS[game.PlaceId] or "Unknown"

local Lib = {}
Lib.__index = Lib

local function corner(inst, r)
    local c = Instance.new("UICorner", inst)
    c.CornerRadius = UDim.new(0, r or 8)
    return c
end

-- FIX 3: PlayerGui có timeout, không treo
local function getPlayerGui()
    if not LP then return nil end
    local pg = LP:FindFirstChild("PlayerGui")
    if pg then return pg end
    local ok, result = pcall(function() return LP:WaitForChild("PlayerGui", 5) end)
    if ok and result then return result end
    return nil
end

local function toast(msg, kind)
    if not LP then return end
    local pg = LP:FindFirstChild("PlayerGui")
    if not pg then return end
    local sg = pg:FindFirstChild("XnhauHub")
    if not sg then return end
    local holder = sg:FindFirstChild("Toasts")
    if not holder then
        holder = Instance.new("Frame")
        holder.Name = "Toasts"
        holder.Size = UDim2.new(0,260,1,0)
        holder.Position = UDim2.new(1,-270,0,60)
        holder.BackgroundTransparency = 1
        holder.Parent = sg
        local l = Instance.new("UIListLayout", holder)
        l.Padding = UDim.new(0,6)
        l.VerticalAlignment = Enum.VerticalAlignment.Top
    end
    local t = Instance.new("Frame")
    t.Size = UDim2.new(1,0,0,36)
    t.BackgroundColor3 = C.card2
    t.BorderSizePixel = 0
    t.Parent = holder
    corner(t, 6)
    local s = Instance.new("UIStroke", t)
    s.Color = kind=="error" and Color3.fromRGB(220,60,60) or (kind=="ok" and C.on or C.accent)
    s.Thickness = 1
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1,-12,1,0)
    lbl.Position = UDim2.new(0,8,0,0)
    lbl.BackgroundTransparency = 1
    lbl.Text = msg
    lbl.TextColor3 = C.text
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextTruncate = Enum.TextTruncate.AtEnd
    lbl.Parent = t
    task.delay(3, function()
        if t.Parent then
            TweenService:Create(t, TweenInfo.new(0.25), {BackgroundTransparency=1}):Play()
            TweenService:Create(lbl, TweenInfo.new(0.25), {TextTransparency=1}):Play()
            task.wait(0.3)
            if t.Parent then t:Destroy() end
        end
    end)
end

function Lib:CreateWindow(cfg)
    local pg = getPlayerGui()
    if not pg then
        warn("[Xnhau hub] FAIL: PlayerGui không có - không tạo được menu")
        return nil
    end
    local sg = Instance.new("ScreenGui")
    sg.Name = "XnhauHub"
    sg.ResetOnSpawn = false
    sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    local coreOk = pcall(function() sg.Parent = game:GetService("CoreGui") end)
    if not coreOk or not sg.Parent then
        sg.Parent = pg
    end

    local win = Instance.new("Frame")
    win.Size = UDim2.new(0,580,0,460)
    win.Position = UDim2.new(0.5,-290,0.5,-230)
    win.BackgroundColor3 = C.bg
    win.BorderSizePixel = 0
    win.Active = true
    win.Draggable = true
    win.Parent = sg
    corner(win, 12)
    local st = Instance.new("UIStroke", win)
    st.Color = C.accent
    st.Thickness = 1.5
    st.Transparency = 0.25

    local top = Instance.new("Frame")
    top.Size = UDim2.new(1,0,0,46)
    top.BackgroundColor3 = C.card
    top.BorderSizePixel = 0
    top.Parent = win
    corner(top, 12)
    local topFix = Instance.new("Frame")
    topFix.Size = UDim2.new(1,0,0,12)
    topFix.Position = UDim2.new(0,0,1,-12)
    topFix.BackgroundColor3 = C.card
    topFix.BorderSizePixel = 0
    topFix.Parent = top

    local logo = Instance.new("Frame")
    logo.Size = UDim2.new(0,30,0,30)
    logo.Position = UDim2.new(0,12,0.5,-15)
    logo.BackgroundColor3 = C.accent
    logo.BorderSizePixel = 0
    logo.Parent = top
    corner(logo, 8)
    local logoImg = Instance.new("ImageLabel")
    logoImg.Name = "LogoImage"
    logoImg.Size = UDim2.new(1,0,1,0)
    logoImg.BackgroundTransparency = 1
    logoImg.Image = LOGO_ID
    logoImg.ScaleType = Enum.ScaleType.Fit
    logoImg.Parent = logo

    local ttl = Instance.new("TextLabel")
    ttl.Size = UDim2.new(0,200,1,0)
    ttl.Position = UDim2.new(0,50,0,0)
    ttl.BackgroundTransparency = 1
    ttl.Text = "Xnhau hub"
    ttl.TextColor3 = C.text
    ttl.Font = Enum.Font.GothamBold
    ttl.TextSize = 16
    ttl.TextXAlignment = Enum.TextXAlignment.Left
    ttl.Parent = top

    local sub = Instance.new("TextLabel")
    sub.Size = UDim2.new(0,200,1,0)
    sub.Position = UDim2.new(0,140,0,0)
    sub.BackgroundTransparency = 1
    sub.Text = "• "..CurrentSea
    sub.TextColor3 = C.accent
    sub.Font = Enum.Font.Gotham
    sub.TextSize = 11
    sub.TextXAlignment = Enum.TextXAlignment.Left
    sub.Parent = top

    local close = Instance.new("TextButton")
    close.Size = UDim2.new(0,30,0,30)
    close.Position = UDim2.new(1,-38,0,8)
    close.BackgroundColor3 = C.card2
    close.BorderSizePixel = 0
    close.Text = "×"
    close.TextColor3 = C.text
    close.Font = Enum.Font.GothamBold
    close.TextSize = 16
    close.Parent = top
    corner(close, 6)
    close.MouseButton1Click:Connect(function() sg:Destroy() end)

    local side = Instance.new("Frame")
    side.Size = UDim2.new(0,130,1,-46)
    side.Position = UDim2.new(0,0,0,46)
    side.BackgroundColor3 = C.card
    side.BorderSizePixel = 0
    side.Parent = win
    corner(side, 8)

    local sideScroll = Instance.new("ScrollingFrame")
    sideScroll.Size = UDim2.new(1,-8,1,-8)
    sideScroll.Position = UDim2.new(0,4,0,4)
    sideScroll.BackgroundTransparency = 1
    sideScroll.BorderSizePixel = 0
    sideScroll.ScrollBarThickness = 2
    sideScroll.ScrollBarImageColor3 = C.accent
    sideScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    sideScroll.Parent = side
    local sideLay = Instance.new("UIListLayout", sideScroll)
    sideLay.Padding = UDim.new(0,4)
    sideLay.SortOrder = Enum.SortOrder.LayoutOrder --[[ Xnhau hub - Style Redz | Part 2/4 ]]

    local content = Instance.new("ScrollingFrame")
    content.Size = UDim2.new(1,-150,1,-58)
    content.Position = UDim2.new(0,138,0,50)
    content.BackgroundTransparency = 1
    content.BorderSizePixel = 0
    content.ScrollBarThickness = 3
    content.ScrollBarImageColor3 = C.accent
    content.AutomaticCanvasSize = Enum.AutomaticSize.Y
    content.Parent = win
    local cLay = Instance.new("UIListLayout", content)
    cLay.Padding = UDim.new(0,5)
    cLay.SortOrder = Enum.SortOrder.LayoutOrder

    local Window = setmetatable({
        ScreenGui=sg, Main=win, Sidebar=sideScroll, Content=content,
        Tabs={}, Active=nil
    }, Lib)

    function Window:MakeTab(cfg)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1,-6,0,30)
        btn.BackgroundColor3 = C.card2
        btn.BorderSizePixel = 0
        btn.Text = "  "..(cfg.Icon or "•").."  "..cfg.Name
        btn.TextColor3 = C.dim
        btn.Font = Enum.Font.Gotham
        btn.TextSize = 12
        btn.TextXAlignment = Enum.TextXAlignment.Left
        btn.Parent = self.Sidebar
        corner(btn, 6)
        local tab = {Button=btn, Name=cfg.Name, Controls={}}
        table.insert(self.Tabs, tab)
        btn.MouseButton1Click:Connect(function() self:SelectTab(tab) end)
        if not self.Active then self:SelectTab(tab) end
        return tab
    end

    function Window:SelectTab(tab)
        self.Active = tab
        for _, t in ipairs(self.Tabs) do
            t.Button.BackgroundColor3 = (t==tab) and C.accent or C.card2
            t.Button.TextColor3 = (t==tab) and C.text or C.dim
        end
        for _, ch in ipairs(self.Content:GetChildren()) do
            if ch:IsA("GuiObject") and not ch:IsA("UIListLayout") then
                ch.Visible = false
            end
        end
        for _, ctl in ipairs(tab.Controls) do
            if ctl and ctl.Parent then ctl.Visible = true end
        end
        self.Content.CanvasPosition = Vector2.new(0,0)
    end

    return Window
end

function Lib:AddSection(tab, name)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1,-8,0,24)
    l.BackgroundTransparency = 1
    l.Text = "  ▸  "..name
    l.TextColor3 = C.accent
    l.Font = Enum.Font.GothamBold
    l.TextSize = 12
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = self.Content
    table.insert(tab.Controls, l)
end

-- FIX 2: Dùng TextButton làm row để mobile bấm được
function Lib:AddToggle(tab, cfg)
    local row = Instance.new("TextButton")
    row.Size = UDim2.new(1,-8,0,32)
    row.BackgroundColor3 = C.card
    row.BorderSizePixel = 0
    row.Text = ""
    row.AutoButtonColor = false
    row.Parent = self.Content
    corner(row, 6)
    table.insert(tab.Controls, row)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1,-60,1,0)
    lbl.Position = UDim2.new(0,10,0,0)
    lbl.BackgroundTransparency = 1
    lbl.Text = cfg.Name
    lbl.TextColor3 = C.text
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row
    local sw = Instance.new("Frame")
    sw.Size = UDim2.new(0,36,0,18)
    sw.Position = UDim2.new(1,-46,0.5,-9)
    sw.BackgroundColor3 = C.card2
    sw.BorderSizePixel = 0
    sw.Parent = row
    corner(sw, 9)
    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0,14,0,14)
    knob.Position = UDim2.new(0,2,0,2)
    knob.BackgroundColor3 = C.text
    knob.BorderSizePixel = 0
    knob.Parent = sw
    corner(knob, 7)
    local state = cfg.Default or false
    local function apply()
        local tp = state and UDim2.new(1,-16,0,2) or UDim2.new(0,2,0,2)
        TweenService:Create(knob, TweenInfo.new(0.12), {Position=tp}):Play()
        TweenService:Create(sw, TweenInfo.new(0.12), {BackgroundColor3=state and C.on or C.card2}):Play()
    end
    if state then apply() end
    if state and cfg.Callback then pcall(cfg.Callback, state) end
    row.MouseButton1Click:Connect(function()
        state = not state
        apply()
        if cfg.Callback then pcall(cfg.Callback, state) end
    end)
    return row
end

-- FIX 2b: Slider cũng cần input trên cả fill
function Lib:AddSlider(tab, cfg)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1,-8,0,44)
    row.BackgroundColor3 = C.card
    row.BorderSizePixel = 0
    row.Parent = self.Content
    corner(row, 6)
    table.insert(tab.Controls, row)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1,-60,0,18)
    lbl.Position = UDim2.new(0,10,0,4)
    lbl.BackgroundTransparency = 1
    lbl.Text = cfg.Name
    lbl.TextColor3 = C.text
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row
    local val = Instance.new("TextLabel")
    val.Size = UDim2.new(0,50,0,18)
    val.Position = UDim2.new(1,-56,0,4)
    val.BackgroundTransparency = 1
    val.Text = tostring(cfg.Default)
    val.TextColor3 = C.accent
    val.Font = Enum.Font.GothamBold
    val.TextSize = 12
    val.TextXAlignment = Enum.TextXAlignment.Right
    val.Parent = row
    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1,-20,0,6)
    bar.Position = UDim2.new(0,10,1,-12)
    bar.BackgroundColor3 = C.card2
    bar.BorderSizePixel = 0
    bar.Parent = row
    corner(bar, 3)
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((cfg.Default-cfg.Min)/(cfg.Max-cfg.Min),0,1,0)
    fill.BackgroundColor3 = C.accent
    fill.BorderSizePixel = 0
    fill.Parent = bar
    corner(fill, 3)
    local dragging = false
    local function startDrag(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1
           or i.UserInputType == Enum.UserInputType.Touch then
            dragging = true
        end
    end
    bar.InputBegan:Connect(startDrag)
    fill.InputBegan:Connect(startDrag)
    UIS.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1
           or i.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    RunService.RenderStepped:Connect(function()
        if dragging then
            local mp = UIS:GetMouseLocation()
            local pct = math.clamp((mp.X - bar.AbsolutePosition.X)/bar.AbsoluteSize.X, 0, 1)
            fill.Size = UDim2.new(pct,0,1,0)
            local v = math.floor(cfg.Min + (cfg.Max-cfg.Min)*pct)
            val.Text = tostring(v)
            if cfg.Callback then pcall(cfg.Callback, v) end
        end
    end)
    return row
end

function Lib:AddButton(tab, cfg)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1,-8,0,30)
    btn.BackgroundColor3 = C.card2
    btn.BorderSizePixel = 0
    btn.Text = "  "..cfg.Name
    btn.TextColor3 = C.accent
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 12
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.AutoButtonColor = false
    btn.Parent = self.Content
    corner(btn, 6)
    table.insert(tab.Controls, btn)
    btn.MouseButton1Click:Connect(function()
        if cfg.Callback then
            local ok, err = pcall(cfg.Callback)
            if not ok then toast(tostring(err), "error") end
        end
    end)
    return btn
end

function Lib:AddDropdown(tab, cfg)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1,-8,0,32)
    btn.BackgroundColor3 = C.card
    btn.BorderSizePixel = 0
    btn.AutoButtonColor = false
    local options = cfg.Options or {}
    local idx = 1
    for i, o in ipairs(options) do if o == cfg.Default then idx = i break end end
    btn.Text = "  "..cfg.Name..":  "..(options[idx] or "")
    btn.TextColor3 = C.text
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 12
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = self.Content
    corner(btn, 6)
    table.insert(tab.Controls, btn)
    btn.MouseButton1Click:Connect(function()
        if #options == 0 then return end
        idx = idx % #options + 1
        btn.Text = "  "..cfg.Name..":  "..options[idx]
        if cfg.Callback then pcall(cfg.Callback, options[idx]) end
    end)
    return btn
end

local Window = Lib:CreateWindow({Title="Xnhau hub"})
if not Window then
    warn("[Xnhau hub] Không tạo được Window - dừng.")
    return
end
print("[Xnhau hub] Window created OK")

local State = {
    noclip=false, fastAttack=false, autoFarm=false,
    speed=16, jump=50,
    espPlayers=false, espMobs=false, espFruits=false, espChests=false,
    aimLock=false, silentAim=false,
    targetMode="Nearest", selectedPlayer=nil, tpSpeed=300,
} --[[ Xnhau hub - Style Redz | Part 3/4 ]]

local MainTab = Window:MakeTab({Name="Main", Icon="🏠"})
Window:AddSection(MainTab, "Auto Farm")
local farmConn
Window:AddToggle(MainTab, {Name="Auto Farm (Nearest Mob)", Default=false, Callback=function(s)
    State.autoFarm = s
    if farmConn then farmConn:Disconnect(); farmConn = nil end
    if not s then return end
    farmConn = RunService.Heartbeat:Connect(function()
        local char = LP.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local best, bd = nil, math.huge
        for _, m in ipairs(Workspace:GetChildren()) do
            if m:IsA("Model") and m:FindFirstChildOfClass("Humanoid")
               and not Players:GetPlayerFromCharacter(m) and m ~= char then
                local r = m:FindFirstChild("HumanoidRootPart")
                if r then
                    local d = (r.Position - hrp.Position).Magnitude
                    if d < bd and d < 400 then bd = d; best = m end
                end
            end
        end
        if best then
            local r = best:FindFirstChild("HumanoidRootPart")
            if r then hrp.CFrame = CFrame.new(r.Position + Vector3.new(0,6,0)) end
        end
    end)
end}})
Window:AddToggle(MainTab, {Name="Fast Attack", Default=false, Callback=function(s) State.fastAttack = s end})
RunService.Heartbeat:Connect(function()
    if State.fastAttack and LP.Character then
        local tool = LP.Character:FindFirstChildOfClass("Tool")
        if tool then pcall(function() tool:Activate() end) end
    end
end)
Window:AddToggle(MainTab, {Name="Anti AFK", Default=true, Callback=function(s)
    if s then
        if not _G.XnhauAntiAFK then
            _G.XnhauAntiAFK = LP.Idled:Connect(function()
                local vu = game:GetService("VirtualUser")
                vu:CaptureController()
                vu:ClickButton2(Vector2.new())
            end)
        end
    else
        if _G.XnhauAntiAFK then _G.XnhauAntiAFK:Disconnect(); _G.XnhauAntiAFK = nil end
    end
end})
Window:AddSection(MainTab, "Watermark")
Window:AddToggle(MainTab, {Name="Show Watermark", Default=true, Callback=function(s) _G.XnhauWM = s end})

local TpTab = Window:MakeTab({Name="Teleport", Icon="🗺️"})
local Islands = {
    ["Sea 1"] = {
        {"Starter Island", CFrame.new(1048,16,1440)},
        {"Marine Fortress", CFrame.new(-5040,22,-4400)},
        {"Middle Town", CFrame.new(-500,50,400)},
        {"Jungle", CFrame.new(-1600,40,320)},
        {"Pirate Village", CFrame.new(-1200,5,3300)},
        {"Desert", CFrame.new(900,5,4200)},
        {"Frozen Village", CFrame.new(1150,5,-1300)},
        {"Sky Island", CFrame.new(-4500,180,-800)},
    },
    ["Sea 2"] = {
        {"Kingdom of Rose", CFrame.new(-240,22,2800)},
        {"Cafe", CFrame.new(-380,74,280)},
        {"Green Zone", CFrame.new(-1100,15,300)},
        {"Graveyard", CFrame.new(3000,5,-1000)},
        {"Snow Mountain", CFrame.new(800,200,-2200)},
        {"Hot and Cold", CFrame.new(-1100,15,-3000)},
        {"Cursed Ship", CFrame.new(900,15,3200)},
        {"Ice Castle", CFrame.new(-5800,200,-3000)},
    },
    ["Sea 3"] = {
        {"Port Town", CFrame.new(-280,22,12600)},
        {"Hydra Island", CFrame.new(2000,100,5500)},
        {"Great Tree", CFrame.new(-500,500,3000)},
        {"Castle on the Sea", CFrame.new(-5500,300,-2000)},
        {"Haunted Castle", CFrame.new(-9500,150,6000)},
        {"Sea of Treats", CFrame.new(-1500,100,-6000)},
        {"Tiki Outpost", CFrame.new(500,50,-9000)},
        {"Floating Turtle", CFrame.new(-1000,300,8000)},
    },
}
local function flyTo(goalPos, speed)
    local char = LP.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    speed = speed or State.tpSpeed
    local prev = State.noclip
    State.noclip = true
    task.spawn(function()
        local guard = 0
        while (hrp.Position - goalPos).Magnitude > 6 and guard < 800 do
            guard += 1
            local dir = (goalPos - hrp.Position).Unit
            local step = math.min(speed * task.wait(), (hrp.Position - goalPos).Magnitude)
            hrp.CFrame = hrp.CFrame + dir * step
            RunService.Heartbeat:Wait()
        end
        State.noclip = prev
    end)
end
Window:AddSection(TpTab, "Flying Speed")
Window:AddSlider(TpTab, {Name="TP Speed", Min=100, Max=1000, Default=300, Callback=function(v) State.tpSpeed = v end})
Window:AddSection(TpTab, "Islands - "..CurrentSea)
for _, isle in ipairs(Islands[CurrentSea] or {}) do
    Window:AddButton(TpTab, {Name="▸ "..isle[1], Callback=function()
        flyTo(isle[2].Position)
        toast("TP: "..isle[1], "ok")
    end})
end

local EspTab = Window:MakeTab({Name="ESP", Icon="👁️"})
Window:AddSection(EspTab, "ESP")
local espFolder = Instance.new("Folder")
espFolder.Name = "XnhauESP"
espFolder.Parent = Window.ScreenGui
local espCache = {}

-- FIX 1: Highlight parent vào Character, không phải Player object
local function makeESP(target, isPlayer, color)
    if espCache[target] then return false end
    local hlParent = target
    if isPlayer then
        if not target.Character then return false end
        hlParent = target.Character
    end
    local bb = Instance.new("BillboardGui")
    bb.Size = UDim2.new(0,130,0,40)
    bb.StudsOffset = Vector3.new(0,3,0)
    bb.AlwaysOnTop = true
    bb.MaxDistance = math.huge
    bb.Parent = espFolder
    local nm = Instance.new("TextLabel")
    nm.Size = UDim2.new(1,0,0.5,0)
    nm.BackgroundTransparency = 1
    nm.Text = target.Name
    nm.TextColor3 = color or (isPlayer and Color3.fromRGB(0,255,255) or Color3.fromRGB(255,80,80))
    nm.TextStrokeTransparency = 0
    nm.Font = Enum.Font.GothamBold
    nm.TextSize = 12
    nm.Parent = bb
    local hp = Instance.new("TextLabel")
    hp.Size = UDim2.new(1,0,0.5,0)
    hp.Position = UDim2.new(0,0,0.5,0)
    hp.BackgroundTransparency = 1
    hp.Text = "HP: ??"
    hp.TextColor3 = Color3.fromRGB(0,255,0)
    hp.TextStrokeTransparency = 0
    hp.Font = Enum.Font.Gotham
    hp.TextSize = 11
    hp.Parent = bb
    local hl = Instance.new("Highlight")
    hl.FillColor = color or (isPlayer and Color3.fromRGB(0,255,255) or Color3.fromRGB(255,80,80))
    hl.OutlineColor = Color3.fromRGB(255,255,255)
    hl.FillTransparency = 0.5
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Parent = hlParent
    espCache[target] = {gui=bb, hl=hl, hp=hp, isPlayer=isPlayer}
    return true
end --[[ Xnhau hub - Style Redz | Part 4/4 ]]

Window:AddToggle(EspTab, {Name="ESP Players", Default=false, Callback=function(s) State.espPlayers = s end})
Window:AddToggle(EspTab, {Name="ESP Mobs", Default=false, Callback=function(s) State.espMobs = s end})
Window:AddToggle(EspTab, {Name="ESP Fruits", Default=false, Callback=function(s) State.espFruits = s end})
Window:AddToggle(EspTab, {Name="ESP Chests", Default=false, Callback=function(s) State.espChests = s end})

task.spawn(function()
    while true do
        task.wait(1)
        if State.espPlayers then
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                    if not espCache[p] then makeESP(p, true) end
                    if espCache[p] then
                        espCache[p].gui.Adornee = p.Character.HumanoidRootPart
                        if espCache[p].hl and espCache[p].hl.Parent ~= p.Character then
                            espCache[p].hl.Parent = p.Character
                        end
                        local hum = p.Character:FindFirstChildOfClass("Humanoid")
                        if hum then
                            espCache[p].hp.Text = "HP: "..math.floor(hum.Health).."/"..math.floor(hum.MaxHealth)
                        end
                    end
                end
            end
        end
        if State.espMobs then
            for _, m in ipairs(Workspace:GetChildren()) do
                if m:IsA("Model") and m:FindFirstChildOfClass("Humanoid")
                   and not Players:GetPlayerFromCharacter(m) and m ~= LP.Character then
                    if not espCache[m] then
                        makeESP(m, false)
                        local r = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
                        if espCache[m] and r then espCache[m].gui.Adornee = r end
                    end
                    if espCache[m] then
                        local hum = m:FindFirstChildOfClass("Humanoid")
                        if hum then espCache[m].hp.Text = "HP: "..math.floor(hum.Health) end
                    end
                end
            end
        end
        if State.espFruits then
            for _, d in ipairs(Workspace:GetDescendants()) do
                if d:IsA("Model") and d:FindFirstChild("Fruit") and not espCache[d] then
                    makeESP(d, false, Color3.fromRGB(255,200,0))
                    local r = d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart")
                    if espCache[d] and r then espCache[d].gui.Adornee = r end
                end
            end
        end
        if State.espChests then
            for _, d in ipairs(Workspace:GetDescendants()) do
                if d:IsA("Model") and d.Name:lower():find("chest") and not espCache[d] then
                    makeESP(d, false, Color3.fromRGB(200,100,255))
                    local r = d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart")
                    if espCache[d] and r then espCache[d].gui.Adornee = r end
                end
            end
        end
        for target, data in pairs(espCache) do
            if not target.Parent then
                pcall(function() data.gui:Destroy() end)
                pcall(function() data.hl:Destroy() end)
                espCache[target] = nil
            end
        end
    end
end)

local PlayerTab = Window:MakeTab({Name="Player", Icon="👤"})
Window:AddSection(PlayerTab, "Movement")
Window:AddSlider(PlayerTab, {Name="WalkSpeed", Min=16, Max=500, Default=16, Callback=function(v)
    State.speed = v
    local h = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if h then h.WalkSpeed = v end
end})
Window:AddSlider(PlayerTab, {Name="JumpPower", Min=50, Max=500, Default=50, Callback=function(v)
    State.jump = v
    local h = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if h then h.JumpPower = v; h.UseJumpPower = true end
end})
Window:AddToggle(PlayerTab, {Name="NoClip", Default=false, Callback=function(s) State.noclip = s end})
RunService.Stepped:Connect(function()
    if State.noclip and LP.Character then
        for _, v in ipairs(LP.Character:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide = false end
        end
        local hrp = LP.Character:FindFirstChild("HumanoidRootPart")
        if hrp then hrp.CanCollide = true end
        local hum = LP.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.PlatformStand = false end
    end
end)
LP.CharacterAdded:Connect(function(char)
    task.wait(1)
    local h = char:FindFirstChildOfClass("Humanoid")
    if h then h.WalkSpeed = State.speed; h.JumpPower = State.jump; h.UseJumpPower = true end
end)

local AimTab = Window:MakeTab({Name="Aim", Icon="🎯"})
Window:AddSection(AimTab, "Target")
local function getNearestPlayer()
    local char = LP.Character
    if not char then return nil end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end
    local best, bd = nil, math.huge
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local hum = p.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                local d = (p.Character.HumanoidRootPart.Position - hrp.Position).Magnitude
                if d < bd then bd = d; best = p end
            end
        end
    end
    return best
end
local function getTarget()
    if State.targetMode == "Nearest" then return getNearestPlayer() end
    if State.selectedPlayer and State.selectedPlayer.Parent and State.selectedPlayer.Character then
        return State.selectedPlayer
    end
    return nil
end
Window:AddDropdown(AimTab, {Name="Target Mode", Options={"Nearest","Selected"}, Default="Nearest", Callback=function(v) State.targetMode = v end})
Window:AddButton(AimTab, {Name="Pick Player (cycle)", Callback=function()
    local ps = {}
    for _, p in ipairs(Players:GetPlayers()) do if p ~= LP then table.insert(ps, p) end end
    if #ps == 0 then return end
    local cur = State.selectedPlayer
    local idx = 1
    for i, p in ipairs(ps) do if p == cur then idx = i+1 break end end
    if idx > #ps then idx = 1 end
    State.selectedPlayer = ps[idx]
    State.targetMode = "Selected"
    toast("Target: "..ps[idx].Name, "ok")
end})
Window:AddSection(AimTab, "Aimbot")
Window:AddToggle(AimTab, {Name="Aimbot (Camera Lock)", Default=false, Callback=function(s) State.aimLock = s end})
-- FIX 4: CFrame.lookAt thay vì CFrame.new(pos, lookAt)
RunService.RenderStepped:Connect(function()
    if not State.aimLock then return end
    local t = getTarget()
    if not t or not t.Character then return end
    local part = t.Character:FindFirstChild("Head") or t.Character:FindFirstChild("HumanoidRootPart")
    if not part then return end
    local cam = Workspace.CurrentCamera
    cam.CFrame = CFrame.lookAt(cam.CFrame.Position, part.Position)
end)
Window:AddToggle(AimTab, {Name="Silent Aim", Default=false, Callback=function(s) State.silentAim = s end})
pcall(function()
    if not hookmetamethod then return end
    local oldNamecall
    oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
        local m = getnamecallmethod()
        if State.silentAim and (m == "FindPartOnRay" or m == "FindPartOnRayWithIgnoreList") then
            local t = getTarget()
            if t and t.Character then
                local part = t.Character:FindFirstChild("Head") or t.Character:FindFirstChild("HumanoidRootPart")
                if part then
                    local cam = Workspace.CurrentCamera
                    local dir = (part.Position - cam.CFrame.Position).Unit
                    return oldNamecall(self, Ray.new(cam.CFrame.Position, dir * 5000), ...)
                end
            end
        end
        return oldNamecall(self, ...)
    end)
end)
Window:AddButton(AimTab, {Name="Teleport to Target", Callback=function()
    local t = getTarget()
    if not t or not t.Character then toast("No target", "error") return end
    local r = t.Character:FindFirstChild("HumanoidRootPart")
    if not r then return end
    flyTo(r.Position + Vector3.new(0,3,0))
end})

local FruitTab = Window:MakeTab({Name="Fruit", Icon="🍎"})
Window:AddSection(FruitTab, "Fruit Sniper")
local function findFruits()
    local list = {}
    for _, d in ipairs(Workspace:GetDescendants()) do
        if d:IsA("Model") and d:FindFirstChild("Fruit") then
            local r = d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart")
            if r then table.insert(list, {model=d, part=r}) end
        end
    end
    return list
end
Window:AddButton(FruitTab, {Name="Teleport to Nearest Fruit", Callback=function()
    local fruits = findFruits()
    if #fruits == 0 then toast("No fruit found", "error") return end
    local char = LP.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    table.sort(fruits, function(a,b) return (a.part.Position-hrp.Position).Magnitude < (b.part.Position-hrp.Position).Magnitude end)
    flyTo(fruits[1].part.Position)
    toast("Going to fruit: "..fruits[1].model.Name, "ok")
end})

local V4Tab = Window:MakeTab({Name="Race V4", Icon="⚔️"})
Window:AddSection(V4Tab, "Race V4")
Window:AddToggle(V4Tab, {Name="Look Moon", Default=false, Callback=function(s) _G.XnhauLookMoon = s end})
RunService.RenderStepped:Connect(function()
    if _G.XnhauLookMoon then
        local cam = Workspace.CurrentCamera
        cam.CFrame = CFrame.lookAt(cam.CFrame.Position, Vector3.new(0,9999,0))
    end
end)
Window:AddButton(V4Tab, {Name="Teleport to Temple", Callback=function()
    flyTo(Vector3.new(2820,100,-2000))
    toast("TP: Temple", "ok")
end})

local SeaTab = Window:MakeTab({Name="Sea Events", Icon="🌊"})
Window:AddSection(SeaTab, "Monitor")
local eventNames = {"Terror Shark","Cursed Ship","Pirate Attack","Rogue","Mirage","Haunted"}
Window:AddToggle(SeaTab, {Name="Notify Events", Default=false, Callback=function(s) _G.XnhauEventWatch = s end})
task.spawn(function()
    local notified = {}
    while true do
        task.wait(2)
        if _G.XnhauEventWatch then
            for _, d in ipairs(Workspace:GetDescendants()) do
                if d:IsA("Model") then
                    local n = d.Name:lower()
                    for _, ev in ipairs(eventNames) do
                        if n:find(ev:lower()) and not notified[d] then
                            notified[d] = true
                            toast("Event: "..d.Name, "ok")
                        end
                    end
                end
            end
        end
    end
end)

local MiscTab = Window:MakeTab({Name="Misc", Icon="⚙️"})
Window:AddSection(MiscTab, "Performance")
Window:AddToggle(MiscTab, {Name="FPS Boost", Default=true, Callback=function(s)
    if s then
        pcall(function()
            Lighting.GlobalShadows = false
            Lighting.FogEnd = 100000
            Lighting.FogStart = 100000
            Lighting.EnvironmentDiffuseScale = 0
            Lighting.EnvironmentSpecularScale = 0
        end)
        for _, v in ipairs(Lighting:GetChildren()) do
            if v:IsA("PostEffect") or v:IsA("Atmosphere") or v:IsA("Sky") then v:Destroy() end
        end
        for _, v in ipairs(Workspace:GetDescendants()) do
            if v:IsA("ParticleEmitter") or v:IsA("Fire") or v:IsA("Smoke")
               or v:IsA("Sparkles") or v:IsA("Trail") then v.Enabled = false end
        end
    end
end})
Window:AddSection(MiscTab, "Server")
Window:AddButton(MiscTab, {Name="Server Hop", Callback=function()
    local url = "https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?sortOrder=Asc&limit=100"
    local ok, res = pcall(function() return game:HttpGet(url) end)
    if not ok then toast("Server hop failed", "error") return end
    local data = HttpService:JSONDecode(res)
    for _, s in ipairs(data.data or {}) do
        if s.playing < s.maxPlayers then
            TeleportService:TeleportToPlaceInstance(game.PlaceId, s.id, LP)
            return
        end
    end
    toast("No open server", "error")
end})
Window:AddButton(MiscTab, {Name="Rejoin", Callback=function()
    TeleportService:Teleport(game.PlaceId, LP)
end})

local wm = Instance.new("TextLabel")
wm.Size = UDim2.new(0,200,0,22)
wm.Position = UDim2.new(0,12,0,10)
wm.BackgroundTransparency = 1
wm.Text = "Xnhau hub | "..CurrentSea
wm.TextColor3 = C.accent
wm.Font = Enum.Font.GothamBold
wm.TextSize = 12
wm.TextStrokeTransparency = 0.5
wm.Parent = Window.ScreenGui
RunService.RenderStepped:Connect(function() wm.Visible = _G.XnhauWM ~= false end)

print("[Xnhau hub] All tabs created OK")
toast("Xnhau hub loaded - "..CurrentSea, "ok")
print("[Xnhau hub] Loaded successfully! - what the hell is going on, we in business")
