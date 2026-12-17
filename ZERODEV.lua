--[[
    ZERODEV HUB  |  by ZeronilDev  |  pastel edition
    ESP · Silent Aim · AutoShoot · Hitbox · Animaciones · Under Map · Fly
--]]

local cloneref = cloneref or function(o) return o end
local Players    = cloneref(game:GetService("Players"))
local RunService = cloneref(game:GetService("RunService"))
local UIS        = cloneref(game:GetService("UserInputService"))
local TS         = cloneref(game:GetService("TweenService"))
local VIM        = cloneref(game:GetService("VirtualInputManager"))
local LP         = Players.LocalPlayer
local ncc        = newcclosure or function(f) return f end
local unpack     = unpack or table.unpack

local C = {
    bg      = Color3.fromRGB(253, 247, 250),
    panel   = Color3.fromRGB(255, 255, 255),
    accent  = Color3.fromRGB(247, 168, 198),
    accent2 = Color3.fromRGB(255, 219, 231),
    text    = Color3.fromRGB(108, 88, 99),
    sub     = Color3.fromRGB(178, 158, 168),
    line    = Color3.fromRGB(245, 223, 232),
    off     = Color3.fromRGB(238, 230, 235),
}

local function new(cls, props, parent)
    local o = Instance.new(cls)
    for k, v in pairs(props) do
        if k ~= "Parent" then o[k] = v end
    end
    if parent then o.Parent = parent end
    return o
end

local gui = new("ScreenGui", {
    Name = "ZERODEV_HUB",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 999,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})

local okParent = pcall(function()
    gui.Parent = (gethui and gethui()) or game:GetService("CoreGui")
end)
if not okParent then gui.Parent = LP:WaitForChild("PlayerGui") end

-- pestaña flotante (píldora)
local openBtn = new("TextButton", {
    Size = UDim2.new(0, 190, 0, 34),
    Position = UDim2.new(0.5, -95, 0, 46),
    BackgroundColor3 = Color3.fromRGB(24, 18, 28),
    BackgroundTransparency = 0.05,
    Text = "ZERODEV HUB",
    Font = Enum.Font.GothamBold,
    TextSize = 13,
    TextColor3 = Color3.fromRGB(255, 108, 226),
    TextStrokeTransparency = 0.5,
    TextStrokeColor3 = Color3.fromRGB(178, 58, 202),
    AutoButtonColor = false,
    BorderSizePixel = 0,
}, gui)
new("UICorner", { CornerRadius = UDim.new(1, 0) }, openBtn)
new("UIStroke", { Color = Color3.fromRGB(198, 94, 228), Thickness = 2 }, openBtn)

local main = new("Frame", {
    Size = UDim2.new(0, 470, 0, 330),
    Position = UDim2.new(0.5, -235, 0.5, -165),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0,
    Visible = false,
}, gui)
new("UICorner", { CornerRadius = UDim.new(0, 16) }, main)
new("UIStroke", { Color = C.line, Thickness = 2 }, main)

local header = new("Frame", {
    Size = UDim2.new(1, 0, 0, 46),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0,
}, main)
new("UICorner", { CornerRadius = UDim.new(0, 16) }, header)
new("Frame", {
    Size = UDim2.new(1, 0, 0, 16),
    Position = UDim2.new(0, 0, 1, -16),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0,
}, header)

new("TextLabel", {
    Size = UDim2.new(1, -110, 0, 18),
    Position = UDim2.new(0, 16, 0, 9),
    BackgroundTransparency = 1,
    Font = Enum.Font.GothamBold,
    TextSize = 16,
    TextColor3 = C.accent,
    TextXAlignment = Enum.TextXAlignment.Left,
    Text = "ZeronilDev",
}, header)

new("TextLabel", {
    Size = UDim2.new(1, -110, 0, 14),
    Position = UDim2.new(0, 16, 0, 26),
    BackgroundTransparency = 1,
    Font = Enum.Font.Gotham,
    TextSize = 11,
    TextColor3 = C.sub,
    TextXAlignment = Enum.TextXAlignment.Left,
    Text = "silent · esp · hitbox · anims · fly",
}, header)

local closeBtn = new("TextButton", {
    Size = UDim2.new(0, 24, 0, 24),
    Position = UDim2.new(1, -34, 0, 11),
    BackgroundColor3 = C.accent2,
    Text = "X",
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    TextColor3 = C.accent,
    BorderSizePixel = 0,
    AutoButtonColor = false,
}, header)
new("UICorner", { CornerRadius = UDim.new(1, 0) }, closeBtn)

