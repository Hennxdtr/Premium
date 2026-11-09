-- HennHub Studio Explorer.lua
-- Mobile-first, client-side inspection UI for Roblox experiences.
-- Intended for experiences you own or are authorized to inspect.
-- This tool only displays client-replicated Instances and selected safe properties.
-- It does NOT bypass Roblox security, read protected Script.Source, or access server-only data.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local StarterGui = game:GetService("StarterGui")

local player = Players.LocalPlayer
if not player then
    warn("[HennHub Studio Explorer] LocalPlayer unavailable.")
    return
end

local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("HennHubStudioExplorer")
if old then old:Destroy() end

local COLORS = {
    bg = Color3.fromRGB(20, 22, 27),
    panel = Color3.fromRGB(29, 32, 39),
    panel2 = Color3.fromRGB(37, 41, 50),
    border = Color3.fromRGB(58, 65, 78),
    text = Color3.fromRGB(235, 239, 246),
    muted = Color3.fromRGB(151, 161, 177),
    blue = Color3.fromRGB(45, 145, 255),
    green = Color3.fromRGB(74, 190, 125),
    yellow = Color3.fromRGB(226, 184, 92),
}

local gui = Instance.new("ScreenGui")
gui.Name = "HennHubStudioExplorer"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local function make(className, props, parent)
    local obj = Instance.new(className)
    for k, v in pairs(props or {}) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function corner(parent, radius)
    make("UICorner", {CornerRadius = UDim.new(0, radius or 8)}, parent)
end

local function stroke(parent, color)
    make("UIStroke", {Color = color or COLORS.border, Thickness = 1}, parent)
end

local function label(parent, text, size, color, bold)
    return make("TextLabel", {
        BackgroundTransparency = 1,
        Text = text or "",
        TextColor3 = color or COLORS.text,
        TextSize = size or 13,
        Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        Size = UDim2.new(1, 0, 0, 22),
    }, parent)
end

local function button(parent, text, width)
    local b = make("TextButton", {
        AutoButtonColor = true,
        BackgroundColor3 = COLORS.panel2,
        Text = text,
        TextColor3 = COLORS.text,
        TextSize = 12,
        Font = Enum.Font.GothamMedium,
        Size = UDim2.new(0, width or 76, 0, 34),
    }, parent)
    corner(b, 7)
    return b
end

local main = make("Frame", {
    Name = "Main",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.new(0.94, 0, 0.78, 0),
    BackgroundColor3 = COLORS.bg,
    ClipsDescendants = true,
}, gui)
corner(main, 12)
stroke(main, COLORS.border)

local sizeConstraint = make("UISizeConstraint", {
    MinSize = Vector2.new(280, 330),
    MaxSize = Vector2.new(720, 850),
}, main)

local top = make("Frame", {
    BackgroundColor3 = COLORS.panel,
    Size = UDim2.new(1, 0, 0, 42),
}, main)
local title = label(top, "  HennHub Studio Explorer", 14, COLORS.text, true)
title.Size = UDim2.new(1, -90, 1, 0)
local minimize = button(top, "—", 34)
minimize.Position = UDim2.new(1, -76, 0, 4)
local close = button(top, "×", 34)
close.Position = UDim2.new(1, -38, 0, 4)
close.BackgroundColor3 = Color3.fromRGB(105, 48, 53)

local tabs = make("Frame", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 8, 0, 48),
    Size = UDim2.new(1, -16, 0, 36),
}, main)
make("UIListLayout", {
    FillDirection = Enum.FillDirection.Horizontal,
    Padding = UDim.new(0, 6),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, tabs)

local body = make("Frame", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 8, 0, 90),
    Size = UDim2.new(1, -16, 1, -98),
}, main)

local pages = {}
local activePage
local function newPage(name)
    local p = make("Frame", {
        Name = name,
        BackgroundColor3 = COLORS.panel,
        Size = UDim2.fromScale(1, 1),
        Visible = false,
    }, body)
    corner(p, 8)
    pages[name] = p
    return p
end

local explorerPage = newPage("Explorer")
local propertiesPage = newPage("Properties")
local scriptPage = newPage("Script")
local outputPage = newPage("Output")

local function showPage(name)
    for pageName, page in pairs(pages) do
        page.Visible = pageName == name
    end
    activePage = name
end

