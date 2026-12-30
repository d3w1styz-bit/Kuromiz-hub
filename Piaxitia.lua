local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local kuromiPurple = Color3.fromRGB(90, 40, 110)
local darkBg = Color3.fromRGB(30, 20, 38)
local panelBg = Color3.fromRGB(45, 30, 55)
local pink = Color3.fromRGB(220, 100, 160)
local darkPink = Color3.fromRGB(180, 50, 120)
local white = Color3.fromRGB(255, 255, 255)

local kuromiTextureId = "rbxassetid://84488375064943"

local font = Font.new(
    "rbxasset://fonts/families/Starborn.json",
    Enum.FontWeight.Bold,
    Enum.FontStyle.Normal
)

local DefaultImages = {
    "rbxasset://textures/MouseLockedCursor.png",
    "rbxasset://textures/MouseLockedCursor@2x.png"
}

local CursorPresets = {
    {"White", "131843855435385"},
    {"Purple", "105227484929270"},
    {"Dark Red", "70807381747714"},
    {"Black", "134411152875782"},
    {"Pink", "101446374921049"},
    {"Blue", "94640444703376"},
    {"Green", "112063814299010"},
    {"Teal", "105472303240225"},
    {"Hot Pink", "120423063723029"},
    {"Red", "93953005352303"},
    {"Mocha", "123066282804999"},
    {"Cinnamoroll", "130820173728340"},
    {"Blue Diamond", "86867462006638"},
    {"Red Diamond", "92104309771570"},
    {"Red Star", "93839976680281"},
    {"Orange", "132782590439670"},
    {"Kuromi", "94422136876896"},
    {"Hello Kitty", "124324922920553"},
    {"Hello Kitty Bow", "120839586609926"},
    {"Apple Jack", "105737560480211"}
}

local SkyPresets = {
    {"Goodnight Sky", "9848172808"},
    {"Space Blue", "110721469926251"},
    {"Emo Sky", "106377173007538"},
    {"Red Cloud Sky", "136055162054954"},
    {"Aurora Sky", "86047318924047"},
    {
        "Spooky Sky",
        {
            Bk = "87967125504678",
            Dn = "99948314010718",
            Ft = "131333613950625",
            Lf = "86435422447872",
            Rt = "110806247796360",
            Up = "94221824992515"
        }
    },
    {"Pink Sunrise Sky", "102712197652880"},
    {"Hades Sky", "11730863818"},
    {
        "Apple Jack Sky",
        {
            Bk = "82808455277415",
            Dn = "95291741443754",
            Ft = "112101406433040",
            Lf = "114535847152295",
            Rt = "70437680826929",
            Up = "123557920456536"
        }
    },
    {
        "Melody Sky",
        {
            Bk = "139844427143659",
            Dn = "123648101830800",
            Ft = "126411388718422",
            Lf = "86046415976082",
            Rt = "110938737354251",
            Up = "135279992658427"
        }
    },
    {
        "Sky Kuromi",
        {
            Bk = "70452413404770",
            Dn = "123427371005731",
            Ft = "88489220146042",
            Lf = "122589234533772",
            Rt = "116202549075645",
            Up = "83605197436509"
        }
    },
    {
        "Cinnamoroll",
        {
            Bk = "89366633020960",
            Dn = "116309195857720",
            Ft = "120341099215321",
            Lf = "91812928190255",
            Rt = "94423580805320",
            Up = "110878880655531"
        }
    },
    {
        "Chococat Sky",
        {
            Bk = "122934223825685",
            Dn = "123427371005731",
            Ft = "127432502457919",
            Lf = "118552411654693",
            Rt = "79507204666851",
            Up = "90208876152081"
        }
    }
}

local currentCursorId = CursorPresets[1][2]
local cursorSize = 32
local cursorEnabled = false
local customSkyboxEnabled = false

local function ClearSkies()
    for _, object in ipairs(Lighting:GetChildren()) do
        if object:IsA("Sky") then
            object:Destroy()
        end
    end
end

local function SetSky(assetId)
    ClearSkies()

    if not customSkyboxEnabled then
        return
    end

    local success, result = pcall(function()
        return game:GetObjects("rbxassetid://" .. tostring(assetId))
    end)

    if success and result and result[1] and result[1]:IsA("Sky") then
        result[1].Parent = Lighting
    end
end

