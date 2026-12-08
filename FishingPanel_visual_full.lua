-- Script Path: game:GetService("Players").Iluviexu_o.PlayerScripts.SproutClient.FishingPanel
-- Took 0.15s to decompile.
-- Executor: Delta (1.0.748.1527)

local v_u_1 = game:GetService("TweenService")
local v_u_2 = game:GetService("RunService")
local v_u_3 = game:GetService("UserInputService")
local v_u_4 = require(script.Parent.Kit)
require(script.Parent.MenuStyle)
local v5 = game.ReplicatedStorage.Sprout
local v_u_6 = require(v5.Art)
local v_u_7 = require(v5.Items)
local v_u_8 = require(v5.Content.Fishing)
local v_u_9 = require(v5.FishReel)
local v_u_10 = require(script.Parent.FishingCabin)
local v_u_11 = {}
local v_u_12 = Color3.fromRGB(110, 226, 120)
local v_u_13 = Color3.fromRGB(255, 214, 90)
local v_u_14 = Color3.fromRGB(255, 110, 100)
Color3.fromRGB(28, 74, 128)
local v_u_15 = Color3.fromRGB(62, 213, 255)
local v_u_16 = Color3.fromRGB(10, 18, 28)
local v_u_17 = Color3.fromRGB(239, 248, 255)
local v_u_18 = Color3.fromRGB(149, 174, 191)
local function v_u_74() -- name: palette
    local v_u_19 = math.random()
    local v_u_20 = (math.random() < 0.5 and -1 or 1) * (0.06 + math.random() * 0.08)
    return function(p21)
        -- upvalues: (copy) v_u_19, (copy) v_u_20
        local v22 = v_u_19 + v_u_20 * p21
        local v23 = {}
        local v24 = p21 * 1.7
        local v25 = math.sin(v24) * 0.08 + 0.62
        local v26 = Color3.fromHSV(v22 % 1, math.clamp(v25, 0, 1), 0.9)
        local v27 = Color3.new
        local v28 = v26.R + (math.random() * 2 - 1) * 0.0196078431372549
        local v29 = math.clamp(v28, 0, 1)
        local v30 = v26.G + (math.random() * 2 - 1) * 0.0196078431372549
        local v31 = math.clamp(v30, 0, 1)
        local v32 = v26.B + (math.random() * 2 - 1) * 0.0196078431372549
        v23.zone = v27(v29, v31, (math.clamp(v32, 0, 1)))
        local v33 = v22 + 0.5
        local v34 = Color3.fromHSV(v33 % 1, 0.18, 1)
        local v35 = Color3.new
        local v36 = v34.R + (math.random() * 2 - 1) * 0.0196078431372549
        local v37 = math.clamp(v36, 0, 1)
        local v38 = v34.G + (math.random() * 2 - 1) * 0.0196078431372549
        local v39 = math.clamp(v38, 0, 1)
        local v40 = v34.B + (math.random() * 2 - 1) * 0.0196078431372549
        v23.mark = v35(v37, v39, (math.clamp(v40, 0, 1)))
        local v41 = v22 + 0.25
        local v42 = Color3.fromHSV(v41 % 1, 0.5, 0.6)
        local v43 = Color3.new
        local v44 = v42.R + (math.random() * 2 - 1) * 0.0196078431372549
        local v45 = math.clamp(v44, 0, 1)
        local v46 = v42.G + (math.random() * 2 - 1) * 0.0196078431372549
        local v47 = math.clamp(v46, 0, 1)
        local v48 = v42.B + (math.random() * 2 - 1) * 0.0196078431372549
        v23.fill = v43(v45, v47, (math.clamp(v48, 0, 1)))
        local v49 = v22 + 0.25
        local v50 = Color3.fromHSV(v49 % 1, 0.35, 0.14)
        local v51 = Color3.new
        local v52 = v50.R + (math.random() * 2 - 1) * 0.0196078431372549
        local v53 = math.clamp(v52, 0, 1)
        local v54 = v50.G + (math.random() * 2 - 1) * 0.0196078431372549
        local v55 = math.clamp(v54, 0, 1)
        local v56 = v50.B + (math.random() * 2 - 1) * 0.0196078431372549
        v23.track = v51(v53, v55, (math.clamp(v56, 0, 1)))
        local v57 = v22 + 0.12
        local v58 = Color3.fromHSV(v57 % 1, 0.35, 1)
        local v59 = Color3.new
        local v60 = v58.R + (math.random() * 2 - 1) * 0.0196078431372549
        local v61 = math.clamp(v60, 0, 1)
        local v62 = v58.G + (math.random() * 2 - 1) * 0.0196078431372549
        local v63 = math.clamp(v62, 0, 1)
        local v64 = v58.B + (math.random() * 2 - 1) * 0.0196078431372549
        v23.text = v59(v61, v63, (math.clamp(v64, 0, 1)))
        local v65 = p21 * 2.3
        local v66 = math.sin(v65) * 0.035 + 0.995
        local v67 = Color3.fromHSV(v66 % 1, 0.62, 0.98)
        local v68 = Color3.new
        local v69 = v67.R + (math.random() * 2 - 1) * 0.0196078431372549
        local v70 = math.clamp(v69, 0, 1)
        local v71 = v67.G + (math.random() * 2 - 1) * 0.0196078431372549
        local v72 = math.clamp(v71, 0, 1)
        local v73 = v67.B + (math.random() * 2 - 1) * 0.0196078431372549
        v23.danger = v68(v70, v72, (math.clamp(v73, 0, 1)))
        return v23
    end
end
local v75 = { "Click & hold to push your bar right  \226\128\162  keep the needle inside it", "Hold to move right, release to slide back  \226\128\162  follow the needle", "Click & hold  \226\128\162  keep the needle in your bar" }
local v_u_76 = game:GetService("UserInputService").TouchEnabled
if v_u_76 then
    v_u_76 = not game:GetService("UserInputService").MouseEnabled
end
if v_u_76 then
    for v77, v78 in v75 do
        v75[v77] = v78:gsub("Click", "Tap")
    end
end
local v_u_79 = nil
local v_u_80 = nil
function v_u_11.init(p81, p82) -- name: init
    -- upvalues: (ref) v_u_79, (ref) v_u_80
    v_u_79 = p81
    v_u_80 = p82
end
local function v_u_89(p83) -- name: hudUnits
    -- upvalues: (ref) v_u_79
    local v84 = 1
    for _, v85 in v_u_79:GetChildren() do
        local v86 = v85:IsA("Frame")
        if v86 then
            v86 = v85:FindFirstChildOfClass("UIScale")
        end
        if not v86 then
            continue
        end
        v84 = v86.Scale
    end
    local v87 = 1
    while p83 and p83:IsA("GuiObject") do
        local v88 = p83:FindFirstChildOfClass("UIScale")
        if v88 then
            v87 = v87 * v88.Scale
        end
        p83 = p83.Parent
    end
    return v84 / v87
end
local v_u_90 = nil
local function v_u_100(p_u_91, p92) -- name: showChip
    -- upvalues: (ref) v_u_90, (copy) v_u_89, (ref) v_u_79, (copy) v_u_4, (copy) v_u_16, (copy) v_u_15, (copy) v_u_12, (copy) v_u_1
    if v_u_90 then
        v_u_90:Destroy()
        v_u_90 = nil
    end
    local v93 = v_u_89(v_u_79)
    v_u_90 = v_u_4.make("Frame", {
        ["Name"] = "FishingWait",
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["BackgroundTransparency"] = 1,
        ["ZIndex"] = 20,
        ["Parent"] = nil,
        ["AnchorPoint"] = Vector2.new(0.5, 1),
        ["Position"] = UDim2.new(0.5, 0, 1, -72 * v93),
        ["Size"] = UDim2.fromOffset(128, 28),
        ["Parent"] = v_u_79
    })
    local v94 = {
        ["Scale"] = v93,
        ["Parent"] = v_u_90
    }
    v_u_4.make("UIScale", v94)
    local v_u_95 = v_u_4.button({
        ["text"] = "Reel In",
        ["textSize"] = 12,
        ["size"] = nil,
        ["z"] = 20,
        ["parent"] = nil,
        ["onClick"] = nil,
        ["size"] = UDim2.fromScale(1, 1),
        ["parent"] = v_u_90,
        ["onClick"] = function() -- name: onClick
            -- upvalues: (copy) p_u_91
            p_u_91.send("fishReel", "reelin")
        end
    })
    v_u_95.Font = Enum.Font.GothamBold
    v_u_95.BackgroundColor3 = v_u_16
    v_u_95.BackgroundTransparency = 0.2
    v_u_95.TextColor3 = v_u_15
    v_u_95.TextStrokeTransparency = 0.8
    for _, v96 in v_u_95:GetChildren() do
        if not v96:IsA("UIStroke") then
            continue
        end
        v96.Color = v_u_15
        v96.Thickness = 1
        v96.Transparency = 0.5
    end
    if p92 and p92.sweet then
        local v_u_97 = v_u_4.text({
            ["Text"] = "PERFECT CAST!",
            ["Font"] = nil,
            ["TextSize"] = 12,
            ["TextColor3"] = nil,
            ["TextXAlignment"] = nil,
            ["AnchorPoint"] = nil,
            ["Position"] = nil,
            ["Size"] = nil,
            ["ZIndex"] = 21,
            ["Parent"] = nil,
            ["Font"] = Enum.Font.GothamBold,
            ["TextColor3"] = v_u_12,
            ["TextXAlignment"] = Enum.TextXAlignment.Center,
            ["AnchorPoint"] = Vector2.new(0.5, 1),
            ["Position"] = UDim2.new(0.5, 0, 0, -2),
            ["Size"] = UDim2.fromOffset(140, 14),
            ["Parent"] = v_u_90
        })
        v_u_97.TextStrokeTransparency = 0.3
        task.delay(1.6, function()
            -- upvalues: (copy) v_u_97, (ref) v_u_1
            if v_u_97.Parent then
                v_u_1:Create(v_u_97, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    ["TextTransparency"] = 1,
                    ["TextStrokeTransparency"] = 1
                }):Play()
            end
        end)
    end
    if p92 and p92.void then
        v_u_4.text({
            ["Text"] = "Fishing the Abyssal Void...",
            ["TextSize"] = 10,
            ["TextColor3"] = nil,
            ["TextXAlignment"] = nil,
            ["AnchorPoint"] = nil,
            ["Position"] = nil,
            ["Size"] = nil,
            ["ZIndex"] = 21,
            ["Parent"] = nil,
            ["TextColor3"] = Color3.fromRGB(150, 170, 255),
            ["TextXAlignment"] = Enum.TextXAlignment.Center,
            ["AnchorPoint"] = Vector2.new(0.5, 0),
            ["Position"] = UDim2.new(0.5, 0, 1, 2),
            ["Size"] = UDim2.fromOffset(160, 12),
            ["Parent"] = v_u_90
        }).TextStrokeTransparency = 0.4
    end
    local v_u_98 = v_u_90
    task.spawn(function()
        -- upvalues: (ref) v_u_90, (copy) v_u_98, (copy) v_u_95
        local v99 = 0
        while v_u_90 == v_u_98 do
            v99 = v99 % 3 + 1
            v_u_95.Text = "Reel In" .. string.rep(".", v99)
            task.wait(0.45)
        end
    end)
end
local function v_u_113(p_u_101, p_u_102) -- name: bindPress
    -- upvalues: (copy) v_u_4, (copy) v_u_3, (ref) v_u_80, (copy) v_u_11
    local v_u_103 = game.Players.LocalPlayer.PlayerGui
    local v104 = 100
    for _, v105 in v_u_103:GetChildren() do
        if not v105:IsA("ScreenGui") then
            continue
        end
        local v106 = v105.DisplayOrder + 1
        v104 = math.max(v104, v106)
    end
    p_u_101.shield = v_u_4.make("ScreenGui", {
        ["Name"] = "FishingInput",
        ["IgnoreGuiInset"] = true,
        ["ScreenInsets"] = nil,
        ["DisplayOrder"] = nil,
        ["ResetOnSpawn"] = false,
        ["Parent"] = nil,
        ["ScreenInsets"] = Enum.ScreenInsets.None,
        ["DisplayOrder"] = v104,
        ["Parent"] = v_u_103
    })
    local v_u_107 = v_u_4.make("TextButton", {
        ["Name"] = "CatchInput",
        ["Text"] = "",
        ["Size"] = nil,
        ["BackgroundTransparency"] = 1,
        ["AutoButtonColor"] = false,
        ["Active"] = true,
        ["Parent"] = nil,
        ["Size"] = UDim2.fromScale(1, 1),
        ["Parent"] = p_u_101.shield
    })
    local v108 = v_u_3:GetFocusedTextBox()
    if v108 then
        v108:ReleaseFocus()
    end
    local v_u_109 = (-1 / 0)
    p_u_101.input = v_u_3.InputBegan:Connect(function(p110)
        -- upvalues: (copy) p_u_101, (ref) v_u_4, (copy) v_u_103, (copy) v_u_107, (ref) v_u_80, (ref) v_u_109, (copy) p_u_102, (ref) v_u_11, (ref) v_u_3
        if p_u_101.pointer or (not v_u_4.isTop(p_u_101.dialog) or game:GetService("GuiService").MenuIsOpen) then
            return
        elseif p110.UserInputType == Enum.UserInputType.MouseButton1 or p110.UserInputType == Enum.UserInputType.Touch then
            for _, v111 in v_u_103:GetGuiObjectsAtPosition(p110.Position.X, p110.Position.Y) do
                if not v111:IsA("GuiButton") or (v111 == v_u_107 or (v111 == p_u_101.blocker or v111:IsDescendantOf(p_u_101.shield))) then
                    continue
                end
                if v_u_80 and os.clock() - v_u_109 > 0.7 then
                    v_u_109 = os.clock()
                    v_u_80("Can\'t do this right now.")
                end
            end
            p_u_101.pointer = p110
            p_u_102(true)
        elseif p110.UserInputType == Enum.UserInputType.Keyboard and (v_u_11.castKey and (p110.KeyCode == v_u_11.castKey and not v_u_3:GetFocusedTextBox())) then
            p_u_101.pointer = p110
            p_u_102(true)
        end
    end)
    p_u_101.inputEnd = v_u_3.InputEnded:Connect(function(p112)
        -- upvalues: (copy) p_u_101, (copy) p_u_102
        if p_u_101.pointer and (p112 == p_u_101.pointer or p112.UserInputType == Enum.UserInputType.MouseButton1 and p_u_101.pointer.UserInputType == p112.UserInputType or p112.UserInputType == Enum.UserInputType.Keyboard and (p_u_101.pointer.UserInputType == p112.UserInputType and p112.KeyCode == p_u_101.pointer.KeyCode)) then
            p_u_101.pointer = nil
            p_u_102(false)
        end
    end)
end
local v_u_114 = nil
local function v_u_117() -- name: endGame
    -- upvalues: (ref) v_u_114
    local v115 = v_u_114
    v_u_114 = nil
    if v115 then
        if v115.ctx then
            v115.ctx.state.fishingLocked = false
        end
        if v115.tucked then
            local v_u_116 = false
            pcall(function()
                -- upvalues: (copy) v_u_116
                require(script.Parent.Hud).fishingTuck(v_u_116)
            end)
        end
        if v115.audio then
            v115.audio:Stop()
            v115.audio:Destroy()
            v115.audio = nil
        end
        if v115.shield then
            v115.shield:Destroy()
        end
        v115.conn:Disconnect()
        v115.input:Disconnect()
        v115.inputEnd:Disconnect()
        v115.dialog.close()
    end
end
local function v_u_122(p118, p119) -- name: glass
    -- upvalues: (copy) v_u_16, (copy) v_u_4, (copy) v_u_15
    p118.BackgroundColor3 = v_u_16
    p118.BackgroundTransparency = 0.18
    v_u_4.corner(p118, p119 or 12)
    local v120 = v_u_4.stroke(p118, Color3.fromRGB(112, 174, 198), 1, 0.55)
    v_u_4.gradient(p118, Color3.fromRGB(20, 36, 49), Color3.fromRGB(8, 15, 24))
    local v121 = v_u_4.stroke(p118, v_u_15, 5, 0.95)
    v121.Name = "SoftGlow"
    return v120, v121
