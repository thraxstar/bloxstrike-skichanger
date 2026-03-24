-- BloxStrike Skin Changer
-- Client-side only modifications

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")

-- Skin Data
local Skins = {
    Knives = {
        ["Default"] = "rbxassetid://0",
        ["Karambit"] = "rbxassetid://123456789",
        ["Butterfly"] = "rbxassetid://987654321",
        ["Bayonet"] = "rbxassetid://111222333",
        ["Huntsman"] = "rbxassetid://444555666",
    },
    Guns = {
        ["Default"] = "rbxassetid://0",
        ["AK-47 Redline"] = "rbxassetid://100000001",
        ["M4A4 Howl"] = "rbxassetid://100000002",
        ["AWP Dragon Lore"] = "rbxassetid://100000003",
        ["Desert Eagle Gold"] = "rbxassetid://100000004",
        ["USP Orion"] = "rbxassetid://100000005",
    },
    Colors = {
        ["Default"] = Color3.fromRGB(255, 255, 255),
        ["Red"] = Color3.fromRGB(255, 50, 50),
        ["Blue"] = Color3.fromRGB(50, 100, 255),
        ["Gold"] = Color3.fromRGB(255, 215, 0),
        ["Green"] = Color3.fromRGB(50, 200, 50),
        ["Purple"] = Color3.fromRGB(150, 50, 255),
        ["Pink"] = Color3.fromRGB(255, 105, 180),
    }
}

local selectedSkins = {
    Knife = "Default",
    Gun = "Default",
    Color = "Default",
}

-- Apply skin to a tool
local function applyTextureToTool(tool, textureId, color)
    if not tool then return end
    for _, part in ipairs(tool:GetDescendants()) do
        if part:IsA("MeshPart") or part:IsA("SpecialMesh") then
            if textureId and textureId ~= "rbxassetid://0" then
                if part:IsA("MeshPart") then
                    part.TextureID = textureId
                elseif part:IsA("SpecialMesh") then
                    part.TextureId = textureId
                end
            end
            if color then
                part.Color = color
            end
        elseif part:IsA("BasePart") then
            if color then
                part.Color = color
            end
        end
    end
end

-- Apply skins to all equipped tools
local function applyAllSkins()
    local character = LocalPlayer.Character
    if not character then return end

    for _, tool in ipairs(character:GetChildren()) do
        if tool:IsA("Tool") then
            local toolName = tool.Name:lower()
            local color = Skins.Colors[selectedSkins.Color]

            if toolName:find("knife") or toolName:find("karambit") or toolName:find("blade") then
                applyTextureToTool(tool, Skins.Knives[selectedSkins.Knife], color)
            else
                applyTextureToTool(tool, Skins.Guns[selectedSkins.Gun], color)
            end
        end
    end

    -- Also apply to backpack
    for _, tool in ipairs(LocalPlayer.Backpack:GetChildren()) do
        if tool:IsA("Tool") then
            local toolName = tool.Name:lower()
            local color = Skins.Colors[selectedSkins.Color]

            if toolName:find("knife") or toolName:find("karambit") or toolName:find("blade") then
                applyTextureToTool(tool, Skins.Knives[selectedSkins.Knife], color)
            else
                applyTextureToTool(tool, Skins.Guns[selectedSkins.Gun], color)
            end
        end
    end
end

-- =====================
--        GUI
-- =====================

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BloxStrikeSkinChanger"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = LocalPlayer.PlayerGui

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 380, 0, 500)
MainFrame.Position = UDim2.new(0.5, -190, 0.5, -250)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

-- Accent bar at top
local AccentBar = Instance.new("Frame")
AccentBar.Size = UDim2.new(1, 0, 0, 4)
AccentBar.Position = UDim2.new(0, 0, 0, 0)
AccentBar.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
AccentBar.BorderSizePixel = 0
AccentBar.Parent = MainFrame

local AccentCorner = Instance.new("UICorner")
AccentCorner.CornerRadius = UDim.new(0, 10)
AccentCorner.Parent = AccentBar

-- Title
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -50, 0, 50)
TitleLabel.Position = UDim2.new(0, 15, 0, 10)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "⚔  BloxStrike Skin Changer"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextSize = 18
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = MainFrame

-- Close Button
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -40, 0, 10)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 14
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.BorderSizePixel = 0
CloseBtn.Parent = MainFrame

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseBtn

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Minimize toggle button (floating)
local MinimizeBtn = Instance.new("TextButton")
MinimizeBtn.Size = UDim2.new(0, 40, 0, 40)
MinimizeBtn.Position = UDim2.new(0, 10, 0.5, 0)
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
MinimizeBtn.Text = "⚔"
MinimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeBtn.TextSize = 18
MinimizeBtn.Font = Enum.Font.GothamBold
MinimizeBtn.BorderSizePixel = 0
MinimizeBtn.Visible = false
MinimizeBtn.Parent = ScreenGui

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 8)
MinCorner.Parent = MinimizeBtn

MinimizeBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = true
    MinimizeBtn.Visible = false
end)

-- Minimize main frame
local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 30, 0, 30)
MinBtn.Position = UDim2.new(1, -80, 0, 10)
MinBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
MinBtn.Text = "—"
MinBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
MinBtn.TextSize = 14
MinBtn.Font = Enum.Font.GothamBold
MinBtn.BorderSizePixel = 0
MinBtn.Parent = MainFrame

local MinBtnCorner = Instance.new("UICorner")
MinBtnCorner.CornerRadius = UDim.new(0, 6)
MinBtnCorner.Parent = MinBtn

MinBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    MinimizeBtn.Visible = true
end)

-- Divider
local Divider = Instance.new("Frame")
Divider.Size = UDim2.new(1, -30, 0, 1)
Divider.Position = UDim2.new(0, 15, 0, 58)
Divider.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
Divider.BorderSizePixel = 0
Divider.Parent = MainFrame

-- Scroll Content
local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Size = UDim2.new(1, -10, 1, -75)
ScrollFrame.Position = UDim2.new(0, 5, 0, 65)
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.BorderSizePixel = 0
ScrollFrame.ScrollBarThickness = 4
ScrollFrame.ScrollBarImageColor3 = Color3.fromRGB(255, 80, 80)
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 620)
ScrollFrame.Parent = MainFrame

local ListLayout = Instance.new("UIListLayout")
ListLayout.Padding = UDim.new(0, 10)
ListLayout.Parent = ScrollFrame

local ScrollPadding = Instance.new("UIPadding")
ScrollPadding.PaddingLeft = UDim.new(0, 10)
ScrollPadding.PaddingRight = UDim.new(0, 10)
ScrollPadding.PaddingTop = UDim.new(0, 8)
ScrollPadding.Parent = ScrollFrame

-- Helper: Section Label
local function makeSection(parent, text)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 0, 24)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(255, 80, 80)
    lbl.TextSize = 13
    lbl.Font = Enum.Font.GothamBold
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = parent
    return lbl
end

-- Helper: Dropdown
local function makeDropdown(parent, label, options, default, onSelect)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, 0, 0, 72)
    container.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
    container.BorderSizePixel = 0
    container.Parent = parent

    local cc = Instance.new("UICorner")
    cc.CornerRadius = UDim.new(0, 8)
    cc.Parent = container

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -10, 0, 24)
    lbl.Position = UDim2.new(0, 10, 0, 6)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.TextColor3 = Color3.fromRGB(180, 180, 200)
    lbl.TextSize = 12
    lbl.Font = Enum.Font.Gotham
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = container

    local selected = Instance.new("TextLabel")
    selected.Size = UDim2.new(1, -20, 0, 28)
    selected.Position = UDim2.new(0, 10, 0, 34)
    selected.BackgroundColor3 = Color3.fromRGB(38, 38, 52)
    selected.Text = "▾  " .. default
    selected.TextColor3 = Color3.fromRGB(255, 255, 255)
    selected.TextSize = 13
    selected.Font = Enum.Font.GothamSemibold
    selected.TextXAlignment = Enum.TextXAlignment.Left
    selected.BorderSizePixel = 0
    selected.Parent = container

    local selCorner = Instance.new("UICorner")
    selCorner.CornerRadius = UDim.new(0, 6)
    selCorner.Parent = selected

    -- Dropdown list (overlay)
    local dropList = Instance.new("Frame")
    dropList.Size = UDim2.new(1, -20, 0, #options * 30 + 6)
    dropList.Position = UDim2.new(0, 10, 1, 2)
    dropList.BackgroundColor3 = Color3.fromRGB(38, 38, 52)
    dropList.BorderSizePixel = 0
    dropList.ZIndex = 10
    dropList.Visible = false
    dropList.Parent = container

    local dlCorner = Instance.new("UICorner")
    dlCorner.CornerRadius = UDim.new(0, 6)
    dlCorner.Parent = dropList

    local dlLayout = Instance.new("UIListLayout")
    dlLayout.Padding = UDim.new(0, 2)
    dlLayout.Parent = dropList

    local dlPad = Instance.new("UIPadding")
    dlPad.PaddingTop = UDim.new(0, 3)
    dlPad.PaddingLeft = UDim.new(0, 4)
    dlPad.PaddingRight = UDim.new(0, 4)
    dlPad.Parent = dropList

    for _, opt in ipairs(options) do
        local optBtn = Instance.new("TextButton")
        optBtn.Size = UDim2.new(1, 0, 0, 26)
        optBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 68)
        optBtn.Text = opt
        optBtn.TextColor3 = Color3.fromRGB(220, 220, 235)
        optBtn.TextSize = 12
        optBtn.Font = Enum.Font.Gotham
        optBtn.BorderSizePixel = 0
        optBtn.ZIndex = 11
        optBtn.Parent = dropList

        local optCorner = Instance.new("UICorner")
        optCorner.CornerRadius = UDim.new(0, 4)
        optCorner.Parent = optBtn

        optBtn.MouseButton1Click:Connect(function()
            selected.Text = "▾  " .. opt
            dropList.Visible = false
            container.Size = UDim2.new(1, 0, 0, 72)
            onSelect(opt)
        end)
    end

    selected.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dropList.Visible = not dropList.Visible
            if dropList.Visible then
                container.Size = UDim2.new(1, 0, 0, 72 + #options * 30 + 10)
            else
                container.Size = UDim2.new(1, 0, 0, 72)
            end
        end
    end)

    return container
