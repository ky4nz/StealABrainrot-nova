
--[[
    STEAL A BRAINROT - NOVA HUB
    Combined GUI + Visual Monitor + Feature Framework
    Version 5.0
]]

repeat task.wait() until game:IsLoaded()

--==================================================
-- SERVICES
--==================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local TextChatService = game:GetService("TextChatService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

--==================================================
-- CLEANUP
--==================================================

for _, name in ipairs({"NovaHub", "NovaLoading"}) do
    local old = PlayerGui:FindFirstChild(name)
    if old then old:Destroy() end
end

--==================================================
-- THEME
--==================================================

local Theme = {
    bg = Color3.fromRGB(12,12,23),
    panel = Color3.fromRGB(24,22,42),
    card = Color3.fromRGB(36,32,58),
    purple = Color3.fromRGB(151,80,255),
    cyan = Color3.fromRGB(0,220,255),
    white = Color3.fromRGB(245,245,255),
    gray = Color3.fromRGB(155,155,175),
    green = Color3.fromRGB(50,220,130),
    red = Color3.fromRGB(240,75,90),
    yellow = Color3.fromRGB(255,190,65)
}

--==================================================
-- FRAMEWORK / CONFIG
--==================================================

local NOVA = {
    Version = "5.0",
    Config = {
        BrainrotESP = false,
        ObjectESP = false,
        BaseESP = false,
        DisplayNameESP = false,
        InstantGrab = false,
        AutoSteal = false,
        AutoBuy = false,
        AutoGear = false,
        ServerFinder = false
    },
    Status = {},
    Settings = {
        ScanRange = 100,
        GrabRange = 12,
        BuyRange = 35,
        BaseTransparency = 0.5,
        ESPDistance = 500
    },
    BrainrotDatabase = {}
}

local function SetStatus(name, value)
    NOVA.Status[name] = value
end

local function Placeholder(name, reason)
    SetStatus(name, "UNAVAILABLE: " .. reason)
end

--==================================================
-- HELPERS
--==================================================

local function New(class, props, parent)
    local obj = Instance.new(class)

    for k,v in pairs(props or {}) do
        obj[k] = v
    end

    obj.Parent = parent
    return obj
end

local function Round(obj, radius)
    New("UICorner", {
        CornerRadius = UDim.new(0, radius or 8)
    }, obj)
end

local function Stroke(obj, color)
    New("UIStroke", {
        Color = color or Theme.purple,
        Thickness = 1
    }, obj)
end

local function GetRoot()
    local char = Player.Character
    return char and char:FindFirstChild("HumanoidRootPart")
end

local function GetHumanoid()
    local char = Player.Character
    return char and char:FindFirstChildOfClass("Humanoid")
end

local function GetPart(obj)
    if not obj then return nil end

    if obj:IsA("BasePart") then
        return obj
    end

    if obj:IsA("Model") then
        return obj.PrimaryPart
            or obj:FindFirstChildWhichIsA("BasePart", true)
    end

    return nil
end

local function IsPlayerCharacter(obj)
    for _, p in ipairs(Players:GetPlayers()) do
        if p.Character and obj:IsDescendantOf(p.Character) then
            return true
        end
    end
    return false
end

local function GetAttribute(obj, names)
    for _, name in ipairs(names) do
        local value = obj:GetAttribute(name)

        if value ~= nil then
            return value
        end
    end

    return nil
end

local function FormatValue(value)
    if value == nil then return "Unknown" end
    return tostring(value)
end

--==================================================
-- LOADING SCREEN
--==================================================

local Loading = New("ScreenGui", {
    Name = "NovaLoading",
    ResetOnSpawn = false
}, PlayerGui)

local LoadFrame = New("Frame", {
    Size = UDim2.fromOffset(360,145),
    Position = UDim2.new(.5,-180,.5,-72),
    BackgroundColor3 = Theme.bg,
    BorderSizePixel = 0
}, Loading)

Round(LoadFrame,12)
Stroke(LoadFrame,Theme.purple)

New("TextLabel", {
    Size = UDim2.new(1,0,0,45),
    BackgroundTransparency = 1,
    Text = "NOVA HUB",
    TextColor3 = Theme.cyan,
    Font = Enum.Font.GothamBold,
    TextSize = 25
},LoadFrame)

New("TextLabel", {
    Size = UDim2.new(1,0,0,25),
    Position = UDim2.fromOffset(0,40),
    BackgroundTransparency = 1,
    Text = "STEAL A BRAINROT",
    TextColor3 = Theme.white,
    Font = Enum.Font.Gotham,
    TextSize = 12
},LoadFrame)

local Progress = New("Frame", {
    Size = UDim2.new(.86,0,0,12),
    Position = UDim2.new(.07,0,.68,0),
    BackgroundColor3 = Theme.card
},LoadFrame)

Round(Progress,8)

local Fill = New("Frame", {
    Size = UDim2.new(0,0,1,0),
    BackgroundColor3 = Theme.cyan
},Progress)

Round(Fill,8)

local Percent = New("TextLabel", {
    Size = UDim2.new(1,0,0,20),
    Position = UDim2.new(0,0,.82,0),
    BackgroundTransparency = 1,
    Text = "0%",
    TextColor3 = Theme.white,
    Font = Enum.Font.GothamBold,
    TextSize = 12
},LoadFrame)

for i = 0,100,5 do
    Fill.Size = UDim2.new(i/100,0,1,0)
    Percent.Text = i.."%"
    task.wait(.02)
end

Loading:Destroy()

--==================================================
-- MAIN GUI
--==================================================

local GUI = New("ScreenGui", {
    Name = "NovaHub",
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
},PlayerGui)

local Main = New("Frame", {
    Size = UDim2.fromOffset(760,500),
    Position = UDim2.new(.5,-380,.5,-250),
    BackgroundColor3 = Theme.bg,
    BorderSizePixel = 0,
    ClipsDescendants = true
},GUI)

Round(Main,12)
Stroke(Main,Theme.purple)

local Header = New("Frame", {
    Size = UDim2.new(1,0,0,52),
    BackgroundColor3 = Theme.panel,
    BorderSizePixel = 0
},Main)

New("TextLabel", {
    Size = UDim2.new(0,350,1,0),
    Position = UDim2.fromOffset(15,0),
    BackgroundTransparency = 1,
    Text = "NOVA / STEAL A BRAINROT",
    TextColor3 = Theme.cyan,
    Font = Enum.Font.GothamBold,
    TextSize = 17,
    TextXAlignment = Enum.TextXAlignment.Left
},Header)

local Minimize = New("TextButton", {
    Size = UDim2.fromOffset(34,30),
    Position = UDim2.new(1,-78,0,11),
    BackgroundColor3 = Theme.purple,
    Text = "-",
    TextColor3 = Theme.white,
    Font = Enum.Font.GothamBold,
    TextSize = 19
},Header)

Round(Minimize,7)

local Close = New("TextButton", {
    Size = UDim2.fromOffset(34,30),
    Position = UDim2.new(1,-39,0,11),
    BackgroundColor3 = Theme.red,
    Text = "X",
    TextColor3 = Theme.white,
    Font = Enum.Font.GothamBold,
    TextSize = 13
},Header)

Round(Close,7)

--==================================================
-- DRAG
--==================================================

local dragging = false
local dragStart
local startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart

        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

--==================================================
-- MINIMIZE / CLOSE
--==================================================

local minimized = false
local normalSize = UDim2.fromOffset(760,500)

Minimize.MouseButton1Click:Connect(function()
    minimized = not minimized

    Main.Size = minimized
        and UDim2.fromOffset(760,52)
        or normalSize

    Minimize.Text = minimized and "+" or "-"
end)

--==================================================
-- LAYOUT
--==================================================

local Sidebar = New("ScrollingFrame", {
    Size = UDim2.new(0,165,1,-62),
    Position = UDim2.fromOffset(8,56),
    BackgroundColor3 = Theme.panel,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = Theme.purple,
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    CanvasSize = UDim2.new(0,0,0,0)
},Main)

Round(Sidebar,9)

New("UIPadding", {
    PaddingTop = UDim.new(0,6),
    PaddingBottom = UDim.new(0,6),
    PaddingLeft = UDim.new(0,6),
    PaddingRight = UDim.new(0,6)
},Sidebar)

New("UIListLayout", {
    Padding = UDim.new(0,5),
    SortOrder = Enum.SortOrder.LayoutOrder
},Sidebar)

local Content = New("Frame", {
    Size = UDim2.new(1,-185,1,-62),
    Position = UDim2.fromOffset(178,56),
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
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.new(0,0,0,0),
        Visible = false
    },Content)

    Round(page,9)

    New("UIPadding", {
        PaddingTop = UDim.new(0,12),
        PaddingBottom = UDim.new(0,12),
        PaddingLeft = UDim.new(0,12),
        PaddingRight = UDim.new(0,12)
    },page)

    New("UIListLayout", {
        Padding = UDim.new(0,8),
        SortOrder = Enum.SortOrder.LayoutOrder
    },page)

    Pages[name] = page
    return page
end

local function Label(parent,text,height,color)
    return New("TextLabel", {
        Size = UDim2.new(1,0,0,height or 32),
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = color or Theme.white,
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left
    },parent)
end

local function Button(parent,text,callback)
    local b = New("TextButton", {
        Size = UDim2.new(1,0,0,38),
        BackgroundColor3 = Theme.card,
        Text = text,
        TextColor3 = Theme.white,
        Font = Enum.Font.GothamBold,
        TextSize = 12
    },parent)

    Round(b,7)

    b.MouseButton1Click:Connect(function()
        if callback then callback() end
    end)

    return b
end

local function Toggle(parent,title,default,callback)
    local enabled = default == true

    local b = New("TextButton", {
        Size = UDim2.new(1,0,0,40),
        BackgroundColor3 = enabled and Theme.green or Theme.red,
        Text = title .. (enabled and " [ ON ]" or " [ OFF ]"),
        TextColor3 = Theme.white,
        Font = Enum.Font.GothamBold,
        TextSize = 12
    },parent)

    Round(b,7)

    b.MouseButton1Click:Connect(function()
        enabled = not enabled

        b.Text = title .. (enabled and " [ ON ]" or " [ OFF ]")
        b.BackgroundColor3 = enabled and Theme.green or Theme.red

        if callback then callback(enabled) end
    end)

    return function()
        return enabled
    end
end

local function ShowPage(name)
    for pageName,page in pairs(Pages) do
        page.Visible = pageName == name
    end

    for tabName,tab in pairs(Tabs) do
        tab.BackgroundColor3 =
            tabName == name and Theme.purple or Theme.card
    end
end

--==================================================
-- DASHBOARD
--==================================================

local Dashboard = CreatePage("Dashboard")

Label(Dashboard,"NOVA DASHBOARD",35,Theme.cyan)
Label(Dashboard,"STEAL A BRAINROT | VERSION 5.0",25)
Label(Dashboard,"Visual tools and game object monitor.",35,Theme.gray)

local PlayerCount = Label(Dashboard,"Players: 0",25)
local DashboardStatus = Label(Dashboard,"NOVA: Running",25,Theme.green)
local ServerJob = Label(Dashboard,"Job ID: "..game.JobId,55,Theme.gray)

Label(Dashboard,
    "Features requiring unavailable game data are shown as unavailable, not simulated.",
    55,Theme.yellow
)

--==================================================
-- BRAINROT SCANNER
--==================================================

local Brainrots = CreatePage("Brainrots")

Label(Brainrots,"BRAINROT SCANNER",35,Theme.cyan)

local ScanStatus = Label(Brainrots,"Scanner: Waiting",30,Theme.gray)

local ObjectList = New("Frame", {
    Size = UDim2.new(1,0,0,10),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1
},Brainrots)

New("UIListLayout", {
    Padding = UDim.new(0,5),
    SortOrder = Enum.SortOrder.LayoutOrder
},ObjectList)

local Detected = {}
local SelectedTarget = nil
local TargetHighlight = nil
local ObjectHighlights = {}

local function ClearObjectList()
    for _,child in ipairs(ObjectList:GetChildren()) do
        if child:IsA("TextLabel") or child:IsA("TextButton") then
            child:Destroy()
        end
    end
end

local function ClearObjectHighlights()
    for obj,h in pairs(ObjectHighlights) do
        if h then h:Destroy() end
        ObjectHighlights[obj] = nil
    end
end

local function GetBrainrotInfo(obj)
    local name = GetAttribute(obj,{"BrainrotName","DisplayName","ItemName"})
    local rarity = GetAttribute(obj,{"Rarity","Tier"})
    local income = GetAttribute(obj,{"Income","MoneyPerSecond","CashPerSecond"})
    local mutation = GetAttribute(obj,{"Mutation","Mutations"})
    local trait = GetAttribute(obj,{"Trait","Traits"})

    return {
        Name = name or obj.Name,
        Rarity = FormatValue(rarity),
        Income = FormatValue(income),
        Mutation = FormatValue(mutation),
        Traits = FormatValue(trait)
    }
end

local function ScanObjects()
    local root = GetRoot()
    if not root then return end

    local found = {}
    local checked = 0

    for _,obj in ipairs(Workspace:GetDescendants()) do
        checked += 1
        if checked > 6000 then break end

        if obj:IsA("Model")
        and obj.Parent
        and not IsPlayerCharacter(obj) then

            local part = GetPart(obj)

            if part then
                local distance = (part.Position-root.Position).Magnitude

                if distance <= NOVA.Settings.ScanRange then
                    local info = GetBrainrotInfo(obj)

                    table.insert(found,{
                        object = obj,
                        part = part,
                        distance = distance,
                        info = info
                    })
                end
            end
        end
    end

    table.sort(found,function(a,b)
        return a.distance < b.distance
    end)

    Detected = found
    ClearObjectList()

    for i,item in ipairs(found) do
        if i > 50 then break end

        local info = item.info

        local text = string.format(
            "%s | %s | %s | %s | %d studs",
            info.Name,
            info.Rarity,
            info.Mutation,
            info.Income,
            math.floor(item.distance)
        )

        local b = Button(ObjectList,text,function()
            SelectedTarget = item.object

            if TargetHighlight then
                TargetHighlight:Destroy()
            end

            TargetHighlight = Instance.new("Highlight")
            TargetHighlight.Adornee = item.object
            TargetHighlight.FillColor = Theme.purple
            TargetHighlight.OutlineColor = Theme.cyan
            TargetHighlight.Parent = GUI
        end)

        b.TextSize = 10
    end

    ScanStatus.Text = "Nearby models: "..#found
        .." | Workspace objects checked: "..checked
end

Toggle(Brainrots,"OBJECT ESP",false,function(enabled)
    NOVA.Config.ObjectESP = enabled

    if not enabled then
        ClearObjectHighlights()
    end
end)

Button(Brainrots,"SCAN NOW",ScanObjects)

Label(Brainrots,
    "Name, rarity, mutation, income and trait are read only when exposed by game metadata. Unknown values are not guessed.",
    65,Theme.yellow
)

--==================================================
-- BRAINROT ESP
--==================================================

local BrainrotESP = CreatePage("Brainrot ESP")

Label(BrainrotESP,"BRAINROT NAME TAG / ESP",35,Theme.cyan)

local BrainrotESPStatus = Label(
    BrainrotESP,"Brainrot ESP: OFF",30,Theme.gray
)

local BrainrotTagEnabled = false
local BrainrotTags = {}

local function ClearBrainrotTags()
    for obj,tag in pairs(BrainrotTags) do
        if tag then tag:Destroy() end
        BrainrotTags[obj] = nil
    end
end

local function RefreshBrainrotTags()
    ClearBrainrotTags()

    if not BrainrotTagEnabled then return end

    for _,item in ipairs(Detected) do
        local obj = item.object
        local part = GetPart(obj)

        if obj.Parent and part then
            local info = item.info

            local tag = Instance.new("BillboardGui")
            tag.Name = "NovaBrainrotTag"
            tag.Size = UDim2.fromOffset(230,65)
            tag.StudsOffset = Vector3.new(0,3,0)
            tag.AlwaysOnTop = true
            tag.Adornee = part

            local text = Instance.new("TextLabel")
            text.Size = UDim2.fromScale(1,1)
            text.BackgroundTransparency = 0.25
            text.BackgroundColor3 = Theme.bg
            text.TextColor3 = Theme.cyan
            text.TextStrokeTransparency = 0.3
            text.Font = Enum.Font.GothamBold
            text.TextSize = 11
            text.TextWrapped = true

            text.Text = info.Name
                .."\n"..info.Rarity
                .." | "..info.Income
                .."\n"..info.Mutation
                .." | "..info.Traits

            text.Parent = tag
            Round(text,5)
            tag.Parent = GUI

            BrainrotTags[obj] = tag
        end
    end
end

Toggle(BrainrotESP,"BRAINROT NAME TAG",false,function(enabled)
    BrainrotTagEnabled = enabled
    NOVA.Config.BrainrotESP = enabled

    BrainrotESPStatus.Text = enabled
        and "Brainrot ESP: ON"
        or "Brainrot ESP: OFF"

    RefreshBrainrotTags()
end)

Button(BrainrotESP,"REFRESH BRAINROT TAGS",function()
    ScanObjects()
    RefreshBrainrotTags()
end)

Label(BrainrotESP,
    "This visual tag uses detected metadata. It cannot identify hidden server-only values.",
    50,Theme.yellow
)

--==================================================
-- GRAB PANEL
--==================================================

local Grab = CreatePage("Grab")

Label(Grab,"INSTANT GRAB / AUTO STEAL",35,Theme.cyan)

local InstantGrabStatus = Label(
    Grab,"Instant Grab: UNAVAILABLE",30,Theme.gray
)

local AutoStealStatus = Label(
    Grab,"Auto Steal: UNAVAILABLE",30,Theme.gray
)

local GrabTarget = Label(Grab,"Nearby candidate: None",35,Theme.white)

Toggle(Grab,"INSTANT GRAB MONITOR",false,function(enabled)
    NOVA.Config.InstantGrab = enabled

    InstantGrabStatus.Text = enabled
        and "Instant Grab monitor: ON"
        or "Instant Grab monitor: OFF"
end)

Toggle(Grab,"AUTO STEAL MONITOR",false,function(enabled)
    NOVA.Config.AutoSteal = enabled

    AutoStealStatus.Text = enabled
        and "Auto Steal monitor: ON"
        or "Auto Steal monitor: OFF"
end)

Label(Grab,
    "This panel can monitor nearby candidates. It does not force grabs, move another player's Brainrot, or bypass game ownership protections.",
    75,Theme.yellow
)

--==================================================
-- AUTO BUY
--==================================================

local AutoBuy = CreatePage("Auto Buy")

Label(AutoBuy,"AUTO BUY / PROMPT MONITOR",35,Theme.cyan)

local BuyStatus = Label(AutoBuy,"Auto Buy monitor: OFF",30,Theme.gray)
local PromptStatus = Label(AutoBuy,"Nearby prompt: None",40,Theme.white)

local PromptCache = {}

local function AddPrompt(obj)
    if obj:IsA("ProximityPrompt") then
        PromptCache[obj] = true
    end
end

local function RemovePrompt(obj)
    PromptCache[obj] = nil
end

for _,obj in ipairs(Workspace:GetDescendants()) do
    AddPrompt(obj)
end

Workspace.DescendantAdded:Connect(AddPrompt)
Workspace.DescendantRemoving:Connect(RemovePrompt)

Toggle(AutoBuy,"AUTO BUY MONITOR",false,function(enabled)
    NOVA.Config.AutoBuy = enabled

    BuyStatus.Text = enabled
        and "Auto Buy monitor: ON"
        or "Auto Buy monitor: OFF"
end)

Label(AutoBuy,
    "Detects nearby enabled ProximityPrompts. Does not automatically purchase or trigger transactions.",
    65,Theme.yellow
)

--==================================================
-- TARGET TELEPORT PREVIEW
--==================================================

local TargetPage = CreatePage("Target Teleport")

Label(TargetPage,"TARGET SELECTION",35,Theme.cyan)

local TargetStatus = Label(TargetPage,"Selected target: None",35)
local TargetInfo = Label(TargetPage,"Choose an object in Brainrots panel.",50,Theme.gray)

Button(TargetPage,"REFRESH TARGET INFO",function()
    if SelectedTarget and SelectedTarget.Parent then
        local part = GetPart(SelectedTarget)

        if part then
            TargetStatus.Text = "Selected: "..SelectedTarget.Name
            TargetInfo.Text = "Position: "..tostring(part.Position)
        end
    else
        TargetStatus.Text = "Selected target: None"
        TargetInfo.Text = "Choose an object in Brainrots panel."
    end
end)

Button(TargetPage,"CLEAR TARGET",function()
    SelectedTarget = nil

    if TargetHighlight then
        TargetHighlight:Destroy()
        TargetHighlight = nil
    end

    TargetStatus.Text = "Selected target: None"
    TargetInfo.Text = "Target cleared."
end)

Label(TargetPage,
    "Target selection and position preview are available. No unauthorized character teleport is performed.",
    60,Theme.yellow
)

--==================================================
-- DISPLAY NAME ESP
--==================================================

local Settings = CreatePage("Settings")

Label(Settings,"SETTINGS / VISUAL",35,Theme.cyan)

local DisplayNameEnabled = false
local NameTags = {}
local NameConnections = {}

local function RemoveNameTag(player)
    if NameTags[player] then
        NameTags[player]:Destroy()
        NameTags[player] = nil
    end
end

local function CleanupPlayer(player)
    RemoveNameTag(player)

    if NameConnections[player] then
        NameConnections[player]:Disconnect()
        NameConnections[player] = nil
    end
end

local function AddNameTag(player)
    if player == Player or not DisplayNameEnabled then return end

    CleanupPlayer(player)

    local function CharacterAdded(character)
        local head = character:WaitForChild("Head",5)

        if not head or not DisplayNameEnabled then return end
        if not character.Parent or not player.Parent then return end

        RemoveNameTag(player)

        local tag = Instance.new("BillboardGui")
        tag.Name = "NovaDisplayName"
        tag.Size = UDim2.fromOffset(190,30)
        tag.StudsOffset = Vector3.new(0,3,0)
        tag.AlwaysOnTop = true
        tag.Adornee = head

        local text = Instance.new("TextLabel")
        text.Size = UDim2.fromScale(1,1)
        text.BackgroundTransparency = 1
        text.Text = player.DisplayName.."  @"..player.Name
        text.TextColor3 = Theme.cyan
        text.TextStrokeTransparency = .25
        text.Font = Enum.Font.GothamBold
        text.TextSize = 12
        text.Parent = tag

        tag.Parent = GUI
        NameTags[player] = tag
    end

    NameConnections[player] =
        player.CharacterAdded:Connect(CharacterAdded)

    if player.Character then
        task.spawn(CharacterAdded,player.Character)
    end
end

local PlayerAddedConnection = Players.PlayerAdded:Connect(function(player)
    if DisplayNameEnabled then
        AddNameTag(player)
    end
end)

local PlayerRemovingConnection = Players.PlayerRemoving:Connect(CleanupPlayer)

Toggle(Settings,"DISPLAY NAME ESP",false,function(enabled)
    DisplayNameEnabled = enabled
    NOVA.Config.DisplayNameESP = enabled

    if enabled then
        for _,player in ipairs(Players:GetPlayers()) do
            AddNameTag(player)
        end
    else
        for _,player in ipairs(Players:GetPlayers()) do
            CleanupPlayer(player)
        end
    end
end)

--==================================================
-- BASE ESP
--==================================================

local BaseESPEnabled = false
local BaseHighlights = {}

local BaseStatus = Label(Settings,"Base ESP: OFF",30,Theme.gray)

local function ClearBaseESP()
    for obj,h in pairs(BaseHighlights) do
        if h then h:Destroy() end
        BaseHighlights[obj] = nil
    end
end

local function ScanBases()
    ClearBaseESP()

    if not BaseESPEnabled then return 0 end

    local count = 0

    for _,obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("Model") then
            local owner = GetAttribute(obj,{
                "Owner","OwnerName","PlayerName"
            })

            if typeof(owner) == "Instance"
            and owner:IsA("Player") then
                owner = owner.Name
            end

            if typeof(owner) == "string"
            and owner ~= ""
            and owner ~= Player.Name then

                local h = Instance.new("Highlight")
                h.Adornee = obj
                h.FillColor = Theme.purple
                h.OutlineColor = Theme.cyan
                h.FillTransparency = NOVA.Settings.BaseTransparency
                h.OutlineTransparency = 0
                h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                h.Parent = GUI

                BaseHighlights[obj] = h
                count += 1
            end
        end
    end

    return count
end

Toggle(Settings,"ESP BASE",false,function(enabled)
    BaseESPEnabled = enabled
    NOVA.Config.BaseESP = enabled

    if enabled then
        local count = ScanBases()
        BaseStatus.Text = "Owner-tagged bases: "..count
    else
        ClearBaseESP()
        BaseStatus.Text = "Base ESP: OFF"
    end
end)

Button(Settings,"REFRESH BASE ESP",function()
    if BaseESPEnabled then
        local count = ScanBases()
        BaseStatus.Text = "Owner-tagged bases: "..count
    end
end)

Label(Settings,
    "Base detection requires exposed owner metadata. Through-wall Highlight is enabled for detected models.",
    55,Theme.yellow
)

--==================================================
-- BASE TRANSPARENCY SETTING
--==================================================

Button(Settings,"BASE TRANSPARENCY: 50%",function()
    NOVA.Settings.BaseTransparency =
        NOVA.Settings.BaseTransparency + 0.1

    if NOVA.Settings.BaseTransparency > 1 then
        NOVA.Settings.BaseTransparency = 0
    end

    for _,h in pairs(BaseHighlights) do
        h.FillTransparency = NOVA.Settings.BaseTransparency
    end

    BaseStatus.Text = "Base transparency: "
        ..math.floor(NOVA.Settings.BaseTransparency*100).."%"
end)

--==================================================
-- AUTO GEAR PANEL
--==================================================

local Gear = CreatePage("Auto Gear")

Label(Gear,"GEAR / TOOLS",35,Theme.cyan)

local GearList = New("Frame",{
    Size = UDim2.new(1,0,0,10),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1
},Gear)

New("UIListLayout",{
    Padding = UDim.new(0,5),
    SortOrder = Enum.SortOrder.LayoutOrder
},GearList)

local SelectedGear = nil
local GearStatus = Label(Gear,"Selected gear: None",30,Theme.gray)

local function RefreshGear()
    for _,child in ipairs(GearList:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end

    local tools = {}
    local backpack = Player:FindFirstChildOfClass("Backpack")
    local character = Player.Character

    if backpack then
        for _,item in ipairs(backpack:GetChildren()) do
            if item:IsA("Tool") then
                table.insert(tools,item)
            end
        end
    end

    if character then
        for _,item in ipairs(character:GetChildren()) do
            if item:IsA("Tool") then
                table.insert(tools,item)
            end
        end
    end

    for _,tool in ipairs(tools) do
        Button(GearList,tool.Name,function()
            SelectedGear = tool
            GearStatus.Text = "Selected gear: "..tool.Name
        end)
    end

    if #tools == 0 then
        GearStatus.Text = "No tools found."
    end
end

Button(Gear,"REFRESH GEAR",RefreshGear)

Button(Gear,"EQUIP SELECTED GEAR",function()
    if not SelectedGear or not SelectedGear.Parent then
        GearStatus.Text = "Selected gear unavailable."
        return
    end

    local humanoid = GetHumanoid()

    if humanoid then
        local success = pcall(function()
            humanoid:EquipTool(SelectedGear)
        end)

        GearStatus.Text = success
            and "Equip request sent: "..SelectedGear.Name
            or "Equip request failed."
    end
end)

local AutoGearStatus = Label(Gear,"Auto Gear: OFF",30,Theme.gray)

Toggle(Gear,"AUTO GEAR MONITOR",false,function(enabled)
    NOVA.Config.AutoGear = enabled

    AutoGearStatus.Text = enabled
        and "Auto Gear monitor: ON"
        or "Auto Gear monitor: OFF"
end)

Label(Gear,
    "Gear inventory and manual equip are supported. Automated screen tapping is not implemented.",
    55,Theme.yellow
)

--==================================================
-- SAMMY MONITOR
--==================================================

local Sammy = CreatePage("Sammy")

Label(Sammy,"SAMMY MONITOR",35,Theme.cyan)

local RiddleEnabled = false
local RedeemEnabled = false

local ChatStatus = Label(Sammy,"Chat monitor: Ready",30,Theme.gray)

Toggle(Sammy,"RIDDLE MONITOR",false,function(enabled)
    RiddleEnabled = enabled
end)

Toggle(Sammy,"REDEEM ANNOUNCEMENT MONITOR",false,function(enabled)
    RedeemEnabled = enabled
end)

Label(Sammy,
    "Monitors visible chat announcements. Does not solve riddles or redeem codes.",
    55,Theme.yellow
)

local function ProcessChat(message)
    local msg = string.lower(tostring(message))

    if RiddleEnabled and (
        string.find(msg,"riddle",1,true)
        or string.find(msg,"sammy",1,true)
    ) then
        warn("[NOVA] Sammy message: "..message)
        ChatStatus.Text = "Possible riddle announcement detected."
    end

    if RedeemEnabled and (
        string.find(msg,"redeem",1,true)
        or string.find(msg,"code",1,true)
    ) then
        warn("[NOVA] Code announcement: "..message)
        ChatStatus.Text = "Possible code announcement detected."
    end
end

local ChatConnection

pcall(function()
    ChatConnection = TextChatService.MessageReceived:Connect(function(message)
        ProcessChat(message.Text)
    end)
end)

if not ChatConnection then
    ChatConnection = Player.Chatted:Connect(ProcessChat)
end

--==================================================
-- SERVER FINDER
--==================================================

local Server = CreatePage("Server Finder")

Label(Server,"SERVER FINDER",35,Theme.cyan)
Label(Server,"CURRENT SERVER",25,Theme.gray)

local ServerJobLabel = Label(Server,game.JobId,70,Theme.white)
local ServerPlayerLabel = Label(
    Server,"Players: "..#Players:GetPlayers(),30
)

local ServerStatus = Label(
    Server,"Live cross-server inventory: UNAVAILABLE",
    40,Theme.yellow
)

Button(Server,"REFRESH CURRENT SERVER",function()
    ServerJobLabel.Text = game.JobId
    ServerPlayerLabel.Text =
        "Players: "..#Players:GetPlayers()
end)

Label(Server,
    "Public server listings do not expose live Brainrot inventories through ordinary client data. No sample or fabricated inventory is displayed.",
    75,Theme.yellow
)

--==================================================
-- FEATURE STATUS PANEL
--==================================================

local FeaturePage = CreatePage("Feature Status")

Label(FeaturePage,"FEATURE FRAMEWORK STATUS",35,Theme.cyan)

local FeatureStatusLabels = {}

local function AddFeatureStatus(name,description)
    local label = Label(
        FeaturePage,
        name..": "..description,
        40,
        Theme.gray
    )

    FeatureStatusLabels[name] = label
end

AddFeatureStatus("Instant Grab","Monitor only")
AddFeatureStatus("Auto Steal","Monitor only")
AddFeatureStatus("Auto Buy","Prompt monitor only")
AddFeatureStatus("Auto Gear","Manual equip available")
AddFeatureStatus("Server Finder","Current server only")
AddFeatureStatus("Brainrot ESP","Metadata dependent")
AddFeatureStatus("Base ESP","Owner metadata dependent")
AddFeatureStatus("DisplayName ESP","Available")

--==================================================
-- NAVIGATION
--==================================================

local PageNames = {
    "Dashboard",
    "Brainrots",
    "Brainrot ESP",
    "Grab",
    "Auto Buy",
    "Target Teleport",
    "Server Finder",
    "Auto Gear",
    "Sammy",
    "Settings",
    "Feature Status"
}

for i,name in ipairs(PageNames) do
    local b = New("TextButton",{
        Size = UDim2.new(1,0,0,36),
        BackgroundColor3 = Theme.card,
        Text = name,
        TextColor3 = Theme.white,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        LayoutOrder = i
    },Sidebar)

    Round(b,6)

    Tabs[name] = b

    b.MouseButton1Click:Connect(function()
        ShowPage(name)
    end)
end

ShowPage("Dashboard")

--==================================================
-- LIVE UPDATE LOOP
--==================================================

local Running = true

task.spawn(function()
    while Running and GUI.Parent do
        pcall(function()
            PlayerCount.Text =
                "Players: "..#Players:GetPlayers()

            ServerPlayerLabel.Text =
                "Players: "..#Players:GetPlayers()

            local root = GetRoot()

            if root then
                local nearest = nil
                local nearestDistance = math.huge

                for _,item in ipairs(Detected) do
                    if item.object and item.object.Parent then
                        local part = GetPart(item.object)

                        if part then
                            local distance =
                                (part.Position-root.Position).Magnitude

                            if distance < nearestDistance then
                                nearestDistance = distance
                                nearest = item.object
                            end
                        end
                    end
                end

                if NOVA.Config.InstantGrab then
                    if nearest and nearestDistance <= NOVA.Settings.GrabRange then
                        GrabTarget.Text =
                            "Nearby candidate: "..nearest.Name
                            .." | "..math.floor(nearestDistance).." studs"
                    else
                        GrabTarget.Text = "No nearby candidate."
                    end
                end

                if NOVA.Config.AutoBuy then
                    local closestPrompt = nil
                    local closestDistance = NOVA.Settings.BuyRange

                    for prompt in pairs(PromptCache) do
                        if not prompt.Parent then
                            PromptCache[prompt] = nil
                        elseif prompt.Enabled then
                            local parent = prompt.Parent
                            local part = nil

                            while parent and parent ~= Workspace do
                                if parent:IsA("BasePart") then
                                    part = parent
                                    break
                                end
                                parent = parent.Parent
                            end

                            if part then
                                local distance =
                                    (part.Position-root.Position).Magnitude

                                if distance <= closestDistance then
                                    closestDistance = distance
                                    closestPrompt = prompt
                                end
                            end
                        end
                    end

                    if closestPrompt then
                        PromptStatus.Text =
                            "Nearby prompt: "
                            ..closestPrompt.ActionText
                            .." | "
                            ..math.floor(closestDistance)
                            .." studs"
                    else
                        PromptStatus.Text = "No enabled prompt nearby."
                    end
                end
            end
        end)

        task.wait(1)
    end
end)

--==================================================
-- SCANNER LOOP
--==================================================

task.spawn(function()
    while Running and GUI.Parent do
        pcall(ScanObjects)

        if BrainrotTagEnabled then
            pcall(RefreshBrainrotTags)
        end

        task.wait(5)
    end
end)

--==================================================
-- CLOSE CLEANUP
--==================================================

Close.MouseButton1Click:Connect(function()
    Running = false

    ClearObjectHighlights()
    ClearBaseESP()
    ClearBrainrotTags()

    if TargetHighlight then
        TargetHighlight:Destroy()
        TargetHighlight = nil
    end

    for _,player in ipairs(Players:GetPlayers()) do
        CleanupPlayer(player)
    end

    if PlayerAddedConnection then
        PlayerAddedConnection:Disconnect()
    end

    if PlayerRemovingConnection then
        PlayerRemovingConnection:Disconnect()
    end

    if ChatConnection then
        ChatConnection:Disconnect()
    end

    GUI:Destroy()
end)

--==================================================
-- INITIALIZATION
--==================================================

SetStatus("NOVA","Running")
SetStatus("Brainrot ESP","Metadata dependent")
SetStatus("Base ESP","Owner metadata dependent")
SetStatus("Server Finder","Current server only")

print("[NOVA] Version 5.0 loaded successfully.")
