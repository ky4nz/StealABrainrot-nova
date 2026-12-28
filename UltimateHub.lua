
--[[
    ULTIMATEHUB NOVA
    Loadstring Edition
    Dynamic Scanner / ESP / GUI
]]

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

pcall(function()
    PlayerGui:FindFirstChild("NovaHub"):Destroy()
end)

local Theme = {
    bg = Color3.fromRGB(12, 12, 23),
    panel = Color3.fromRGB(24, 22, 42),
    card = Color3.fromRGB(34, 31, 56),
    purple = Color3.fromRGB(151, 80, 255),
    cyan = Color3.fromRGB(0, 220, 255),
    white = Color3.fromRGB(245,245,255),
    gray = Color3.fromRGB(155,155,175),
    green = Color3.fromRGB(50,220,130),
    red = Color3.fromRGB(240,75,90)
}

local function New(class, props, parent)
    local obj = Instance.new(class)
    for k,v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function Round(obj, radius)
    New("UICorner", {
        CornerRadius = UDim.new(0,radius or 8)
    },obj)
end

-- LOADING SCREEN

local Loading = New("ScreenGui", {
    Name = "NovaLoading",
    ResetOnSpawn = false
},PlayerGui)

local LoadFrame = New("Frame", {
    Size = UDim2.fromOffset(350,120),
    Position = UDim2.new(.5,-175,.5,-60),
    BackgroundColor3 = Theme.bg
},Loading)
Round(LoadFrame,12)

New("TextLabel", {
    Size = UDim2.new(1,0,0,45),
    BackgroundTransparency = 1,
    Text = "NOVA LOADING",
    TextColor3 = Theme.cyan,
    Font = Enum.Font.GothamBold,
    TextSize = 22
},LoadFrame)

local Progress = New("Frame", {
    Size = UDim2.new(.85,0,0,12),
    Position = UDim2.new(.075,0,.62,0),
    BackgroundColor3 = Theme.card
},LoadFrame)
Round(Progress,8)

local Fill = New("Frame", {
    Size = UDim2.new(.5,0,1,0),
    BackgroundColor3 = Theme.purple
},Progress)
Round(Fill,8)

local Percent = New("TextLabel", {
    Size = UDim2.new(1,0,0,25),
    Position = UDim2.new(0,0,.77,0),
    BackgroundTransparency = 1,
    Text = "50%",
    TextColor3 = Theme.white,
    Font = Enum.Font.GothamBold,
    TextSize = 13
},LoadFrame)

for i = 50,100,5 do
    Fill.Size = UDim2.new(i/100,0,1,0)
    Percent.Text = i.."%"
    task.wait(.04)
end

Loading:Destroy()

-- MAIN GUI

local GUI = New("ScreenGui", {
    Name = "NovaHub",
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
},PlayerGui)

local Main = New("Frame", {
    Size = UDim2.fromOffset(750,480),
    Position = UDim2.new(.5,-375,.5,-240),
    BackgroundColor3 = Theme.bg,
    BorderSizePixel = 0
},GUI)
Round(Main,12)

New("UIStroke", {
    Color = Theme.purple,
    Thickness = 1.5
},Main)

-- HEADER

local Header = New("Frame", {
    Size = UDim2.new(1,0,0,55),
    BackgroundColor3 = Theme.panel,
    BorderSizePixel = 0
},Main)
Round(Header,12)

New("TextLabel", {
    Size = UDim2.new(0,260,1,0),
    Position = UDim2.fromOffset(16,0),
    BackgroundTransparency = 1,
    Text = "NOVA  /  STEAL A BRAINROT",
    TextColor3 = Theme.cyan,
    Font = Enum.Font.GothamBold,
    TextSize = 17,
    TextXAlignment = Enum.TextXAlignment.Left
},Header)

local Minimize = New("TextButton", {
    Size = UDim2.fromOffset(35,30),
    Position = UDim2.new(1,-82,0,12),
    BackgroundColor3 = Theme.purple,
    Text = "-",
    TextColor3 = Theme.white,
    Font = Enum.Font.GothamBold,
    TextSize = 20
},Header)
Round(Minimize,7)

local Close = New("TextButton", {
    Size = UDim2.fromOffset(35,30),
    Position = UDim2.new(1,-42,0,12),
    BackgroundColor3 = Theme.red,
    Text = "X",
    TextColor3 = Theme.white,
    Font = Enum.Font.GothamBold,
    TextSize = 14
},Header)
Round(Close,7)

-- DRAG FIX

local dragging = false
local dragStart
local startPosition
local dragInput

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

UIS.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

local minimized = false
local oldSize = Main.Size

Minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        oldSize = Main.Size
        Main.Size = UDim2.fromOffset(750,55)
        Minimize.Text = "+"
    else
        Main.Size = oldSize
        Minimize.Text = "-"
    end
end)

Close.MouseButton1Click:Connect(function()
    GUI:Destroy()
end)

-- SIDEBAR

local Sidebar = New("Frame", {
    Size = UDim2.new(0,165,1,-65),
    Position = UDim2.fromOffset(10,60),
    BackgroundColor3 = Theme.panel
},Main)
Round(Sidebar,9)

