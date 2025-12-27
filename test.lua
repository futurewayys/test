-- SimpleNotify.lua
-- Upload ke GitHub dan ambil raw URL-nya

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local SimpleNotify = {}
SimpleNotify.__index = SimpleNotify

function SimpleNotify.new()
	local self = setmetatable({}, SimpleNotify)
	self.notifications = {}
	self:createUI()
	return self
end

function SimpleNotify:createUI()
	-- Create ScreenGui
	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "SimpleNotifyUI"
	screenGui.ResetOnSpawn = false
	screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	screenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
	
	-- Container for notifications
	local container = Instance.new("Frame")
	container.Name = "NotificationContainer"
	container.Size = UDim2.new(0, 300, 1, 0)
	container.Position = UDim2.new(1, -320, 0, 20)
	container.BackgroundTransparency = 1
	container.Parent = screenGui
	
	local layout = Instance.new("UIListLayout")
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, 10)
	layout.Parent = container
	
	self.gui = screenGui
	self.container = container
end

function SimpleNotify:notify(title, message, duration, color)
	duration = duration or 3
	color = color or Color3.fromRGB(50, 150, 255)
	
	-- Create notification frame
	local notif = Instance.new("Frame")
	notif.Size = UDim2.new(1, 0, 0, 80)
	notif.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
	notif.BorderSizePixel = 0
	notif.ClipsDescendants = true
	
	-- Corner
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	corner.Parent = notif
	
	-- Accent bar
	local accent = Instance.new("Frame")
	accent.Size = UDim2.new(0, 4, 1, 0)
	accent.BackgroundColor3 = color
	accent.BorderSizePixel = 0
	accent.Parent = notif
	
	-- Title
	local titleLabel = Instance.new("TextLabel")
	titleLabel.Size = UDim2.new(1, -14, 0, 25)
	titleLabel.Position = UDim2.new(0, 14, 0, 8)
	titleLabel.BackgroundTransparency = 1
	titleLabel.Text = title
	titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	titleLabel.TextSize = 16
	titleLabel.Font = Enum.Font.GothamBold
	titleLabel.TextXAlignment = Enum.TextXAlignment.Left
	titleLabel.Parent = notif
	
	-- Message
	local msgLabel = Instance.new("TextLabel")
	msgLabel.Size = UDim2.new(1, -14, 0, 40)
	msgLabel.Position = UDim2.new(0, 14, 0, 35)
	msgLabel.BackgroundTransparency = 1
	msgLabel.Text = message
	msgLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
	msgLabel.TextSize = 14
	msgLabel.Font = Enum.Font.Gotham
	msgLabel.TextXAlignment = Enum.TextXAlignment.Left
	msgLabel.TextYAlignment = Enum.TextYAlignment.Top
	msgLabel.TextWrapped = true
	msgLabel.Parent = notif
	
	notif.Parent = self.container
	
	-- Animate in
	notif.Position = UDim2.new(1, 0, 0, 0)
	local tweenIn = TweenService:Create(
		notif,
		TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
		{Position = UDim2.new(0, 0, 0, 0)}
	)
	tweenIn:Play()
	
	-- Auto dismiss
	task.delay(duration, function()
		local tweenOut = TweenService:Create(
			notif,
			TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
			{Position = UDim2.new(1, 0, 0, 0)}
		)
		tweenOut:Play()
		tweenOut.Completed:Wait()
		notif:Destroy()
	end)
end

-- Create and test
local notify = SimpleNotify.new()

-- Test notifications
notify:notify("Welcome!", "SimpleNotify loaded successfully", 3, Color3.fromRGB(0, 255, 100))
task.wait(0.5)
notify:notify("Info", "This is an info notification", 3, Color3.fromRGB(50, 150, 255))
task.wait(0.5)
notify:notify("Warning", "This is a warning notification", 3, Color3.fromRGB(255, 200, 0))
task.wait(0.5)
notify:notify("Error", "This is an error notification", 3, Color3.fromRGB(255, 50, 50))

-- Return the module for reuse
return notify
