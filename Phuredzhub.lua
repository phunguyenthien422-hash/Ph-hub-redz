--[[
    Phú Hub - Blox Fruits
    Phong cách UI: Redz Hub (sidebar + pill toggle + slider + dropdown + toast)
    Mã nguồn gốc tự viết, không phải bản sao Redz
--]]

local Players       = game:GetService("Players")
local RunService    = game:GetService("RunService")
local Lighting      = game:GetService("Lighting")
local Workspace     = game:GetService("Workspace")
local UIS           = game:GetService("UserInputService")
local TweenService  = game:GetService("TweenService")
local HttpService   = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local LP = Players.LocalPlayer

-- ============================================================
-- THEME
-- ============================================================
local C = {
    bg      = Color3.fromRGB(18, 18, 22),
    card    = Color3.fromRGB(28, 28, 34),
    card2   = Color3.fromRGB(38, 38, 46),
    accent  = Color3.fromRGB(255, 70, 70),
    accent2 = Color3.fromRGB(255, 140, 60),
    text    = Color3.fromRGB(230, 230, 230),
    dim     = Color3.fromRGB(150, 150, 160),
    on      = Color3.fromRGB(70, 160, 90),
}

local SEAS = {[2753915549]="Sea 1",[4442272183]="Sea 2",[7449423635]="Sea 3"}
local CurrentSea = SEAS[game.PlaceId] or "Unknown"

-- ============================================================
-- LIBRARY
-- ============================================================
local Lib = {}
Lib.__index = Lib

local function corner(inst, r)
    local c = Instance.new("UICorner", inst); c.CornerRadius = UDim.new(0, r or 8); return c
end