local Content = New("Frame", {
    Size = UDim2.new(1,-185,1,-65),
    Position = UDim2.fromOffset(180,60),
    BackgroundTransparency = 1
},Main)

local Pages = {}
local Tabs = {}

local function CreatePage(name)
    local page = New("ScrollingFrame", {
        Name = name,
        Size = UDim2.fromScale(1,1),
        BackgroundColor3 = Theme.panel,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.purple,
        CanvasSize = UDim2.new(0,0,0,0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = false
    },Content)
    Round(page,9)

    New("UIPadding", {
        PaddingTop = UDim.new(0,12),
        PaddingLeft = UDim.new(0,12),
        PaddingRight = UDim.new(0,12)
    },page)

    New("UIListLayout", {
        Padding = UDim.new(0,9),
        SortOrder = Enum.SortOrder.LayoutOrder
    },page)

    Pages[name] = page
    return page
end

local function Label(parent,text,height,color)
    return New("TextLabel", {
        Size = UDim2.new(1,0,0,height or 35),
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = color or Theme.white,
        Font = Enum.Font.GothamBold,
        TextSize = 15,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = true
    },parent)
end

local function Button(parent,text,callback)
    local b = New("TextButton", {
        Size = UDim2.new(1,0,0,40),
        BackgroundColor3 = Theme.card,
        Text = text,
        TextColor3 = Theme.white,
        Font = Enum.Font.GothamBold,
        TextSize = 13
    },parent)
    Round(b,7)
    b.MouseButton1Click:Connect(callback)
    return b
end

local function Toggle(parent,title,callback)
    local enabled = false
    local b = New("TextButton", {
        Size = UDim2.new(1,0,0,42),
        BackgroundColor3 = Theme.red,
        Text = title.."  [ OFF ]",
        TextColor3 = Theme.white,
        Font = Enum.Font.GothamBold,
        TextSize = 13
    },parent)
    Round(b,7)

    b.MouseButton1Click:Connect(function()
        enabled = not enabled
        b.Text = title..(enabled and "  [ ON ]" or "  [ OFF ]")
        b.BackgroundColor3 = enabled and Theme.green or Theme.red
        callback(enabled)
    end)
    return function() return enabled end
end

-- DASHBOARD

local Dashboard = CreatePage("Dashboard")
Label(Dashboard,"NOVA DASHBOARD",35,Theme.cyan)
Label(Dashboard,"STEAL A BRAINROT  |  LOADSTRING EDITION",25)
Label(Dashboard,"Dynamic client-side scanner and visual tools.",40,Theme.gray)

-- BRAINROT SCANNER

local Brainrots = CreatePage("Brainrots")
Label(Brainrots,"LIVE BRAINROT SCANNER",35,Theme.cyan)

local ScanStatus = Label(Brainrots,"Scanner: waiting",30,Theme.gray)
local ObjectList = New("Frame", {
    Size = UDim2.new(1,0,0,10),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1
},Brainrots)

New("UIListLayout", {
    Padding = UDim.new(0,5)
},ObjectList)

local ESPEnabled = false
local Detected = {}
local Highlights = {}

local function ClearList()
    for _,v in ipairs(ObjectList:GetChildren()) do
        if v:IsA("TextLabel") then v:Destroy() end
    end
end

local function GetRoot()
    local char = Player.Character
    return char and char:FindFirstChild("HumanoidRootPart")
end

local function FindPart(model)
    if model:IsA("BasePart") then return model end
    if model:IsA("Model") then
        return model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart",true)
    end
end

local function IsCandidate(obj)
    if not (obj:IsA("Model") or obj:IsA("BasePart")) then
        return false
    end

    local part = FindPart(obj)
    if not part then return false end
    if Player.Character and obj:IsDescendantOf(Player.Character) then
        return false
    end
    return true
end

local function RemoveHighlights()
    for obj,h in pairs(Highlights) do
        if h then h:Destroy() end
        Highlights[obj] = nil
    end
end

local function Scan()
    local root = GetRoot()
    if not root then return end

    local found = {}
    for _,obj in ipairs(workspace:GetDescendants()) do
        if IsCandidate(obj) then
            local part = FindPart(obj)
            local distance = (part.Position-root.Position).Magnitude

            if distance <= 100 then
                table.insert(found,{
                    object = obj,
                    distance = distance,
                    part = part
                })
            end
        end
    end

    table.sort(found,function(a,b)
        return a.distance < b.distance
    end)

    Detected = found
    ClearList()

    for i,item in ipairs(found) do
        if i > 30 then break end

        local label = New("TextLabel", {
            Size = UDim2.new(1,0,0,25),
            BackgroundColor3 = Theme.card,
            Text = item.object.Name.."  |  "..math.floor(item.distance).." studs",
            TextColor3 = Theme.white,
            Font = Enum.Font.Gotham,
            TextSize = 11
        },ObjectList)
        Round(label,5)

        if ESPEnabled and not Highlights[item.object] then
            local h = Instance.new("Highlight")
            h.FillColor = Theme.purple
            h.OutlineColor = Theme.cyan
            h.Adornee = item.object
            h.Parent = GUI
            Highlights[item.object] = h
        end
    end

    ScanStatus.Text = "Detected: "..#found.." objects within 100 studs"
end

Toggle(Brainrots,"ESP HIGHLIGHT",function(value)
    ESPEnabled = value
    if not value then RemoveHighlights() end
    Scan()
end)

Button(Brainrots,"SCAN NOW",Scan)

-- SETTINGS

local Settings = CreatePage("Settings")
Label(Settings,"SETTINGS",35,Theme.cyan)

local AutoBuyMonitor = false
local MaxDistance = 35

Toggle(Settings,"AUTO BUY MONITOR",function(value)
    AutoBuyMonitor = value
end)

Label(Settings,"Auto Buy monitor watches nearby purchase prompts.",35,Theme.gray)

local DistanceLabel = Label(Settings,"Detection range: 35 studs",25)
local DistanceButton = Button(Settings,"CHANGE RANGE",function()
    MaxDistance = MaxDistance == 35 and 60 or 35
    DistanceLabel.Text = "Detection range: "..MaxDistance.." studs"
end)

local PromptStatus = Label(Settings,"Purchase prompt: waiting",35,Theme.gray)

local function CheckPrompts()
    local root = GetRoot()
    if not root then return end

    local nearest = nil
    local nearestDistance = math.huge

    for _,obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("ProximityPrompt") and obj.Enabled then
            local parent = obj.Parent
            local part = parent and (
                parent:IsA("BasePart") and parent
                or parent:FindFirstChildWhichIsA("BasePart",true)
            )

            if part then
                local d = (part.Position-root.Position).Magnitude
                if d <= MaxDistance and d < nearestDistance then
                    nearest = obj
                    nearestDistance = d
                end
            end
        end
    end

    if nearest then
        PromptStatus.Text = "Nearest: "..nearest.ActionText..
            " | "..math.floor(nearestDistance).." studs"
    else
        PromptStatus.Text = "No purchase prompt nearby"
    end
end

-- SAMMY

local Sammy = CreatePage("Sammy")
Label(Sammy,"SAMMY",35,Theme.cyan)

local RiddleMonitor = false
local RedeemMonitor = false

Toggle(Sammy,"AUTO RIDDLE MONITOR",function(v)
    RiddleMonitor = v
end)

Toggle(Sammy,"AUTO REDEEM MONITOR",function(v)
    RedeemMonitor = v
end)

Label(Sammy,
    "Monitors visible game chat. Does not fabricate answers or redeem codes.",
    45,Theme.gray)

local ChatStatus = Label(Sammy,"Chat monitor initializing...",35,Theme.gray)

local function ProcessChat(message)
    local text = string.lower(message)
    if RiddleMonitor and (
        string.find(text,"riddle",1,true)
        or string.find(text,"sammy",1,true)
    ) then
        warn("[NOVA] Possible Sammy riddle:",message)
    end

    if RedeemMonitor and (
        string.find(text,"code",1,true)
        or string.find(text,"redeem",1,true)
    ) then
        warn("[NOVA] Possible redeem announcement:",message)
    end
end

local chatOK = pcall(function()
    game:GetService("TextChatService").MessageReceived:Connect(function(msg)
        ProcessChat(msg.Text)
    end)
end)

if not chatOK then
    pcall(function()
        Player.Chatted:Connect(ProcessChat)
    end)
end

ChatStatus.Text = chatOK and "Chat monitor connected" or "Legacy chat fallback attempted"

-- SERVER

local Server = CreatePage("Server Finder")
Label(Server,"SERVER INFORMATION",35,Theme.cyan)
Label(Server,"Job ID: "..game.JobId,50,Theme.gray)
Label(Server,"Players: "..#Players:GetPlayers(),30,Theme.gray)

-- NAVIGATION

local names = {
    "Dashboard",
    "Brainrots",
    "Sammy",
    "Server Finder",
    "Settings"
}

local function ShowPage(name)
    for n,p in pairs(Pages) do
        p.Visible = n == name
    end
    for n,b in pairs(Tabs) do
        b.BackgroundColor3 = n == name and Theme.purple or Theme.card
    end
end

for i,name in ipairs(names) do
    local b = New("TextButton", {
        Size = UDim2.new(1,-16,0,42),
        Position = UDim2.fromOffset(8,8+(i-1)*49),
        BackgroundColor3 = Theme.card,
        Text = name,
        TextColor3 = Theme.white,
        Font = Enum.Font.GothamBold,
        TextSize = 12
    },Sidebar)
    Round(b,7)
    Tabs[name] = b
    b.MouseButton1Click:Connect(function()
        ShowPage(name)
    end)
end

ShowPage("Dashboard")

-- LIVE SCANNER LOOP

task.spawn(function()
    while GUI.Parent do
        pcall(Scan)
        pcall(CheckPrompts)
        task.wait(2)
    end
end)

print("NOVA initialized.")