local function addTab(name, caption)
    local b = button(tabs, caption, 0)
    b.AutomaticSize = Enum.AutomaticSize.X
    b.Size = UDim2.new(0, 0, 0, 34)
    b.PaddingLeft = UDim.new(0, 12)
    b.PaddingRight = UDim.new(0, 12)
    b.MouseButton1Click:Connect(function()
        showPage(name)
    end)
end

addTab("Explorer", "Explorer")
addTab("Properties", "Properties")
addTab("Script", "Script")
addTab("Output", "Output")

-- Explorer page
local search = make("TextBox", {
    PlaceholderText = "Search instances...",
    Text = "",
    ClearTextOnFocus = false,
    BackgroundColor3 = COLORS.panel2,
    TextColor3 = COLORS.text,
    PlaceholderColor3 = COLORS.muted,
    Font = Enum.Font.Gotham,
    TextSize = 13,
    Position = UDim2.new(0, 8, 0, 8),
    Size = UDim2.new(1, -76, 0, 36),
}, explorerPage)
corner(search, 7)
local refresh = button(explorerPage, "Refresh", 58)
refresh.Position = UDim2.new(1, -66, 0, 9)
refresh.Size = UDim2.new(0, 58, 0, 34)

local tree = make("ScrollingFrame", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 6, 0, 52),
    Size = UDim2.new(1, -12, 1, -60),
    CanvasSize = UDim2.new(),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollBarThickness = 5,
    ScrollBarImageColor3 = COLORS.muted,
}, explorerPage)
make("UIListLayout", {Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder}, tree)

