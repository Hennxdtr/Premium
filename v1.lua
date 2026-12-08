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
frame.Size = UDim2.fromOffset(290,280)
frame.Position = UDim2.new(0.5,-145,0.5,-140)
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
    UDim2.new(1,0,0,28)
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

local xBox = makeInput("Character X","43",8,36,132)
local yBox = makeInput("Character Y","25",150,36,132)
local idBox = makeInput("Item ID","5175",8,69,274)
local delayBox = makeInput("Delay (seconds)","0.1",8,102,274)

local function makeButton(text,x,y,color)
    local b = Instance.new("TextButton")
    b.Parent = frame
    b.Position = UDim2.fromOffset(x,y)
    b.Size = UDim2.fromOffset(132,32)
    b.BackgroundColor3 = color
    b.TextColor3 = Color3.new(1,1,1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 12
    b.Text = text
    return b
end

local left = makeButton(
    "LEFT",8,138,
    Color3.fromRGB(45,90,150)
)

local right = makeButton(
    "RIGHT",150,138,
    Color3.fromRGB(30,120,80)
)

local result = makeText(
    frame,
    "HennHub Ready",
    UDim2.fromOffset(8,174),
    UDim2.fromOffset(274,30)
)
result.TextWrapped = true

-- DIRECTION
local direction = 1
local directionName = "RIGHT"

local function updateSide(side)
    local x = tonumber(xBox.Text)
    local y = tonumber(yBox.Text)

    if not x or not y then
        result.Text = "Koordinat tidak valid"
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

-- POS MONITOR: pantau tile dari Pos:FireServer(x, y, ...)
local PosRemote = ReplicatedStorage
    :WaitForChild("Sprout")
    :WaitForChild("Net")
    :WaitForChild("Pos")

local anchorX, anchorY = nil, nil
local lastTileX, lastTileY = nil, nil
local autoPlaceActive, autoPunchActive = false, false
local placeControl, punchControl
local stoppedByTileChange = false

local function resetAnchorIfIdle()
    if not autoPlaceActive and not autoPunchActive then
        anchorX, anchorY = nil, nil
    end
end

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

    local function setActive(state)
        active = state
        runId = runId + 1
        setButton(state)
        if name == "PLACE" then
            autoPlaceActive = state
        else
            autoPunchActive = state
        end
        resetAnchorIfIdle()
    end

    local function forceStop()
        -- Stop lokal loop, ubah state global, dan update tombol dalam satu fungsi.
        active = false
        runId = runId + 1
        setButton(false)
        if name == "PLACE" then
            autoPlaceActive = false
        else
            autoPunchActive = false
        end
    end

    button.MouseButton1Click:Connect(function()
        if active then
            setActive(false)
            return
        end

        -- Klik ON setelah tile-change mengizinkan start baru dan anchor baru.
        if not autoPlaceActive and not autoPunchActive then
            stoppedByTileChange = false
            -- Pakai posisi terakhir yang sudah tertangkap, agar loop tidak
            -- menunggu posisi yang mungkin baru dikirim setelah karakter bergerak.
            anchorX, anchorY = lastTileX, lastTileY
        end
        setActive(true)

        local thisRun = runId
        task.spawn(function()
            while active and runId == thisRun and not stoppedByTileChange do
                if anchorX == nil or anchorY == nil then
                    task.wait(0.03)
                else
                    local baseX = tonumber(xBox.Text)
                    local baseY = tonumber(yBox.Text)
                    local dir = direction

                    if not baseX or not baseY then
                        result.Text = "Koordinat tidak valid"
                        setActive(false)
                        break
                    end

                    for i = 1,3 do
                        if not active or runId ~= thisRun or stoppedByTileChange then
                            break
                        end

                        local targetX = baseX + (dir * i)
                        local targetY = baseY
                        local ok,err = pcall(function()
                            action(targetX,targetY)
                        end)

                        if not ok then
                            result.Text = "Error: " .. tostring(err)
                            setActive(false)
                            break
                        end

                        result.Text = name .. " " .. directionName .. ": " .. targetX .. "," .. targetY
                        local delayTime = tonumber(delayBox.Text) or 0.1
                        task.wait(math.max(0.1,delayTime))
                    end
                end
            end
        end)
    end)

    return {
        stop = forceStop,
        isActive = function() return active end,
    }
end

-- PLACE
placeControl = makeAuto("PLACE",8,210,function(targetX,targetY)
    local id = tonumber(idBox.Text)
    assert(id,"Item ID tidak valid")
    Net:FireServer("place",targetX,targetY,id)
end)

-- PUNCH
punchControl = makeAuto("PUNCH",150,210,function(targetX,targetY)
    Net:FireServer("use",targetX,targetY,1)
end)

-- Matikan dua-duanya sekaligus, termasuk loop dan tampilan tombol.
local function stopBoth()
    if stoppedByTileChange then return end
    stoppedByTileChange = true
    autoPlaceActive = false
    autoPunchActive = false
    if placeControl then placeControl.stop() end
    if punchControl then punchControl.stop() end
    anchorX, anchorY = nil, nil
    result.Text = "Tile berubah - PLACE & PUNCH OFF"
end

-- Hook posisi. Angka desimal diabaikan: 50.7 dihitung sebagai tile 50.
if type(hookmetamethod) == "function" and type(getnamecallmethod) == "function" then
    local oldNamecall
    local hookFunction = function(self, ...)
        local method = getnamecallmethod()

        if self == PosRemote and method == "FireServer" then
            local args = {...}
            local rawX, rawY = tonumber(args[1]), tonumber(args[2])

            if rawX and rawY then
                local tileX, tileY = math.floor(rawX), math.floor(rawY)
                -- Simpan posisi terakhir bahkan saat kedua fitur sedang OFF.
                lastTileX, lastTileY = tileX, tileY

                if (autoPlaceActive or autoPunchActive) and not stoppedByTileChange then
                    if anchorX == nil or anchorY == nil then
                        anchorX, anchorY = tileX, tileY
                        result.Text = "Anchor tile: " .. tileX .. "," .. tileY
                    elseif tileX ~= anchorX or tileY ~= anchorY then
                        -- Panggil stopBoth tanpa membiarkan error memutus FireServer asli.
                        pcall(stopBoth)
                    end
                end
            end
        end

        return oldNamecall(self, ...)
    end

    local closure = hookFunction
    if type(newcclosure) == "function" then
        closure = newcclosure(hookFunction)
    end

    local ok, err = pcall(function()
        oldNamecall = hookmetamethod(game, "__namecall", closure)
    end)

    if not ok then
        result.Text = "Gagal pasang monitor Pos: " .. tostring(err)
    else
        result.Text = "HennHub Ready | Pos monitor ON"
    end
else
    result.Text = "Executor tidak mendukung hook Pos"
end
