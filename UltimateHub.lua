
--[[
    STEAL A BRAINROT - NOVA HUB
    Complete GUI / Visual Monitor Edition
    Version 4.0
]]

repeat task.wait() until game:IsLoaded()

-- SERVICES
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- CLEAN OLD GUI
for _, name in ipairs({"NovaHub", "NovaLoading"}) do
    local old = PlayerGui:FindFirstChild(name)
    if old then old:Destroy() end
end

-- THEME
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

-- HELPERS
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

-- LOADING SCREEN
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
Round(LoadFrame, 12)
Stroke(LoadFrame, Theme.purple)

New("TextLabel", {
    Size = UDim2.new(1,0,0,45),
    BackgroundTransparency = 1,
    Text = "NOVA HUB",
    TextColor3 = Theme.cyan,
    Font = Enum.Font.GothamBold,
    TextSize = 25
}, LoadFrame)

New("TextLabel", {
    Size = UDim2.new(1,0,0,25),
    Position = UDim2.fromOffset(0,40),
    BackgroundTransparency = 1,
    Text = "STEAL A BRAINROT",
    TextColor3 = Theme.white,
    Font = Enum.Font.Gotham,
    TextSize = 12
}, LoadFrame)

local Progress = New("Frame", {
    Size = UDim2.new(.86,0,0,12),
    Position = UDim2.new(.07,0,.68,0),
    BackgroundColor3 = Theme.card
}, LoadFrame)
Round(Progress, 8)

local Fill = New("Frame", {
    Size = UDim2.new(0,0,1,0),
    BackgroundColor3 = Theme.cyan
}, Progress)
Round(Fill, 8)

local Percent = New("TextLabel", {
    Size = UDim2.new(1,0,0,20),
    Position = UDim2.new(0,0,.82,0),
    BackgroundTransparency = 1,
    Text = "0%",
    TextColor3 = Theme.white,
    Font = Enum.Font.GothamBold,
    TextSize = 12
}, LoadFrame)

for i = 0,100,5 do
    Fill.Size = UDim2.new(i/100,0,1,0)
    Percent.Text = i.."%"
    task.wait(.025)
end

Loading:Destroy()