local function toast(msg, kind)
    local sg = LP:FindFirstChild("PlayerGui"):FindFirstChild("PhuHub")
    if not sg then return end
    local holder = sg:FindFirstChild("Toasts")
    if not holder then
        holder = Instance.new("Frame")
        holder.Name = "Toasts"
        holder.Size = UDim2.new(0, 260, 1, 0)
        holder.Position = UDim2.new(1, -270, 0, 60)
        holder.BackgroundTransparency = 1
        holder.Parent = sg
        local l = Instance.new("UIListLayout", holder)
        l.Padding = UDim.new(0, 6)
        l.VerticalAlignment = Enum.VerticalAlignment.Top
    end
    local t = Instance.new("Frame")
    t.Size = UDim2.new(1, 0, 0, 36)
    t.BackgroundColor3 = C.card2
    t.BorderSizePixel = 0
    t.Parent = holder
    corner(t, 6)
    local s = Instance.new("UIStroke", t)
    s.Color = kind == "error" and Color3.fromRGB(220,60,60) or (kind == "ok" and C.on or C.accent)
    s.Thickness = 1
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -12, 1, 0)
    lbl.Position = UDim2.new(0, 8, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = msg
    lbl.TextColor3 = C.text
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextTruncate = Enum.TextTruncate.AtEnd
    lbl.Parent = t
    task.delay(3, function()
        TweenService:Create(t, TweenInfo.new(0.25), {BackgroundTransparency = 1}):Play()
        TweenService:Create(lbl, TweenInfo.new(0.25), {TextTransparency = 1}):Play()
        task.wait(0.3); t:Destroy()
    end)
end

function Lib:CreateWindow(cfg)
    local sg = Instance.new("ScreenGui")
    sg.Name = "PhuHub"
    sg.ResetOnSpawn = false
    sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    sg.Parent = LP:WaitForChild("PlayerGui")

    local win = Instance.new("Frame")
    win.Size = UDim2.new(0, 580, 0, 460)
    win.Position = UDim2.new(0.5, -290, 0.5, -230)
    win.BackgroundColor3 = C.bg
    win.BorderSizePixel = 0
    win.Active = true
    win.Draggable = true
    win.Parent = sg
    corner(win, 12)
    local st = Instance.new("UIStroke", win)
    st.Color = C.accent; st.Thickness = 1.5; st.Transparency = 0.25

    -- topbar
    local top = Instance.new("Frame")
    top.Size = UDim2.new(1, 0, 0, 46)
    top.BackgroundColor3 = C.card
    top.BorderSizePixel = 0
    top.Parent = win
    corner(top, 12)
    local topFix = Instance.new("Frame")
    topFix.Size = UDim2.new(1, 0, 0, 12)
    topFix.Position = UDim2.new(0, 0, 1, -12)
    topFix.BackgroundColor3 = C.card
    topFix.BorderSizePixel = 0
    topFix.Parent = top

    local ttl = Instance.new("TextLabel")
    ttl.Size = UDim2.new(0, 200, 1, 0)
    ttl.Position = UDim2.new(0, 16, 0, 0)
    ttl.BackgroundTransparency = 1
    ttl.Text = "Phú Hub"
    ttl.TextColor3 = C.text
    ttl.Font = Enum.Font.GothamBold
    ttl.TextSize = 16
    ttl.TextXAlignment = Enum.TextXAlignment.Left
    ttl.Parent = top

    local sub = Instance.new("TextLabel")
    sub.Size = UDim2.new(0, 200, 1, 0)
    sub.Position = UDim2.new(0, 100, 0, 0)
    sub.BackgroundTransparency = 1
    sub.Text = "• " .. CurrentSea
    sub.TextColor3 = C.accent
    sub.Font = Enum.Font.Gotham
    sub.TextSize = 11
    sub.TextXAlignment = Enum.TextXAlignment.Left
    sub.Parent = top

    -- close button
    local close = Instance.new("TextButton")
    close.Size = UDim2.new(0, 30, 0, 30)
    close.Position = UDim2.new(1, -38, 0, 8)
    close.BackgroundColor3 = C.card2
    close.BorderSizePixel = 0
    close.Text = "×"
    close.TextColor3 = C.text
    close.Font = Enum.Font.GothamBold
    close.TextSize = 16
    close.Parent = top
    corner(close, 6)
    close.MouseButton1Click:Connect(function()
        TweenService:Create(win, TweenInfo.new(0.2), {BackgroundTransparency=1}):Play()
        task.wait(0.2); sg:Destroy()
    end)

    -- sidebar
    local side = Instance.new("Frame")
    side.Size = UDim2.new(0, 130, 1, -46)
    side.Position = UDim2.new(0, 0, 0, 46)
    side.BackgroundColor3 = C.card
    side.BorderSizePixel = 0
    side.Parent = win
    corner(side, 8)

    local sideScroll = Instance.new("ScrollingFrame")
    sideScroll.Size = UDim2.new(1, -8, 1, -8)
    sideScroll.Position = UDim2.new(0, 4, 0, 4)
    sideScroll.BackgroundTransparency = 1
    sideScroll.BorderSizePixel = 0
    sideScroll.ScrollBarThickness = 2
    sideScroll.ScrollBarImageColor3 = C.accent
    sideScroll.CanvasSize = UDim2.new(0,0,0,0)
    sideScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    sideScroll.Parent = side
    local sideLay = Instance.new("UIListLayout", sideScroll)
    sideLay.Padding = UDim.new(0, 4)
    sideLay.SortOrder = Enum.SortOrder.LayoutOrder

    -- content
    local content = Instance.new("ScrollingFrame")
    content.Size = UDim2.new(1, -150, 1, -58)
    content.Position = UDim2.new(0, 138, 0, 50)
    content.BackgroundTransparency = 1
    content.BorderSizePixel = 0
    content.ScrollBarThickness = 3
    content.ScrollBarImageColor3 = C.accent
    content.CanvasSize = UDim2.new(0,0,0,0)
    content.AutomaticCanvasSize = Enum.AutomaticSize.Y
    content.Parent = win
    local cLay = Instance.new("UIListLayout", content)
    cLay.Padding = UDim.new(0, 5)
    cLay.SortOrder = Enum.SortOrder.LayoutOrder

    local Window = setmetatable({
        ScreenGui = sg, Main = win, Sidebar = sideScroll,
        Content = content, Tabs = {}, Active = nil,
    }, Lib)

    function Window:MakeTab(cfg)
        local name = cfg.Name
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, -6, 0, 30)
        btn.BackgroundColor3 = C.card2
        btn.BorderSizePixel = 0
        btn.Text = "  " .. (cfg.Icon or "•") .. "  " .. name
        btn.TextColor3 = C.dim
        btn.Font = Enum.Font.Gotham
        btn.TextSize = 12
        btn.TextXAlignment = Enum.TextXAlignment.Left
        btn.Parent = self.Sidebar
        corner(btn, 6)

        local tab = { Button = btn, Name = name, Controls = {} }
        table.insert(self.Tabs, tab)

        btn.MouseButton1Click:Connect(function()
            self:SelectTab(tab)
        end)
        if not self.Active then self:SelectTab(tab) end
        return tab
    end

    function Window:SelectTab(tab)
        self.Active = tab
        for _, t in ipairs(self.Tabs) do
            if t == tab then
                t.Button.BackgroundColor3 = C.accent
                t.Button.TextColor3 = C.text
            else
                t.Button.BackgroundColor3 = C.card2
                t.Button.TextColor3 = C.dim
            end
        end
        for _, ch in ipairs(self.Content:GetChildren()) do
            if ch:IsA("GuiObject") and not ch:IsA("UIListLayout") then
                ch.Visible = false
            end
        end
        for _, ctl in ipairs(tab.Controls) do ctl.Visible = true end
        self.Content.CanvasPosition = Vector2.new(0, 0)
    end

    return Window