end

-- Helper: Toggle
local function makeToggle(parent, label, default, onChange)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, 0, 0, 44)
    container.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
    container.BorderSizePixel = 0
    container.Parent = parent

    local cc = Instance.new("UICorner")
    cc.CornerRadius = UDim.new(0, 8)
    cc.Parent = container

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -60, 1, 0)
    lbl.Position = UDim2.new(0, 12, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.TextColor3 = Color3.fromRGB(210, 210, 225)
    lbl.TextSize = 13
    lbl.Font = Enum.Font.Gotham
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = container

    local togBg = Instance.new("Frame")
    togBg.Size = UDim2.new(0, 40, 0, 22)
    togBg.Position = UDim2.new(1, -52, 0.5, -11)
    togBg.BackgroundColor3 = default and Color3.fromRGB(255, 80, 80) or Color3.fromRGB(60, 60, 75)
    togBg.BorderSizePixel = 0
    togBg.Parent = container

    local tbCorner = Instance.new("UICorner")
    tbCorner.CornerRadius = UDim.new(1, 0)
    tbCorner.Parent = togBg

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = default and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
    knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    knob.BorderSizePixel = 0
    knob.Parent = togBg

    local knobCorner = Instance.new("UICorner")
    knobCorner.CornerRadius = UDim.new(1, 0)
    knobCorner.Parent = knob

    local state = default
    local togBtn = Instance.new("TextButton")
    togBtn.Size = UDim2.new(1, 0, 1, 0)
    togBtn.BackgroundTransparency = 1
    togBtn.Text = ""
    togBtn.Parent = container

    togBtn.MouseButton1Click:Connect(function()
        state = not state
        togBg.BackgroundColor3 = state and Color3.fromRGB(255, 80, 80) or Color3.fromRGB(60, 60, 75)
        knob.Position = state and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
        onChange(state)
    end)

    return container
end

-- Helper: Apply Button
local function makeApplyButton(parent, onClick)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 40)
    btn.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
    btn.Text = "✔  Apply Skins"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 14
    btn.Font = Enum.Font.GothamBold
    btn.BorderSizePixel = 0
    btn.Parent = parent

    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(0, 8)
    bc.Parent = btn

    btn.MouseButton1Click:Connect(onClick)
    return btn
end

-- =====================
--    BUILD THE UI
-- =====================

makeSection(ScrollFrame, "🔫  Gun Skin")
makeDropdown(ScrollFrame, "Select Gun Skin", {
    "Default", "AK-47 Redline", "M4A4 Howl", "AWP Dragon Lore", "Desert Eagle Gold", "USP Orion"
}, selectedSkins.Gun, function(opt)
    selectedSkins.Gun = opt
end)

makeSection(ScrollFrame, "🔪  Knife Skin")
makeDropdown(ScrollFrame, "Select Knife Skin", {
    "Default", "Karambit", "Butterfly", "Bayonet", "Huntsman"
}, selectedSkins.Knife, function(opt)
    selectedSkins.Knife = opt
end)

makeSection(ScrollFrame, "🎨  Color Override")
makeDropdown(ScrollFrame, "Select Color", {
    "Default", "Red", "Blue", "Gold", "Green", "Purple", "Pink"
}, selectedSkins.Color, function(opt)
    selectedSkins.Color = opt
end)

makeSection(ScrollFrame, "⚙  Options")
makeToggle(ScrollFrame, "Auto-apply on respawn", true, function(state)
    -- handled by connection below
end)
makeToggle(ScrollFrame, "Apply to Backpack tools", true, function(state) end)

makeApplyButton(ScrollFrame, function()
    applyAllSkins()
end)

-- Auto-apply on character added
LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(1)
    applyAllSkins()
end)

-- Auto-apply on tool equipped
LocalPlayer.CharacterAdded:Connect(function(char)
    char.ChildAdded:Connect(function(child)
        if child:IsA("Tool") then
            task.wait(0.1)
            applyAllSkins()
        end
    end)
end)

if LocalPlayer.Character then
    LocalPlayer.Character.ChildAdded:Connect(function(child)
        if child:IsA("Tool") then
            task.wait(0.1)
            applyAllSkins()
        end
    end)
end

print("[SkinChanger] Loaded successfully!")
