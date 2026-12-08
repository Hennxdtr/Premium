local CoreGui = game:GetService("CoreGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Net = ReplicatedStorage
    :WaitForChild("Sprout")
    :WaitForChild("Net")
    :WaitForChild("Net")

local old = CoreGui:FindFirstChild("HennHub")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "HennHub"
gui.ResetOnSpawn = false
gui.Parent = CoreGui

local frame = Instance.new("Frame")
frame.Parent = gui
frame.Size = UDim2.fromOffset(250,185)
frame.Position = UDim2.new(0.5,-125,0.5,-92)
frame.BackgroundColor3 = Color3.fromRGB(25,27,33)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true

local function makeText(parent,text,pos,size)
    local t = Instance.new("TextLabel")
    t.Parent = parent
    t.Text = text
    t.Position = pos
    t.Size = size
    t.BackgroundTransparency = 1
    t.TextColor3 = Color3.new(1,1,1)
    t.Font = Enum.Font.GothamBold
    t.TextSize = 11
    return t
end

local title = makeText(
    frame,
    "HennHub | Own A World",
    UDim2.fromOffset(0,0),
    UDim2.new(1,0,0,24)
)
title.BackgroundTransparency = 0
title.BackgroundColor3 = Color3.fromRGB(35,39,48)

local function makeInput(placeholder,value,x,y,width)
    local b = Instance.new("TextBox")
    b.Parent = frame
    b.Position = UDim2.fromOffset(x,y)
    b.Size = UDim2.fromOffset(width,27)
    b.BackgroundColor3 = Color3.fromRGB(43,47,57)
    b.TextColor3 = Color3.new(1,1,1)
    b.PlaceholderText = placeholder
    b.Text = value
    b.Font = Enum.Font.Gotham
    b.TextSize = 11
    b.BorderSizePixel = 0
    return b
end

local idBox = makeInput("Item ID","5175",8,30,113)
local delayBox = makeInput("Delay (seconds)","0.1",129,30,113)

local function makeButton(text,x,y,color)
    local b = Instance.new("TextButton")
    b.Parent = frame
    b.Position = UDim2.fromOffset(x,y)
    b.Size = UDim2.fromOffset(113,27)
    b.BackgroundColor3 = color
    b.TextColor3 = Color3.new(1,1,1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 12
    b.Text = text
    return b
end

local left = makeButton(
    "LEFT",8,82,
    Color3.fromRGB(45,90,150)
)

local right = makeButton(
    "RIGHT",129,82,
    Color3.fromRGB(30,120,80)
)

local result = makeText(
    frame,
    "HennHub Ready | posisi otomatis",
    UDim2.fromOffset(8,113),
    UDim2.fromOffset(234,30)
)
result.TextWrapped = true

-- LIVE WORLD COORDINATES (captured from Pos:FireServer)
local posRemote = ReplicatedStorage
    :WaitForChild("Sprout")
    :WaitForChild("Net")
    :WaitForChild("Pos")

local coordLabel = makeText(
    frame,
    "X: --      Y: --",
    UDim2.fromOffset(8,56),
    UDim2.fromOffset(234,20)
)
coordLabel.TextSize = 12
coordLabel.TextColor3 = Color3.fromRGB(120,220,170)

-- Capture outgoing Pos calls (RemoteSpy-style namecall monitoring).
local currentX, currentY = nil, nil
local posSeen = 0

local hookOK, hookErr = pcall(function()
    assert(type(hookmetamethod) == "function", "hookmetamethod tidak tersedia")
    assert(type(getnamecallmethod) == "function", "getnamecallmethod tidak tersedia")

    local oldNamecall
    local hook = function(self, ...)
        local method = getnamecallmethod()

        -- Match by remote name only: avoid brittle Instance/parent checks.
        if method == "FireServer" and typeof(self) == "Instance" then
            local isPos = false
            pcall(function()
                isPos = self.Name == "Pos"
            end)

            if isPos then
                local args = {...}
                local rawX = tonumber(args[1])
                local rawY = tonumber(args[2])

                if rawX and rawY then
                    currentX = math.floor(rawX)
                    currentY = math.floor(rawY)
                    posSeen = posSeen + 1
                end
            end
        end

        return oldNamecall(self, ...)
    end

    if type(newcclosure) == "function" then
        hook = newcclosure(hook)
    end

    oldNamecall = hookmetamethod(game, "__namecall", hook)
    assert(type(oldNamecall) == "function", "hook gagal dipasang")
end)

if not hookOK then
    coordLabel.Text = "X/Y: monitor unavailable"
    result.Text = "Pos monitor gagal: " .. tostring(hookErr)
else
    task.spawn(function()
        local lastSeen = 0
        while gui.Parent do
            if currentX ~= nil and currentY ~= nil then
                coordLabel.Text = string.format("X: %d      Y: %d", currentX, currentY)
                if posSeen ~= lastSeen then
                    result.Text = "Pos terbaca | " .. tostring(posSeen) .. " update"
                    lastSeen = posSeen
                end
            end
            task.wait(0.1)
        end
    end)
end

-- DIRECTION
local direction = 1
local directionName = "RIGHT"

local function updateSide(side)
    local x, y = currentX, currentY

    if x == nil or y == nil then
        result.Text = "Menunggu koordinat dari Pos..."
        return
    end

    direction = side == "RIGHT" and 1 or -1
    directionName = side

    local values = {}

    for i = 1,3 do
        local targetX = x + (direction * i)
        values[i] = string.format("%d,%d",targetX,y)
    end

    result.Text = side .. ": " .. table.concat(values," | ")
end

left.MouseButton1Click:Connect(function()
    updateSide("LEFT")
end)

right.MouseButton1Click:Connect(function()
    updateSide("RIGHT")
end)

-- AUTO PLACE / PUNCH
local function makeAuto(name,x,y,action)
    local active = false
    local runId = 0

    local button = makeButton(
        name .. " : OFF",
        x,y,
        Color3.fromRGB(55,59,69)
    )

    local function setButton(state)
        button.Text = name .. (state and " : ON" or " : OFF")
        button.BackgroundColor3 = state
            and Color3.fromRGB(20,130,80)
            or Color3.fromRGB(55,59,69)
    end

    button.MouseButton1Click:Connect(function()
        active = not active
        runId = runId + 1

        local thisRun = runId
        setButton(active)

        if not active then
            return
        end

        task.spawn(function()
            while active and runId == thisRun do
                local baseX, baseY = currentX, currentY
                local dir = direction

                if baseX == nil or baseY == nil then
                    result.Text = "Menunggu koordinat dari Pos..."
                    task.wait(0.2)
                    continue
                end

                -- Target 3 tile dari koordinat Pos, sesuai arah LEFT/RIGHT.
                for i = 1,3 do
                    if not active or runId ~= thisRun then
                        break
                    end

                    local targetX = baseX + (dir * i)
                    local targetY = baseY

                    local ok,err = pcall(function()
                        action(targetX,targetY)
                    end)

                    if not ok then
                        result.Text = "Error: " .. tostring(err)
                        active = false
                        setButton(false)
                        break
                    end

                    result.Text = name .. " " ..
                        directionName .. ": " ..
                        targetX .. "," .. targetY

                    local delayTime =
                        tonumber(delayBox.Text) or 0.1

                    task.wait(math.max(0.1,delayTime))
                end
            end

            if runId == thisRun then
                setButton(false)
            end
        end)
    end)

    return button
end

-- PLACE
makeAuto("PLACE",8,151,function(targetX,targetY)
    local id = tonumber(idBox.Text)
    assert(id,"Item ID tidak valid")

    Net:FireServer(
        "place",
        targetX,
        targetY,
        id
    )
end)

-- PUNCH
makeAuto("PUNCH",129,151,function(targetX,targetY)
    Net:FireServer(
        "use",
        targetX,
        targetY,
        1
    )
end)