end

function Lib:AddSection(tab, name)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -8, 0, 24)
    l.BackgroundTransparency = 1
    l.Text = "  ▸  " .. name
    l.TextColor3 = C.accent
    l.Font = Enum.Font.GothamBold
    l.TextSize = 12
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = self.Content
    table.insert(tab.Controls, l)
end

function Lib:AddToggle(tab, cfg)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -8, 0, 32)
    row.BackgroundColor3 = C.card
    row.BorderSizePixel = 0
    row.Parent = self.Content
    corner(row, 6)
    table.insert(tab.Controls, row)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -60, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = cfg.Name
    lbl.TextColor3 = C.text
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local sw = Instance.new("Frame")
    sw.Size = UDim2.new(0, 36, 0, 18)
    sw.Position = UDim2.new(1, -46, 0.5, -9)
    sw.BackgroundColor3 = C.card2
    sw.BorderSizePixel = 0
    sw.Parent = row
    corner(sw, 9)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 14, 0, 14)
    knob.Position = UDim2.new(0, 2, 0, 2)
    knob.BackgroundColor3 = C.text
    knob.BorderSizePixel = 0
    knob.Parent = sw
    corner(knob, 7)

    local state = cfg.Default or false
    local function apply()
        local tp = state and UDim2.new(1, -16, 0, 2) or UDim2.new(0, 2, 0, 2)
        TweenService:Create(knob, TweenInfo.new(0.12), {Position = tp}):Play()
        TweenService:Create(sw, TweenInfo.new(0.12), {
            BackgroundColor3 = state and C.on or C.card2
        }):Play()
    end
    if state then apply() end

    row.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then
            state = not state
            apply()
            if cfg.Callback then
                local ok, err = pcall(cfg.Callback, state)
                if not ok then toast(tostring(err), "error") end
            end
        end
    end)
    return row
end

function Lib:AddSlider(tab, cfg)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -8, 0, 44)
    row.BackgroundColor3 = C.card
    row.BorderSizePixel = 0
    row.Parent = self.Content
    corner(row, 6)
    table.insert(tab.Controls, row)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -60, 0, 18)
    lbl.Position = UDim2.new(0, 10, 0, 4)
    lbl.BackgroundTransparency = 1
    lbl.Text = cfg.Name
    lbl.TextColor3 = C.text
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local val = Instance.new("TextLabel")
    val.Size = UDim2.new(0, 50, 0, 18)
    val.Position = UDim2.new(1, -56, 0, 4)
    val.BackgroundTransparency = 1
    val.Text = tostring(cfg.Default)
    val.TextColor3 = C.accent
    val.Font = Enum.Font.GothamBold
    val.TextSize = 12
    val.TextXAlignment = Enum.TextXAlignment.Right
    val.Parent = row

    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, -20, 0, 6)
    bar.Position = UDim2.new(0, 10, 1, -12)
    bar.BackgroundColor3 = C.card2
    bar.BorderSizePixel = 0
    bar.Parent = row
    corner(bar, 3)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((cfg.Default - cfg.Min)/(cfg.Max - cfg.Min), 0, 1, 0)
    fill.BackgroundColor3 = C.accent
    fill.BorderSizePixel = 0
    fill.Parent = bar
    corner(fill, 3)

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
    RunService.RenderStepped:Connect(function()
        if dragging then
            local mp = UIS:GetMouseLocation()
            local pct = math.clamp((mp.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
            fill.Size = UDim2.new(pct, 0, 1, 0)
            local v = math.floor(cfg.Min + (cfg.Max - cfg.Min) * pct)
            val.Text = tostring(v)
            if cfg.Callback then pcall(cfg.Callback, v) end
        end
    end)
    return row
end

function Lib:AddDropdown(tab, cfg)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -8, 0, 32)
    row.BackgroundColor3 = C.card
    row.BorderSizePixel = 0
    row.Parent = self.Content
    corner(row, 6)
    table.insert(tab.Controls, row)

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = "  " .. cfg.Name .. ":  " .. (cfg.Default or (cfg.Options and cfg.Options[1]) or "")
    btn.TextColor3 = C.text
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 12
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = row

    local idx = 1
    local options = cfg.Options or {}
    for i, o in ipairs(options) do
        if o == cfg.Default then idx = i break end
    end
    btn.MouseButton1Click:Connect(function()
        if #options == 0 then return end
        idx = idx % #options + 1
        btn.Text = "  " .. cfg.Name .. ":  " .. options[idx]
        if cfg.Callback then pcall(cfg.Callback, options[idx]) end
    end)
    return row
end

function Lib:AddButton(tab, cfg)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -8, 0, 30)
    btn.BackgroundColor3 = C.card2
    btn.BorderSizePixel = 0
    btn.Text = "  " .. cfg.Name
    btn.TextColor3 = C.accent
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 12
    btn.TextXAlignment = Enum.TextXAlignment.Left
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

