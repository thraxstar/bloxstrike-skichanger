repeat task.wait(0.5) until game and game:GetService("Players") and Instance
task.wait(1)

local executor = identifyexecutor and identifyexecutor() or "Unknown"
notify("Loading skin changer...", "BloxStrike SC", 3)

local function getService(name)
    local ok, result = pcall(function()
        return game:GetService(name)
    end)
    return ok and result or nil
end

local Players = getService("Players")
if not Players then notify("Players service unavailable", "BloxStrike SC", 3) return end

local UserInputService = getService("UserInputService")

local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then
    local attempts = 0
    repeat
        task.wait(0.5)
        LocalPlayer = Players.LocalPlayer
        attempts = attempts + 1
    until LocalPlayer or attempts > 10
end
if not LocalPlayer then notify("LocalPlayer not found", "BloxStrike SC", 3) return end

local Mouse = LocalPlayer:GetMouse()

local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
if not PlayerGui then notify("PlayerGui not found", "BloxStrike SC", 3) return end

-- =====================
--     SKIN DATA
-- =====================

local Skins = {
    Knives = {
        ["Default"] = "",
        ["Karambit"] = "rbxassetid://123456789",
        ["Butterfly"] = "rbxassetid://987654321",
        ["Bayonet"] = "rbxassetid://111222333",
        ["Huntsman"] = "rbxassetid://444555666",
    },
    Guns = {
        ["Default"] = "",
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

-- =====================
--    SKIN LOGIC
-- =====================

local function safeSet(obj, prop, value)
    local ok, err = pcall(function()
        obj[prop] = value
    end)
    if not ok then
        notify("Failed to set " .. prop, "BloxStrike SC", 2)
    end
end

local function applyTextureToTool(tool, textureId, color)
    if not tool then return end
    local ok, descendants = pcall(function()
        return tool:GetDescendants()
    end)
    if not ok or not descendants then return end

    for _, part in ipairs(descendants) do
        local ok2, className = pcall(function() return part.ClassName end)
        if not ok2 then continue end

        if className == "MeshPart" then
            if textureId and textureId ~= "" then
                safeSet(part, "TextureID", textureId)
            end
            if color then safeSet(part, "Color", color) end
        elseif className == "SpecialMesh" then
            if textureId and textureId ~= "" then
                safeSet(part, "TextureId", textureId)
            end
        else
            local ok3, isBase = pcall(function() return part:IsA("BasePart") end)
            if ok3 and isBase then
                if color then safeSet(part, "Color", color) end
            end
        end
    end
end

local function processTool(tool)
    local ok, isATool = pcall(function() return tool:IsA("Tool") end)
    if not ok or not isATool then return end

    local name = tool.Name:lower()
    local color = Skins.Colors[selectedSkins.Color]

    if name:find("knife") or name:find("karambit") or name:find("blade") or name:find("butter") then
        applyTextureToTool(tool, Skins.Knives[selectedSkins.Knife], color)
    else
        applyTextureToTool(tool, Skins.Guns[selectedSkins.Gun], color)
    end
end

local function applyAllSkins()
    pcall(function()
        local character = LocalPlayer.Character
        if character then
            local children = character:GetChildren()
            for _, tool in ipairs(children) do
                processTool(tool)
            end
        end
    end)
    pcall(function()
        local backpack = LocalPlayer:WaitForChild("Backpack")
        if backpack then
            local children = backpack:GetChildren()
            for _, tool in ipairs(children) do
                processTool(tool)
            end
        end
    end)
    notify("Skins applied!", "BloxStrike SC", 2)
end

-- =====================
--        GUI
-- =====================

pcall(function()
    local existing = PlayerGui:FindFirstChild("BloxStrikeSkinChanger")
    if existing then existing:Destroy() end
end)

local function newInst(className, parent)
    local ok, inst = pcall(Instance.new, className)
    if not ok or not inst then
        notify("Failed to create " .. tostring(className), "BloxStrike SC", 2)
        return nil
    end
    if parent then
        pcall(function() inst.Parent = parent end)
    end
    return inst
end

local ScreenGui = newInst("ScreenGui")
if not ScreenGui then return end
pcall(function()
    ScreenGui.Name = "BloxStrikeSkinChanger"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Parent = PlayerGui
end)

local MainFrame = newInst("Frame", ScreenGui)
if not MainFrame then return end
pcall(function()
    MainFrame.Size = UDim2.new(0, 380, 0, 500)
    MainFrame.Position = UDim2.new(0.5, -190, 0.5, -250)
    MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
    MainFrame.BorderSizePixel = 0
    MainFrame.Active = true
    MainFrame.Draggable = true
end)

pcall(function()
    local c = newInst("UICorner", MainFrame)
    if c then c.CornerRadius = UDim.new(0, 10) end
end)

local AccentBar = newInst("Frame", MainFrame)
pcall(function()
    if not AccentBar then return end
    AccentBar.Size = UDim2.new(1, 0, 0, 4)
    AccentBar.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
    AccentBar.BorderSizePixel = 0
    local c = newInst("UICorner", AccentBar)
    if c then c.CornerRadius = UDim.new(0, 10) end
end)

local TitleLabel = newInst("TextLabel", MainFrame)
pcall(function()
    if not TitleLabel then return end
    TitleLabel.Size = UDim2.new(1, -90, 0, 50)
    TitleLabel.Position = UDim2.new(0, 15, 0, 10)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Text = "BloxStrike Skin Changer | " .. executor
    TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    TitleLabel.TextSize = 15
    TitleLabel.Font = Enum.Font.GothamBold
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
end)

local function makeTopButton(text, xOffset, color)
    local btn = newInst("TextButton", MainFrame)
    if not btn then return nil end
    pcall(function()
        btn.Size = UDim2.new(0, 30, 0, 30)
        btn.Position = UDim2.new(1, xOffset, 0, 10)
        btn.BackgroundColor3 = color
        btn.Text = text
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.TextSize = 13
        btn.Font = Enum.Font.GothamBold
        btn.BorderSizePixel = 0
        local c = newInst("UICorner", btn)
        if c then c.CornerRadius = UDim.new(0, 6) end
    end)
    return btn
end

local MinBtn = makeTopButton("—", -80, Color3.fromRGB(40, 40, 55))
local CloseBtn = makeTopButton("X", -44, Color3.fromRGB(200, 50, 50))

local Divider = newInst("Frame", MainFrame)
pcall(function()
    if not Divider then return end
    Divider.Size = UDim2.new(1, -30, 0, 1)
    Divider.Position = UDim2.new(0, 15, 0, 58)
    Divider.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
    Divider.BorderSizePixel = 0
end)

local MinimizeBtn = newInst("TextButton", ScreenGui)
pcall(function()
    if not MinimizeBtn then return end
    MinimizeBtn.Size = UDim2.new(0, 40, 0, 40)
    MinimizeBtn.Position = UDim2.new(0, 10, 0.5, 0)
    MinimizeBtn.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
    MinimizeBtn.Text = "SC"
    MinimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    MinimizeBtn.TextSize = 14
    MinimizeBtn.Font = Enum.Font.GothamBold
    MinimizeBtn.BorderSizePixel = 0
    MinimizeBtn.Visible = false
    local c = newInst("UICorner", MinimizeBtn)
    if c then c.CornerRadius = UDim.new(0, 8) end
end)

-- =====================
--   BUTTON CONNECTIONS
-- =====================

pcall(function()
    if CloseBtn then
        CloseBtn.MouseButton1Click:Connect(function()
            pcall(function()
                notify("Skin changer closed", "BloxStrike SC", 2)
                ScreenGui:Destroy()
            end)
        end)
    end

    if MinBtn then
        MinBtn.MouseButton1Click:Connect(function()
            pcall(function()
                MainFrame.Visible = false
                MinimizeBtn.Visible = true
                notify("Press DEL to reopen", "BloxStrike SC", 2)
            end)
        end)
    end

    if MinimizeBtn then
        MinimizeBtn.MouseButton1Click:Connect(function()
            pcall(function()
                MainFrame.Visible = true
                MinimizeBtn.Visible = false
            end)
        end)
    end
end)

-- DEL keybind to toggle GUI
-- Also uses Mouse position via GetMouse for awareness of where user is clicking
pcall(function()
    if UserInputService then
        UserInputService.InputBegan:Connect(function(input, gameProcessed)
            if gameProcessed then return end
            pcall(function()
                if input.KeyCode == Enum.KeyCode.Delete then
                    MainFrame.Visible = not MainFrame.Visible
                    MinimizeBtn.Visible = not MainFrame.Visible
                    if MainFrame.Visible then
                        -- Use AbsoluteSize and AbsolutePosition to reposition
                        -- GUI near mouse if it has drifted off screen
                        local absSize = MainFrame.AbsoluteSize
                        local mouseX = Mouse.X
                        local mouseY = Mouse.Y
                        local screenX = mouseX - absSize.X / 2
                        local screenY = mouseY - absSize.Y / 2
                        -- Clamp to screen bounds using AbsolutePosition
                        screenX = math.clamp(screenX, 0, workspace.CurrentCamera.ViewportSize.X - absSize.X)
                        screenY = math.clamp(screenY, 0, workspace.CurrentCamera.ViewportSize.Y - absSize.Y)
                        MainFrame.Position = UDim2.new(0, screenX, 0, screenY)
                        notify("Skin changer opened", "BloxStrike SC", 1)
                    else
                        notify("Skin changer hidden", "BloxStrike SC", 1)
                    end
                end
            end)
        end)
    end
end)

local ScrollFrame = newInst("ScrollingFrame", MainFrame)
if not ScrollFrame then return end
pcall(function()
    ScrollFrame.Size = UDim2.new(1, -10, 1, -75)
    ScrollFrame.Position = UDim2.new(0, 5, 0, 65)
    ScrollFrame.BackgroundTransparency = 1
    ScrollFrame.BorderSizePixel = 0
    ScrollFrame.ScrollBarThickness = 4
    ScrollFrame.ScrollBarImageColor3 = Color3.fromRGB(255, 80, 80)
    ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 700)
end)

pcall(function()
    local ll = newInst("UIListLayout", ScrollFrame)
    if ll then ll.Padding = UDim.new(0, 10) end
    local sp = newInst("UIPadding", ScrollFrame)
    if sp then
        sp.PaddingLeft = UDim.new(0, 10)
        sp.PaddingRight = UDim.new(0, 10)
        sp.PaddingTop = UDim.new(0, 8)
    end
end)

-- Player list label using GetPlayers
local function updatePlayerCount()
    pcall(function()
        local playerList = Players:GetPlayers()
        local count = playerList and #playerList or 0
        notify("Players in server: " .. count, "BloxStrike SC", 3)
    end)
end

-- =====================
--     UI HELPERS
-- =====================

local function makeSection(text)
    local lbl = newInst("TextLabel", ScrollFrame)
    if not lbl then return end
    pcall(function()
        lbl.Size = UDim2.new(1, 0, 0, 24)
        lbl.BackgroundTransparency = 1
        lbl.Text = text
        lbl.TextColor3 = Color3.fromRGB(255, 80, 80)
        lbl.TextSize = 13
        lbl.Font = Enum.Font.GothamBold
        lbl.TextXAlignment = Enum.TextXAlignment.Left
    end)
end

local function makeDropdown(labelText, options, default, onSelect)
    local container = newInst("Frame", ScrollFrame)
    if not container then return end
    pcall(function()
        container.Size = UDim2.new(1, 0, 0, 72)
        container.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
        container.BorderSizePixel = 0
        container.ClipsDescendants = false
        local c = newInst("UICorner", container)
        if c then c.CornerRadius = UDim.new(0, 8) end
    end)

    local lbl = newInst("TextLabel", container)
    pcall(function()
        if not lbl then return end
        lbl.Size = UDim2.new(1, -10, 0, 24)
        lbl.Position = UDim2.new(0, 10, 0, 6)
        lbl.BackgroundTransparency = 1
        lbl.Text = labelText
        lbl.TextColor3 = Color3.fromRGB(180, 180, 200)
        lbl.TextSize = 12
        lbl.Font = Enum.Font.Gotham
        lbl.TextXAlignment = Enum.TextXAlignment.Left
    end)

    local selected = newInst("TextButton", container)
    if not selected then return end
    pcall(function()
        selected.Size = UDim2.new(1, -20, 0, 28)
        selected.Position = UDim2.new(0, 10, 0, 34)
        selected.BackgroundColor3 = Color3.fromRGB(38, 38, 52)
        selected.Text = "v  " .. default
        selected.TextColor3 = Color3.fromRGB(255, 255, 255)
        selected.TextSize = 13
        selected.Font = Enum.Font.GothamSemibold
        selected.TextXAlignment = Enum.TextXAlignment.Left
        selected.BorderSizePixel = 0
        selected.ZIndex = 2
        local c = newInst("UICorner", selected)
        if c then c.CornerRadius = UDim.new(0, 6) end
    end)

    local dropList = newInst("Frame", container)
    if not dropList then return end
    pcall(function()
        dropList.Size = UDim2.new(1, -20, 0, #options * 30 + 6)
        dropList.Position = UDim2.new(0, 10, 0, 68)
        dropList.BackgroundColor3 = Color3.fromRGB(38, 38, 52)
        dropList.BorderSizePixel = 0
        dropList.ZIndex = 20
        dropList.Visible = false
        local c = newInst("UICorner", dropList)
        if c then c.CornerRadius = UDim.new(0, 6) end
        local dl = newInst("UIListLayout", dropList)
        if dl then dl.Padding = UDim.new(0, 2) end
        local dp = newInst("UIPadding", dropList)
        if dp then
            dp.PaddingTop = UDim.new(0, 3)
            dp.PaddingLeft = UDim.new(0, 4)
            dp.PaddingRight = UDim.new(0, 4)
        end
    end)

    for _, opt in ipairs(options) do
        local optBtn = newInst("TextButton", dropList)
        if not optBtn then continue end
        pcall(function()
            optBtn.Size = UDim2.new(1, 0, 0, 26)
            optBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 68)
            optBtn.Text = opt
            optBtn.TextColor3 = Color3.fromRGB(220, 220, 235)
            optBtn.TextSize = 12
            optBtn.Font = Enum.Font.Gotham
            optBtn.BorderSizePixel = 0
            optBtn.ZIndex = 21
            local c = newInst("UICorner", optBtn)
            if c then c.CornerRadius = UDim.new(0, 4) end
        end)
        pcall(function()
            optBtn.MouseButton1Click:Connect(function()
                pcall(function()
                    selected.Text = "v  " .. opt
                    dropList.Visible = false
                    container.Size = UDim2.new(1, 0, 0, 72)
                    onSelect(opt)
                    notify(labelText .. ": " .. opt, "BloxStrike SC", 2)
                end)
            end)
        end)
    end

    pcall(function()
        selected.MouseButton1Click:Connect(function()
            pcall(function()
                dropList.Visible = not dropList.Visible
                container.Size = dropList.Visible
                    and UDim2.new(1, 0, 0, 72 + #options * 30 + 10)
                    or UDim2.new(1, 0, 0, 72)
            end)
        end)
    end)
end

local function makeToggle(labelText, default, onChange)
    local container = newInst("Frame", ScrollFrame)
    if not container then return end
    pcall(function()
        container.Size = UDim2.new(1, 0, 0, 44)
        container.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
        container.BorderSizePixel = 0
        local c = newInst("UICorner", container)
        if c then c.CornerRadius = UDim.new(0, 8) end
    end)

    local lbl = newInst("TextLabel", container)
    pcall(function()
        if not lbl then return end
        lbl.Size = UDim2.new(1, -60, 1, 0)
        lbl.Position = UDim2.new(0, 12, 0, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = labelText
        lbl.TextColor3 = Color3.fromRGB(210, 210, 225)
        lbl.TextSize = 13
        lbl.Font = Enum.Font.Gotham
        lbl.TextXAlignment = Enum.TextXAlignment.Left
    end)

    local togBg = newInst("Frame", container)
    if not togBg then return end
    pcall(function()
        togBg.Size = UDim2.new(0, 40, 0, 22)
        togBg.Position = UDim2.new(1, -52, 0.5, -11)
        togBg.BackgroundColor3 = default and Color3.fromRGB(255, 80, 80) or Color3.fromRGB(60, 60, 75)
        togBg.BorderSizePixel = 0
        local c = newInst("UICorner", togBg)
        if c then c.CornerRadius = UDim.new(1, 0) end
    end)

    local knob = newInst("Frame", togBg)
    if not knob then return end
    pcall(function()
        knob.Size = UDim2.new(0, 16, 0, 16)
        knob.Position = default and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
        knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        knob.BorderSizePixel = 0
        local c = newInst("UICorner", knob)
        if c then c.CornerRadius = UDim.new(1, 0) end
    end)

    local state = default
    local togBtn = newInst("TextButton", container)
    if not togBtn then return end
    pcall(function()
        togBtn.Size = UDim2.new(1, 0, 1, 0)
        togBtn.BackgroundTransparency = 1
        togBtn.Text = ""
        togBtn.MouseButton1Click:Connect(function()
            pcall(function()
                state = not state
                togBg.BackgroundColor3 = state and Color3.fromRGB(255, 80, 80) or Color3.fromRGB(60, 60, 75)
                knob.Position = state and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
                notify(labelText .. ": " .. (state and "ON" or "OFF"), "BloxStrike SC", 2)
                onChange(state)
            end)
        end)
    end)
end

local function makeApplyButton(labelText, onClick)
    local btn = newInst("TextButton", ScrollFrame)
    if not btn then return end
    pcall(function()
        btn.Size = UDim2.new(1, 0, 0, 40)
        btn.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
        btn.Text = labelText
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.TextSize = 14
        btn.Font = Enum.Font.GothamBold
        btn.BorderSizePixel = 0
        local c = newInst("UICorner", btn)
        if c then c.CornerRadius = UDim.new(0, 8) end
        btn.MouseButton1Click:Connect(function()
            pcall(onClick)
        end)
    end)
end

-- =====================
--      BUILD UI
-- =====================

makeSection("Gun Skin")
makeDropdown("Select Gun Skin", {
    "Default","AK-47 Redline","M4A4 Howl","AWP Dragon Lore","Desert Eagle Gold","USP Orion"
}, selectedSkins.Gun, function(opt) selectedSkins.Gun = opt end)

makeSection("Knife Skin")
makeDropdown("Select Knife Skin", {
    "Default","Karambit","Butterfly","Bayonet","Huntsman"
}, selectedSkins.Knife, function(opt) selectedSkins.Knife = opt end)

makeSection("Color Override")
makeDropdown("Select Color", {
    "Default","Red","Blue","Gold","Green","Purple","Pink"
}, selectedSkins.Color, function(opt) selectedSkins.Color = opt end)

makeSection("Options")
makeToggle("Auto-apply on respawn", true, function(state) end)
makeToggle("Apply to Backpack tools", true, function(state) end)

makeApplyButton("Apply Skins", function()
    applyAllSkins()
end)

makeApplyButton("Show Player Count", function()
    updatePlayerCount()
end)

-- =====================
--     AUTO APPLY
-- =====================

pcall(function()
    LocalPlayer.CharacterAdded:Connect(function(char)
        task.wait(1)
        applyAllSkins()
        pcall(function()
            char.ChildAdded:Connect(function(child)
                local ok, isTool = pcall(function() return child:IsA("Tool") end)
                if ok and isTool then
                    task.wait(0.1)
                    applyAllSkins()
                end
            end)
        end)
    end)
end)

pcall(function()
    if LocalPlayer.Character then
        LocalPlayer.Character.ChildAdded:Connect(function(child)
            local ok, isTool = pcall(function() return child:IsA("Tool") end)
            if ok and isTool then
                task.wait(0.1)
                applyAllSkins()
            end
        end)
    end
end)

notify("BloxStrike Skin Changer loaded! Press DEL to toggle.", "BloxStrike SC", 4)