local side = new("Frame", {
    Size = UDim2.new(0, 112, 1, -56),
    Position = UDim2.new(0, 10, 0, 52),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0,
}, main)
new("UICorner", { CornerRadius = UDim.new(0, 12) }, side)
new("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, side)
new("UIPadding", { PaddingTop = UDim.new(0, 6), PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6) }, side)

local content = new("Frame", {
    Size = UDim2.new(1, -132, 1, -56),
    Position = UDim2.new(0, 122, 0, 52),
    BackgroundTransparency = 1,
}, main)

local pages, tabs = {}, {}

local function showPage(name)
    for k, v in pairs(pages) do v.Visible = (k == name) end
    for k, v in pairs(tabs) do
        v.BackgroundColor3 = (k == name) and C.accent2 or C.panel
        v.TextColor3 = (k == name) and C.accent or C.sub
    end
end

local function addTab(name, label)
    local b = new("TextButton", {
        Size = UDim2.new(1, 0, 0, 30),
        BackgroundColor3 = C.panel,
        Text = label,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextColor3 = C.sub,
        BorderSizePixel = 0,
        AutoButtonColor = false,
    }, side)
    new("UICorner", { CornerRadius = UDim.new(0, 8) }, b)
    tabs[name] = b
    b.MouseButton1Click:Connect(function() showPage(name) end)

    local p = new("Frame", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Visible = false,
    }, content)
    new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, p)
    pages[name] = p
end

local function newToggle(parent, label, default, cb)
    local on = default
    local row = new("Frame", {
        Size = UDim2.new(1, -8, 0, 30),
        BackgroundTransparency = 1,
    }, parent)
    new("TextLabel", {
        Size = UDim2.new(1, -50, 1, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextColor3 = C.text,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = label,
    }, row)
    local sw = new("Frame", {
        Size = UDim2.new(0, 36, 0, 18),
        Position = UDim2.new(1, -36, 0.5, -9),
        BackgroundColor3 = default and C.accent or C.off,
        BorderSizePixel = 0,
        Active = false,
    }, row)
    new("UICorner", { CornerRadius = UDim.new(1, 0) }, sw)
    local knob = new("Frame", {
        Size = UDim2.new(0, 14, 0, 14),
        Position = default and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
        Active = false,
    }, sw)
    new("UICorner", { CornerRadius = UDim.new(1, 0) }, knob)

    local function render()
        TS:Create(sw, TweenInfo.new(0.15), { BackgroundColor3 = on and C.accent or C.off }):Play()
        TS:Create(knob, TweenInfo.new(0.15), {
            Position = on and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)
        }):Play()
    end

    row.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            on = not on
            render()
            cb(on)
        end
    end)
    return row
end

local function newSlider(parent, label, min, max, default, integer, cb)
    local row = new("Frame", { Size = UDim2.new(1, -8, 0, 40), BackgroundTransparency = 1 }, parent)
    new("TextLabel", {
        Size = UDim2.new(1, -46, 0, 15),
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextColor3 = C.text,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = label,
    }, row)
    local val = new("TextLabel", {
        Size = UDim2.new(0, 44, 0, 15),
        Position = UDim2.new(1, -44, 0, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextColor3 = C.accent,
        TextXAlignment = Enum.TextXAlignment.Right,
        Text = tostring(default),
    }, row)
    local bar = new("Frame", {
        Size = UDim2.new(1, 0, 0, 6),
        Position = UDim2.new(0, 0, 0, 24),
        BackgroundColor3 = C.line,
        BorderSizePixel = 0,
    }, row)
    new("UICorner", { CornerRadius = UDim.new(1, 0) }, bar)
    local fill = new("Frame", { Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = C.accent, BorderSizePixel = 0 }, bar)
    new("UICorner", { CornerRadius = UDim.new(1, 0) }, fill)

    local value = default
    local function set(v)
        value = math.clamp(v, min, max)
        if integer then value = math.floor(value + 0.5) end
        fill.Size = UDim2.new((value - min) / (max - min), 0, 1, 0)
        val.Text = integer and tostring(value) or string.format("%.2f", value)
        cb(value)
    end
    set(default)

    local drag = false
    local function upd(i)
        local rel = math.clamp((i.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        set(min + rel * (max - min))
    end
    bar.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            drag = true; upd(i)
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            upd(i)
        end
    end)
    UIS.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            drag = false
        end
    end)
    return row
end

do
    local drag, startP, startPos, moved = false, nil, nil, false
    openBtn.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            drag, startP, startPos, moved = true, i.Position, openBtn.Position, false
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            local d = i.Position - startP
            if d.Magnitude > 6 then moved = true end
            openBtn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end)
    UIS.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            drag = false
        end
    end)
    openBtn.MouseButton1Click:Connect(function()
        if moved then return end
        main.Visible = not main.Visible
    end)