local function SetCustom6Sky(textures)
    ClearSkies()

    if not customSkyboxEnabled then
        return
    end

    local sky = Instance.new("Sky")
    sky.Name = "CustomSky"

    sky.SkyboxBk = "rbxassetid://" .. textures.Bk
    sky.SkyboxDn = "rbxassetid://" .. textures.Dn
    sky.SkyboxFt = "rbxassetid://" .. textures.Ft
    sky.SkyboxLf = "rbxassetid://" .. textures.Lf
    sky.SkyboxRt = "rbxassetid://" .. textures.Rt
    sky.SkyboxUp = "rbxassetid://" .. textures.Up

    sky.Parent = Lighting
end

local function ApplyCursor(object)
    if not cursorEnabled then
        return
    end

    if not object:IsA("ImageLabel") and not object:IsA("ImageButton") then
        return
    end

    local image = object.Image
    local name = string.lower(object.Name)

    if table.find(DefaultImages, image)
        or string.find(name, "shift")
        or string.find(name, "lock") then

        object.Image = "rbxassetid://" .. currentCursorId
        object.Size = UDim2.fromOffset(cursorSize, cursorSize)
        object.ImageTransparency = cursorSize == 0 and 1 or 0
        object.BackgroundTransparency = 1
        object.ScaleType = Enum.ScaleType.Fit
    end
end

local function ScanCursor()
    for _, object in ipairs(PlayerGui:GetDescendants()) do
        pcall(function()
            ApplyCursor(object)
        end)
    end
end

local function RestoreCursor()
    for _, object in ipairs(PlayerGui:GetDescendants()) do
        if object:IsA("ImageLabel") or object:IsA("ImageButton") then
            local name = string.lower(object.Name)

            if table.find(DefaultImages, object.Image)
                or string.find(name, "shift")
                or string.find(name, "lock")
                or object.Image == "rbxassetid://" .. currentCursorId then

                object.Image = DefaultImages[1]
                object.Size = UDim2.fromOffset(32, 32)
                object.ImageTransparency = 0
            end
        end
    end
end

PlayerGui.DescendantAdded:Connect(function(object)
    task.wait(1)

    if cursorEnabled then
        pcall(function()
            ApplyCursor(object)
        end)
    end
end)

local oldGui = PlayerGui:FindFirstChild("KuromiHubGUI")
if oldGui then
    oldGui:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "KuromiHubGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

local function AddCorner(object, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius or 10)
    corner.Parent = object
    return corner
end

local function AddStroke(object, color, thickness)
    local stroke = Instance.new("UIStroke")
    stroke.Color = color or pink
    stroke.Thickness = thickness or 1.5
    stroke.Parent = object
    return stroke
end

local function CreateLabel(parent, text, size, position, textSize)
    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Size = size
    label.Position = position
    label.Text = text
    label.TextColor3 = white
    label.TextSize = textSize or 13
    label.FontFace = font
    label.TextWrapped = true
    label.Parent = parent
    return label
end

local function CreateButton(parent, text, size, position)
    local button = Instance.new("TextButton")
    button.Size = size
    button.Position = position
    button.BackgroundColor3 = kuromiPurple
    button.Text = text
    button.TextColor3 = white
    button.TextSize = 12
    button.FontFace = font
    button.AutoButtonColor = true
    button.Parent = parent

    AddCorner(button, 8)
    AddStroke(button, pink, 1)

    return button
end

local function CreateTextBox(parent, placeholder, size, position, defaultText)
    local box = Instance.new("TextBox")
    box.Size = size
    box.Position = position
    box.BackgroundColor3 = darkBg
    box.TextColor3 = white
    box.PlaceholderColor3 = pink
    box.PlaceholderText = placeholder
    box.Text = defaultText or ""
    box.TextSize = 12
    box.FontFace = font
    box.ClearTextOnFocus = false
    box.Parent = parent

    AddCorner(box, 7)
    AddStroke(box, pink, 1)

    return box
end

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.fromOffset(480, 300)
MainFrame.Position = UDim2.new(0.5, -240, 0.5, -150)
MainFrame.BackgroundColor3 = darkBg
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = false
MainFrame.Parent = ScreenGui

AddCorner(MainFrame, 16)
AddStroke(MainFrame, pink, 2.5)

local HeaderIcon = Instance.new("ImageLabel")
HeaderIcon.Size = UDim2.fromOffset(35, 35)
HeaderIcon.Position = UDim2.fromOffset(10, 5)
HeaderIcon.BackgroundTransparency = 1
HeaderIcon.Image = kuromiTextureId
HeaderIcon.Parent = MainFrame

local Title = CreateLabel(
    MainFrame,
    "Kuromi's Hub (fifikamahh)",
    UDim2.fromOffset(280, 35),
    UDim2.fromOffset(50, 5),
    12
)