-- Properties page
local selectedLabel = label(propertiesPage, "  Selected: none", 13, COLORS.blue, true)
selectedLabel.Position = UDim2.new(0, 8, 0, 5)
selectedLabel.Size = UDim2.new(1, -16, 0, 30)
local propList = make("ScrollingFrame", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 8, 0, 38),
    Size = UDim2.new(1, -16, 1, -46),
    CanvasSize = UDim2.new(),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollBarThickness = 5,
}, propertiesPage)
make("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, propList)

-- Script page: deliberately does not attempt to read protected Source.
label(scriptPage, "  Script Viewer", 14, COLORS.text, true).Position = UDim2.new(0, 8, 0, 6)
local scriptInfo = make("TextLabel", {
    BackgroundColor3 = COLORS.panel2,
    TextColor3 = COLORS.muted,
    TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
    Font = Enum.Font.Code,
    TextSize = 13,
    Text = "Select a Script, LocalScript, or ModuleScript in Explorer.\n\nRoblox normally protects Script.Source during live gameplay. This viewer will not bypass that restriction. If source is unavailable, use Roblox Studio with a place you own or have permission to edit.",
    Position = UDim2.new(0, 8, 0, 36),
    Size = UDim2.new(1, -16, 1, -44),
}, scriptPage)
corner(scriptInfo, 7)

-- Output page
label(outputPage, "  Output", 14, COLORS.text, true).Position = UDim2.new(0, 8, 0, 5)
local outputText = make("TextLabel", {
    BackgroundColor3 = COLORS.panel2,
    TextColor3 = COLORS.text,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
    TextWrapped = true,
    Font = Enum.Font.Code,
    TextSize = 12,
    Text = "[HennHub] Explorer initialized.\n[Info] Showing client-visible instances only.",
    Position = UDim2.new(0, 8, 0, 34),
    Size = UDim2.new(1, -16, 1, -42),
}, outputPage)
corner(outputText, 7)

local function log(message)
    outputText.Text = outputText.Text .. "\n" .. tostring(message)
end

local selected
local function clearProps()
    for _, child in ipairs(propList:GetChildren()) do
        if child:IsA("GuiObject") then child:Destroy() end
    end
end

local function addProperty(name, value)
    local row = make("Frame", {
        BackgroundColor3 = COLORS.panel2,
        Size = UDim2.new(1, -4, 0, 30),
    }, propList)
    corner(row, 5)
    local left = make("TextLabel", {
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = COLORS.muted,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        Position = UDim2.new(0, 7, 0, 0),
        Size = UDim2.new(0.42, -7, 1, 0),
    }, row)
    local right = make("TextLabel", {
        BackgroundTransparency = 1,
        Text = tostring(value),
        TextColor3 = COLORS.text,
        Font = Enum.Font.Code,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Position = UDim2.new(0.42, 0, 0, 0),
        Size = UDim2.new(0.58, -6, 1, 0),
    }, row)
end

local function inspect(instance)
    selected = instance
    selectedLabel.Text = "  Selected: " .. instance.Name
    clearProps()
    local props = {
        {"Name", instance.Name},
        {"ClassName", instance.ClassName},
        {"FullName", instance:GetFullName()},
        {"Parent", instance.Parent and instance.Parent.Name or "nil"},
    }
    if instance:IsA("BasePart") then
        table.insert(props, {"Position", tostring(instance.Position)})
        table.insert(props, {"Size", tostring(instance.Size)})
        table.insert(props, {"Anchored", tostring(instance.Anchored)})
        table.insert(props, {"Transparency", tostring(instance.Transparency)})
        table.insert(props, {"CanCollide", tostring(instance.CanCollide)})
    elseif instance:IsA("ValueBase") then
        table.insert(props, {"Value", tostring(instance.Value)})
    elseif instance:IsA("GuiObject") then
        table.insert(props, {"Visible", tostring(instance.Visible)})
        table.insert(props, {"Size", tostring(instance.Size)})
        table.insert(props, {"Position", tostring(instance.Position)})
    end
    for _, pair in ipairs(props) do addProperty(pair[1], pair[2]) end

    local ok, attributes = pcall(function() return instance:GetAttributes() end)
    if ok then
        for name, value in pairs(attributes) do
            addProperty("Attribute: " .. name, value)
        end
    end

    if instance:IsA("LuaSourceContainer") then
        scriptInfo.Text = "Selected: " .. instance:GetFullName()
            .. "\nClass: " .. instance.ClassName
            .. "\n\nSource is protected in normal live-client contexts. This tool does not bypass Script.Source permissions.\n\nFor scripts you own, inspect and edit source in Roblox Studio."
        showPage("Script")
    else
        showPage("Properties")
    end
end

local ROOTS = {
    workspace,
    Players,
    game:GetService("ReplicatedStorage"),
    game:GetService("ReplicatedFirst"),
    game:GetService("Lighting"),
    game:GetService("StarterGui"),
    game:GetService("StarterPack"),
    game:GetService("SoundService"),
}

local function matches(instance, query)
    if query == "" then return true end
    return string.find(string.lower(instance.Name), string.lower(query), 1, true) ~= nil
end

local function rebuildTree()
    for _, child in ipairs(tree:GetChildren()) do
        if child:IsA("GuiObject") then child:Destroy() end
    end
    local query = search.Text
    local count = 0
    local function addNode(instance, depth)
        if count > 500 then return end
        local descendants = instance:GetChildren()
        local selfMatch = matches(instance, query)
        local descendantMatch = false
        if query ~= "" and not selfMatch then
            for _, d in ipairs(instance:GetDescendants()) do
                if matches(d, query) then descendantMatch = true break end
            end
        end
        if query == "" or selfMatch or descendantMatch then
            count += 1
            local row = make("TextButton", {
                BackgroundColor3 = COLORS.panel2,
                BackgroundTransparency = 0.15,
                Text = string.rep("   ", math.min(depth, 5)) .. ( #descendants > 0 and "▸ " or "  ")
                    .. instance.Name .. "  [" .. instance.ClassName .. "]",
                TextColor3 = selfMatch and COLORS.text or COLORS.muted,
                TextSize = 11,
                Font = Enum.Font.Gotham,
                TextXAlignment = Enum.TextXAlignment.Left,
                Size = UDim2.new(1, -4, 0, 29),
                AutoButtonColor = true,
            }, tree)
            corner(row, 5)
            row.MouseButton1Click:Connect(function()
                inspect(instance)
            end)
            -- Keep the initial tree compact. Search expands matching paths.
            if query ~= "" then
                for _, child in ipairs(descendants) do
                    addNode(child, depth + 1)
                    if count > 500 then break end
                end
            end
        end
    end
    for _, root in ipairs(ROOTS) do
        addNode(root, 0)
    end
    log("Refreshed explorer. Displayed up to 500 matching instances.")
end

refresh.MouseButton1Click:Connect(rebuildTree)
search:GetPropertyChangedSignal("Text"):Connect(rebuildTree)

-- Drag window by its header; touch and mouse are both supported.
local dragging, dragInput, dragStart, startPos
top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
top.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local minimized = false
minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    body.Visible = not minimized
    tabs.Visible = not minimized
    main.Size = minimized and UDim2.new(0.72, 0, 0, 42) or UDim2.new(0.94, 0, 0.78, 0)
end)
close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

showPage("Explorer")
rebuildTree()
log("Ready. Tap an instance to inspect safe properties and attributes.")
