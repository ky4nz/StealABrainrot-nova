
--[[
    STEAL A BRAINROT NOVA
    Version: 2.0.0
    UI Framework
    For Roblox Studio LocalScript
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local old = PlayerGui:FindFirstChild("NovaHub")
if old then old:Destroy() end

local Theme = {
    Background = Color3.fromRGB(12, 10, 23),
    Panel = Color3.fromRGB(23, 19, 42),
    Card = Color3.fromRGB(31, 25, 54),
    Purple = Color3.fromRGB(157, 83, 255),
    Cyan = Color3.fromRGB(0, 220, 255),
    White = Color3.fromRGB(245, 242, 255),
    Muted = Color3.fromRGB(153, 145, 177),
    Green = Color3.fromRGB(65, 225, 150)
}

local GUI = Instance.new("ScreenGui")
GUI.Name = "NovaHub"
GUI.ResetOnSpawn = false
GUI.DisplayOrder = 100
GUI.Parent = PlayerGui

local function Create(class, props, parent)
    local obj = Instance.new(class)
    for key, value in pairs(props) do
        obj[key] = value
    end
    obj.Parent = parent
    return obj
end

local function Corner(parent, radius)
    Create("UICorner", {
        CornerRadius = UDim.new(0, radius or 10)
    }, parent)
end

local function Stroke(parent, color, transparency)
    Create("UIStroke", {
        Color = color or Theme.Purple,
        Thickness = 1,
        Transparency = transparency or 0.4
    }, parent)
end

local Main = Create("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(760, 490),
    Position = UDim2.new(0.5, -380, 0.5, -245),
    BackgroundColor3 = Theme.Background,
    BorderSizePixel = 0
}, GUI)

Corner(Main, 16)
Stroke(Main, Theme.Purple, 0.2)

-- DRAG WINDOW
local dragging = false
local dragStart, startPos

Main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)

Main.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

-- HEADER
local Header = Create("Frame", {
    Size = UDim2.new(1, 0, 0, 65),
    BackgroundColor3 = Theme.Panel,
    BorderSizePixel = 0
}, Main)

Corner(Header, 16)

