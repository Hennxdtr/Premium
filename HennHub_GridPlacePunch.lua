-- HennHub Grid Tile Only
-- 5x5 selector centered on the player's current tile.
-- Select cells, enter an item ID, then press PLACE SELECTED.

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RS = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("HennHubGridOnly")
if old then old:Destroy() end

local C = {
    bg = Color3.fromRGB(25,27,33),
    panel = Color3.fromRGB(32,35,43),
    panel2 = Color3.fromRGB(39,42,51),
    border = Color3.fromRGB(65,69,80),
    text = Color3.fromRGB(230,232,238),
    muted = Color3.fromRGB(145,150,163),
    green = Color3.fromRGB(75,145,112),
    red = Color3.fromRGB(180,75,78),
    blue = Color3.fromRGB(75,115,155),
    grid = Color3.fromRGB(45,48,58)
}

local gui = Instance.new("ScreenGui")
gui.Name = "HennHubGridOnly"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 8)
    c.Parent = obj
end

local function stroke(obj, color)
    local s = Instance.new("UIStroke")
    s.Color = color or C.border
    s.Thickness = 1
    s.Parent = obj
end

local function makeLabel(parent, text, size, pos, textSize, color)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Size = size
    l.Position = pos
    l.Font = Enum.Font.Gotham
    l.Text = text
    l.TextSize = textSize or 12
    l.TextColor3 = color or C.text
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = parent
    return l
end

local function makeButton(parent, text, size, pos, color)
    local b = Instance.new("TextButton")
    b.Size = size
    b.Position = pos
    b.BackgroundColor3 = color or C.panel2
    b.BorderSizePixel = 0
    b.AutoButtonColor = false
    b.Text = text
    b.TextColor3 = C.text
    b.TextSize = 12
    b.Font = Enum.Font.GothamMedium
    b.Parent = parent
    corner(b, 7)
    return b
end

-- Main window
local main = Instance.new("Frame")
main.Name = "Main"
main.AnchorPoint = Vector2.new(.5,.5)
main.Position = UDim2.fromScale(.5,.5)
main.Size = UDim2.fromOffset(310,365)
main.BackgroundColor3 = C.bg
main.BorderSizePixel = 0
main.Parent = gui
corner(main, 12)
stroke(main, C.border)

local sizeLimit = Instance.new("UISizeConstraint")
sizeLimit.MinSize = Vector2.new(280,340)
sizeLimit.MaxSize = Vector2.new(360,430)
sizeLimit.Parent = main

local header = Instance.new("Frame")
header.Size = UDim2.new(1,0,0,42)
header.BackgroundColor3 = C.panel
header.BorderSizePixel = 0
header.Parent = main
corner(header, 12)

local title = makeLabel(header, "HennHub | GRID TILE", UDim2.new(1,-80,1,0), UDim2.fromOffset(12,0), 13, C.text)
title.Font = Enum.Font.GothamBold

local minimize = makeButton(header, "−", UDim2.fromOffset(26,24), UDim2.new(1,-60,0,9))
local close = makeButton(header, "×", UDim2.fromOffset(26,24), UDim2.new(1,-30,0,9), C.red)

local body = Instance.new("Frame")
body.Position = UDim2.fromOffset(9,50)
body.Size = UDim2.new(1,-18,1,-59)
body.BackgroundColor3 = C.panel
body.BorderSizePixel = 0
body.Parent = main
corner(body, 9)

makeLabel(body, "PILIH TILE DI SEKITAR POSISI KAMU", UDim2.new(1,-16,0,22), UDim2.fromOffset(8,7), 9, C.muted).TextXAlignment = Enum.TextXAlignment.Center

local gridFrame = Instance.new("Frame")
gridFrame.Position = UDim2.fromOffset(12,34)
gridFrame.Size = UDim2.new(1,-24,0,205)
gridFrame.BackgroundColor3 = C.panel2
gridFrame.BorderSizePixel = 0
gridFrame.Parent = body
corner(gridFrame, 8)