local titleGradient = Instance.new("UIGradient")
titleGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, white),
    ColorSequenceKeypoint.new(1, pink)
})
titleGradient.Parent = Title

local gradientConnection
gradientConnection = RunService.RenderStepped:Connect(function()
    if Title and Title.Parent then
        titleGradient.Rotation = (tick() * 40) % 360
    else
        if gradientConnection then
            gradientConnection:Disconnect()
        end
    end
end)

local MinimizeButton = CreateButton(
    MainFrame,
    "-",
    UDim2.fromOffset(24, 24),
    UDim2.new(1, -34, 0, 9)
)
MinimizeButton.TextSize = 18
AddCorner(MinimizeButton, 20)

local CloseButton = CreateButton(
    MainFrame,
    "X",
    UDim2.fromOffset(24, 24),
    UDim2.new(1, -64, 0, 9)
)

CloseButton.TextSize = 14
AddCorner(CloseButton, 20)

CloseButton.MouseButton1Click:Connect(function()
    if gradientConnection then
gradientConnection:Disconnect()
end
ScreenGui:Destroy()
end)
local ToggleButton = Instance.new("ImageButton")
ToggleButton.Name = "KuromiToggle"
ToggleButton.Size = UDim2.fromOffset(60, 60)
ToggleButton.Position = UDim2.new(0.5, -30, 0.05, 0)
ToggleButton.BackgroundTransparency = 1
ToggleButton.Image = kuromiTextureId
ToggleButton.Visible = true
ToggleButton.Active = true
ToggleButton.Parent = ScreenGui
local dragging = false
local dragStart
local startPosition
ToggleButton.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
dragging = true
dragStart = input.Position
startPosition = ToggleButton.Position
end
end)
UserInputService.InputChanged:Connect(function(input)
if dragging and (
input.UserInputType == Enum.UserInputType.MouseMovement
or input.UserInputType == Enum.UserInputType.Touch
) then
local delta = input.Position - dragStart
ToggleButton.Position = UDim2.new(
startPosition.X.Scale,
startPosition.X.Offset + delta.X,
startPosition.Y.Scale,
startPosition.Y.Offset + delta.Y
)
end
end)
UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
dragging = false
end
end)
ToggleButton.MouseButton1Click:Connect(function()
ToggleButton.Visible = false
MainFrame.Position = UDim2.new(0.5, -240, 0.5, -150)
MainFrame.Visible = true
end)
MinimizeButton.MouseButton1Click:Connect(function()
MainFrame.Visible = false
ToggleButton.Visible = true
end)
local TabsFrame = Instance.new("Frame")
TabsFrame.Size = UDim2.fromOffset(130, 245)
TabsFrame.Position = UDim2.fromOffset(10, 45)
TabsFrame.BackgroundColor3 = panelBg
TabsFrame.Parent = MainFrame
AddCorner(TabsFrame, 10)
local ContentFrame = Instance.new("Frame")
ContentFrame.Size = UDim2.fromOffset(320, 245)
ContentFrame.Position = UDim2.fromOffset(150, 45)
ContentFrame.BackgroundColor3 = panelBg
ContentFrame.Parent = MainFrame
AddCorner(ContentFrame, 10)
local Pages = {}
local function CreatePage(name)
local page = Instance.new("ScrollingFrame")
page.Name = name
page.Size = UDim2.fromScale(1, 1)
page.BackgroundTransparency = 1
page.BorderSizePixel = 0
page.ScrollBarThickness = 4
page.ScrollBarImageColor3 = pink
page.CanvasSize = UDim2.new(0, 0, 0, 0)
page.Visible = false
page.Parent = ContentFrame
local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 7)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = page
layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
page.CanvasSize = UDim2.new(
0,
0,
0,
layout.AbsoluteContentSize.Y + 12
)
end)
local padding = Instance.new("UIPadding")
padding.PaddingTop = UDim.new(0, 10)
padding.PaddingLeft = UDim.new(0, 10)
padding.PaddingRight = UDim.new(0, 10)
padding.PaddingBottom = UDim.new(0, 10)
padding.Parent = page
Pages[name] = page
return page
end
local SettingsPage = CreatePage("Settings")
local CursorPage = CreatePage("Cursor")
local SkyboxPage = CreatePage("Skybox")
local function ShowPage(name)
for pageName, page in pairs(Pages) do
page.Visible = pageName == name
end
end
local tabNames = {"Settings", "Cursor", "Skybox"}
for index, name in ipairs(tabNames) do
local button = CreateButton(
TabsFrame,
name,
UDim2.new(1, -16, 0, 38),
UDim2.fromOffset(8, 10 + (index - 1) * 48)
)
button.MouseButton1Click:Connect(function()
ShowPage(name)
end)
end
ShowPage("Settings")
local cursorToggle = CreateButton(
SettingsPage,
"CURSOR FUNC: OFF",
UDim2.new(1, -5, 0, 38),
UDim2.new()
)
cursorToggle.MouseButton1Click:Connect(function()
cursorEnabled = not cursorEnabled
if cursorEnabled then
cursorToggle.Text = "CURSOR FUNC: ON"
ScanCursor()
else
cursorToggle.Text = "CURSOR FUNC: OFF"
RestoreCursor()
end
end)
local skyToggle = CreateButton(
SettingsPage,
"SKYBOX FUNC: OFF",
UDim2.new(1, -5, 0, 38),
UDim2.new()
)
skyToggle.MouseButton1Click:Connect(function()
customSkyboxEnabled = not customSkyboxEnabled
if customSkyboxEnabled then
skyToggle.Text = "SKYBOX FUNC: ON"
else
skyToggle.Text = "SKYBOX FUNC: OFF"
ClearSkies()
end
end)
CreateLabel(
CursorPage,
"Custom Cursor Style",
UDim2.new(1, -5, 0, 25),
UDim2.new(),
13
)
local cursorIdBox = CreateTextBox(
CursorPage,
"Id Example : 1234567",
UDim2.new(1, -5, 0, 32),
UDim2.new(),
"White"
)
cursorIdBox.FocusLost:Connect(function()
local text = cursorIdBox.Text
local found = false
for _, preset in ipairs(CursorPresets) do
if string.lower(preset[1]) == string.lower(text) then
currentCursorId = preset[2]
found = true
break
end
end
if not found then
local id = string.match(text, "%d+")
if id then
currentCursorId = id
end
end
if cursorEnabled then
ScanCursor()
end
end)
CreateLabel(
CursorPage,
"Cursor Size (0 - 100):",
UDim2.new(1, -5, 0, 25),
UDim2.new(),
12
)
local cursorSizeBox = CreateTextBox(
CursorPage,
"Cursor Size",
UDim2.new(1, -5, 0, 32),
UDim2.new(),
"32"
)
cursorSizeBox.FocusLost:Connect(function()
local value = tonumber(cursorSizeBox.Text)
if value then
cursorSize = math.clamp(value, 0, 100)
if cursorEnabled then
ScanCursor()
end
else
cursorSizeBox.Text = tostring(cursorSize)
end
end)
CreateLabel(
CursorPage,
"Choose Cursor",
UDim2.new(1, -5, 0, 25),
UDim2.new(),
13
)
local cursorGrid = Instance.new("Frame")
cursorGrid.Size = UDim2.new(1, -5, 0, 250)
cursorGrid.BackgroundTransparency = 1
cursorGrid.Parent = CursorPage
local gridLayout = Instance.new("UIGridLayout")
gridLayout.CellSize = UDim2.fromOffset(65, 65)
gridLayout.CellPadding = UDim2.fromOffset(7, 7)
gridLayout.SortOrder = Enum.SortOrder.LayoutOrder
gridLayout.Parent = cursorGrid
for _, preset in ipairs(CursorPresets) do
local button = Instance.new("ImageButton")
button.Name = preset[1]
button.BackgroundColor3 = darkBg
button.Image = "rbxassetid://" .. preset[2]
button.ScaleType = Enum.ScaleType.Fit
button.Parent = cursorGrid
AddCorner(button, 8)
AddStroke(button, pink, 1)
button.MouseButton1Click:Connect(function()
currentCursorId = preset[2]
cursorIdBox.Text = preset[1]
if cursorEnabled then
ScanCursor()
end
end)
end
local resetSkyButton = CreateButton(
SkyboxPage,
"Reset Sky",
UDim2.new(1, -5, 0, 36),
UDim2.new()
)
resetSkyButton.MouseButton1Click:Connect(function()
ClearSkies()
end)
for _, preset in ipairs(SkyPresets) do
local button = CreateButton(
SkyboxPage,
preset[1],
UDim2.new(1, -5, 0, 36),
UDim2.new()
)
button.MouseButton1Click:Connect(function()
if not customSkyboxEnabled then
customSkyboxEnabled = true
skyToggle.Text = "SKYBOX FUNC: ON"
end
if typeof(preset[2]) == "table" then
SetCustom6Sky(preset[2])
else
SetSky(preset[2])
end
end)
end