end
local function v_u_130(p123, p124, p125, p126, p127, p128, p129) -- name: label
    -- upvalues: (copy) v_u_4, (copy) v_u_18
    return v_u_4.text({
        ["Text"] = nil,
        ["Font"] = nil,
        ["TextSize"] = nil,
        ["TextColor3"] = nil,
        ["TextStrokeTransparency"] = 0.85,
        ["Position"] = nil,
        ["Size"] = nil,
        ["ZIndex"] = 55,
        ["Parent"] = nil,
        ["Text"] = p124,
        ["Font"] = Enum.Font.GothamMedium,
        ["TextSize"] = p128 or 11,
        ["TextColor3"] = p129 or v_u_18,
        ["Position"] = UDim2.fromOffset(p125, p126),
        ["Size"] = UDim2.new(p127, p127 == 1 and -24 or 0, 0, 16),
        ["Parent"] = p123
    })
end
local function v_u_136(p131, p132, p133, p134) -- name: bar
    -- upvalues: (copy) v_u_4, (copy) v_u_16
    local v135 = v_u_4.make("Frame", {
        ["Position"] = nil,
        ["Size"] = nil,
        ["BackgroundColor3"] = nil,
        ["BackgroundTransparency"] = 0.08,
        ["BorderSizePixel"] = 0,
        ["ClipsDescendants"] = true,
        ["ZIndex"] = 52,
        ["Parent"] = nil,
        ["Position"] = UDim2.fromOffset(12, p132),
        ["Size"] = UDim2.fromOffset(p133, p134),
        ["BackgroundColor3"] = v_u_16,
        ["Parent"] = p131
    })
    v_u_4.corner(v135, 6)
    return v135, v_u_4.stroke(v135, Color3.fromRGB(125, 176, 196), 1, 0.65)
end
local function v_u_184(p_u_137, p_u_138) -- name: charge
    -- upvalues: (copy) v_u_117, (ref) v_u_90, (copy) v_u_4, (ref) v_u_114, (copy) v_u_12, (copy) v_u_17, (copy) v_u_113, (copy) v_u_2
    v_u_117()
    if v_u_90 then
        v_u_90:Destroy()
        v_u_90 = nil
    end
    local v_u_139 = require(script.Parent.View)
    local v_u_140 = nil
    local v_u_141, v142 = v_u_4.modal(function()
        -- upvalues: (ref) v_u_114, (ref) v_u_140, (copy) p_u_137, (ref) v_u_117
        if v_u_114 == v_u_140 and v_u_140 then
            if not v_u_140.sent then
                p_u_137.send("fishReel", "reelin")
            end
            v_u_117()
        end
    end)
    v_u_141.BackgroundTransparency = 1
    local v_u_143 = v_u_4.make("Frame", {
        ["Name"] = "CastMeter",
        ["BackgroundColor3"] = nil,
        ["BackgroundTransparency"] = 0.5,
        ["BorderSizePixel"] = 0,
        ["ZIndex"] = 52,
        ["Parent"] = nil,
        ["BackgroundColor3"] = Color3.fromRGB(20, 25, 25),
        ["Parent"] = v_u_141
    })
    v_u_4.stroke(v_u_143, Color3.fromRGB(10, 14, 14), 1)
    local v_u_144 = v_u_4.make("Frame", {
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["BackgroundColor3"] = nil,
        ["BorderSizePixel"] = 0,
        ["ZIndex"] = 53,
        ["Parent"] = nil,
        ["AnchorPoint"] = Vector2.new(0, 1),
        ["Position"] = UDim2.fromScale(0, 1),
        ["Size"] = UDim2.fromScale(1, 0),
        ["BackgroundColor3"] = Color3.fromRGB(250, 250, 235),
        ["Parent"] = v_u_143
    })
    local v145 = v_u_4.make("Frame", {
        ["Position"] = nil,
        ["Size"] = nil,
        ["BackgroundColor3"] = nil,
        ["BackgroundTransparency"] = 0.3,
        ["BorderSizePixel"] = 0,
        ["ZIndex"] = 54,
        ["Parent"] = nil,
        ["Position"] = UDim2.fromScale(0, 1 - p_u_138.sweet[2]),
        ["Size"] = UDim2.fromScale(1, p_u_138.sweet[2] - p_u_138.sweet[1]),
        ["BackgroundColor3"] = v_u_12,
        ["Parent"] = v_u_143
    })
    v_u_4.make("UIGradient", {
        ["Rotation"] = 90,
        ["Transparency"] = nil,
        ["Parent"] = nil,
        ["Transparency"] = NumberSequence.new(0, 0.8),
        ["Parent"] = v145
    })
    local v_u_146 = v_u_4.text({
        ["Text"] = "",
        ["TextSize"] = 12,
        ["TextColor3"] = nil,
        ["TextXAlignment"] = nil,
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["ZIndex"] = 55,
        ["Parent"] = nil,
        ["TextColor3"] = v_u_17,
        ["TextXAlignment"] = Enum.TextXAlignment.Center,
        ["AnchorPoint"] = Vector2.new(0.5, 1),
        ["Position"] = UDim2.fromScale(0.5, 0),
        ["Size"] = UDim2.fromOffset(130, 20),
        ["Parent"] = v_u_143
    })
    v_u_140 = {
        ["ctx"] = nil,
        ["dialog"] = nil,
        ["blocker"] = nil,
        ["t"] = 0,
        ["held"] = false,
        ["sent"] = false,
        ["ctx"] = p_u_137,
        ["dialog"] = v142,
        ["blocker"] = v_u_141
    }
    v_u_114 = v_u_140
    v_u_113(v_u_140, function(p147)
        -- upvalues: (ref) v_u_140, (copy) p_u_137, (ref) v_u_4, (copy) p_u_138, (copy) v_u_146, (ref) v_u_12, (ref) v_u_17, (ref) v_u_114, (ref) v_u_117
        if v_u_140.sent then
            return
        elseif p147 and not v_u_140.held then
            local v148 = v_u_140
            v_u_140.held = true
            v148.t = 0
            p_u_137.send("fishReel", "charge")
            v_u_140.audio = v_u_4.sound("fishReel", 0.07, 0.7, true)
        elseif not p147 and v_u_140.held then
            v_u_140.sent = true
            local v149 = v_u_140
            if v149.audio then
                v149.audio:Stop()
                v149.audio:Destroy()
                v149.audio = nil
            end
            local v150 = v_u_140.t / p_u_138.period % 2
            local v151 = v150 <= 1 and v150 and v150 or 2 - v150
            local v152
            if p_u_138.sweet[1] <= v151 then
                v152 = v151 <= p_u_138.sweet[2]
            else
                v152 = false
            end
            v_u_146.Text = v152 and "PERFECT CAST!" or "CAST!"
            v_u_146.TextColor3 = v152 and v_u_12 or v_u_17
            p_u_137.send("fishReel", "cast")
            v_u_4.sound("fishCast", 0.4, v152 and 1.1 or 1)
            if v152 then
                v_u_4.sound("sparkle", 0.15, 1.3)
            end
            task.delay(0.35, function()
                -- upvalues: (ref) v_u_114, (ref) v_u_140, (ref) v_u_117
                if v_u_114 == v_u_140 then
                    v_u_117()
                end
            end)
        end
    end)
    v_u_140.conn = v_u_2.RenderStepped:Connect(function(p153)
        -- upvalues: (copy) v_u_139, (copy) p_u_137, (copy) v_u_143, (copy) v_u_141, (ref) v_u_140, (copy) p_u_138, (copy) v_u_144
        local v154 = v_u_139.avatar(p_u_137.state.uid)
        v_u_143.Visible = v154 ~= nil
        if v154 then
            local v155, v156, v157 = v_u_139.worldToScreen(v154.rx or v154.x, v154.ry or v154.y)
            local v158 = v154.nameLabel and v154.nameLabel.AbsolutePosition.Y + v154.nameLabel.AbsoluteSize.Y or v156 - v157 * 0.7
            local v159 = v156 + v157 * 0.5 - v158
            local v160 = math.clamp(v159, 28, 250)
            local v161 = v160 * 0.07
            local v162 = math.clamp(v161, 6, 16)
            local v163 = v_u_141
            local v164 = 1
            while v163 and v163:IsA("GuiObject") do
                local v165 = v163:FindFirstChildOfClass("UIScale")
                if v165 then
                    v164 = v164 * v165.Scale
                end
                v163 = v163.Parent
            end
            local v166 = v_u_141.AbsolutePosition
            local v167 = v166.X + v_u_141.AbsoluteSize.X
            local v168 = v155 + v157 * 0.55
            if v168 + v162 > v167 - 8 then
                v168 = v155 - v157 * 0.55 - v162
            end
            v_u_143.Size = UDim2.fromOffset(v162 / v164, v160 / v164)
            local v169 = v_u_143
            local v170 = UDim2.fromOffset
            local v171 = v166.X + 8
            local v172 = v167 - v162 - 8
            local v173 = (math.clamp(v168, v171, v172) - v166.X) / v164
            local v174 = v166.Y + 8
            local v175 = v166.Y + v_u_141.AbsoluteSize.Y - v160 - 8
            v169.Position = v170(v173, (math.clamp(v158, v174, v175) - v166.Y) / v164)
            if not v_u_140.sent and v_u_140.held then
                local v176 = v_u_140
                v176.t = v176.t + p153
            end
            if v_u_140.audio then
                local v177 = v_u_140.audio
                local v178 = v_u_140.t / p_u_138.period % 2
                v177.PlaybackSpeed = 0.7 + (v178 <= 1 and v178 and v178 or 2 - v178) * 0.45
            end
            local v179 = v_u_144
            local v180 = UDim2.fromScale
            local v181 = 1
            local v182
            if v_u_140.held then
                local v183 = v_u_140.t / p_u_138.period % 2
                v182 = v183 <= 1 and v183 and v183 or 2 - v183 or 0
            else
                v182 = 0
            end
            v179.Size = v180(v181, v182)
        end
    end)