local gridHolder = Instance.new("Frame")
gridHolder.AnchorPoint = Vector2.new(.5,.5)
gridHolder.Position = UDim2.fromScale(.5,.5)
gridHolder.Size = UDim2.new(.88,0,.88,0)
gridHolder.BackgroundTransparency = 1
gridHolder.Parent = gridFrame

local gridLayout = Instance.new("UIGridLayout")
gridLayout.CellSize = UDim2.new(.18,0,.18,0)
gridLayout.CellPadding = UDim2.new(.02,0,.02,0)
gridLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
gridLayout.VerticalAlignment = Enum.VerticalAlignment.Center
gridLayout.Parent = gridHolder

local selected = {}
local cells = {}

for row = -2, 2 do
    for col = -2, 2 do
        local cell = Instance.new("TextButton")
        cell.Name = "Cell_" .. row .. "_" .. col
        cell.LayoutOrder = (row + 2) * 5 + (col + 2) + 1
        cell.BorderSizePixel = 0
        cell.AutoButtonColor = false
        cell.Font = Enum.Font.GothamBold
        cell.TextSize = 10
        cell.Parent = gridHolder
        corner(cell, 6)

        local key = tostring(row) .. "," .. tostring(col)
        cells[key] = cell
        if row == 0 and col == 0 then
            cell.BackgroundColor3 = C.blue
            cell.Text = "KAMU"
            cell.TextColor3 = Color3.new(1,1,1)
            cell.Active = false
        else
            selected[key] = false
            cell.BackgroundColor3 = C.grid
            cell.Text = ""
            cell.Activated:Connect(function()
                selected[key] = not selected[key]
                cell.BackgroundColor3 = selected[key] and C.green or C.grid
            end)
        end
    end
end

local idLabel = makeLabel(body, "TILE / ITEM ID", UDim2.new(1,-20,0,17), UDim2.fromOffset(12,247), 10, C.muted)
local idInput = Instance.new("TextBox")
idInput.Position = UDim2.fromOffset(12,266)
idInput.Size = UDim2.new(1,-24,0,32)
idInput.BackgroundColor3 = C.panel2
idInput.BorderSizePixel = 0
idInput.Text = "5175"
idInput.PlaceholderText = "Masukkan ID tile"
idInput.PlaceholderColor3 = C.muted
idInput.TextColor3 = C.text
idInput.TextSize = 12
idInput.Font = Enum.Font.Gotham
idInput.ClearTextOnFocus = false
idInput.Parent = body
corner(idInput, 7)
stroke(idInput, C.border)

local placeButton = makeButton(body, "PLACE", UDim2.new(.5,-18,0,34), UDim2.fromOffset(12,306), C.green)
placeButton.Font = Enum.Font.GothamBold

local punchButton = makeButton(body, "PUNCH", UDim2.new(.5,-18,0,34), UDim2.new(.5,6,0,306), C.blue)
punchButton.Font = Enum.Font.GothamBold

local status = makeLabel(body, "Pilih tile terlebih dahulu.", UDim2.new(1,-24,0,18), UDim2.fromOffset(12,342), 9, C.muted)
status.TextXAlignment = Enum.TextXAlignment.Center

-- Read the player's grid position using the same game-side inventory upvalues
-- used by the original HennHub grid mapping.
local gc = getgc or (debug and debug.getgc)
local getup = (debug and debug.getupvalue) or getupvalue
local inventoryCache

local function getUpvalues(fn)
    local values = {}
    if type(getup) ~= "function" or type(fn) ~= "function" then return values end
    for i = 1, 255 do
        local ok, value = pcall(getup, fn, i)
        if not ok then break end
        values[i] = value
    end
    return values
end

local function getInventory()
    if inventoryCache then return inventoryCache end
    if not gc then return nil end
    for _, object in ipairs(gc(true)) do
        if type(object) == "table"
            and type(rawget(object, "onDrop")) == "function"
            and type(rawget(object, "canDrop")) == "function"
            and type(rawget(object, "isWorn")) == "function" then
            inventoryCache = object
            return object
        end
    end
    return nil
end