function Lib:AddKeybind(tab, cfg)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -8, 0, 32)
    row.BackgroundColor3 = C.card
    row.BorderSizePixel = 0
    row.Parent = self.Content
    corner(row, 6)
    table.insert(tab.Controls, row)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -60, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = cfg.Name
    lbl.TextColor3 = C.text
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local cur = cfg.Default or Enum.KeyCode.Q
    local kb = Instance.new("TextButton")
    kb.Size = UDim2.new(0, 44, 0, 20)
    kb.Position = UDim2.new(1, -52, 0.5, -10)
    kb.BackgroundColor3 = C.card2
    kb.BorderSizePixel = 0
    kb.Text = cur.Name
    kb.TextColor3 = C.accent
    kb.Font = Enum.Font.GothamBold
    kb.TextSize = 10
    kb.Parent = row
    corner(kb, 4)

    local listening = false
    kb.MouseButton1Click:Connect(function()
        listening = true
        kb.Text = "..."
    end)
    UIS.InputBegan:Connect(function(i, gp)
        if listening and i.UserInputType == Enum.UserInputType.Keyboard then
            listening = false
            cur = i.KeyCode
            kb.Text = cur.Name
        end
        if not listening and i.KeyCode == cur and not gp then
            if cfg.Callback then pcall(cfg.Callback) end
        end
    end)
    return row
end

-- ============================================================
-- WINDOW
-- ============================================================
local Window = Lib:CreateWindow({Title = "Phú Hub"})

-- ============================================================
-- SHARED STATE
-- ============================================================
local State = {
    noclip = false,
    fastAttack = false,
    autoFarm = false,
    speed = 16,
    jump = 50,
    espPlayers = false,
    espMobs = false,
    espFruits = false,
    espChests = false,
    aimLock = false,
    silentAim = false,
    targetMode = "Nearest",
    selectedPlayer = nil,
    tpSpeed = 300,
}

-- ============================================================
-- TAB: MAIN
-- ============================================================
local MainTab = Window:MakeTab({Name = "Main", Icon = "🏠"})
Lib:AddSection(MainTab, "Auto Farm")

local farmConn
Lib:AddToggle(MainTab, {
    Name = "Auto Farm (Nearest Mob)",
    Default = false,
    Callback = function(s)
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
                if r then hrp.CFrame = CFrame.new(r.Position + Vector3.new(0, 6, 0)) end
            end
        end)
    end
})

Lib:AddToggle(MainTab, {
    Name = "Fast Attack",
    Default = false,
    Callback = function(s) State.fastAttack = s end
})
RunService.Heartbeat:Connect(function()
    if State.fastAttack and LP.Character then
        local tool = LP.Character:FindFirstChildOfClass("Tool")
        if tool then pcall(function() tool:Activate() end) end
    end
end)

Lib:AddToggle(MainTab, {
    Name = "Anti AFK",
    Default = true,
    Callback = function(s)
        if s then
            if not _G.PhuAntiAFK then
                _G.PhuAntiAFK = LP.Idled:Connect(function()
                    local vu = game:GetService("VirtualUser")
                    vu:CaptureController(); vu:ClickButton2(Vector2.new())
                end)
            end
        else
            if _G.PhuAntiAFK then _G.PhuAntiAFK:Disconnect(); _G.PhuAntiAFK = nil end
        end
    end
})

Lib:AddSection(MainTab, "Watermark")
Lib:AddToggle(MainTab, {
    Name = "Show Watermark",
    Default = true,
    Callback = function(s) _G.PhuWM = s end
})

-- ============================================================
-- TAB: TELEPORT
-- ============================================================
local TpTab = Window:MakeTab({Name = "Teleport", Icon = "🗺️"})

local Islands = {
    ["Sea 1"] = {
        {"Starter Island", CFrame.new(1048, 16, 1440)},
        {"Marine Fortress", CFrame.new(-5040, 22, -4400)},
        {"Middle Town", CFrame.new(-500, 50, 400)},
        {"Jungle", CFrame.new(-1600, 40, 320)},
        {"Pirate Village", CFrame.new(-1200, 5, 3300)},
        {"Desert", CFrame.new(900, 5, 4200)},
        {"Frozen Village", CFrame.new(1150, 5, -1300)},
        {"Sky Island", CFrame.new(-4500, 180, -800)},
    },
    ["Sea 2"]
