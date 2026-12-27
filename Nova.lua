-- STEAL A BRAINROT NOVA
-- Version 1.0.0

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local GUI = Instance.new("ScreenGui")
GUI.Name = "NovaHub"
GUI.ResetOnSpawn = false

local Frame = Instance.new("Frame")
Frame.Size = UDim2.fromOffset(320, 180)
Frame.Position = UDim2.new(0.5, -160, 0.5, -90)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 35)
Frame.Parent = GUI

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 45)
Title.BackgroundTransparency = 1
Title.Text = "STEAL A BRAINROT NOVA"
Title.TextColor3 = Color3.fromRGB(0, 220, 255)
Title.TextSize = 18
Title.Parent = Frame

GUI.Parent = LocalPlayer:WaitForChild("PlayerGui")

print("STEAL A BRAINROT NOVA LOADED")