end
local v185 = { "IT\'S COILING UP...", "LUNGE!" }
local v_u_186 = {
    ["megalodon"] = { "IT\'S REARING BACK...", "CHARGE!" },
    ["lunge"] = v185,
    ["lunge2"] = v185,
    ["double"] = v185,
    ["molten"] = { "THE WATER GLOWS...", "MOLTEN LUNGE!" },
    ["ink"] = { "THE WATER DARKENS...", "INK!" },
    ["grip"] = { "A TENTACLE REACHES UP...", "IT HAS YOUR LINE!" },
    ["vines"] = { "VINES CREEP UP THE LINE...", "TANGLED!" },
    ["shock"] = { "PLASMA CRACKLES...", "ZAP!" },
    ["gust"] = { "THE WIND RISES...", "GUST!" },
    ["heat"] = { "THE WATER BOILS...", "YOUR LINE IS BURNING!" },
    ["lurk"] = { "IT\'S LURKING...", "SNAP!" },
    ["glint"] = { "IT GLEAMS...", "DAZZLED!" },
    ["decoy"] = { "THE LIGHT SPLITS...", "WHICH ONE IS IT?" },
    ["flutter"] = { "IT FLICKS ITS FINS...", "FLUTTER!" }
}
local function v_u_262(p_u_187, p_u_188) -- name: reel
    -- upvalues: (copy) v_u_117, (ref) v_u_90, (copy) v_u_4, (ref) v_u_114, (copy) v_u_89, (copy) v_u_76, (copy) v_u_17, (copy) v_u_136, (copy) v_u_9, (copy) v_u_74, (copy) v_u_14, (copy) v_u_113, (copy) v_u_2, (copy) v_u_1, (copy) v_u_186, (copy) v_u_13, (copy) v_u_12
    v_u_117()
    if v_u_90 then
        v_u_90:Destroy()
        v_u_90 = nil
    end
    local v189 = 420 + math.random(0, 20)
    local v_u_190 = nil
    local v191, v192 = v_u_4.modal(function()
        -- upvalues: (ref) v_u_114, (ref) v_u_190, (copy) p_u_187, (ref) v_u_117
        if v_u_114 == v_u_190 and v_u_190 then
            if not v_u_190.sent then
                p_u_187.send("fishReel", "reelin")
            end
            v_u_117()
        end
    end)
    v191.BackgroundTransparency = 1
    local v193 = v_u_89(v191) * 0.85
    local v194 = v191.AbsoluteSize.X - 32
    local v195 = math.max(1, v194) / (v189 + 24)
    local v196 = math.min(v193, v195)
    local v197 = v_u_4.make("Frame", {
        ["Name"] = "ReelPanel",
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["BackgroundTransparency"] = 1,
        ["BorderSizePixel"] = 0,
        ["ZIndex"] = 51,
        ["Parent"] = nil,
        ["AnchorPoint"] = Vector2.new(0.5, 1),
        ["Position"] = UDim2.new(0.5, 0, 1, v196 * -16),
        ["Size"] = UDim2.fromOffset(v189 + 24, 108),
        ["Parent"] = v191
    })
    v_u_4.make("UIScale", {
        ["Scale"] = v196,
        ["Parent"] = v197
    })
    local v_u_198 = v_u_4.text({
        ["Text"] = nil,
        ["Font"] = nil,
        ["TextSize"] = 16,
        ["TextColor3"] = nil,
        ["TextXAlignment"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["ZIndex"] = 52,
        ["Parent"] = nil,
        ["Text"] = p_u_188.full and "The Admin Rod reels it in for you!" or (v_u_76 and "Tap & Hold Anywhere!" or "Click & Hold Anywhere!"),
        ["Font"] = Enum.Font.GothamBold,
        ["TextColor3"] = v_u_17,
        ["TextXAlignment"] = Enum.TextXAlignment.Center,
        ["Position"] = UDim2.fromOffset(12, 4),
        ["Size"] = UDim2.new(1, -24, 0, 24),
        ["Parent"] = v197
    })
    local v199, v_u_200 = v_u_136(v197, 40, v189, 28)
    v199.BackgroundColor3 = Color3.fromRGB(29, 29, 34)
    v199.BackgroundTransparency = 0.15
    v199.ClipsDescendants = false
    v199.UICorner.CornerRadius = UDim.new(0, 2)
    v_u_200.Color = Color3.fromRGB(112, 112, 122)
    v_u_200.Transparency = 0.4
    local v_u_201 = v_u_9.new(p_u_188, p_u_188.seed or math.random(1, 2147483646))
    local v202 = v_u_201.width
    local v_u_203 = v_u_4.make("Frame", {
        ["Name"] = "ReelZone",
        ["Size"] = nil,
        ["BackgroundColor3"] = nil,
        ["BorderSizePixel"] = 0,
        ["ZIndex"] = 53,
        ["Parent"] = nil,
        ["Size"] = UDim2.fromScale(v202, 1),
        ["BackgroundColor3"] = v_u_17,
        ["Parent"] = v199
    })
    v_u_4.corner(v_u_203, 2)
    v_u_4.stroke(v_u_203, Color3.fromRGB(70, 70, 78), 1)
    local v_u_204 = v_u_74()
    local v_u_205 = v_u_4.make("Frame", {
        ["Name"] = "FishNeedle",
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["BackgroundColor3"] = nil,
        ["BorderSizePixel"] = 0,
        ["ZIndex"] = 57,
        ["Parent"] = nil,
        ["AnchorPoint"] = Vector2.new(0.5, 0.5),
        ["Position"] = UDim2.fromScale(0.5, 0.5),
        ["Size"] = UDim2.fromOffset(6, 42),
        ["BackgroundColor3"] = Color3.fromRGB(49, 55, 68),
        ["Parent"] = v199
    })
    v_u_4.corner(v_u_205, 2)
    v_u_4.stroke(v_u_205, v_u_17, 1)
    local v_u_206 = v_u_205.BackgroundColor3
    local v_u_207 = v_u_198.Text
    local v_u_208 = require(script.Parent.ReelFx).reel({
        ["track"] = nil,
        ["catch"] = nil,
        ["barUnits"] = nil,
        ["z"] = 58,
        ["track"] = v199,
        ["catch"] = v_u_203,
        ["barUnits"] = v189 * v202
    })
    local v_u_209 = v_u_4.make("Frame", {
        ["Name"] = "FishNeedle",
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["BackgroundColor3"] = nil,
        ["BorderSizePixel"] = 0,
        ["Visible"] = false,
        ["ZIndex"] = 57,
        ["Parent"] = nil,
        ["AnchorPoint"] = Vector2.new(0.5, 0.5),
        ["Position"] = UDim2.fromScale(0.5, 0.5),
        ["Size"] = UDim2.fromOffset(6, 42),
        ["BackgroundColor3"] = v_u_206,
        ["Parent"] = v199
    })
    v_u_4.corner(v_u_209, 2)
    v_u_4.stroke(v_u_209, v_u_17, 1)
    if p_u_188.heavy then
        v_u_4.text({
            ["Text"] = "REALLY HEAVY FISH!",
            ["Font"] = nil,
            ["TextSize"] = 12,
            ["TextColor3"] = nil,
            ["TextXAlignment"] = nil,
            ["Position"] = nil,
            ["Size"] = nil,
            ["ZIndex"] = 52,
            ["Parent"] = nil,
            ["Font"] = Enum.Font.GothamBold,
            ["TextColor3"] = v_u_14,
            ["TextXAlignment"] = Enum.TextXAlignment.Center,
            ["Position"] = UDim2.fromOffset(12, 71),
            ["Size"] = UDim2.new(1, -24, 0, 16),
            ["Parent"] = v197
        })
    end
    local v_u_210 = v_u_136(v197, 90, v189 * 0.55, 5)
    v_u_210.AnchorPoint = Vector2.new(0.5, 0)
    v_u_210.Position = UDim2.new(0.5, 0, 0, 90)
    v_u_210.BackgroundColor3 = Color3.fromRGB(29, 29, 34)
    local v_u_211 = v_u_4.make("Frame", {
        ["Size"] = nil,
        ["BackgroundColor3"] = nil,
        ["BorderSizePixel"] = 0,
        ["ZIndex"] = 53,
        ["Parent"] = nil,
        ["Size"] = UDim2.fromScale(1, 1), -- VISUAL ONLY: bar bawah langsung penuh
        ["BackgroundColor3"] = v_u_17,
        ["Parent"] = v_u_210
    })
    local v_u_212 = 0.3
    v_u_190 = {
        ["ctx"] = nil,
        ["dialog"] = nil,
        ["blocker"] = nil,
        ["holding"] = false,
        ["t"] = 0,
        ["acc"] = 0,
        ["sent"] = false,
        ["tucked"] = true,
        ["ctx"] = p_u_187,
        ["dialog"] = v192,
        ["blocker"] = v191
    }
    v_u_114 = v_u_190
    local v_u_213 = true
    pcall(function()
        -- upvalues: (copy) v_u_213
        require(script.Parent.Hud).fishingTuck(v_u_213)
    end)
    v_u_113(v_u_190, function(p214)
        -- upvalues: (ref) v_u_190, (ref) v_u_4
        v_u_190.holding = p214
        local v215 = v_u_190
        if v215.audio then
            v215.audio:Stop()
            v215.audio:Destroy()
            v215.audio = nil
        end
        if p214 and not v_u_190.sent then
            v_u_190.audio = v_u_4.sound("fishReel", 0.14, 1, true)
            local v216 = v_u_190
            local v217 = v_u_190.audio
            if v217 then
                v217 = v_u_190.audio.Volume
            end
            v216.loud = v217
        end
    end)
    local v_u_218 = {}
    local v_u_219 = false
    local v_u_220 = {}
    local v_u_221 = {}
    function v_u_190.bolt(p222, p223, p224)
        -- upvalues: (copy) p_u_188, (copy) v_u_221, (copy) v_u_220
        if p222 == p_u_188.seed and p223 == #v_u_221 + #v_u_220 + 1 then
            local v225 = v_u_220
            table.insert(v225, p224)
        end
    end
    v_u_190.conn = v_u_2.RenderStepped:Connect(function(p226)
        -- upvalues: (ref) v_u_190, (ref) v_u_9, (ref) v_u_219, (copy) v_u_218, (copy) v_u_201, (copy) v_u_220, (copy) v_u_221, (ref) v_u_4, (copy) v_u_210, (ref) v_u_1, (copy) v_u_203, (copy) v_u_205, (ref) v_u_212, (copy) v_u_211, (copy) v_u_204, (copy) v_u_200, (ref) v_u_14, (ref) v_u_186, (copy) v_u_198, (copy) v_u_207, (ref) v_u_13, (ref) v_u_17, (copy) v_u_206, (copy) v_u_209, (copy) v_u_208, (copy) p_u_187, (ref) v_u_114, (ref) v_u_117, (ref) v_u_12, (copy) p_u_188
        local v227 = math.min(p226, 0.05)
        local v228 = v_u_190
        v228.t = v228.t + v227
        if v_u_190.sent then
            return
        else
            local v229 = v_u_190
            v229.acc = v229.acc + v227
            local v230 = nil
            local v231 = nil
            while v_u_190.acc >= v_u_9.STEP and not v230 do
                local v232 = v_u_190
                v232.acc = v232.acc - v_u_9.STEP
                if v_u_190.holding ~= v_u_219 then
                    v_u_219 = v_u_190.holding
                    local v233 = v_u_218
                    local v234 = v_u_201.n
                    table.insert(v233, v234)
                end
                if v_u_220[1] then
                    for _, v235 in v_u_220 do
                        v_u_9.bolt(v_u_201, v235)
                        local v236 = v_u_221
                        local v237 = v_u_201.n
                        table.insert(v236, v237)
                    end
                    local v238 = v_u_220
                    table.clear(v238)
                end
                local v239
                v230, v239 = v_u_9.step(v_u_201, v_u_219)
                v231 = v231 or v239
            end
            if v231 then
                local v_u_240 = v_u_4.make("Frame", {
                    ["Size"] = nil,
                    ["BackgroundColor3"] = nil,
                    ["BackgroundTransparency"] = 0.35,
                    ["BorderSizePixel"] = 0,
                    ["ZIndex"] = 54,
                    ["Parent"] = nil,
                    ["Size"] = UDim2.fromScale(1, 1),
                    ["BackgroundColor3"] = Color3.fromRGB(255, 240, 120),
                    ["Parent"] = v_u_210
                })
                v_u_4.corner(v_u_240, 5)
                v_u_1:Create(v_u_240, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    ["BackgroundTransparency"] = 1
                }):Play()
                task.delay(0.35, function()
                    -- upvalues: (copy) v_u_240
                    v_u_240:Destroy()
                end)
                v_u_4.sound("click", 0.3, 2)
            end
            local v241 = v_u_201.inside
            if v_u_190.wasInside and (not v241 and os.clock() - (v_u_190.zizz or 0) > 0.5) then
                v_u_190.zizz = os.clock()
                v_u_4.sound("fishDrag", 0.3, 0.9 + math.random() * 0.2)
            end
            v_u_190.wasInside = v241
            v_u_203.Position = UDim2.fromScale(v_u_201.x, 0)
            v_u_205.Position = UDim2.fromScale(v_u_201.fish, 0.5)
            local v242 = v_u_212
            local v243 = v_u_201.progress - v_u_212
            local v244 = -v227 * 18
            v_u_212 = v242 + v243 * (1 - math.exp(v244))
            v_u_211.Size = UDim2.fromScale(1, 1) -- VISUAL ONLY: pertahankan bar bawah penuh
            local v245 = v_u_204(v_u_190.t)
            v_u_203.BackgroundColor3 = v245.zone
            v_u_211.BackgroundColor3 = v245.zone
            local v246 = not v241
            if v246 then
                if v_u_201.t >= 1 then
                    v246 = v_u_201.progress <= 0.25
                else
                    v246 = false
                end
            end
            local v247 = v_u_190.t * (v246 and 15 or 3)
            local v248 = math.sin(v247) * 0.5 + 0.5
            v_u_200.Color = v246 and v_u_14 or Color3.fromRGB(112, 112, 122)
            v_u_200.Transparency = v246 and v248 * 0.25 + 0.12 or 0.4
            local v249 = v_u_201.phase
            local v250 = v_u_201.fx
            local v251
            if v249 then
                v251 = v_u_186[v250]
            else
                v251 = v249
            end
            v_u_198.Text = v251 and v251[v249 == "wind" and 1 or 2] or v_u_207
            v_u_198.TextColor3 = v251 and (v249 == "wind" and v_u_13 or v_u_14) or v_u_17
            v_u_203.Size = UDim2.fromScale(v_u_201.width, 1)
            local v252 = v_u_201.fish
            v_u_205.BackgroundColor3 = v_u_206
            v_u_205.Visible = true
            v_u_209.Visible = false
            if v249 == "wind" then
                v_u_205.BackgroundColor3 = v_u_13
                v252 = v252 + (math.random() - 0.5) * 0.012
            elseif v249 == "act" and v250 ~= "ink" then
                if v250 == "glint" then
                    v_u_205.Visible = false
                elseif v250 == "decoy" then
                    v_u_209.Visible = true
                    v_u_209.Position = UDim2.fromScale(1 - v_u_201.fish, 0.5)
                elseif v250 == "grip" then
                    v_u_203.BackgroundColor3 = Color3.fromRGB(17, 80, 87)
                elseif v250 == "vines" then
                    v_u_203.BackgroundColor3 = Color3.fromRGB(74, 120, 52)
                elseif v250 == "heat" then
                    v_u_203.BackgroundColor3 = Color3.fromRGB(230, 96, 40)
                elseif v250 == "shock" then
                    v_u_200.Color = Color3.fromRGB(255, 240, 120)
                    v_u_200.Transparency = 0.05
                elseif v250 == "gust" then
                    v_u_198.Text = v_u_201.dir > 0 and "GUST!  >>>" or "<<<  GUST!"
                elseif v250 == "flutter" then
                    v_u_205.BackgroundColor3 = Color3.fromRGB(242, 139, 182)
                else
                    v_u_205.BackgroundColor3 = v_u_14
                    v_u_200.Color = v_u_14
                    v_u_200.Transparency = 0.1
                end
            end
            if v_u_201.slugUntil and v_u_201.t < v_u_201.slugUntil then
                v_u_203.BackgroundColor3 = Color3.fromRGB(200, 90, 40)
            end
            v_u_205.Position = UDim2.fromScale(math.clamp(v252, 0, 1), 0.5)
            v_u_208.update(v_u_201)
            if v_u_201.bit and v_u_201.bit ~= v_u_190.bit then
                v_u_190.bit = v_u_201.bit
                local v_u_253 = v_u_4.make("Frame", {
                    ["Size"] = nil,
                    ["BackgroundColor3"] = nil,
                    ["BackgroundTransparency"] = 0.2,
                    ["BorderSizePixel"] = 0,
                    ["ZIndex"] = 54,
                    ["Parent"] = nil,
                    ["Size"] = UDim2.fromScale(1, 1),
                    ["BackgroundColor3"] = v_u_14,
                    ["Parent"] = v_u_210
                })
                v_u_4.corner(v_u_253, 5)
                v_u_1:Create(v_u_253, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    ["BackgroundTransparency"] = 1
                }):Play()
                task.delay(0.45, function()
                    -- upvalues: (copy) v_u_253
                    v_u_253:Destroy()
                end)
                v_u_4.sound("fishSnap", 0.3, 1.3)
            end
            if v_u_190.audio then
                v_u_190.audio.PlaybackSpeed = 0.9 + v_u_201.progress * 0.25
                v_u_190.audio.Volume = v241 and v_u_190.loud or v_u_190.loud * 0.55
            end
            local function v261(p254, p255, p256, p257) -- name: finish
                -- upvalues: (ref) v_u_190, (ref) v_u_198, (ref) v_u_200, (ref) v_u_1, (ref) v_u_211, (ref) v_u_4, (ref) p_u_187, (ref) v_u_201, (ref) v_u_9, (ref) v_u_218, (ref) v_u_221, (ref) v_u_114, (ref) v_u_117
                v_u_190.sent = true
                local v258 = v_u_190
                if v258.audio then
                    v258.audio:Stop()
                    v258.audio:Destroy()
                    v258.audio = nil
                end
                v_u_198.Text = p254
                v_u_198.TextColor3 = p255
                v_u_1:Create(v_u_200, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    ["Color"] = nil,
                    ["Transparency"] = 0.1,
                    ["Color"] = p255
                }):Play()
                if p256 == "win" then
                    local v259 = v_u_211
                    local v260 = {
                        ["Size"] = UDim2.fromScale(1, 1)
                    }
                    v_u_1:Create(v259, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v260):Play()
                    v_u_4.sound("fishFinish", 0.25, 1.15)
                else
                    v_u_4.sound("fishSnap", 0.25, 0.9)
                end
                if p256 == "win" then
                    p_u_187.send("fishReel", p256, v_u_201.n, v_u_9.encode(v_u_218), table.concat(v_u_221, ","))
                else
                    p_u_187.send("fishReel", p256)
                end
                task.delay(p257, function()
                    -- upvalues: (ref) v_u_114, (ref) v_u_190, (ref) v_u_117
                    if v_u_114 == v_u_190 then
                        v_u_117()
                    end
                end)
            end
            if v230 == "win" then
                v261(v_u_201.perfect and "PERFECT CATCH!" or "GOT IT!", v_u_12, "win", 0.35)
            elseif v230 == "lose" then
                if p_u_188.heavy then
                    v261("TOO HEAVY! THE LINE SNAPPED", v_u_14, "snap", 0.9)
                    v_u_4.sound("cancel", 0.15, 0.8)
                    return
                end
                v261("IT GOT AWAY...", v_u_14, "lose", 0.8)
            end
        end
    end)
    v_u_4.sound("fishBite", 0.35, p_u_188.rarity >= 4 and 0.9 or 1.1)
end
function v_u_11.bolt(p263, p264, p265) -- name: bolt
    -- upvalues: (ref) v_u_114
    local v266 = v_u_114
    if v266 and (v266.bolt and (not v266.sent and (typeof(p264) == "number" and typeof(p265) == "number"))) then
        v266.bolt(p263, p264, p265)
    end
end
function v_u_11.state(p267, p268) -- name: state
    -- upvalues: (copy) v_u_184, (ref) v_u_114, (copy) v_u_117, (copy) v_u_4, (copy) v_u_100, (copy) v_u_262, (ref) v_u_90, (ref) v_u_80
    if p268.phase == "charge" then
        v_u_184(p267, p268)
    elseif p268.phase == "wait" then
        if v_u_114 and not v_u_114.sent then
            v_u_117()
        end
        v_u_4.sound("fishSplash", 0.3, 1)
        v_u_100(p267, p268)
    elseif p268.phase == "reel" then
        v_u_262(p267, p268)
    else
        if v_u_90 then
            v_u_90:Destroy()
            v_u_90 = nil
        end
        if v_u_114 and not v_u_114.sent then
            v_u_117()
        end
        if p268.message and v_u_80 then
            v_u_80(p268.message)
        end
    end
    p267.state.fishingLocked = p268.phase == "charge" and true or p268.phase == "reel"
