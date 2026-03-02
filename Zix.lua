--// ZIX CLOUD LOADER

local player = game.Players.LocalPlayer

local gui = Instance.new("ScreenGui", player.PlayerGui)
gui.Name = "ZIX_CLOUD"

-- FRAME
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,260,0,150)
frame.Position = UDim2.new(0.35,0,0.35,0)
frame.BackgroundColor3 = Color3.fromRGB(15,15,15)
frame.Active = true
frame.Draggable = true

-- TITLE
local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1,0,0,35)
title.BackgroundColor3 = Color3.fromRGB(0,170,255)
title.Text = "☁ ZIX CLOUD LOADER"
title.TextScaled = true
title.TextColor3 = Color3.new(1,1,1)

-- STATUS
local status = Instance.new("TextLabel", frame)
status.Position = UDim2.new(0,0,0.4,0)
status.Size = UDim2.new(1,0,0,30)
status.BackgroundTransparency = 1
status.Text = "STATUS : READY"
status.TextScaled = true
status.TextColor3 = Color3.new(1,1,1)

-- LOAD BUTTON
local load = Instance.new("TextButton", frame)
load.Size = UDim2.new(0.8,0,0,40)
load.Position = UDim2.new(0.1,0,0.65,0)
load.Text = "LOAD CLOUD"
load.BackgroundColor3 = Color3.fromRGB(0,200,120)
load.TextScaled = true

-- CLOSE
local close = Instance.new("TextButton", frame)
close.Size = UDim2.new(0,30,0,30)
close.Position = UDim2.new(1,-35,0,3)
close.Text = "X"

-- 🌩 CLOUD SCRIPT LINK
local CloudLink = "https://raw.githubusercontent.com/USERNAME/ZIX/main/zix.lua"

load.MouseButton1Click:Connect(function()
	status.Text = "STATUS : LOADING..."
	
	pcall(function()
		loadstring(game:HttpGet(CloudLink))()
	end)
	
	status.Text = "STATUS : LOADED"
end)

close.MouseButton1Click:Connect(function()
	gui:Destroy()
end)