end

do
    local dragging, startPos, startInput
    header.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging, startInput, startPos = true, i.Position, main.Position
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            local d = i.Position - startInput
            main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end)
    UIS.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

closeBtn.MouseButton1Click:Connect(function() main.Visible = false end)
UIS.InputBegan:Connect(function(i, gp)
    if not gp and i.KeyCode == Enum.KeyCode.RightShift then
        main.Visible = not main.Visible
    end
end)

addTab("aim", "AIM")
addTab("visuals", "VISUALS")
addTab("anims", "ANIMS")
addTab("move", "MOVE")

local SA = { enabled = false, fov = 130, part = "Head", target = nil }

local fovCircle = nil
if Drawing then
    fovCircle = Drawing.new("Circle")
    fovCircle.Thickness = 1
    fovCircle.Color = C.accent
    fovCircle.Filled = false
    fovCircle.NumSides = 60
    fovCircle.Transparency = 0.7
    fovCircle.Visible = false
end

local function getTarget()
    local cam = workspace.CurrentCamera
    if not cam then return nil end
    local center = cam.ViewportSize / 2
    local best, bestD = nil, SA.fov
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP then
            local char = plr.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hrp and hum and hum.Health > 0 then
                local part = char:FindFirstChild(SA.part) or hrp
                local sp, on = cam:WorldToViewportPoint(part.Position)
                if on then
                    local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                    if d < bestD then bestD = d; best = part end
                end
            end
        end
    end
    return best
end

local mt = getrawmetatable and getrawmetatable(game)
local oldNamecall, oldIndex

if mt then
    oldNamecall = mt.__namecall
    oldIndex = mt.__index
    setreadonly(mt, false)

    mt.__namecall = ncc(function(self, ...)
        local method = getnamecallmethod()
        if SA.enabled and SA.target and SA.target.Parent then
            if method == "Raycast" then
                local a = { ... }
                if typeof(a[1]) == "Vector3" and typeof(a[2]) == "Vector3" then
                    a[2] = (SA.target.Position - a[1]).Unit * a[2].Magnitude
                    return oldNamecall(self, unpack(a))
                end
            elseif method == "FindPartOnRay" or method == "FindPartOnRayWithIgnoreList" or method == "FindPartOnRayWithWhitelist" then
                local a = { ... }
                if typeof(a[1]) == "Ray" then
                    a[1] = Ray.new(a[1].Origin, (SA.target.Position - a[1].Origin).Unit * a[1].Direction.Magnitude)
                    return oldNamecall(self, unpack(a))
                end
            end
        end
        return oldNamecall(self, ...)
    end)

    mt.__index = ncc(function(self, key)
        if SA.enabled and SA.target and SA.target.Parent then
            if typeof(self) == "Instance" and self.ClassName == "Mouse" then
                if key == "Hit" then return CFrame.new(SA.target.Position) end
                if key == "Target" then return SA.target end
                if key == "UnitRay" then
                    return Ray.new(self.Origin, (SA.target.Position - self.Origin).Unit)
                end
            end
        end
        return oldIndex(self, key)
    end)

    setreadonly(mt, true)
end

local partIndex = { "Head", "HumanoidRootPart" }
newToggle(pages.aim, "Silent Aim", false, function(v)
    SA.enabled = v
    if fovCircle then fovCircle.Visible = v end
end)
newSlider(pages.aim, "FOV", 30, 300, 130, true, function(v) SA.fov = v end)
do
    local b = new("TextButton", {
        Size = UDim2.new(1, -8, 0, 28),
        BackgroundColor3 = C.panel,
        Text = "Parte: Head",
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextColor3 = C.text,
        BorderSizePixel = 0,
        AutoButtonColor = false,
    }, pages.aim)
    new("UICorner", { CornerRadius = UDim.new(0, 8) }, b)
    new("UIStroke", { Color = C.line }, b)
    local idx = 1
    b.MouseButton1Click:Connect(function()
        idx = idx % #partIndex + 1
        SA.part = partIndex[idx]
        b.Text = "Parte: " .. SA.part
    end)