end
local v_u_269 = {
    ["bite"] = "It bit you!",
    ["zap"] = "It shocked you!",
    ["burn"] = "It burned you!",
    ["poison"] = "It poisoned you!"
}
function v_u_11.result(p_u_270, p_u_271) -- name: result
    -- upvalues: (copy) v_u_11, (ref) v_u_90, (copy) v_u_8, (copy) v_u_76, (ref) v_u_79, (copy) v_u_4, (copy) v_u_122, (copy) v_u_13, (copy) v_u_15, (copy) v_u_130, (copy) v_u_89, (copy) v_u_1, (copy) v_u_6, (copy) v_u_2, (copy) v_u_269, (copy) v_u_14
    local v_u_272 = require(script.Parent.CatchCinema)
    if v_u_272.busy() then
        task.spawn(function()
            -- upvalues: (copy) v_u_272, (ref) v_u_11, (copy) p_u_270, (copy) p_u_271
            while v_u_272.busy() do
                task.wait(0.1)
            end
            v_u_11.result(p_u_270, p_u_271)
        end)
        return
    else
        if v_u_90 then
            v_u_90:Destroy()
            v_u_90 = nil
        end
        local v273 = not p_u_271.junk
        if v273 then
            v273 = v_u_8.RARITY[p_u_271.rarity or 1]
        end
        if v_u_76 or v_u_79.AbsoluteSize.Y < 520 then
            v_u_11.compactResult(p_u_270, p_u_271, v273)
        else
            local v_u_274 = v_u_4.make("Frame", {
                ["Name"] = "CatchCard",
                ["AnchorPoint"] = nil,
                ["Position"] = nil,
                ["Size"] = nil,
                ["BackgroundColor3"] = nil,
                ["BorderSizePixel"] = 0,
                ["ZIndex"] = 40,
                ["Parent"] = nil,
                ["AnchorPoint"] = Vector2.new(0.5, 0.5),
                ["Position"] = UDim2.fromScale(0.5, 0.32),
                ["Size"] = UDim2.fromOffset(332, p_u_271.levelUp and 216 or 170),
                ["BackgroundColor3"] = Color3.new(1, 1, 1),
                ["Parent"] = v_u_79
            })
            local v275 = v_u_122(v_u_274)
            v275.Color = p_u_271.record and v_u_13 or (v273 and v273.color or v_u_15)
            v_u_130(v_u_274, "CATCH LANDED", 16, 8, 1, 10, v_u_15)
            local v_u_276 = v_u_4.make("UIScale", {
                ["Scale"] = 0.92 * v_u_89(v_u_79),
                ["Parent"] = v_u_274
            })
            local v277 = {
                ["Scale"] = v_u_89(v_u_79)
            }
            local v278 = Enum.EasingStyle.Quint
            v_u_1:Create(v_u_276, TweenInfo.new(0.28, v278 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v277):Play()
            local v279 = p_u_271.scale or 1
            local v280 = math.clamp(v279, 0.5, 1.45) * 72 + 0.5
            local v281 = math.floor(v280)
            local v_u_282 = v_u_4.icon(v_u_6.icon(p_u_271.id), {
                ["AnchorPoint"] = nil,
                ["Position"] = nil,
                ["Size"] = nil,
                ["ZIndex"] = 41,
                ["Parent"] = nil,
                ["AnchorPoint"] = Vector2.new(0.5, 0.5),
                ["Position"] = UDim2.fromOffset(52, 58),
                ["Size"] = UDim2.fromOffset(v281, v281),
                ["Parent"] = v_u_274
            })
            task.spawn(function()
                -- upvalues: (copy) v_u_282, (ref) v_u_2
                local v283 = os.clock()
                while v_u_282.Parent do
                    local v284 = os.clock() - v283
                    local v285 = v_u_282
                    local v286 = v284 * 5
                    v285.Rotation = math.sin(v286) * 8
                    local v287 = v_u_282
                    local v288 = UDim2.fromOffset
                    local v289 = v284 * 3
                    v287.Position = v288(52, math.sin(v289) * 3 + 58)
                    v_u_2.RenderStepped:Wait()
                end
            end)
            local v290 = p_u_271.junk and "You fished up " .. (p_u_271.name:match("^[AEIOU]") and "an " or "a ") .. p_u_271.name .. "!" or "You caught a " .. v_u_8.fmtKg(p_u_271.kg) .. " " .. p_u_271.name .. "!"
            v_u_4.text({
                ["Text"] = nil,
                ["Font"] = nil,
                ["TextSize"] = 16,
                ["TextWrapped"] = true,
                ["Position"] = nil,
                ["Size"] = nil,
                ["TextYAlignment"] = nil,
                ["ZIndex"] = 41,
                ["Parent"] = nil,
                ["Text"] = v290,
                ["Font"] = Enum.Font.GothamBold,
                ["Position"] = UDim2.fromOffset(100, 28),
                ["Size"] = UDim2.new(1, -112, 0, 36),
                ["TextYAlignment"] = Enum.TextYAlignment.Top,
                ["Parent"] = v_u_274
            })
            if v273 then
                v_u_4.text({
                    ["Text"] = nil,
                    ["Font"] = nil,
                    ["TextSize"] = 12,
                    ["TextColor3"] = nil,
                    ["Position"] = nil,
                    ["Size"] = nil,
                    ["ZIndex"] = 41,
                    ["Parent"] = nil,
                    ["Text"] = string.upper(v273.name) .. (p_u_271.mutation and ("  \226\128\162  " .. string.upper(p_u_271.mutation) .. " MUTATION" or "") or ""),
                    ["Font"] = Enum.Font.GothamBold,
                    ["TextColor3"] = p_u_271.mutation and v_u_13 or v273.color,
                    ["Position"] = UDim2.fromOffset(100, 66),
                    ["Size"] = UDim2.new(1, -112, 0, 14),
                    ["Parent"] = v_u_274
                }).TextStrokeTransparency = 0.5
            end
            if p_u_271.killed then
                v_u_4.text({
                    ["Text"] = nil,
                    ["Font"] = nil,
                    ["TextSize"] = 11,
                    ["TextColor3"] = nil,
                    ["Position"] = nil,
                    ["Size"] = nil,
                    ["ZIndex"] = 41,
                    ["Parent"] = nil,
                    ["Text"] = v_u_269[p_u_271.killed] .. " You were knocked out.",
                    ["Font"] = Enum.Font.GothamBold,
                    ["TextColor3"] = v_u_14,
                    ["Position"] = UDim2.fromOffset(100, 82),
                    ["Size"] = UDim2.new(1, -112, 0, 14),
                    ["Parent"] = v_u_274
                })
            elseif p_u_271.record then
                local v_u_291 = v_u_4.text({
                    ["Text"] = "\226\152\133 NEW RECORD \226\152\133",
                    ["Font"] = nil,
                    ["TextSize"] = 13,
                    ["TextColor3"] = nil,
                    ["Position"] = nil,
                    ["Size"] = nil,
                    ["ZIndex"] = 41,
                    ["Parent"] = nil,
                    ["Font"] = Enum.Font.GothamBold,
                    ["TextColor3"] = v_u_13,
                    ["Position"] = UDim2.fromOffset(100, 82),
                    ["Size"] = UDim2.new(1, -112, 0, 16),
                    ["Parent"] = v_u_274
                })
                local v_u_292 = v_u_4.make("UIScale", {
                    ["Parent"] = v_u_291
                })
                task.spawn(function()
                    -- upvalues: (copy) v_u_291, (copy) v_u_292, (ref) v_u_2
                    while v_u_291.Parent do
                        local v293 = v_u_292
                        local v294 = os.clock() * 6
                        v293.Scale = math.sin(v294) * 0.06 + 1
                        v_u_2.RenderStepped:Wait()
                    end
                end)
            end
            if p_u_271.tokens and p_u_271.tokens > 0 then
                v_u_4.text({
                    ["Text"] = nil,
                    ["TextSize"] = 12,
                    ["TextColor3"] = nil,
                    ["Position"] = nil,
                    ["Size"] = nil,
                    ["ZIndex"] = 41,
                    ["Parent"] = nil,
                    ["Text"] = "+" .. p_u_271.tokens .. " Fishing Token" .. (p_u_271.tokens > 1 and "s" or ""),
                    ["TextColor3"] = Color3.fromRGB(150, 225, 255),
                    ["Position"] = UDim2.fromOffset(100, 100),
                    ["Size"] = UDim2.new(1, -112, 0, 14),
                    ["Parent"] = v_u_274
                })
            end
            local v295 = p_u_271.from or 0
            local v296 = p_u_271.to
            v_u_4.text({
                ["Text"] = nil,
                ["Font"] = nil,
                ["TextSize"] = 12,
                ["TextColor3"] = nil,
                ["Position"] = nil,
                ["Size"] = nil,
                ["ZIndex"] = 41,
                ["Parent"] = nil,
                ["Text"] = "Fishing Level " .. p_u_271.level .. (v296 and "" or " (MAX)"),
                ["Font"] = Enum.Font.GothamBold,
                ["TextColor3"] = v_u_4.MUTED,
                ["Position"] = UDim2.fromOffset(16, 122),
                ["Size"] = UDim2.new(1, -32, 0, 14),
                ["Parent"] = v_u_274
            })
            local v297 = v_u_4.make("Frame", {
                ["Position"] = nil,
                ["Size"] = nil,
                ["BackgroundColor3"] = nil,
                ["BorderSizePixel"] = 0,
                ["ZIndex"] = 41,
                ["Parent"] = nil,
                ["Position"] = UDim2.fromOffset(16, 140),
                ["Size"] = UDim2.new(1, -32, 0, 12),
                ["BackgroundColor3"] = Color3.fromRGB(20, 44, 56),
                ["Parent"] = v_u_274
            })
            v_u_4.corner(v297, 6)
            v_u_4.stroke(v297, v_u_4.EDGE, 1)
            local v298
            if v296 then
                local v299 = (p_u_271.xp - v295) / (v296 - v295)
                v298 = math.clamp(v299, 0, 1) or 1
            else
                v298 = 1
            end
            local v300 = v_u_4.make("Frame", {
                ["Size"] = nil,
                ["BackgroundColor3"] = nil,
                ["BorderSizePixel"] = 0,
                ["ZIndex"] = 42,
                ["Parent"] = nil,
                ["Size"] = UDim2.fromScale(0, 1),
                ["BackgroundColor3"] = v_u_15,
                ["Parent"] = v297
            })
            v_u_4.corner(v300, 5)
            v_u_4.gradient(v300, Color3.fromRGB(54, 143, 241), v_u_15)
            local v301 = {
                ["Size"] = UDim2.fromScale(math.max(v298, 0.03), 1)
            }
            v_u_1:Create(v300, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v301):Play()
            v_u_4.text({
                ["Text"] = nil,
                ["TextSize"] = 10,
                ["TextXAlignment"] = nil,
                ["Size"] = nil,
                ["ZIndex"] = 43,
                ["Parent"] = nil,
                ["Text"] = v296 and (p_u_271.xp - v295 .. " / " .. v296 - v295 .. " XP" or "") or "",
                ["TextXAlignment"] = Enum.TextXAlignment.Center,
                ["Size"] = UDim2.fromScale(1, 1),
                ["Parent"] = v297
            })
            if p_u_271.levelUp then
                v_u_4.text({
                    ["Text"] = nil,
                    ["Font"] = nil,
                    ["TextSize"] = 13,
                    ["TextColor3"] = nil,
                    ["TextXAlignment"] = nil,
                    ["Position"] = nil,
                    ["Size"] = nil,
                    ["ZIndex"] = 41,
                    ["Parent"] = nil,
                    ["Text"] = "LEVEL UP! You reached Fishing Level " .. p_u_271.level .. ".",
                    ["Font"] = Enum.Font.GothamBold,
                    ["TextColor3"] = v_u_13,
                    ["TextXAlignment"] = Enum.TextXAlignment.Center,
                    ["Position"] = UDim2.fromOffset(10, 162),
                    ["Size"] = UDim2.new(1, -20, 0, 16),
                    ["Parent"] = v_u_274
                })
                if #p_u_271.rewards > 0 then
                    v_u_4.text({
                        ["Text"] = nil,
                        ["TextSize"] = 12,
                        ["TextWrapped"] = true,
                        ["TextXAlignment"] = nil,
                        ["Position"] = nil,
                        ["Size"] = nil,
                        ["ZIndex"] = 41,
                        ["Parent"] = nil,
                        ["Text"] = "Reward: " .. table.concat(p_u_271.rewards, ", "),
                        ["TextXAlignment"] = Enum.TextXAlignment.Center,
                        ["Position"] = UDim2.fromOffset(10, 180),
                        ["Size"] = UDim2.new(1, -20, 0, 30),
                        ["Parent"] = v_u_274
                    })
                end
                v_u_4.sound("levelup", 0.5)
            end
            v_u_4.sound("fishCatch", 0.35, 1)
            v_u_4.sound("fishSplash", 0.2, 0.9)
            if v273 then
                v_u_4.sound("catch_" .. (p_u_271.rarity or 1), 0.5)
            end
            require(script.Parent.HookFx).screen(p_u_271, v_u_282, v_u_79)
            if p_u_271.record then
                v_u_4.sound("sparkle", 0.25, 1.2)
            end
            for _, v302 in v_u_274:GetDescendants() do
                if not v302:IsA("TextLabel") then
                    continue
                end
                v302.Font = v302.Font == Enum.Font.GothamBold and Enum.Font.GothamBold or Enum.Font.GothamMedium
                v302.TextStrokeTransparency = 0.8
            end
            local v303 = require(script.Parent.CatchFx).card(v_u_274, p_u_271, 52, 58)
            if v303 and not p_u_271.record then
                v275.Color = v303.color
            end
            local v304
            if v273 then
                v304 = p_u_271.rarity >= 4
            else
                v304 = v273
            end
            for v305 = 1, (p_u_271.record or (p_u_271.levelUp or (v304 or v303))) and 14 or 6 do
                local v306 = v_u_4.make("Frame", {
                    ["AnchorPoint"] = nil,
                    ["Position"] = nil,
                    ["Size"] = nil,
                    ["Rotation"] = 45,
                    ["BackgroundColor3"] = nil,
                    ["BorderSizePixel"] = 0,
                    ["ZIndex"] = 42,
                    ["Parent"] = nil,
                    ["AnchorPoint"] = Vector2.new(0.5, 0.5),
                    ["Position"] = UDim2.fromOffset(52, 58),
                    ["Size"] = UDim2.fromOffset(5, 5),
                    ["BackgroundColor3"] = v305 % 2 == 0 and (v303 and v303.color or (v273 and v273.color or v_u_13)) or Color3.fromRGB(150, 225, 255),
                    ["Parent"] = v_u_274
                })
                local v307 = math.random() * 3.141592653589793 * 2
                local v308 = {
                    ["Position"] = nil,
                    ["BackgroundTransparency"] = 1,
                    ["Position"] = UDim2.fromOffset(math.cos(v307) * 60 + 52, math.sin(v307) * 45 + 58)
                }
                local v309 = Enum.EasingStyle.Quad
                v_u_1:Create(v306, TweenInfo.new(0.9, v309 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v308):Play()
            end
            task.delay((p_u_271.levelUp and 5 or 3.2) + (v303 and 1 or 0), function()
                -- upvalues: (copy) v_u_274, (copy) v_u_276, (ref) v_u_1
                if v_u_274.Parent then
                    local v310 = v_u_276
                    local v311 = Enum.EasingStyle.Back
                    local v312 = Enum.EasingDirection.In
                    v_u_1:Create(v310, TweenInfo.new(0.25, v311 or Enum.EasingStyle.Quad, v312 or Enum.EasingDirection.Out), {
                        ["Scale"] = 0
                    }):Play()
                    task.delay(0.3, function()
                        -- upvalues: (ref) v_u_274
                        v_u_274:Destroy()
                    end)
                end
            end)
        end
    end
end
function v_u_11.compactResult(_, p313, p314) -- name: compactResult
    -- upvalues: (ref) v_u_79, (copy) v_u_4, (copy) v_u_122, (copy) v_u_13, (copy) v_u_15, (copy) v_u_89, (copy) v_u_6, (copy) v_u_8, (copy) v_u_269, (copy) v_u_14, (copy) v_u_18, (copy) v_u_1, (copy) v_u_2
    local v315 = v_u_79:FindFirstChild("CatchBanner")
    if v315 then
        v315:Destroy()
    end
    local v_u_316 = v_u_4.make("TextButton", {
        ["Name"] = "CatchBanner",
        ["Text"] = "",
        ["AutoButtonColor"] = false,
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["BackgroundColor3"] = nil,
        ["BorderSizePixel"] = 0,
        ["ZIndex"] = 40,
        ["Parent"] = nil,
        ["AnchorPoint"] = Vector2.new(0.5, 0),
        ["Position"] = UDim2.new(0.5, 0, 0, -116),
        ["Size"] = UDim2.fromOffset(300, 58),
        ["BackgroundColor3"] = Color3.new(1, 1, 1),
        ["Parent"] = v_u_79
    })
    v_u_122(v_u_316).Color = p313.record and v_u_13 or (p314 and p314.color or v_u_15)
    local v_u_317 = v_u_89(v_u_79)
    v_u_4.make("UIScale", {
        ["Scale"] = v_u_317,
        ["Parent"] = v_u_316
    })
    local v_u_318 = v_u_4.icon(v_u_6.icon(p313.id), {
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["ZIndex"] = 41,
        ["Parent"] = nil,
        ["AnchorPoint"] = Vector2.new(0.5, 0.5),
        ["Position"] = UDim2.fromOffset(30, 29),
        ["Size"] = UDim2.fromOffset(44, 44),
        ["Parent"] = v_u_316
    })
    local v319 = p313.junk and "You fished up " .. (p313.name:match("^[AEIOU]") and "an " or "a ") .. p313.name .. "!" or "You caught a " .. v_u_8.fmtKg(p313.kg) .. " " .. p313.name .. "!"
    v_u_4.text({
        ["Text"] = nil,
        ["Font"] = nil,
        ["TextSize"] = 14,
        ["TextTruncate"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["ZIndex"] = 41,
        ["Parent"] = nil,
        ["Text"] = v319,
        ["Font"] = Enum.Font.GothamBold,
        ["TextTruncate"] = Enum.TextTruncate.AtEnd,
        ["Position"] = UDim2.fromOffset(58, 7),
        ["Size"] = UDim2.new(1, -66, 0, 16),
        ["Parent"] = v_u_316
    })
    local v320 = {}
    if p313.killed then
        local v321 = v_u_269[p313.killed]
        table.insert(v320, v321)
    end
    if p314 then
        local v322 = string.upper(p314.name) .. (p313.mutation and (" " .. string.upper(p313.mutation) or "") or "")
        table.insert(v320, v322)
    end
    if p313.record then
        table.insert(v320, "\226\152\133 NEW RECORD")
    end
    if p313.tokens and p313.tokens > 0 then
        local v323 = "+" .. p313.tokens .. " Token" .. (p313.tokens > 1 and "s" or "")
        table.insert(v320, v323)
    end
    if p313.levelUp then
        local v324 = "LEVEL UP! Lv " .. p313.level
        table.insert(v320, v324)
    end
    local v325 = v_u_4.text({
        ["Text"] = nil,
        ["Font"] = nil,
        ["TextSize"] = 11,
        ["TextTruncate"] = nil,
        ["TextColor3"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["ZIndex"] = 41,
        ["Parent"] = nil,
        ["Text"] = table.concat(v320, "  \226\128\162  "),
        ["Font"] = Enum.Font.GothamBold,
        ["TextTruncate"] = Enum.TextTruncate.AtEnd,
        ["TextColor3"] = p313.killed and v_u_14 or (p313.record or (p313.levelUp or p313.mutation)) and v_u_13 or (p314 and p314.color or v_u_18),
        ["Position"] = UDim2.fromOffset(58, 25),
        ["Size"] = UDim2.new(1, -66, 0, 14),
        ["Parent"] = v_u_316
    })
    v325.TextStrokeTransparency = 0.6
    local v326 = p313.from or 0
    local v327 = p313.to
    local v328 = v_u_4.make("Frame", {
        ["Position"] = nil,
        ["Size"] = nil,
        ["BackgroundColor3"] = nil,
        ["BorderSizePixel"] = 0,
        ["ZIndex"] = 41,
        ["Parent"] = nil,
        ["Position"] = UDim2.fromOffset(58, 45),
        ["Size"] = UDim2.new(1, -68, 0, 5),
        ["BackgroundColor3"] = Color3.fromRGB(20, 44, 56),
        ["Parent"] = v_u_316
    })
    v_u_4.corner(v328, 3)
    local v329
    if v327 then
        local v330 = (p313.xp - v326) / (v327 - v326)
        v329 = math.clamp(v330, 0, 1) or 1
    else
        v329 = 1
    end
    local v331 = v_u_4.make("Frame", {
        ["Size"] = nil,
        ["BackgroundColor3"] = nil,
        ["BorderSizePixel"] = 0,
        ["ZIndex"] = 42,
        ["Parent"] = nil,
        ["Size"] = UDim2.fromScale(0, 1),
        ["BackgroundColor3"] = v_u_15,
        ["Parent"] = v328
    })
    v_u_4.corner(v331, 3)
    local v332 = {
        ["Size"] = UDim2.fromScale(math.max(v329, 0.03), 1)
    }
    v_u_1:Create(v331, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v332):Play()
    for _, v333 in v_u_316:GetDescendants() do
        if not v333:IsA("TextLabel") or v333 == v325 then
            continue
        end
        v333.TextStrokeTransparency = 0.8
    end
    local v334 = 54 * v_u_317
    local v335 = v_u_79:FindFirstAncestorOfClass("PlayerGui")
    if v335 then
        v335 = v_u_79:FindFirstAncestorOfClass("PlayerGui"):FindFirstChild("SproutHud")
    end
    if v335 then
        v335 = v335:FindFirstChild("Chat", true)
    end
    if v335 and (v335:IsA("GuiObject") and (v335.Visible and v335.AbsoluteSize.Y > 0)) then
        v334 = v335.AbsolutePosition.Y + v335.AbsoluteSize.Y - v_u_79.AbsolutePosition.Y + 8
    end
    local v336 = {
        ["Position"] = UDim2.new(0.5, 0, 0, v334)
    }
    local v337 = Enum.EasingStyle.Back
    v_u_1:Create(v_u_316, TweenInfo.new(0.35, v337 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v336):Play()
    task.spawn(function()
        -- upvalues: (copy) v_u_318, (ref) v_u_2
        local v338 = os.clock()
        while v_u_318.Parent do
            local v339 = v_u_318
            local v340 = (os.clock() - v338) * 5
            v339.Rotation = math.sin(v340) * 8
            v_u_2.RenderStepped:Wait()
        end
    end)
    v_u_4.sound("fishCatch", 0.35, 1)
    v_u_4.sound("fishSplash", 0.2, 0.9)
    if p314 then
        v_u_4.sound("catch_" .. (p313.rarity or 1), 0.5)
    end
    if p313.levelUp then
        v_u_4.sound("levelup", 0.5)
    end
    if p313.record then
        v_u_4.sound("sparkle", 0.25, 1.2)
    end
    local v_u_341 = false
    local function v346() -- name: hide
        -- upvalues: (ref) v_u_341, (copy) v_u_316, (copy) v_u_317, (ref) v_u_1
        if not v_u_341 and v_u_316.Parent then
            v_u_341 = true
            local v342 = v_u_316
            local v343 = {
                ["Position"] = UDim2.new(0.5, 0, 0, -116 * v_u_317)
            }
            local v344 = Enum.EasingStyle.Back
            local v345 = Enum.EasingDirection.In
            v_u_1:Create(v342, TweenInfo.new(0.25, v344 or Enum.EasingStyle.Quad, v345 or Enum.EasingDirection.Out), v343):Play()
            task.delay(0.3, function()
                -- upvalues: (ref) v_u_316
                v_u_316:Destroy()
            end)
        end
    end
    v_u_316.Activated:Connect(v346)
    task.delay(p313.levelUp and 4 or 2.6, v346)
end
function v_u_11.log(p347, p348) -- name: log
    require(script.Parent.FishIndex).show(p347, p348)
end
local v_u_349 = nil
function v_u_11.exchange(p_u_350, p351) -- name: exchange
    -- upvalues: (ref) v_u_349, (copy) v_u_8, (copy) v_u_7, (copy) v_u_12, (copy) v_u_4
    if v_u_349 then
        v_u_349.close()
    end
    local v352 = {
        {
            ["kind"] = "item",
            ["id"] = nil,
            ["title"] = nil,
            ["sub"] = "Very rare: the rarer the fish, the better the chance of one (a void boss gives 3).",
            ["id"] = v_u_8.TOKEN,
            ["title"] = p351.tokens .. " Fishing Tokens"
        }
    }
    for v_u_353, v354 in v_u_8.EXCHANGE do
        local v355 = v_u_7.get(v354[1])
        local v356 = {
            ["kind"] = "row",
            ["icon"] = nil,
            ["title"] = nil,
            ["sub"] = nil,
            ["subColor"] = nil,
            ["button"] = "Trade",
            ["buttonColor"] = nil,
            ["disabled"] = nil,
            ["onClick"] = nil,
            ["icon"] = v354[1],
            ["title"] = (v354[2] > 1 and (v354[2] .. " " or "") or "") .. v355.name,
            ["sub"] = v354[3] .. " tokens",
            ["subColor"] = p351.tokens >= v354[3] and v_u_12 or v_u_4.MUTED,
            ["buttonColor"] = v_u_4.C.buttonGreen,
            ["disabled"] = p351.tokens < v354[3],
            ["onClick"] = function() -- name: onClick
                -- upvalues: (copy) p_u_350, (copy) v_u_353
                p_u_350.send("fishShop", "buy", v_u_353)
            end
        }
        table.insert(v352, v356)
    end
    v_u_349 = v_u_4.dialog({
        ["title"] = "Fishing Exchange",
        ["width"] = 360,
        ["scroll"] = 240,
        ["rows"] = nil,
        ["buttons"] = nil,
        ["rows"] = v352,
        ["buttons"] = {
            {
                ["text"] = "Close"
            }
        }
    })
    local v_u_357 = v_u_349.close
    function v_u_349.close()
        -- upvalues: (ref) v_u_349, (copy) v_u_357
        v_u_349 = nil
        v_u_357()
    end
end
local v_u_358 = nil
function v_u_11.tank(p_u_359, p_u_360) -- name: tank
    -- upvalues: (ref) v_u_358, (copy) v_u_8, (copy) v_u_4, (copy) v_u_7, (copy) v_u_6
    if v_u_358 then
        v_u_358.close()
    end
    local v361 = p_u_360.port and "Fish swim through the connected glass." or "Use a fish on this tank to add it."
    local v362 = p_u_360.kg or {}
    local v363 = 0
    local v_u_364 = {}
    for v365, v366 in p_u_360.fish do
        local v367 = v_u_8.BY_ID[v366]
        local v368
        if v367 and v367.kg then
            local v369 = v362[v365]
            if not v369 or v369 <= 0 then
                v369 = v_u_8.kgRange(v366)
            end
            v368 = v369 or nil
        else
            v368 = nil
        end
        v363 = v363 + (v368 or 0)
        table.insert(v_u_364, {
            ["n"] = v365,
            ["id"] = v366,
            ["kg"] = v368,
            ["f"] = v367
        })
    end
    table.sort(v_u_364, function(p370, p371)
        return (p370.kg or 0) > (p371.kg or 0)
    end)
    local v372 = {
        {
            ["kind"] = "text",
            ["text"] = nil,
            ["color"] = nil,
            ["size"] = 12,
            ["text"] = #p_u_360.fish .. " / " .. p_u_360.cap .. " fish" .. (v363 > 0 and "  \226\128\162  " .. v_u_8.fmtKg(v363) .. " in all" or "") .. ". " .. v361,
            ["color"] = v_u_4.MUTED
        }
    }
    local v373 = p_u_360.train
    if v373 then
        local v374 = v373.per * v373.max
        local v375 = v373.xp / v373.per
        local v376 = math.floor(v375)
        local v377 = v_u_7.get(v373.fish).name
        local v378 = v_u_7.get(v373.ride)
        local v379 = {
            ["kind"] = "header",
            ["text"] = nil,
            ["right"] = nil,
            ["color"] = nil,
            ["text"] = v377 .. " Training",
            ["right"] = "Level " .. v376 .. " / " .. v373.max,
            ["color"] = Color3.fromRGB(70, 40, 110)
        }
        table.insert(v372, v379)
        local v380 = {
            ["kind"] = "progress",
            ["icon"] = nil,
            ["title"] = nil,
            ["have"] = nil,
            ["need"] = nil,
            ["barText"] = nil,
            ["sub"] = nil,
            ["highlight"] = nil,
            ["barColor"] = nil,
            ["icon"] = v373.fish,
            ["title"] = v373.max <= v376 and "Fully trained!" or "Feed it fish to train it",
            ["have"] = v373.xp,
            ["need"] = v374,
            ["barText"] = v373.xp .. " / " .. v374,
            ["sub"] = v373.max <= v376 and "Claim it and ride it" or "Bigger fish train it faster",
            ["highlight"] = v373.max <= v376,
            ["barColor"] = Color3.fromRGB(150, 110, 230)
        }
        table.insert(v372, v380)
        if v373.max <= v376 then
            if p_u_360.canEdit then
                local v381 = {
                    ["kind"] = "row",
                    ["icon"] = nil,
                    ["title"] = nil,
                    ["sub"] = nil,
                    ["button"] = "Claim",
                    ["buttonColor"] = nil,
                    ["onClick"] = nil,
                    ["icon"] = v373.ride,
                    ["title"] = v378.name,
                    ["sub"] = "Wear it on your feet and ride your " .. v377,
                    ["buttonColor"] = v_u_4.C.buttonGreen,
                    ["onClick"] = function(_) -- name: onClick
                        -- upvalues: (copy) p_u_359, (copy) p_u_360
                        p_u_359.send("fishTank", p_u_360.x, p_u_360.y, "claim")
                    end
                }
                table.insert(v372, v381)
            end
        elseif p_u_360.canEdit then
            local v382 = {}
            for _, v383 in (p_u_359.state.inv or {}).inv or {} do
                v382[v383[1]] = (v382[v383[1]] or 0) + v383[2]
            end
            local v384 = false
            for _, v_u_385 in v_u_8.FISH do
                if v_u_8.TRAINABLE[v_u_385.id] or (v382[v_u_385.id] or 0) <= 0 then
                    continue
                end
                local v386 = {
                    ["kind"] = "row",
                    ["icon"] = nil,
                    ["title"] = nil,
                    ["sub"] = nil,
                    ["subColor"] = nil,
                    ["button"] = "Feed",
                    ["buttonColor"] = nil,
                    ["onClick"] = nil,
                    ["icon"] = v_u_385.id,
                    ["title"] = "Feed " .. v_u_385.name .. " (" .. v382[v_u_385.id] .. ")",
                    ["sub"] = "+" .. v_u_8.feedValue(v_u_385) .. " training",
                    ["subColor"] = Color3.fromRGB(190, 160, 255),
                    ["buttonColor"] = v_u_4.C.buttonPurple,
                    ["onClick"] = function() -- name: onClick
                        -- upvalues: (copy) p_u_359, (copy) p_u_360, (copy) v_u_385
                        p_u_359.send("fishTank", p_u_360.x, p_u_360.y, "feed", v_u_385.id)
                    end
                }
                table.insert(v372, v386)
                v384 = true
            end
            if not v384 then
                local v387 = {
                    ["kind"] = "text",
                    ["text"] = "You have no fish to feed it. Go catch some!",
                    ["color"] = nil,
                    ["size"] = 12,
                    ["color"] = v_u_4.MUTED
                }
                table.insert(v372, v387)
            end
        end
    end
    if #v_u_364 > 0 then
        local v_u_388 = p_u_360.canEdit and 112 or 88
        local v389 = {
            ["kind"] = "custom",
            ["height"] = nil,
            ["build"] = nil
        }
        local v390 = #v_u_364 / 3
        v389.height = math.ceil(v390) * (v_u_388 + 6) - 6
        function v389.build(p391) -- name: build
            -- upvalues: (ref) v_u_4, (copy) v_u_388, (copy) v_u_364, (ref) v_u_8, (ref) v_u_6, (ref) v_u_7, (copy) p_u_360, (ref) v_u_358, (copy) p_u_359
            v_u_4.make("UIGridLayout", {
                ["CellSize"] = UDim2.new(0.3333333333333333, -4, 0, v_u_388),
                ["CellPadding"] = UDim2.fromOffset(6, 6),
                ["SortOrder"] = Enum.SortOrder.LayoutOrder,
                ["Parent"] = p391
            })
            for v392, v_u_393 in v_u_364 do
                local v394 = v_u_8.RARITY[v_u_393.f and (v_u_393.f.rarity or 1) or 1]
                local v395 = v_u_4.make("Frame", {
                    ["BackgroundColor3"] = nil,
                    ["BorderSizePixel"] = 0,
                    ["LayoutOrder"] = nil,
                    ["Parent"] = nil,
                    ["BackgroundColor3"] = Color3.fromRGB(24, 48, 72),
                    ["LayoutOrder"] = v392,
                    ["Parent"] = p391
                })
                v_u_4.corner(v395, 6)
                v_u_4.stroke(v395, v394.color, 1.5)
                v_u_4.icon(v_u_6.icon(v_u_393.id), {
                    ["Size"] = UDim2.fromOffset(40, 40),
                    ["AnchorPoint"] = Vector2.new(0.5, 0),
                    ["Position"] = UDim2.new(0.5, 0, 0, 5),
                    ["Parent"] = v395
                })
                v_u_4.text({
                    ["Text"] = nil,
                    ["TextSize"] = 11,
                    ["TextWrapped"] = true,
                    ["TextTruncate"] = nil,
                    ["TextXAlignment"] = nil,
                    ["Position"] = nil,
                    ["Size"] = nil,
                    ["Parent"] = nil,
                    ["Text"] = v_u_7.get(v_u_393.id).name,
                    ["TextTruncate"] = Enum.TextTruncate.AtEnd,
                    ["TextXAlignment"] = Enum.TextXAlignment.Center,
                    ["Position"] = UDim2.fromOffset(4, 47),
                    ["Size"] = UDim2.new(1, -8, 0, 22),
                    ["Parent"] = v395
                })
                v_u_4.text({
                    ["Text"] = nil,
                    ["Font"] = nil,
                    ["TextSize"] = 15,
                    ["TextColor3"] = nil,
                    ["TextXAlignment"] = nil,
                    ["Position"] = nil,
                    ["Size"] = nil,
                    ["Parent"] = nil,
                    ["Text"] = v_u_393.kg and (v_u_8.fmtKg(v_u_393.kg) or "") or "",
                    ["Font"] = v_u_4.TITLE,
                    ["TextColor3"] = Color3.fromRGB(150, 225, 255),
                    ["TextXAlignment"] = Enum.TextXAlignment.Center,
                    ["Position"] = UDim2.fromOffset(0, 69),
                    ["Size"] = UDim2.new(1, 0, 0, 16),
                    ["Parent"] = v395
                })
                if not p_u_360.canEdit then
                    continue
                end
                v_u_4.button({
                    ["text"] = "Take out",
                    ["size"] = nil,
                    ["pos"] = nil,
                    ["anchor"] = nil,
                    ["color"] = nil,
                    ["textSize"] = 11,
                    ["parent"] = nil,
                    ["onClick"] = nil,
                    ["size"] = UDim2.new(1, -10, 0, 20),
                    ["pos"] = UDim2.new(0.5, 0, 1, -5),
                    ["anchor"] = Vector2.new(0.5, 1),
                    ["color"] = v_u_4.C.button,
                    ["parent"] = v395,
                    ["onClick"] = function() -- name: onClick
                        -- upvalues: (ref) v_u_358, (ref) p_u_359, (ref) p_u_360, (copy) v_u_393
                        if v_u_358 then
                            v_u_358.close()
                        end
                        p_u_359.send("fishTank", p_u_360.x, p_u_360.y, "take", v_u_393.n)
                    end
                })
            end
        end
        table.insert(v372, v389)
    end
    if p_u_360.port and (p_u_360.canEdit and #p_u_360.fish < p_u_360.cap) then
        local v396 = {}
        for _, v397 in (p_u_359.state.inv or {}).inv or {} do
            local v398 = v_u_7.get(v397[1])
            local v399 = v_u_8.BY_ID[v397[1]]
            if not (v398 and (v398.fish and (v399 and v399.kg))) then
                continue
            end
            v396[v397[1]] = (v396[v397[1]] or 0) + v397[2]
        end
        local v400 = (p_u_359.state.inv or {}).fishKg or {}
        local v401 = {}
        for v402, v403 in v396 do
            local v404 = v400[tostring(v402)]
            local v405 = {
                ["id"] = v402,
                ["count"] = v403
            }
            if v404 then
                v404 = v404[1]
            end
            if not v404 or v404 <= 0 then
                v404 = v_u_8.kgRange(v402)
            end
            v405.kg = v404
            table.insert(v401, v405)
        end
        table.sort(v401, function(p406, p407)
            return p406.kg > p407.kg
        end)
        if #v401 > 0 then
            table.insert(v372, {
                ["kind"] = "header",
                ["text"] = "Add from backpack"
            })
        end
        for _, v_u_408 in v401 do
            local v409 = {
                ["kind"] = "row",
                ["icon"] = nil,
                ["title"] = nil,
                ["sub"] = nil,
                ["button"] = "Add",
                ["onClick"] = nil,
                ["icon"] = v_u_408.id,
                ["title"] = v_u_7.get(v_u_408.id).name,
                ["sub"] = "Heaviest " .. v_u_8.fmtKg(v_u_408.kg) .. "  \226\128\162  " .. v_u_408.count .. " in backpack",
                ["onClick"] = function() -- name: onClick
                    -- upvalues: (copy) p_u_359, (copy) p_u_360, (copy) v_u_408
                    p_u_359.send("fishTank", p_u_360.x, p_u_360.y, "add", v_u_408.id)
                end
            }
            table.insert(v372, v409)
        end
    end
    local v410 = p_u_360.port and "Fish Tank Port" or (p_u_360.cap > 1 and "Aquarium" or "Fishbowl")
    v_u_358 = v_u_4.dialog({
        ["title"] = nil,
        ["width"] = 340,
        ["scroll"] = nil,
        ["rows"] = nil,
        ["buttons"] = nil,
        ["title"] = v410,
        ["scroll"] = (p_u_360.port or p_u_360.train) and 300 or nil,
        ["rows"] = v372,
        ["buttons"] = {
            {
                ["text"] = "Close"
            }
        }
    })
end
local v_u_411 = nil
local v_u_412 = nil
local v_u_413 = 1
local v_u_414 = {
    ["market"] = "Fish Market",
    ["butcher"] = "Butcher",
    ["workbench"] = "Workbench",
    ["appraiser"] = "Appraiser",
    ["gacha"] = "Bait & Chum Gacha",
    ["smuggler"] = "The Smuggler",
    ["upgrades"] = "Upgrade Fishing"
}
local function v_u_425(p415, p416, p_u_417, p418) -- name: stormRows
    -- upvalues: (copy) v_u_7, (copy) v_u_4, (copy) v_u_13, (copy) v_u_12, (copy) v_u_17
    local v419 = p415.storm
    if v419 then
        local v420 = {
            ["kind"] = "header",
            ["text"] = "Stormbringer Quest",
            ["right"] = nil
        }
        local v421
        if v419.s > 0 then
            v421 = "Step " .. v419.s .. " / " .. #v419.steps or nil
        else
            v421 = nil
        end
        v420.right = v421
        p418(v420)
        if v419.s == 0 then
            p418({
                ["kind"] = "text",
                ["text"] = "\"Only the worthy shall ride the storm. Pass my nine trials and Storm\'s Lightning Board is yours.\"",
                ["size"] = 12
            })
            p418({
                ["kind"] = "row",
                ["icon"] = nil,
                ["title"] = nil,
                ["sub"] = nil,
                ["button"] = "Start",
                ["buttonColor"] = nil,
                ["disabled"] = nil,
                ["onClick"] = nil,
                ["icon"] = v419.prize,
                ["title"] = v_u_7.get(v419.prize).name,
                ["sub"] = v419.done > 0 and ("Earned " .. v419.done .. " time" .. (v419.done > 1 and "s" or "") .. ". Ride the storm again?" or "Speedy and Slow Fall. Nine steps, one at a time.") or "Speedy and Slow Fall. Nine steps, one at a time.",
                ["buttonColor"] = v_u_4.C.buttonPurple,
                ["disabled"] = not p415.smuggler,
                ["onClick"] = function() -- name: onClick
                    -- upvalues: (copy) p_u_417
                    p_u_417("storm", "start")
                end
            })
        else
            local v422 = v419.item and (p416[v419.item] or 0) or 0
            p418({
                ["kind"] = "progress",
                ["icon"] = nil,
                ["title"] = nil,
                ["have"] = nil,
                ["need"] = nil,
                ["sub"] = nil,
                ["button"] = nil,
                ["onClick"] = nil,
                ["icon"] = v419.item or v419.prize,
                ["title"] = v419.steps[v419.s],
                ["have"] = v419.h,
                ["need"] = v419.need,
                ["sub"] = not v419.deliver and "Counts anywhere, keep going!" or "You have " .. v422 .. (p415.smuggler and "" or ". Deliver when the Smuggler visits."),
                ["button"] = v419.deliver and (p415.smuggler and v422 > 0) and "Deliver" or nil,
                ["onClick"] = function() -- name: onClick
                    -- upvalues: (copy) p_u_417
                    p_u_417("storm", "deliver")
                end
            })
        end
        p418({
            ["kind"] = "text",
            ["text"] = "Only your current step counts. Finish it to unlock the next.",
            ["size"] = 12,
            ["color"] = nil,
            ["color"] = v_u_13
        })
        for v423, v424 in v419.steps do
            p418({
                ["kind"] = "text",
                ["text"] = nil,
                ["size"] = 11,
                ["color"] = nil,
                ["text"] = (v423 < v419.s and "Done - " or (v423 == v419.s and "Now - " or "")) .. v423 .. ". " .. v424,
                ["color"] = v423 < v419.s and v_u_12 or (v423 == v419.s and v_u_17 or v_u_4.MUTED)
            })
        end
    end
end
local function v_u_536(p_u_426, p_u_427, p428) -- name: hutRows
    -- upvalues: (ref) v_u_413, (copy) v_u_8, (copy) v_u_4, (copy) v_u_11, (ref) v_u_412, (copy) v_u_7, (copy) v_u_12, (copy) v_u_14, (copy) v_u_13, (copy) v_u_425
    local v429 = {}
    local function v433(p430, p431, p432) -- name: send
        -- upvalues: (copy) p_u_426, (copy) p_u_427
        p_u_426.send("fishHut", p_u_427.x, p_u_427.y, p430, p431, p432)
    end
    for _, v434 in (p_u_426.state.inv or {}).inv or {} do
        v429[v434[1]] = (v429[v434[1]] or 0) + v434[2]
    end
    local v_u_435 = {
        {
            ["kind"] = "text",
            ["text"] = nil,
            ["color"] = nil,
            ["size"] = 12,
            ["text"] = p_u_427.gems .. " gems  \226\128\162  " .. p_u_427.wl .. " World Locks  \226\128\162  Hut level " .. p_u_427.tier .. " / " .. #v_u_8.HUT.upgrades,
            ["color"] = v_u_4.MUTED
        }
    }
    local v436 = (p_u_426.state.inv or {}).fishKg or {}
    local v437 = {}
    local function v440(p438) -- name: add
        -- upvalues: (copy) v_u_435
        local v439 = v_u_435
        table.insert(v439, p438)
    end
    for v441, v442 in v429 do
        local v443 = v_u_8.BY_ID[v441]
        if not (v443 and v443.kg) then
            continue
        end
        local v444 = {
            v441,
            v442,
            v_u_8.stackPrice(v441, v442, v436[tostring(v441)]),
            v436[tostring(v441)]
        }
        table.insert(v437, v444)
    end
    table.sort(v437, function(p445, p446)
        return p445[3] > p446[3]
    end)
    if p428 == "workbench" then
        table.insert(v_u_435, {
            ["kind"] = "header",
            ["text"] = "Craft bait and rods"
        })
        local v452 = {
            ["kind"] = "custom",
            ["height"] = 26,
            ["build"] = nil,
            ["build"] = function(p447) -- name: build
                -- upvalues: (ref) v_u_4, (ref) v_u_413, (ref) v_u_11, (copy) p_u_426, (ref) v_u_412
                v_u_4.make("UIListLayout", {
                    ["FillDirection"] = Enum.FillDirection.Horizontal,
                    ["Padding"] = UDim.new(0, 6),
                    ["VerticalAlignment"] = Enum.VerticalAlignment.Center,
                    ["SortOrder"] = Enum.SortOrder.LayoutOrder,
                    ["Parent"] = p447
                })
                v_u_4.text({
                    ["Text"] = "Craft amount:",
                    ["TextSize"] = 13,
                    ["Size"] = nil,
                    ["LayoutOrder"] = 0,
                    ["Parent"] = nil,
                    ["Size"] = UDim2.fromOffset(92, 22),
                    ["Parent"] = p447
                })
                for v448, v_u_449 in {
                    1,
                    10,
                    50,
                    200
                } do
                    local v450 = v_u_413 == v_u_449
                    local v451 = v_u_4.button({
                        ["text"] = nil,
                        ["size"] = nil,
                        ["textSize"] = 12,
                        ["color"] = nil,
                        ["keepColor"] = nil,
                        ["parent"] = nil,
                        ["onClick"] = nil,
                        ["text"] = v_u_449 == 200 and "Max" or "x" .. v_u_449,
                        ["size"] = UDim2.fromOffset(56, 22),
                        ["color"] = v450 and v_u_4.C.buttonGreen or v_u_4.C.button,
                        ["keepColor"] = v450,
                        ["parent"] = p447,
                        ["onClick"] = function() -- name: onClick
                            -- upvalues: (ref) v_u_413, (copy) v_u_449, (ref) v_u_11, (ref) p_u_426, (ref) v_u_412
                            v_u_413 = v_u_449
                            v_u_11.hutPanel(p_u_426, v_u_11.hutData, v_u_412)
                        end
                    })
                    if typeof(v451) ~= "Instance" then
                        continue
                    end
                    v451.LayoutOrder = v448
                end
            end
        }
        table.insert(v_u_435, v452)
        for v_u_453, v454 in v_u_8.WORKBENCH do
            local v455 = {}
            local v456 = true
            for _, v457 in v454[3] do
                local v458 = 0
                for _, v459 in v457[3] and v_u_8.anyOf(v457[1]) or { v457[1] } do
                    v458 = v458 + (v429[v459] or 0)
                end
                local v460 = v457[2] .. " " .. v_u_7.get(v457[1]).name .. (v457[3] and " (any mutation)" or "")
                table.insert(v455, v460)
                if v458 >= v457[2] then
                    break
                end
                v456 = false
            end
            local v463 = {
                ["kind"] = "row",
                ["icon"] = nil,
                ["title"] = nil,
                ["sub"] = nil,
                ["subColor"] = nil,
                ["button"] = nil,
                ["buttonColor"] = nil,
                ["disabled"] = nil,
                ["onClick"] = nil,
                ["icon"] = v454[1],
                ["title"] = (v454[2] > 1 and (v454[2] .. " " or "") or "") .. v_u_7.get(v454[1]).name,
                ["sub"] = table.concat(v455, " + "),
                ["subColor"] = v456 and v_u_12 or v_u_4.MUTED,
                ["button"] = v_u_413 == 1 and "Craft" or (v_u_413 == 200 and "Craft max" or "Craft x" .. v_u_413),
                ["buttonColor"] = v_u_4.C.buttonGreen,
                ["disabled"] = not v456,
                ["onClick"] = function() -- name: onClick
                    -- upvalues: (copy) v_u_453, (ref) v_u_413, (copy) p_u_426, (copy) p_u_427
                    local v461 = v_u_453
                    local v462 = v_u_413
                    p_u_426.send("fishHut", p_u_427.x, p_u_427.y, "make", v461, v462)
                end
            }
            table.insert(v_u_435, v463)
        end
        local v464 = (p_u_426.state.inv or {}).rodWear or {}
        local v465 = {}
        for v466 in v429 do
            if not v_u_8.ROD_WEAR[v466] then
                continue
            end
            table.insert(v465, v466)
        end
        table.sort(v465)
        if #v465 > 0 then
            table.insert(v_u_435, {
                ["kind"] = "header",
                ["text"] = "Repair rods"
            })
        end
        for _, v_u_467 in v465 do
            local v468 = v464[tostring(v_u_467)] or 0
            local v469 = v_u_8.ROD_WEAR[v_u_467][1]
            local v470 = v_u_8.repairCost(v_u_467, v468)
            local v472 = {
                ["kind"] = "row",
                ["icon"] = nil,
                ["title"] = nil,
                ["sub"] = nil,
                ["subColor"] = nil,
                ["button"] = "Repair",
                ["buttonColor"] = nil,
                ["disabled"] = nil,
                ["onClick"] = nil,
                ["icon"] = v_u_467,
                ["title"] = v_u_7.get(v_u_467).name,
                ["sub"] = v469 - v468 .. " / " .. v469 .. " casts left" .. (v468 > 0 and ("  \226\128\162  " .. v470 .. " gems to repair" or "") or ""),
                ["subColor"] = v469 <= v468 and v_u_14 or (v468 > 0 and v_u_13 or v_u_12),
                ["buttonColor"] = v_u_4.C.buttonGreen,
                ["disabled"] = v468 <= 0 and true or p_u_427.gems < v470,
                ["onClick"] = function() -- name: onClick
                    -- upvalues: (copy) v_u_467, (copy) p_u_426, (copy) p_u_427
                    local v471 = v_u_467
                    p_u_426.send("fishHut", p_u_427.x, p_u_427.y, "repair", v471, nil)
                end
            }
            table.insert(v_u_435, v472)
        end
        return v_u_435
    elseif p428 == "market" then
        local v473 = (p_u_426.state.inv or {}).fav or {}
        local v474 = 0
        local v475 = 0
        for _, v476 in v437 do
            if table.find(v473, v476[1]) then
                continue
            end
            v474 = v474 + v476[3]
            v475 = v475 + 1
        end
        local v477 = {
            ["kind"] = "header",
            ["text"] = "Fish Market",
            ["right"] = nil,
            ["right"] = v474 .. " gems"
        }
        table.insert(v_u_435, v477)
        if #v437 == 0 then
            local v478 = {
                ["kind"] = "text",
                ["text"] = "You have no fish to sell. Go catch some!",
                ["color"] = nil,
                ["size"] = 12,
                ["color"] = v_u_4.MUTED
            }
            table.insert(v_u_435, v478)
        end
        if #v437 > 0 then
            local v479 = {
                ["kind"] = "row",
                ["icon"] = 27,
                ["title"] = "Sell every fish",
                ["sub"] = nil,
                ["subColor"] = nil,
                ["button"] = "Sell all",
                ["buttonColor"] = nil,
                ["disabled"] = nil,
                ["onClick"] = nil,
                ["sub"] = v475 < #v437 and v474 .. " gems  \226\128\162  favorites are kept" or v474 .. " gems",
                ["subColor"] = v_u_12,
                ["buttonColor"] = v_u_4.C.buttonGreen,
                ["disabled"] = v475 == 0,
                ["onClick"] = function() -- name: onClick
                    -- upvalues: (copy) p_u_426, (copy) p_u_427
                    p_u_426.send("fishHut", p_u_427.x, p_u_427.y, "sell", 0, nil)
                end
            }
            table.insert(v_u_435, v479)
        end
        for _, v_u_480 in v437 do
            local v481 = v_u_480[4]
            local v482
            if typeof(v481) == "table" then
                v482 = v481[1]
            else
                v482 = false
            end
            local v483 = table.find(v473, v_u_480[1]) ~= nil
            local v485 = {
                ["kind"] = "row",
                ["icon"] = nil,
                ["title"] = nil,
                ["sub"] = nil,
                ["subColor"] = nil,
                ["button"] = "Sell",
                ["disabled"] = nil,
                ["onClick"] = nil,
                ["icon"] = v_u_480[1],
                ["title"] = v_u_7.get(v_u_480[1]).name .. " (" .. v_u_480[2] .. ")",
                ["sub"] = v483 and "Favorite  \226\128\162  unfavorite it to sell" or v_u_480[3] .. " gems" .. (v482 and "  \226\128\162  heaviest " .. v_u_8.fmtKg(v482) or ""),
                ["subColor"] = v483 and v_u_4.MUTED or v_u_12,
                ["disabled"] = v483,
                ["onClick"] = function() -- name: onClick
                    -- upvalues: (copy) v_u_480, (copy) p_u_426, (copy) p_u_427
                    local v484 = v_u_480[1]
                    p_u_426.send("fishHut", p_u_427.x, p_u_427.y, "sell", v484, nil)
                end
            }
            table.insert(v_u_435, v485)
        end
        return v_u_435
    elseif p428 == "butcher" then
        if p_u_427.tier < 1 then
            local v486 = {
                ["kind"] = "text",
                ["text"] = "Upgrade your hut (1 World Lock) to unlock the Butcher.",
                ["color"] = nil,
                ["size"] = 12,
                ["color"] = v_u_13
            }
            table.insert(v_u_435, v486)
            return v_u_435
        end
        table.insert(v_u_435, {
            ["kind"] = "header",
            ["text"] = "Fillet fish into materials"
        })
        for _, v_u_487 in v437 do
            local v488 = v_u_8.BY_ID[v_u_487[1]]
            local v489 = v_u_8.MUTANT[v_u_487[1]]
            local v490 = v_u_8.FILLET[v488.rarity] * (v489 and (v489[2] > 0 or v489[3] > 1) and 2 or 1)
            local v492 = {
                ["kind"] = "row",
                ["icon"] = nil,
                ["title"] = nil,
                ["sub"] = nil,
                ["button"] = "Fillet",
                ["buttonColor"] = nil,
                ["onClick"] = nil,
                ["icon"] = v_u_487[1],
                ["title"] = v_u_7.get(v_u_487[1]).name .. " (" .. v_u_487[2] .. ")",
                ["sub"] = v490 * v_u_487[2] .. " " .. v_u_7.get(v_u_8.materialOf(v488)).name,
                ["buttonColor"] = v_u_4.C.buttonPurple,
                ["onClick"] = function() -- name: onClick
                    -- upvalues: (copy) v_u_487, (copy) p_u_426, (copy) p_u_427
                    local v491 = v_u_487[1]
                    p_u_426.send("fishHut", p_u_427.x, p_u_427.y, "fillet", v491, nil)
                end
            }
            table.insert(v_u_435, v492)
        end
        table.insert(v_u_435, {
            ["kind"] = "header",
            ["text"] = "Craft hybrid blocks"
        })
        local v498 = {
            ["kind"] = "custom",
            ["height"] = 26,
            ["build"] = nil,
            ["build"] = function(p493) -- name: build
                -- upvalues: (ref) v_u_4, (ref) v_u_413, (ref) v_u_11, (copy) p_u_426, (ref) v_u_412
                v_u_4.make("UIListLayout", {
                    ["FillDirection"] = Enum.FillDirection.Horizontal,
                    ["Padding"] = UDim.new(0, 6),
                    ["VerticalAlignment"] = Enum.VerticalAlignment.Center,
                    ["SortOrder"] = Enum.SortOrder.LayoutOrder,
                    ["Parent"] = p493
                })
                v_u_4.text({
                    ["Text"] = "Craft amount:",
                    ["TextSize"] = 13,
                    ["Size"] = nil,
                    ["LayoutOrder"] = 0,
                    ["Parent"] = nil,
                    ["Size"] = UDim2.fromOffset(92, 22),
                    ["Parent"] = p493
                })
                for v494, v_u_495 in {
                    1,
                    10,
                    50,
                    200
                } do
                    local v496 = v_u_413 == v_u_495
                    local v497 = v_u_4.button({
                        ["text"] = nil,
                        ["size"] = nil,
                        ["textSize"] = 12,
                        ["color"] = nil,
                        ["keepColor"] = nil,
                        ["parent"] = nil,
                        ["onClick"] = nil,
                        ["text"] = v_u_495 == 200 and "Max" or "x" .. v_u_495,
                        ["size"] = UDim2.fromOffset(56, 22),
                        ["color"] = v496 and v_u_4.C.buttonGreen or v_u_4.C.button,
                        ["keepColor"] = v496,
                        ["parent"] = p493,
                        ["onClick"] = function() -- name: onClick
                            -- upvalues: (ref) v_u_413, (copy) v_u_495, (ref) v_u_11, (ref) p_u_426, (ref) v_u_412
                            v_u_413 = v_u_495
                            v_u_11.hutPanel(p_u_426, v_u_11.hutData, v_u_412)
                        end
                    })
                    if typeof(v497) ~= "Instance" then
                        continue
                    end
                    v497.LayoutOrder = v494
                end
            end
        }
        table.insert(v_u_435, v498)
        for v_u_499, v500 in v_u_8.BUTCHER_CRAFT do
            local v503 = {
                ["kind"] = "row",
                ["icon"] = nil,
                ["title"] = nil,
                ["sub"] = nil,
                ["subColor"] = nil,
                ["button"] = nil,
                ["onClick"] = nil,
                ["icon"] = v500[1],
                ["title"] = v500[2] .. " " .. v_u_7.get(v500[1]).name,
                ["sub"] = v500[4] .. " " .. v_u_7.get(v500[3]).name .. " + 1 " .. v_u_7.get(v500[5]).name,
                ["subColor"] = (v429[v500[3]] or 0) >= v500[4] and (v429[v500[5]] or 0) >= 1 and v_u_12 or v_u_4.MUTED,
                ["button"] = v_u_413 == 1 and "Craft" or (v_u_413 == 200 and "Craft max" or "Craft x" .. v_u_413),
                ["onClick"] = function() -- name: onClick
                    -- upvalues: (copy) v_u_499, (ref) v_u_413, (copy) p_u_426, (copy) p_u_427
                    local v501 = v_u_499
                    local v502 = v_u_413
                    p_u_426.send("fishHut", p_u_427.x, p_u_427.y, "craft", v501, v502)
                end
            }
            table.insert(v_u_435, v503)
        end
        return v_u_435
    elseif p428 == "appraiser" then
        if p_u_427.tier < 2 then
            local v504 = {
                ["kind"] = "text",
                ["text"] = "Upgrade your hut to level 2 to unlock the Appraiser.",
                ["color"] = nil,
                ["size"] = 12,
                ["color"] = v_u_13
            }
            table.insert(v_u_435, v504)
            return v_u_435
        end
        local v505 = {
            ["kind"] = "text",
            ["text"] = "Reroll a fish\'s mutation: Golden, Albino, Sparking or Abyssal, five times likelier than on the line. It can also come back plain.",
            ["size"] = 12,
            ["color"] = nil,
            ["color"] = v_u_4.MUTED
        }
        table.insert(v_u_435, v505)
        for _, v_u_506 in v437 do
            local v507 = v_u_8.BY_ID[v_u_506[1]]
            local v509 = {
                ["kind"] = "row",
                ["icon"] = nil,
                ["title"] = nil,
                ["sub"] = nil,
                ["button"] = "Reroll",
                ["buttonColor"] = nil,
                ["disabled"] = nil,
                ["onClick"] = nil,
                ["icon"] = v_u_506[1],
                ["title"] = v_u_7.get(v_u_506[1]).name,
                ["sub"] = v_u_8.rerollCost(v507) .. " gems + 1 World Lock",
                ["buttonColor"] = v_u_4.C.buttonPurple,
                ["disabled"] = p_u_427.wl < 1 and true or p_u_427.gems < v_u_8.rerollCost(v507),
                ["onClick"] = function() -- name: onClick
                    -- upvalues: (copy) v_u_506, (copy) p_u_426, (copy) p_u_427
                    local v508 = v_u_506[1]
                    p_u_426.send("fishHut", p_u_427.x, p_u_427.y, "reroll", v508, nil)
                end
            }
            table.insert(v_u_435, v509)
        end
        return v_u_435
    elseif p428 == "gacha" then
        if p_u_427.tier < 3 then
            local v510 = {
                ["kind"] = "text",
                ["text"] = "Upgrade your hut to level 3 to open the Bait & Chum Gacha.",
                ["color"] = nil,
                ["size"] = 12,
                ["color"] = v_u_13
            }
            table.insert(v_u_435, v510)
            return v_u_435
        else
            table.insert(v_u_435, {
                ["kind"] = "header",
                ["text"] = "Bait & Chum Gacha"
            })
            for v_u_511, v512 in v_u_8.GACHA do
                local v513 = {}
                for _, v514 in v512.rolls do
                    local v515 = v514[2] .. " " .. v_u_7.get(v514[1]).name
                    table.insert(v513, v515)
                end
                local v517 = {
                    ["kind"] = "row",
                    ["icon"] = nil,
                    ["title"] = nil,
                    ["sub"] = nil,
                    ["button"] = "Pull",
                    ["buttonColor"] = nil,
                    ["disabled"] = nil,
                    ["onClick"] = nil,
                    ["icon"] = v512.rolls[#v512.rolls][1],
                    ["title"] = v512.wl .. " World Lock pull",
                    ["sub"] = table.concat(v513, " / "),
                    ["buttonColor"] = v_u_4.C.buttonPurple,
                    ["disabled"] = p_u_427.wl < v512.wl,
                    ["onClick"] = function() -- name: onClick
                        -- upvalues: (copy) v_u_511, (copy) p_u_426, (copy) p_u_427
                        local v516 = v_u_511
                        p_u_426.send("fishHut", p_u_427.x, p_u_427.y, "gacha", v516, nil)
                    end
                }
                table.insert(v_u_435, v517)
            end
            return v_u_435
        end
    else
        if p428 ~= "smuggler" then
            table.insert(v_u_435, {
                ["kind"] = "header",
                ["text"] = "Hut upgrades (World Locks)"
            })
            for v518, v519 in v_u_8.HUT.upgrades do
                local v520 = v518 <= p_u_427.tier
                local v521 = {
                    ["kind"] = "row",
                    ["icon"] = nil,
                    ["title"] = nil,
                    ["sub"] = nil,
                    ["subColor"] = nil,
                    ["button"] = nil,
                    ["buttonColor"] = nil,
                    ["disabled"] = nil,
                    ["onClick"] = nil,
                    ["icon"] = v_u_8.WORLD_LOCK,
                    ["title"] = v519.name,
                    ["sub"] = v520 and "Unlocked" or v519.wl .. " World Locks: " .. v519.desc,
                    ["subColor"] = v520 and v_u_12 or v_u_4.MUTED,
                    ["button"] = not v520 and v518 == p_u_427.tier + 1 and "Upgrade" or nil,
                    ["buttonColor"] = v_u_4.C.buttonGreen,
                    ["disabled"] = p_u_427.wl < v519.wl,
                    ["onClick"] = function() -- name: onClick
                        -- upvalues: (copy) p_u_426, (copy) p_u_427
                        p_u_426.send("fishHut", p_u_427.x, p_u_427.y, "upgrade", nil, nil)
                    end
                }
                table.insert(v_u_435, v521)
            end
            if p_u_427.tier >= 4 then
                local v522 = {
                    ["kind"] = "header",
                    ["text"] = "Line Insurance",
                    ["right"] = nil,
                    ["right"] = p_u_427.ins .. "/" .. v_u_8.INSURE.max .. " charges"
                }
                table.insert(v_u_435, v522)
                local v523 = {
                    ["kind"] = "row",
                    ["icon"] = nil,
                    ["title"] = nil,
                    ["sub"] = nil,
                    ["button"] = "Insure",
                    ["disabled"] = nil,
                    ["onClick"] = nil,
                    ["icon"] = v_u_8.WORLD_LOCK,
                    ["title"] = v_u_8.INSURE.charges .. " charges",
                    ["sub"] = v_u_8.INSURE.wl .. " World Lock. A snapped line on an Epic, Legendary or Boss fish keeps it hooked, once per fish. Hold up to " .. v_u_8.INSURE.max .. ".",
                    ["disabled"] = p_u_427.wl < v_u_8.INSURE.wl and true or p_u_427.ins + v_u_8.INSURE.charges > v_u_8.INSURE.max,
                    ["onClick"] = function() -- name: onClick
                        -- upvalues: (copy) p_u_426, (copy) p_u_427
                        p_u_426.send("fishHut", p_u_427.x, p_u_427.y, "insure", nil, nil)
                    end
                }
                table.insert(v_u_435, v523)
            end
            return v_u_435
        end
        v_u_425(p_u_427, v429, v433, v440)
        if p_u_427.tier < 3 then
            local v524 = {
                ["kind"] = "text",
                ["text"] = "Upgrade your Fishing Hut to level 3 to trade with the Smuggler.",
                ["color"] = nil,
                ["size"] = 12,
                ["color"] = v_u_13
            }
            table.insert(v_u_435, v524)
            return v_u_435
        end
        table.insert(v_u_435, {
            ["kind"] = "header",
            ["text"] = "The Mysterious Fish Smuggler"
        })
        if p_u_427.smuggler then
            for v_u_525, v526 in v_u_8.SMUGGLER do
                local v527 = {}
                local v528 = true
                for _, v529 in v526[3] do
                    local v530 = v529[2] .. " " .. v_u_7.get(v529[1]).name
                    table.insert(v527, v530)
                    if (v429[v529[1]] or 0) >= v529[2] then
                        continue
                    end
                    v528 = false
                end
                local v532 = {
                    ["kind"] = "row",
                    ["icon"] = nil,
                    ["title"] = nil,
                    ["sub"] = nil,
                    ["subColor"] = nil,
                    ["button"] = "Trade",
                    ["buttonColor"] = nil,
                    ["disabled"] = nil,
                    ["onClick"] = nil,
                    ["icon"] = v526[1],
                    ["title"] = (v526[2] > 1 and (v526[2] .. " " or "") or "") .. v_u_7.get(v526[1]).name,
                    ["sub"] = table.concat(v527, " + "),
                    ["subColor"] = v528 and v_u_12 or v_u_4.MUTED,
                    ["buttonColor"] = v_u_4.C.buttonPurple,
                    ["disabled"] = not v528,
                    ["onClick"] = function() -- name: onClick
                        -- upvalues: (copy) v_u_525, (copy) p_u_426, (copy) p_u_427
                        local v531 = v_u_525
                        p_u_426.send("fishHut", p_u_427.x, p_u_427.y, "smuggle", v531, nil)
                    end
                }
                table.insert(v_u_435, v532)
            end
            return v_u_435
        end
        local v533 = p_u_427.smugglerIn / 60
        local v534 = math.ceil(v533)
        local v535 = {
            ["kind"] = "text",
            ["text"] = nil,
            ["color"] = nil,
            ["size"] = 12,
            ["text"] = "The Smuggler is away. He visits Fishing Huts only now and then: next visit in " .. (v534 >= 60 and v534 // 60 .. " h " .. v534 % 60 .. " min" or v534 .. " min") .. ".",
            ["color"] = v_u_4.MUTED
        }
        table.insert(v_u_435, v535)
        return v_u_435
    end
end
function v_u_11.smugglerShop(p_u_537, p_u_538) -- name: smugglerShop
    -- upvalues: (copy) v_u_8, (copy) v_u_7, (ref) v_u_412, (copy) v_u_11
    local v539 = require(script.Parent.NpcShop)
    local v540 = {}
    for _, v541 in (p_u_537.state.inv or {}).inv or {} do
        v540[v541[1]] = (v540[v541[1]] or 0) + v541[2]
    end
    local v542 = p_u_538.smuggler
    if v542 then
        v542 = p_u_538.tier >= 3
    end
    local v543 = {}
    for v_u_544, v545 in v_u_8.SMUGGLER do
        local v546 = {}
        local v547 = true
        for _, v548 in v545[3] do
            local v549 = v540[v548[1]] or 0
            if v549 < v548[2] then
                v547 = false
            end
            local v550 = {}
            local v551 = v_u_7.get(v548[1]).name
            local v552 = v539.fmt
            local v553 = v548[2]
            __set_list(v550, 1, {v551, v552((math.min(v549, v553))) .. " / " .. v539.fmt(v548[2]), v548[2] <= v549 and v539.GREEN or v539.RED})
            table.insert(v546, v550)
        end
        local v554 = {}
        local v555 = v539.perks(v545[1])
        if #v555 == 0 then
            local v556 = v539.about(v545[1])
            v555 = v556 and {
                { "About", v556 }
            } or v555
        end
        if #v555 > 0 then
            table.insert(v554, {
                ["title"] = "BUFFS & MODS",
                ["style"] = "perk",
                ["rows"] = nil,
                ["rows"] = v555
            })
        end
        table.insert(v554, {
            ["title"] = "HE WANTS",
            ["style"] = "line",
            ["rows"] = nil,
            ["rows"] = v546
        })
        local v558 = {
            ["id"] = nil,
            ["count"] = nil,
            ["tag"] = "SMUGGLED",
            ["sections"] = nil,
            ["price"] = nil,
            ["onBuy"] = nil,
            ["id"] = v545[1],
            ["count"] = v545[2],
            ["sections"] = v554,
            ["price"] = {
                ["text"] = "TRADE",
                ["can"] = nil,
                ["need"] = nil,
                ["can"] = v547 and v542,
                ["need"] = v542 and not v547 and "Missing materials" or nil
            },
            ["onBuy"] = function() -- name: onBuy
                -- upvalues: (copy) v_u_544, (copy) p_u_537, (copy) p_u_538
                local v557 = v_u_544
                p_u_537.send("fishHut", p_u_538.x, p_u_538.y, "smuggle", v557, nil)
            end
        }
        table.insert(v543, v558)
    end
    local v559 = nil
    if p_u_538.tier < 3 then
        v559 = {
            ["text"] = "Upgrade your Fishing Hut to level 3 to trade with the Smuggler.",
            ["color"] = nil,
            ["color"] = Color3.fromRGB(255, 200, 90)
        }
    elseif not p_u_538.smuggler then
        local v560 = (p_u_538.smugglerIn or 0) / 60
        local v561 = math.ceil(v560)
        v559 = {
            ["text"] = "The Smuggler is away. Next visit in " .. (v561 >= 60 and v561 // 60 .. " h " .. v561 % 60 .. " min" or v561 .. " min") .. ".",
            ["color"] = Color3.fromRGB(255, 200, 90)
        }
    end
    v539.open({
        ["key"] = "smuggler",
        ["theme"] = "sea",
        ["height"] = 600,
        ["compact"] = true,
        ["onClose"] = nil,
        ["name"] = "The Mysterious Fish Smuggler",
        ["quote"] = "\"Psst. Goods from the deep, no questions asked. Bring me what the sea gives you, and I\'ll make it worth your while.\"",
        ["portrait"] = nil,
        ["portraitSize"] = nil,
        ["portraitSink"] = 4,
        ["quest"] = nil,
        ["wallet"] = nil,
        ["banner"] = nil,
        ["cards"] = nil,
        ["footer"] = "Trades take materials from your backpack. Fillet fish at the Butcher for them.",
        ["timer"] = nil,
        ["onClose"] = function() -- name: onClose
            -- upvalues: (ref) v_u_412
            if v_u_412 == "smuggler" then
                v_u_412 = nil
            end
        end,
        ["portrait"] = { "npc_smuggler" },
        ["portraitSize"] = { 190, 190 },
        ["quest"] = {
            ["status"] = "Stormbringer Quest",
            ["onClick"] = nil,
            ["onClick"] = function() -- name: onClick
                -- upvalues: (ref) v_u_11, (copy) p_u_537, (copy) p_u_538
                v_u_11.smugglerQuest(p_u_537, v_u_11.hutData or p_u_538)
            end
        },
        ["wallet"] = {
            {
                ["icon"] = nil,
                ["label"] = "YOUR HUT",
                ["value"] = nil,
                ["icon"] = v_u_8.HUT.id,
                ["value"] = "Level " .. p_u_538.tier .. " / " .. #v_u_8.HUT.upgrades
            }
        },
        ["banner"] = v559,
        ["cards"] = v543,
        ["timer"] = function() -- name: timer
            -- upvalues: (ref) v_u_8
            local v562 = (shared.SproutClock or require(game:GetService("ReplicatedStorage"):WaitForChild("Sprout"):WaitForChild("ServerClock")))()
            local v563, v564 = v_u_8.smugglerAt(v562)
            if v563 > 0 then
                return string.format("He leaves in %d:%02d", v563 // 60, v563 % 60)
            end
            local v565 = v564 / 60
            local v566 = math.ceil(v565)
            return "Next visit in " .. (v566 >= 60 and v566 // 60 .. " h " .. v566 % 60 .. " min" or v566 .. " min")
        end
    })
end
function v_u_11.smugglerQuest(p_u_567, p_u_568) -- name: smugglerQuest
    -- upvalues: (ref) v_u_411, (ref) v_u_412, (copy) v_u_11, (copy) v_u_7
    require(script.Parent.NpcShop).close()
    if v_u_411 and v_u_412 ~= "smugglerQuest" then
        v_u_411.close()
    end
    local v569 = {}
    for _, v570 in (p_u_567.state.inv or {}).inv or {} do
        v569[v570[1]] = (v569[v570[1]] or 0) + v570[2]
    end
    local v571 = p_u_568.storm
    local v572 = {
        ["key"] = "smuggler",
        ["theme"] = "sea",
        ["name"] = "The Mysterious Fish Smuggler",
        ["title"] = "Stormbringer Quest",
        ["portrait"] = nil,
        ["portraitSize"] = nil,
        ["portraitSink"] = 4,
        ["quote"] = "\"Only the worthy shall ride the storm. Pass my nine trials and Storm\'s Lightning Board is yours.\"",
        ["onBack"] = nil,
        ["onClose"] = nil,
        ["portrait"] = { "npc_smuggler" },
        ["portraitSize"] = { 190, 190 },
        ["onBack"] = function() -- name: onBack
            -- upvalues: (ref) v_u_11, (copy) p_u_567, (copy) p_u_568
            v_u_11.hutPanel(p_u_567, v_u_11.hutData or p_u_568, "smuggler")
        end,
        ["onClose"] = function() -- name: onClose
            -- upvalues: (ref) v_u_412, (ref) v_u_411
            if v_u_412 == "smugglerQuest" then
                v_u_411 = nil
                v_u_412 = nil
            end
        end
    }
    if v571 then
        local v573 = v571.steps
        local v574 = v571.s
        v572.steps = v573
        v572.step = v574
        local v575 = v571.prize
        local v576 = v_u_7.get(v571.prize).name
        v572.prize = v575
        v572.prizeName = v576
        if v571.s == 0 then
            v572.prizeSub = not p_u_568.smuggler and "Speedy and Slow Fall. Start it when the Smuggler visits." or (v571.done <= 0 and "Speedy and Slow Fall. Nine steps, one at a time." or "Earned " .. v571.done .. " time" .. (v571.done > 1 and "s" or "") .. ". Ride the storm again?")
            v572.action = {
                ["label"] = "Start",
                ["disabled"] = nil,
                ["onClick"] = nil,
                ["disabled"] = not p_u_568.smuggler,
                ["onClick"] = function() -- name: onClick
                    -- upvalues: (copy) p_u_567, (copy) p_u_568
                    p_u_567.send("fishHut", p_u_568.x, p_u_568.y, "storm", "start", nil)
                end
            }
        else
            local v577 = v571.item and (v569[v571.item] or 0) or 0
            v572.prizeSub = "Speedy and Slow Fall. Finish all " .. #v571.steps .. " steps to earn it."
            v572.progress = {
                ["have"] = v571.h,
                ["need"] = v571.need,
                ["icon"] = v571.item,
                ["sub"] = not v571.deliver and "Counts anywhere, keep going!" or "You have " .. v577 .. (p_u_568.smuggler and "." or ". Deliver when the Smuggler visits.")
            }
            if v571.deliver and (p_u_568.smuggler and v577 > 0) then
                v572.action = {
                    ["label"] = "Deliver",
                    ["onClick"] = nil,
                    ["onClick"] = function() -- name: onClick
                        -- upvalues: (copy) p_u_567, (copy) p_u_568
                        p_u_567.send("fishHut", p_u_568.x, p_u_568.y, "storm", "deliver", nil)
                    end
                }
            end
        end
    else
        v572.empty = "Your quest hasn\'t loaded yet. Try again in a moment."
    end
    v_u_411 = require(script.Parent.NpcQuest).open(v572)
    v_u_412 = "smugglerQuest"
end
function v_u_11.hutPanel(p578, p579, p580) -- name: hutPanel
    -- upvalues: (ref) v_u_411, (ref) v_u_412, (copy) v_u_11, (copy) v_u_4, (copy) v_u_414, (copy) v_u_536
    if p580 == "smuggler" then
        if v_u_411 then
            v_u_411.close()
        end
        v_u_412 = "smuggler"
        v_u_11.smugglerShop(p578, p579)
    else
        local v_u_581 = v_u_411 and (v_u_412 == p580 and (v_u_411.body and v_u_411.body:IsA("ScrollingFrame")))
        if v_u_581 then
            v_u_581 = v_u_411.body.CanvasPosition
        end
        if v_u_411 then
            v_u_411.close()
        end
        v_u_412 = p580
        local v582 = v_u_4.dialog
        local v583 = {
            ["title"] = nil,
            ["width"] = 420,
            ["scroll"] = 260,
            ["rows"] = nil,
            ["buttons"] = nil,
            ["title"] = v_u_414[p580],
            ["rows"] = v_u_536(p578, p579, p580),
            ["buttons"] = {
                {
                    ["text"] = nil,
                    ["width"] = 150,
                    ["text"] = p580 == "smuggler" and "Close" or "Back to the cabin"
                }
            }
        }
        local v_u_584 = v582(v583)
        if v_u_581 and (v_u_584.body and v_u_584.body:IsA("ScrollingFrame")) then
            local v_u_585 = v_u_584.body
            task.defer(function()
                -- upvalues: (copy) v_u_585, (copy) v_u_581
                if v_u_585.Parent then
                    v_u_585.CanvasPosition = v_u_581
                end
            end)
        end
        local v_u_586 = v_u_584.close
        function v_u_584.close()
            -- upvalues: (ref) v_u_411, (copy) v_u_584, (ref) v_u_412, (copy) v_u_586
            if v_u_411 == v_u_584 then
                v_u_411 = nil
                v_u_412 = nil
            end
            v_u_586()
        end
        v_u_411 = v_u_584
    end
end
function v_u_11.hut(p_u_587, p588, p589) -- name: hut
    -- upvalues: (copy) v_u_11, (ref) v_u_412, (ref) v_u_411, (copy) v_u_10
    v_u_11.hutData = p588
    if v_u_412 == "smugglerQuest" and v_u_411 then
        v_u_11.smugglerQuest(p_u_587, p588)
        return
    elseif p588.view == "smuggler" or v_u_412 == "smuggler" and require(script.Parent.NpcShop).isOpen("smuggler") then
        v_u_11.hutPanel(p_u_587, p588, "smuggler")
    else
        v_u_412 = p589 or v_u_412
        v_u_10.show(p_u_587, p588, function(p590)
            -- upvalues: (copy) p_u_587, (ref) v_u_11
            if p590 == "exchange" then
                p_u_587.send("fishShop", "open")
            else
                v_u_11.hutPanel(p_u_587, v_u_11.hutData, p590)
            end
        end)
        if v_u_412 then
            v_u_11.hutPanel(p_u_587, p588, v_u_412)
        end
    end
end
function v_u_11.bottle(p591) -- name: bottle
    -- upvalues: (copy) v_u_4, (copy) v_u_12
    local v592 = v_u_4.dialog
    local v593 = {
        ["title"] = "Message in a Bottle",
        ["width"] = 320,
        ["rows"] = nil,
        ["buttons"] = nil,
        ["rows"] = {
            {
                ["kind"] = "text",
                ["text"] = nil,
                ["size"] = 14,
                ["text"] = "\"" .. p591.note .. "\""
            },
            {
                ["kind"] = "text",
                ["text"] = nil,
                ["color"] = nil,
                ["text"] = "Tucked inside: " .. p591.gems .. " gems!",
                ["color"] = v_u_12
            }
        },
        ["buttons"] = {
            {
                ["text"] = "Nice!",
                ["color"] = nil,
                ["color"] = v_u_4.C.buttonGreen
            }
        }
    }
    v592(v593)
end
return v_u_11
