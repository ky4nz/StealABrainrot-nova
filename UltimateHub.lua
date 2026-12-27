
--[[
    STEAL A BRAINROT NOVA v3.0 FULL
    Delta Executor - Loadstring Edition
    GUI: Dashboard / Sammy / Brainrots / Server Finder / Settings
]]

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local TextChatService = game:GetService("TextChatService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- Remove old Nova GUI
pcall(function()
    PlayerGui:FindFirstChild("NovaHub"):Destroy()
end)

local Theme = {
    Background = Color3.fromRGB(13, 12, 24),
    Panel = Color3.fromRGB(23, 21, 39),
    Panel2 = Color3.fromRGB(31, 29, 50),
    Purple = Color3.fromRGB(145, 75, 255),
    Cyan = Color3.fromRGB(0, 220, 255),
    White = Color3.fromRGB(240, 240, 255),
    Gray = Color3.fromRGB(150, 145, 175),
    Green = Color3.fromRGB(60, 230, 145),
    Red = Color3.fromRGB(255, 75, 100)
}

local GUI = Instance.new("ScreenGui")
GUI.Name = "NovaHub"
GUI.ResetOnSpawn = false
GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
GUI.Parent = PlayerGui

local function Create(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function Corner(obj, radius)
    Create("UICorner", {
        CornerRadius = UDim.new(0, radius or 8)
    }, obj)
end

local function Stroke(obj, color, thickness)
    Create("UIStroke", {
        Color = color or Theme.Purple,
        Thickness = thickness or 1,
        Transparency = 0.25
    }, obj)
end

local Main = Create("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(760, 490),
    Position = UDim2.new(0.5, -380, 0.5, -245),
    BackgroundColor3 = Theme.Background,
    BorderSizePixel = 0
}, GUI)
Corner(Main, 12)
Stroke(Main, Theme.Purple, 1.5)

-- Drag support
local dragging = false
local dragStart, startPos

Main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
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

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- Header
local Header = Create("Frame", {
    Size = UDim2.new(1, 0, 0, 58),
    BackgroundColor3 = Theme.Panel,
    BorderSizePixel = 0
}, Main)
Corner(Header, 12)

Create("TextLabel", {
    Size = UDim2.new(0, 300, 1, 0),
    Position = UDim2.fromOffset(18, 0),
    BackgroundTransparency = 1,
    Text = "NOVA  < v3.0 >",
    TextColor3 = Theme.Cyan,
    Font = Enum.Font.GothamBold,
    TextSize = 21,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

Create("TextLabel", {
    Size = UDim2.new(0, 250, 1, 0),
    Position = UDim2.new(1, -285, 0, 0),
    BackgroundTransparency = 1,
    Text = "STEAL A BRAINROT",
    TextColor3 = Theme.Gray,
    Font = Enum.Font.Gotham,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Right
}, Header)

local Close = Create("TextButton", {
    Size = UDim2.fromOffset(32, 32),
    Position = UDim2.new(1, -43, 0, 13),
    BackgroundColor3 = Theme.Red,
    Text = "X",
    TextColor3 = Theme.White,
    Font = Enum.Font.GothamBold,
    TextSize = 14
}, Header)
Corner(Close, 8)

Close.MouseButton1Click:Connect(function()
    GUI:Destroy()
end)

-- Sidebar
local Sidebar = Create("Frame", {
    Size = UDim2.new(0, 175, 1, -70),
    Position = UDim2.fromOffset(10, 65),
    BackgroundColor3 = Theme.Panel,
    BorderSizePixel = 0
}, Main)
Corner(Sidebar, 10)

local PageArea = Create("Frame", {
    Size = UDim2.new(1, -200, 1, -75),
    Position = UDim2.fromOffset(190, 65),
    BackgroundTransparency = 1
}, Main)

local Pages = {}
local TabButtons = {}

local function NewPage(name)
    local page = Create("ScrollingFrame", {
        Name = name,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Theme.Panel,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Purple,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = false
    }, PageArea)

    Corner(page, 10)

    Create("UIPadding", {
        PaddingTop = UDim.new(0, 15),
        PaddingLeft = UDim.new(0, 15),
        PaddingRight = UDim.new(0, 15),
        PaddingBottom = UDim.new(0, 15)
    }, page)

    Create("UIListLayout", {
        Padding = UDim.new(0, 10),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, page)

    Pages[name] = page
    return page
end

local function Label(parent, text, size, color)
    return Create("TextLabel", {
        Size = UDim2.new(1, 0, 0, size or 32),
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = color or Theme.White,
        Font = Enum.Font.GothamBold,
        TextSize = 16,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = true
    }, parent)
end

local function Card(parent, title, description)
    local card = Create("Frame", {
        Size = UDim2.new(1, -5, 0, 80),
        BackgroundColor3 = Theme.Panel2,
        BorderSizePixel = 0
    }, parent)
    Corner(card, 8)

    Create("TextLabel", {
        Size = UDim2.new(1, -20, 0, 30),
        Position = UDim2.fromOffset(12, 8),
        BackgroundTransparency = 1,
        Text = title,
        TextColor3 = Theme.Cyan,
        Font = Enum.Font.GothamBold,
        TextSize = 15,
        TextXAlignment = Enum.TextXAlignment.Left
    }, card)

    Create("TextLabel", {
        Size = UDim2.new(1, -20, 0, 35),
        Position = UDim2.fromOffset(12, 38),
        BackgroundTransparency = 1,
        Text = description,
        TextColor3 = Theme.Gray,
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left
    }, card)

    return card
end

local function MakeToggle(parent, title, callback)
    local row = Create("Frame", {
        Size = UDim2.new(1, -5, 0, 60),
        BackgroundColor3 = Theme.Panel2,
        BorderSizePixel = 0
    }, parent)
    Corner(row, 8)

    Create("TextLabel", {
        Size = UDim2.new(1, -120, 1, 0),
        Position = UDim2.fromOffset(12, 0),
        BackgroundTransparency = 1,
        Text = title,
        TextColor3 = Theme.White,
        Font = Enum.Font.GothamBold,
        TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left
    }, row)

    local enabled = false

    local button = Create("TextButton", {
        Size = UDim2.fromOffset(90, 34),
        Position = UDim2.new(1, -102, 0.5, -17),
        BackgroundColor3 = Theme.Red,
        Text = "OFF",
        TextColor3 = Theme.White,
        Font = Enum.Font.GothamBold,
        TextSize = 13
    }, row)
    Corner(button, 8)

    button.MouseButton1Click:Connect(function()
        enabled = not enabled
        button.Text = enabled and "ON" or "OFF"
        button.BackgroundColor3 = enabled and Theme.Green or Theme.Red

        if callback then
            callback(enabled)
        end
    end)

    return function()
        return enabled
    end
end

-- Dashboard
local Dashboard = NewPage("Dashboard")
Label(Dashboard, "NOVA DASHBOARD", 35, Theme.Cyan)
Card(Dashboard, "Welcome to NOVA", "Steal A Brainrot Loadstring Hub")
Card(Dashboard, "Executor", "Delta Loadstring Edition")
Card(Dashboard, "User", Player.Name)
Card(Dashboard, "Version", "NOVA v3.0 FULL")
Card(Dashboard, "Status", "GUI loaded successfully")

-- Sammy
local Sammy = NewPage("Sammy")
Label(Sammy, "SAMMY AUTOMATION", 35, Theme.Cyan)
Card(Sammy, "Automatic Riddle Monitor", "Monitors game chat for riddle-related messages. Does not invent answers.")

local AutoRiddle = false
local AutoRedeem = false

MakeToggle(Sammy, "AUTO RIDDLE ON/OFF", function(value)
    AutoRiddle = value
end)

MakeToggle(Sammy, "AUTO REDEEM CODE ON/OFF", function(value)
    AutoRedeem = value
end)

-- Brainrots
local Brainrots = NewPage("Brainrots")
Label(Brainrots, "BRAINROTS", 35, Theme.Cyan)
Card(Brainrots, "Brainrot Search", "Search interface. No fake value database is included.")

local SearchBox = Create("TextBox", {
    Size = UDim2.new(1, -5, 0, 42),
    BackgroundColor3 = Theme.Panel2,
    TextColor3 = Theme.White,
    PlaceholderText = "Search Brainrot name...",
    PlaceholderColor3 = Theme.Gray,
    Text = "",
    Font = Enum.Font.Gotham,
    TextSize = 14,
    ClearTextOnFocus = false
}, Brainrots)
Corner(SearchBox, 8)

local SearchResult = Card(Brainrots, "Search Result", "Enter a name to search your text.")
SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
    SearchResult:FindFirstChildWhichIsA("TextLabel", true).Text =
        "Search: " .. SearchBox.Text
end)

-- Server Finder
local ServerFinder = NewPage("Server Finder")
Label(ServerFinder, "SERVER FINDER", 35, Theme.Cyan)
Card(ServerFinder, "Server Finder", "A public server list requires a supported server API.")
Card(ServerFinder, "Current Server", "Job ID: " .. tostring(game.JobId))
Card(ServerFinder, "Players", #Players:GetPlayers() .. " players in this server")
Card(ServerFinder, "Notice", "No fabricated server results are shown.")

-- Settings
local Settings = NewPage("Settings")
Label(Settings, "SETTINGS", 35, Theme.Cyan)

MakeToggle(Settings, "Compact Mode", function(value)
    Main.Size = value and UDim2.fromOffset(620, 420)
        or UDim2.fromOffset(760, 490)
end)

MakeToggle(Settings, "Animations", function(value)
    -- UI animation preference state
end)

local ResetButton = Create("TextButton", {
    Size = UDim2.new(1, -5, 0, 45),
    BackgroundColor3 = Theme.Purple,
    Text = "RESET WINDOW POSITION",
    TextColor3 = Theme.White,
    Font = Enum.Font.GothamBold,
    TextSize = 13
}, Settings)
Corner(ResetButton, 8)

ResetButton.MouseButton1Click:Connect(function()
    Main.Position = UDim2.new(0.5, -380, 0.5, -245)
end)

-- Tabs
local TabNames = {
    "Dashboard",
    "Sammy",
    "Brainrots",
    "Server Finder",
    "Settings"
}

local function ShowPage(name)
    for pageName, page in pairs(Pages) do
        page.Visible = pageName == name
    end

    for tabName, button in pairs(TabButtons) do
        button.BackgroundColor3 = tabName == name
            and Theme.Purple or Theme.Panel2
    end
end

for i, name in ipairs(TabNames) do
    local button = Create("TextButton", {
        Size = UDim2.new(1, -18, 0, 43),
        Position = UDim2.fromOffset(9, 12 + (i - 1) * 52),
        BackgroundColor3 = Theme.Panel2,
        Text = name,
        TextColor3 = Theme.White,
        Font = Enum.Font.GothamBold,
        TextSize = 13
    }, Sidebar)

    Corner(button, 8)
    TabButtons[name] = button

    button.MouseButton1Click:Connect(function()
        ShowPage(name)
    end)
end

ShowPage("Dashboard")

-- Chat monitor
local function ProcessMessage(message)
    if typeof(message) ~= "string" then
        return
    end

    local lower = string.lower(message)

    if AutoRiddle then
        if string.find(lower, "riddle", 1, true)
        or string.find(lower, "question", 1, true)
        or string.find(lower, "answer", 1, true) then
            warn("[NOVA SAMMY] Riddle message detected:", message)
        end
    end

    if AutoRedeem then
        if string.find(lower, "redeem", 1, true)
        or string.find(lower, "code", 1, true)
        or string.find(lower, "gift", 1, true) then
            warn("[NOVA SAMMY] Possible code announcement:", message)
        end
    end
end

local ChatConnected = false

pcall(function()
    TextChatService.MessageReceived:Connect(function(message)
        if message.Text then
            ProcessMessage(message.Text)
        end
    end)
    ChatConnected = true
end)

if not ChatConnected then
    pcall(function()
        Player.Chatted:Connect(ProcessMessage)
        ChatConnected = true
    end)
end

print("NOVA v3.0 FULL loaded.")
print("Chat monitor available:", ChatConnected)