local function getPlayerTile()
    local inv = getInventory()
    if not inv then return nil end
    local canDropValues = getUpvalues(inv.canDrop)
    local onDropValues = getUpvalues(inv.onDrop)
    local x, facing = canDropValues[2], canDropValues[3]
    if type(x) ~= "number" or type(facing) ~= "number" then return nil end

    local numbers = {}
    for _, value in ipairs(onDropValues) do
        if type(value) == "number" then
            table.insert(numbers, value)
        end
    end
    local y = numbers[3]
    if type(y) ~= "number" then return nil end
    return math.floor(x), math.floor(y - 0.475), (facing >= 0) and 1 or -1
end

local busy = false

local function sendSelected(action)
    if busy then return end

    local itemId
    if action == "place" then
        itemId = tonumber(idInput.Text)
        if not itemId then
            status.Text = "ID harus berupa angka."
            status.TextColor3 = C.red
            return
        end
    end

    local anchorX, anchorY, facing = getPlayerTile()
    if not anchorX then
        status.Text = "Posisi pemain tidak terbaca."
        status.TextColor3 = C.red
        return
    end

    local targets = {}
    for key, isSelected in pairs(selected) do
        if isSelected then
            local row, col = key:match("^(-?%d+),(-?%d+)$")
            row, col = tonumber(row), tonumber(col)
            if row and col then
                table.insert(targets, {
                    x = anchorX + col * facing,
                    y = anchorY + row + 1
                })
            end
        end
    end

    table.sort(targets, function(a, b)
        if a.y ~= b.y then return a.y < b.y end
        return a.x < b.x
    end)

    if #targets == 0 then
        status.Text = "Belum ada tile yang dipilih."
        status.TextColor3 = C.muted
        return
    end

    local netFolder = RS:FindFirstChild("Sprout")
        and RS.Sprout:FindFirstChild("Net")
    local remote = netFolder and netFolder:FindFirstChild("Net")
    if not remote or not remote:IsA("RemoteEvent") then
        status.Text = "Remote game tidak ditemukan."
        status.TextColor3 = C.red
        return
    end

    busy = true
    local button = action == "place" and placeButton or punchButton
    local oldText = button.Text
    button.Text = action == "place" and "PLACING..." or "PUNCHING..."
    local sent = 0

    for _, target in ipairs(targets) do
        local ok = pcall(function()
            if action == "place" then
                remote:FireServer("place", target.x, target.y, itemId)
            else
                remote:FireServer("use", target.x, target.y, 1)
            end
        end)
        if ok then sent += 1 end
        task.wait(0.12)
    end

    busy = false
    button.Text = oldText
    status.Text = string.format("%s requests sent: %d/%d",
        action == "place" and "Place" or "Punch", sent, #targets)
    status.TextColor3 = C.green
end

placeButton.Activated:Connect(function()
    sendSelected("place")
end)

punchButton.Activated:Connect(function()
    sendSelected("punch")
end)

local function makeDraggable(target, handle)
    local dragging = false
    local dragStart, startPosition, activeInput
    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPosition = target.Position
            activeInput = input
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input == activeInput or input.UserInputType == Enum.UserInputType.MouseMovement) then
            local delta = input.Position - dragStart
            target.Position = UDim2.new(
                startPosition.X.Scale, startPosition.X.Offset + delta.X,
                startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
            )
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input == activeInput or input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
end

local openButton = makeButton(gui, "H", UDim2.fromOffset(44,44), UDim2.new(0,14,.5,-22), C.panel)
openButton.Visible = false
openButton.TextColor3 = C.green
openButton.TextSize = 20
openButton.Font = Enum.Font.GothamBold
corner(openButton, 50)
stroke(openButton, C.green)

local function hideWindow()
    main.Visible = false
    openButton.Visible = true
end
local function showWindow()
    main.Visible = true
    openButton.Visible = false
end

minimize.Activated:Connect(hideWindow)
close.Activated:Connect(hideWindow)
openButton.Activated:Connect(showWindow)
makeDraggable(main, header)
makeDraggable(openButton, openButton)