end

local AS = { enabled = false, delay = 0.12 }

local function pressMouse()
    pcall(function()
        VIM:SendMouseButtonEvent(0, 0, 0, true, game, 0)
        task.wait(0.01)
        VIM:SendMouseButtonEvent(0, 0, 0, false, game, 0)
    end)
end

task.spawn(function()
    while task.wait(0.01) do
        if AS.enabled and SA.target and SA.target.Parent then
            pressMouse()
            task.wait(AS.delay)
        end
    end
end)

newToggle(pages.aim, "Auto Shoot (disimulado)", false, function(v) AS.enabled = v end)
newSlider(pages.aim, "Delay disparo", 0.05, 0.5, 0.12, false, function(v) AS.delay = v end)

RunService.RenderStepped:Connect(function()
    local cam = workspace.CurrentCamera
    if SA.enabled then
        SA.target = getTarget()
        if fovCircle and cam then
            fovCircle.Position = cam.ViewportSize / 2
            fovCircle.Radius = SA.fov
        end
    else
        SA.target = nil
    end
end)

local ESP = { enabled = false, data = {} }

local function newDraw()
    if not Drawing then return nil end
    local d = {}
    d.box = Drawing.new("Square")
    d.box.Thickness = 1
    d.box.Color = C.accent
    d.box.Filled = false

    d.name = Drawing.new("Text")
    d.name.Size = 14
    d.name.Center = true
    d.name.Outline = true
    d.name.OutlineColor = Color3.fromRGB(255, 255, 255)
    d.name.Color = Color3.fromRGB(120, 88, 104)
    d.name.Font = 2

    d.dist = Drawing.new("Text")
    d.dist.Size = 12
    d.dist.Center = true
    d.dist.Outline = true
    d.dist.OutlineColor = Color3.fromRGB(255, 255, 255)
    d.dist.Color = C.sub
    d.dist.Font = 2
    return d
end

local function hideDraw(d)
    for _, o in pairs(d) do o.Visible = false end
end

local function destroyDraw(d)
    for _, o in pairs(d) do pcall(function() o:Remove() end) end
end

newToggle(pages.visuals, "ESP", false, function(v)
    ESP.enabled = v
    if not v then
        for _, d in pairs(ESP.data) do destroyDraw(d) end
        ESP.data = {}
    end
end)

task.spawn(function()
    while task.wait(0.5) do
        if ESP.enabled and Drawing then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LP and not ESP.data[plr] then
                    local d = newDraw()
                    if d then ESP.data[plr] = d end
                end
            end
            for plr, d in pairs(ESP.data) do
                if not plr.Parent or plr == LP then
                    destroyDraw(d)
                    ESP.data[plr] = nil
                end
            end
        end
    end
end)

RunService.RenderStepped:Connect(function()
    if not ESP.enabled or not Drawing then return end
    local cam = workspace.CurrentCamera
    if not cam then return end
    for plr, d in pairs(ESP.data) do
        local char = plr.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hrp and hum and hum.Health > 0 then
            local dist = (cam.CFrame.Position - hrp.Position).Magnitude
            local top = cam:WorldToViewportPoint(hrp.Position + Vector3.new(0, 3, 0))
            local bot = cam:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3, 0))
            local _, on = cam:WorldToViewportPoint(hrp.Position)
            if on and dist < 600 then
                local h = math.abs(top.Y - bot.Y)
                local w = math.max(h * 0.55, 6)
                d.box.Size = Vector2.new(w, h)
                d.box.Position = Vector2.new((top.X + bot.X) / 2 - w / 2, top.Y)
                d.box.Visible = true
                d.name.Text = plr.Name
                d.name.Position = Vector2.new((top.X + bot.X) / 2, top.Y - 17)
                d.name.Visible = true
                d.dist.Text = math.floor(dist) .. "m"
                d.dist.Position = Vector2.new((top.X + bot.X) / 2, bot.Y + 2)
                d.dist.Visible = true
            else
                hideDraw(d)
            end
        else
            hideDraw(d)
        end
    end
end)

local HB = { enabled = false, size = 12, saved = {} }

local function applyHitbox()
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP then
            local char = plr.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hrp then
                if not HB.saved[hrp] then HB.saved[hrp] = hrp.Size end
                hrp.Size = Vector3.new(HB.siz