-- MAIN GUI
local GUI = New("ScreenGui", {
    Name = "NovaHub",
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, PlayerGui)

local Main = New("Frame", {
    Size = UDim2.fromOffset(760,500),
    Position = UDim2.new(.5,-380,.5,-250),
    BackgroundColor3 = Theme.bg,
    BorderSizePixel = 0,
    ClipsDescendants = true
}, GUI)
Round(Main, 12)
Stroke(Main, Theme.purple)

-- HEADER
local Header = New("Frame", {
    Size = UDim2.new(1,0,0,52),
    BackgroundColor3 = Theme.panel,
    BorderSizePixel = 0
}, Main)

New("TextLabel", {
    Size = UDim2.new(0,350,1,0),
    Position = UDim2.fromOffset(15,0),
    BackgroundTransparency = 1,
    Text = "NOVA  /  STEAL A BRAINROT",
    TextColor3 = Theme.cyan,
    Font = Enum.Font.GothamBold,
    TextSize = 17,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

local Minimize = New("TextButton", {
    Size = UDim2.fromOffset(34,30),
    Position = UDim2.new(1,-78,0,11),
    BackgroundColor3 = Theme.purple,
    Text = "-",
    TextColor3 = Theme.white,
    Font = Enum.Font.GothamBold,
    TextSize = 19
}, Header)
Round(Minimize, 7)

local Close = New("TextButton", {
    Size = UDim2.fromOffset(34,30),
    Position = UDim2.new(1,-39,0,11),
    BackgroundColor3 = Theme.red,
    Text = "X",
    TextColor3 = Theme.white,
    Font = Enum.Font.GothamBold,
    TextSize = 13
}, Header)
Round(Close, 7)

-- DRAG SYSTEM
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

-- MINIMIZE / RESTORE
local minimized = false
local normalSize = UDim2.fromOffset(760,500)

Minimize.MouseButton1Click:Connect(function()
    minimized = not minimized

    if minimized then
        Main.Size = UDim2.fromOffset(760,52)
        Minimize.Text = "+"
    else
        Main.Size = normalSize
        Minimize.Text = "-"
    end
end)

Close.MouseButton1Click:Connect(function()
    GUI:Destroy()
end)

-- LAYOUT
local Sidebar = New("Frame", {
    Size = UDim2.new(0,165,1,-62),
    Position = UDim2.fromOffset(8,56),
    BackgroundColor3 = Theme.panel
}, Main)
Round(Sidebar, 9)

local Content = New("Frame", {
    Size = UDim2.new(1,-185,1,-62),
    Position = UDim2.fromOffset(178,56),
    BackgroundTransparency = 1
}, Main)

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
    }, Content)

    Round(page, 9)

    New("UIPadding", {
        PaddingTop = UDim.new(0,12),
        PaddingBottom = UDim.new(0,12),
        PaddingLeft = UDim.new(0,12),
        PaddingRight = UDim.new(0,12)
    }, page)

    New("UIListLayout", {
        Padding = UDim.new(0,8),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, page)

    Pages[name] = page
    return page
end

local function Label(parent, text, height, color)
    return New("TextLabel", {
        Size = UDim2.new(1,0,0,height or 32),
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = color or Theme.white,
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left
    }, parent)
end

local function Button(parent, text, callback)
    local b = New("TextButton", {
        Size = UDim2.new(1,0,0,38),
        BackgroundColor3 = Theme.card,
        Text = text,
        TextColor3 = Theme.white,
        Font = Enum.Font.GothamBold,
        TextSize = 12
    }, parent)

    Round(b, 7)

    b.MouseButton1Click:Connect(function()
        if callback then
            callback()
        end
    end)

    return b
end

local function Toggle(parent, title, callback)
    local enabled = false

    local b = New("TextButton", {
        Size = UDim2.new(1,0,0,40),
        BackgroundColor3 = Theme.red,
        Text = title.."  [ OFF ]",
        TextColor3 = Theme.white,
        Font = Enum.Font.GothamBold,
        TextSize = 12
    }, parent)

    Round(b, 7)

    b.MouseButton1Click:Connect(function()
        enabled = not enabled
        b.Text = title .. (enabled and "  [ ON ]" or "  [ OFF ]")
        b.BackgroundColor3 = enabled and Theme.green or Theme.red

        if callback then
            callback(enabled)
        end
    end)

    return function()
        return enabled
    end
end

local function ShowPage(name)
    for pageName, page in pairs(Pages) do
        page.Visible = pageName == name
    end

    for tabName, tab in pairs(Tabs) do
        tab.BackgroundColor3 =
            tabName == name and Theme.purple or Theme.card
    end
end

-- DASHBOARD
local Dashboard = CreatePage("Dashboard")
Label(Dashboard, "NOVA DASHBOARD", 35, Theme.cyan)
Label(Dashboard, "STEAL A BRAINROT | VERSION 4.0", 25)
Label(Dashboard, "Client visual tools and game object monitor.", 35, Theme.gray)

local PlayerCount = Label(Dashboard, "Players: 0", 25)
local DashboardStatus = Label(Dashboard, "NOVA: Running", 25, Theme.green)
local ServerJob = Label(Dashboard, "Job ID: "..game.JobId, 55, Theme.gray)

-- BRAINROT SCANNER
local Brainrots = CreatePage("Brainrots")
Label(Brainrots, "BRAINROT / OBJECT SCANNER", 35, Theme.cyan)

local ScanStatus = Label(Brainrots, "Scanner: Waiting", 30, Theme.gray)
local ObjectList = New("Frame", {
    Size = UDim2.new(1,0,0,10),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1
}, Brainrots)

New("UIListLayout", {
    Padding = UDim.new(0,5),
    SortOrder = Enum.SortOrder.LayoutOrder
}, ObjectList)

local Detected = {}
local SelectedTarget = nil
local TargetHighlight = nil
local ObjectHighlights = {}
local ESPEnabled = false

local function IsPlayerCharacter(obj)
    for _, p in ipairs(Players:GetPlayers()) do
        if p.Character and obj:IsDescendantOf(p.Character) then
            return true
        end
    end
    return false
end

local function ClearObjectList()
    for _, child in ipairs(ObjectList:GetChildren()) do
        if child:IsA("TextLabel") or child:IsA("TextButton") then
            child:Destroy()
        end
    end
end

local function ClearObjectHighlights()
    for obj, highlight in pairs(ObjectHighlights) do
        if highlight then highlight:Destroy() end
        ObjectHighlights[obj] = nil
    end
end

local function ScanObjects()
    local root = GetRoot()
    if not root then return end

    local found = {}
    local checked = 0

    for _, obj in ipairs(Workspace:GetDescendants()) do
        checked = checked + 1
        if checked > 6000 then break end

        if obj:IsA("Model")
        and obj.Parent
        and not IsPlayerCharacter(obj) then

            local part = GetPart(obj)

            if part then
                local distance = (part.Position-root.Position).Magnitude

                if distance <= 100 then
                    table.insert(found, {
                        object = obj,
                        part = part,
                        distance = distance
                    })
                end
            end
        end
    end

    table.sort(found, function(a,b)
        return a.distance < b.distance
    end)

    Detected = found
    ClearObjectList()

    for i,item in ipairs(found) do
        if i > 35 then break end

        local b = New("TextButton", {
            Size = UDim2.new(1,0,0,29),
            BackgroundColor3 = Theme.card,
            Text = item.object.Name.."  |  "
                ..math.floor(item.distance).." studs",
            TextColor3 = Theme.white,
            Font = Enum.Font.Gotham,
            TextSize = 11
        }, ObjectList)

        Round(b, 5)

        b.MouseButton1Click:Connect(function()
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

        if ESPEnabled and not ObjectHighlights[item.object] then
            local h = Instance.new("Highlight")
            h.Adornee = item.object
            h.FillColor = Theme.purple
            h.OutlineColor = Theme.cyan
            h.Parent = GUI
            ObjectHighlights[item.object] = h
        end
    end

    ScanStatus.Text = "Nearby model candidates: "..#found
        .." | checked: "..checked
end

Toggle(Brainrots, "OBJECT ESP", function(enabled)
    ESPEnabled = enabled

    if not enabled then
        ClearObjectHighlights()
    end

    ScanObjects()
end)

Button(Brainrots, "SCAN NOW", ScanObjects)

Label(
    Brainrots,
    "Note: scanner displays nearby models, not verified ownership or purchase availability.",
    48,
    Theme.yellow
)

-- GRAB PANEL
local Grab = CreatePage("Grab")
Label(Grab, "INSTANT GRAB / AUTO STEAL", 35, Theme.cyan)

local InstantGrabEnabled = false
local AutoStealEnabled = false
local GrabRange = 12

local GrabStatus = Label(Grab, "Instant Grab Monitor: OFF", 30, Theme.gray)
local GrabTarget = Label(Grab, "Nearby target: None", 30, Theme.white)

Toggle(Grab, "INSTANT GRAB", function(enabled)
    InstantGrabEnabled = enabled
    GrabStatus.Text = enabled
        and "Instant Grab Monitor: ON"
        or "Instant Grab Monitor: OFF"
end)

Toggle(Grab, "AUTO STEAL", function(enabled)
    AutoStealEnabled = enabled
end)

Label(
    Grab,
    "This panel monitors nearby objects. It does not perform a server-side grab or steal.",
    55,
    Theme.yellow
)

-- AUTO BUY PANEL
local AutoBuy = CreatePage("Auto Buy")
Label(AutoBuy, "AUTO BUY", 35, Theme.cyan)

local AutoBuyEnabled = false
local BuyRange = 35
local BuyStatus = Label(AutoBuy, "Auto Buy Monitor: OFF", 30, Theme.gray)
local PromptStatus = Label(AutoBuy, "Purchase prompt: None", 35, Theme.white)

Toggle(AutoBuy, "AUTO BUY", function(enabled)
    AutoBuyEnabled = enabled

    BuyStatus.Text = enabled
        and "Auto Buy Monitor: ON"
        or "Auto Buy Monitor: OFF"
end)

Label(
    AutoBuy,
    "Detects nearby enabled ProximityPrompts. Does not trigger purchases automatically.",
    55,
    Theme.yellow
)

-- TARGET TELEPORT
local TargetPage = CreatePage("Target Teleport")
Label(TargetPage, "TARGET SELECTION", 35, Theme.cyan)

local TargetStatus = Label(TargetPage, "Selected target: None", 35)
local TargetInfo = Label(
    TargetPage,
    "Choose an object in Brainrots panel first.",
    45,
    Theme.gray
)

Button(TargetPage, "REFRESH TARGET INFO", function()
    if SelectedTarget and SelectedTarget.Parent then
        local part = GetPart(SelectedTarget)

        if part then
            TargetStatus.Text = "Selected: "..SelectedTarget.Name
            TargetInfo.Text = "Position: "..tostring(part.Position)
        end
    else
        TargetStatus.Text = "Selected target: None"
        TargetInfo.Text = "Choose an object in Brainrots panel first."
    end
end)

Button(TargetPage, "CLEAR TARGET", function()
    SelectedTarget = nil

    if TargetHighlight then
        TargetHighlight:Destroy()
        TargetHighlight = nil
    end

    TargetStatus.Text = "Selected target: None"
    TargetInfo.Text = "Target cleared."
end)

Label(
    TargetPage,
    "Target selection and position preview are available. No unauthorized character teleport is performed.",
    60,
    Theme.yellow
)

-- DISPLAY NAME
local Settings = CreatePage("Settings")
Label(Settings, "SETTINGS / VISUAL", 35, Theme.cyan)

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
    if player == Player then return end
    if not DisplayNameEnabled then return end

    CleanupPlayer(player)

    local function CharacterAdded(character)
        local head = character:WaitForChild("Head", 5)

        if not head then return end
        if not DisplayNameEnabled then return end
        if not character.Parent then return end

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
        task.spawn(CharacterAdded, player.Character)
    end
end

Players.PlayerAdded:Connect(function(player)
    if DisplayNameEnabled then
        AddNameTag(player)
    end
end)

Players.PlayerRemoving:Connect(CleanupPlayer)

Toggle(Settings, "DISPLAY NAME", function(enabled)
    DisplayNameEnabled = enabled

    if enabled then
        for _, player in ipairs(Players:GetPlayers()) do
            AddNameTag(player)
        end
    else
        for _, player in ipairs(Players:GetPlayers()) do
            CleanupPlayer(player)
        end
    end
end)

-- BASE ESP
local BaseESPEnabled = false
local BaseHighlights = {}

local function ClearBaseESP()
    for obj, h in pairs(BaseHighlights) do
        if h then h:Destroy() end
        BaseHighlights[obj] = nil
    end
end

local function ScanBases()
    ClearBaseESP()

    if not BaseESPEnabled then return end

    local count = 0

    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("Model") or obj:IsA("BasePart") then
            local owner = obj:GetAttribute("Owner")
                or obj:GetAttribute("OwnerName")
                or obj:GetAttribute("PlayerName")

            if typeof(owner) == "Instance" and owner:IsA("Player") then
                owner = owner.Name
            end

            if typeof(owner) == "string"
            and owner ~= ""
            and owner ~= Player.Name then

                local h = Instance.new("Highlight")
                h.Adornee = obj
                h.FillColor = Theme.purple
                h.OutlineColor = Theme.cyan
                h.Parent = GUI

                BaseHighlights[obj] = h
                count = count + 1
            end
        end
    end

    return count
end

local BaseStatus = Label(Settings, "Base ESP: OFF", 30, Theme.gray)

Toggle(Settings, "ESP BASE", function(enabled)
    BaseESPEnabled = enabled

    if enabled then
        local count = ScanBases() or 0
        BaseStatus.Text = "Owner-tagged objects: "..count
    else
        ClearBaseESP()
        BaseStatus.Text = "Base ESP: OFF"
    end
end)

-- AUTO GEAR USING
local Gear = CreatePage("Auto Gear")
Label(Gear, "GEAR / TOOLS", 35, Theme.cyan)

local GearList = New("Frame", {
    Size = UDim2.new(1,0,0,10),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1
}, Gear)

New("UIListLayout", {
    Padding = UDim.new(0,5)
}, GearList)

local SelectedGear = nil
local GearStatus = Label(Gear, "Selected gear: None", 30)

local function RefreshGear()
    for _, child in ipairs(GearList:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end

    local tools = {}

    local backpack = Player:FindFirstChildOfClass("Backpack")
    local character = Player.Character

    if backpack then
        for _, item in ipairs(backpack:GetChildren()) do
            if item:IsA("Tool") then
                table.insert(tools, item)
            end
        end
    end

    if character then
        for _, item in ipairs(character:GetChildren()) do
            if item:IsA("Tool") then
                table.insert(tools, item)
            end
        end
    end

    for _, tool in ipairs(tools) do
        local b = Button(GearList, tool.Name, function()
            SelectedGear = tool
            GearStatus.Text = "Selected gear: "..tool.Name
        end)
    end

    if #tools == 0 then
        GearStatus.Text = "No tools found in Backpack or Character."
    end
end

Button(Gear, "REFRESH GEAR", RefreshGear)

Button(Gear, "EQUIP SELECTED GEAR", function()
    if not SelectedGear or not SelectedGear.Parent then
        GearStatus.Text = "Selected gear unavailable."
        return
    end

    local humanoid = GetHumanoid()

    if humanoid then
        pcall(function()
            humanoid:EquipTool(SelectedGear)
        end)
        GearStatus.Text = "Equip requested: "..SelectedGear.Name
    end
end)

-- SAMMY
local Sammy = CreatePage("Sammy")
Label(Sammy, "SAMMY MONITOR", 35, Theme.cyan)

local RiddleEnabled = false
local RedeemEnabled = false

local ChatStatus = Label(Sammy, "Chat monitor: Ready", 30)

Toggle(Sammy, "RIDDLE MONITOR", function(enabled)
    RiddleEnabled = enabled
end)

Toggle(Sammy, "REDEEM ANNOUNCEMENT MONITOR", function(enabled)
    RedeemEnabled = enabled
end)

Label(
    Sammy,
    "This panel monitors visible chat announcements. It does not solve riddles or redeem codes automatically.",
    55,
    Theme.yellow
)

local function ProcessChat(message)
    local msg = string.lower(message)

    if RiddleEnabled and (
        string.find(msg, "riddle", 1, true)
        or string.find(msg, "sammy", 1, true)
    ) then
        warn("[NOVA] Sammy message: "..message)
        ChatStatus.Text = "Possible riddle announcement detected."
    end

    if RedeemEnabled and (
        string.find(msg, "redeem", 1, true)
        or string.find(msg, "code", 1, true)
    ) then
        warn("[NOVA] Code announcement: "..message)
        ChatStatus.Text = "Possible code announcement detected."
    end
end

pcall(function()
    game:GetService("TextChatService").MessageReceived:Connect(function(message)
        ProcessChat(message.Text)
    end)
end)

Player.Chatted:Connect(ProcessChat)

-- SERVER FINDER
local Server = CreatePage("Server Finder")
Label(Server, "SERVER INFORMATION", 35, Theme.cyan)

Label(Server, "Current Job ID:", 25, Theme.gray)
Label(Server, game.JobId, 70, Theme.white)
Label(Server, "Players in current server: "..#Players:GetPlayers(), 30)

Button(Server, "REFRESH SERVER INFO", function()
    PlayerCount.Text = "Players: "..#Players:GetPlayers()
    ServerJob.Text = "Job ID: "..game.JobId
end)

Label(
    Server,
    "Roblox public server listings do not expose live Brainrot inventories of other servers. This panel does not fabricate cross-server inventory.",
    75,
    Theme.yellow
)

-- NAVIGATION
local PageNames = {
    "Dashboard",
    "Brainrots",
    "Grab",
    "Auto Buy",
    "Target Teleport",
    "Server Finder",
    "ESP Base",
    "Auto Gear",
    "Sammy",
    "Settings"
}

-- ESP Base tab opens Settings page
for i, name in ipairs(PageNames) do
    local b = New("TextButton", {
        Size = UDim2.new(1,-12,0,36),
        Position = UDim2.fromOffset(6,5+(i-1)*41),
        BackgroundColor3 = Theme.card,
        Text = name,
        TextColor3 = Theme.white,
        Font = Enum.Font.GothamBold,
        TextSize = 11
    }, Sidebar)

    Round(b, 6)

    Tabs[name] = b

    b.MouseButton1Click:Connect(function()
        if name == "ESP Base" then
            ShowPage("Settings")
        else
            ShowPage(name)
        end
    end)
end

ShowPage("Dashboard")

-- LIVE UPDATE LOOP
task.spawn(function()
    while GUI.Parent do
        pcall(function()
            PlayerCount.Text =
                "Players: "..#Players:GetPlayers()

            local root = GetRoot()

            if root then
                local nearest = nil
                local nearestDistance = math.huge

                for _, item in ipairs(Detected) do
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

                if InstantGrabEnabled then
                    if nearest and nearestDistance <= GrabRange then
                        GrabTarget.Text =
                            "Nearby candidate: "..nearest.Name
                            .." | "..math.floor(nearestDistance).." studs"
                    else
                        GrabTarget.Text = "No nearby candidate."
                    end
                end

                if AutoBuyEnabled then
                    local closestPrompt = nil
                    local closestDistance = BuyRange

                    for _, obj in ipairs(Workspace:GetDescendants()) do
                        if obj:IsA("ProximityPrompt") and obj.Enabled then
                            local part = GetPart(obj.Parent)

                            if part then
                                local d = (part.Position-root.Position).Magnitude

                                if d <= closestDistance then
                                    closestDistance = d
                                    closestPrompt = obj
                                end
                            end
                        end
                    end

                    if closestPrompt then
                        PromptStatus.Text =
                            "Nearby prompt: "..closestPrompt.ActionText
                            .." | "..math.floor(closestDistance).." studs"
                    else
                        PromptStatus.Text = "No enabled prompt nearby."
                    end
                end

                if AutoStealEnabled then
                    GrabStatus.Text = "Auto Steal Monitor: ON"
                end
            end
        end)

        task.wait(1)
    end
end)

-- SCANNER LOOP
task.spawn(function()
    while GUI.Parent do
        pcall(ScanObjects)
        task.wait(4)
    end
end)

print("[NOVA] Version 4.0 loaded.")