Create("TextLabel", {
    Position = UDim2.fromOffset(20, 8),
    Size = UDim2.fromOffset(340, 28),
    BackgroundTransparency = 1,
    Text = "NOVA",
    Font = Enum.Font.GothamBlack,
    TextSize = 25,
    TextColor3 = Theme.Cyan,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

Create("TextLabel", {
    Position = UDim2.fromOffset(21, 36),
    Size = UDim2.fromOffset(300, 18),
    BackgroundTransparency = 1,
    Text = "STEAL A BRAINROT  |  AI HUB v2.0",
    Font = Enum.Font.Gotham,
    TextSize = 10,
    TextColor3 = Theme.Muted,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

local Close = Create("TextButton", {
    Position = UDim2.new(1, -48, 0, 13),
    Size = UDim2.fromOffset(32, 32),
    BackgroundColor3 = Color3.fromRGB(170, 50, 90),
    Text = "X",
    TextColor3 = Theme.White,
    Font = Enum.Font.GothamBold,
    TextSize = 15,
    BorderSizePixel = 0
}, Header)

Corner(Close, 8)

Close.MouseButton1Click:Connect(function()
    GUI:Destroy()
end)

-- SIDEBAR
local Sidebar = Create("Frame", {
    Position = UDim2.fromOffset(12, 78),
    Size = UDim2.fromOffset(165, 400),
    BackgroundColor3 = Theme.Panel,
    BorderSizePixel = 0
}, Main)

Corner(Sidebar, 12)

Create("TextLabel", {
    Position = UDim2.fromOffset(14, 12),
    Size = UDim2.new(1, -25, 0, 22),
    BackgroundTransparency = 1,
    Text = "MAIN MENU",
    TextColor3 = Theme.Muted,
    Font = Enum.Font.GothamBold,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left
}, Sidebar)

-- CONTENT
local Content = Create("Frame", {
    Position = UDim2.fromOffset(190, 78),
    Size = UDim2.fromOffset(558, 400),
    BackgroundTransparency = 1
}, Main)

local Pages = {}
local Buttons = {}

local function NewPage(name)
    local page = Create("ScrollingFrame", {
        Name = name,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = Theme.Purple,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        Visible = false
    }, Content)

    Create("UIListLayout", {
        Padding = UDim.new(0, 10),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, page)

    Pages[name] = page
    return page
end

local function AddText(parent, title, subtitle)
    local card = Create("Frame", {
        Size = UDim2.new(1, -8, 0, 72),
        BackgroundColor3 = Theme.Card,
        BorderSizePixel = 0
    }, parent)

    Corner(card, 10)

    Create("TextLabel", {
        Position = UDim2.fromOffset(13, 9),
        Size = UDim2.new(1, -25, 0, 23),
        BackgroundTransparency = 1,
        Text = title,
        Font = Enum.Font.GothamBold,
        TextSize = 14,
        TextColor3 = Theme.White,
        TextXAlignment = Enum.TextXAlignment.Left
    }, card)

    Create("TextLabel", {
        Position = UDim2.fromOffset(13, 34),
        Size = UDim2.new(1, -25, 0, 27),
        BackgroundTransparency = 1,
        Text = subtitle,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextColor3 = Theme.Muted,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left
    }, card)

    return card
end

local function AddToggle(parent, title, description)
    local card = AddText(parent, title, description)

    local enabled = false

    local toggle = Create("TextButton", {
        Position = UDim2.new(1, -83, 0.5, -13),
        Size = UDim2.fromOffset(68, 26),
        BackgroundColor3 = Theme.Panel,
        Text = "OFF",
        TextColor3 = Theme.White,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        BorderSizePixel = 0
    }, card)

    Corner(toggle, 8)

    toggle.MouseButton1Click:Connect(function()
        enabled = not enabled
        toggle.Text = enabled and "ON" or "OFF"
        toggle.BackgroundColor3 = enabled and Theme.Purple or Theme.Panel
    end)

    return toggle
end

local function AddButton(parent, title, callback)
    local button = Create("TextButton", {
        Size = UDim2.new(1, -8, 0, 42),
        BackgroundColor3 = Theme.Purple,
        Text = title,
        TextColor3 = Theme.White,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        BorderSizePixel = 0
    }, parent)

    Corner(button, 9)

    button.MouseButton1Click:Connect(callback)
    return button
end

local function AddTab(name, label)
    local button = Create("TextButton", {
        Position = UDim2.fromOffset(9, 43 + (#Buttons * 43)),
        Size = UDim2.fromOffset(147, 36),
        BackgroundColor3 = Theme.Panel,
        Text = label,
        TextColor3 = Theme.Muted,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        BorderSizePixel = 0
    }, Sidebar)

    Corner(button, 8)

    Buttons[name] = button

    button.MouseButton1Click:Connect(function()
        for pageName, page in pairs(Pages) do
            page.Visible = pageName == name
            Buttons[pageName].BackgroundColor3 =
                pageName == name and Theme.Purple or Theme.Panel
            Buttons[pageName].TextColor3 =
                pageName == name and Theme.White or Theme.Muted
        end
    end)
end

-- CREATE PAGES
local dashboard = NewPage("Dashboard")
local sammy = NewPage("Sammy")
local brainrots = NewPage("Brainrots")
local server = NewPage("Server Finder")
local settings = NewPage("Settings")

-- DASHBOARD
AddText(dashboard, "WELCOME TO NOVA", "Your Steal a Brainrot companion hub.")
AddText(dashboard, "PLAYER", Player.Name)
AddText(dashboard, "VERSION", "NOVA v2.0.0")
AddText(dashboard, "STATUS", "UI loaded successfully.")
AddText(dashboard, "MODULES", "Sammy | Brainrots | Server Finder")
AddButton(dashboard, "REFRESH INTERFACE", function()
    print("NOVA interface refreshed")
end)

-- SAMMY
AddText(sammy, "SAMMY AI MODULE", "Riddle and conversation workspace.")
AddText(sammy, "RIDDLE DATABASE", "Local answer database integration pending.")
AddText(sammy, "CONVERSATION MEMORY", "Conversation storage integration pending.")
AddToggle(sammy, "Riddle Assistant", "Enable local assistant interface.")
AddToggle(sammy, "Conversation Notes", "Enable note-taking interface.")

local answerBox = Create("TextBox", {
    Size = UDim2.new(1, -8, 0, 42),
    BackgroundColor3 = Theme.Card,
    PlaceholderText = "Enter a riddle or question...",
    PlaceholderColor3 = Theme.Muted,
    Text = "",
    TextColor3 = Theme.White,
    Font = Enum.Font.Gotham,
    TextSize = 12,
    ClearTextOnFocus = false
}, sammy)

Corner(answerBox, 9)

AddButton(sammy, "SAVE LOCAL NOTE", function()
    print("Note entered:", answerBox.Text)
end)

-- BRAINROTS
AddText(brainrots, "BRAINROT DATABASE", "Search your local reference collection.")
AddText(brainrots, "COLLECTIONS", "Brainrots | Gear | Limited | Bases")

local searchBox = Create("TextBox", {
    Size = UDim2.new(1, -8, 0, 42),
    BackgroundColor3 = Theme.Card,
    PlaceholderText = "Search Brainrot name...",
    PlaceholderColor3 = Theme.Muted,
    Text = "",
    TextColor3 = Theme.White,
    Font = Enum.Font.Gotham,
    TextSize = 12,
    ClearTextOnFocus = false
}, brainrots)

Corner(searchBox, 9)

AddButton(brainrots, "SEARCH DATABASE", function()
    print("Search query:", searchBox.Text)
end)

-- SERVER FINDER
AddText(server, "SERVER FINDER", "Server discovery interface.")
AddText(server, "SERVER STATUS", "Waiting for an authorized data source.")
AddText(server, "SERVER FILTERS", "Configure search preferences.")
AddToggle(server, "Show Public Servers", "Display available public server data.")
AddToggle(server, "Show Player Count", "Display player count when available.")
AddButton(server, "REFRESH SERVER LIST", function()
    print("Server list requires an authorized source.")
end)

-- SETTINGS
AddText(settings, "NOVA SETTINGS", "Customize your interface.")
AddToggle(settings, "Compact Mode", "Interface preference.")
AddToggle(settings, "Animations", "Enable interface animations.")
AddButton(settings, "RESET WINDOW POSITION", function()
    Main.Position = UDim2.new(0.5, -380, 0.5, -245)
end)

-- SIDEBAR TABS
AddTab("Dashboard", "⌂   Dashboard")
AddTab("Sammy", "✦   Sammy AI")
AddTab("Brainrots", "◈   Brainrots")
AddTab("Server Finder", "◎   Server Finder")
AddTab("Settings", "⚙   Settings")

-- INITIAL PAGE
Pages.Dashboard.Visible = true
Buttons.Dashboard.BackgroundColor3 = Theme.Purple
Buttons.Dashboard.TextColor3 = Theme.White

-- UPDATE SCROLL CANVAS
for _, page in pairs(Pages) do
    local layout = page:FindFirstChildOfClass("UIListLayout")
    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.CanvasSize = UDim2.fromOffset(0, layout.AbsoluteContentSize.Y + 10)
    end)
    page.CanvasSize = UDim2.fromOffset(0, layout.AbsoluteContentSize.Y + 10)
end

print("STEAL A BRAINROT NOVA v2.0 LOADED")
'