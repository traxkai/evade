--[[
    KAI EVADE V1.0 - Studio LocalScript
    Credit: TikTok @trawkw
    script evade auto farm
]]

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local Config = {
	    PlatformSize = Vector3.new(30, 1, 30),
	    PlatformHeight = 300,
	    PlatformImage = "rbxassetid://107555001404229",
	    HoverHeight = 3,
	    DipDown = true,
	    StayTime = 0.15,
	    FarmDelay = 2,
	    MaxAttempts = 3,
	    SkipSeconds = 2,
}

local effects = workspace:FindFirstChild("Effects") or workspace:FindFirstChild("Tickets") or workspace
local farming, alive, collected = false, true, 0
local lastTarget, platform, platformCenter, platformStandCFrame, groundCFrame
local tickets = {}
local skipUntil = setmetatable({}, { __mode = "k" })
local attempts = setmetatable({}, { __mode = "k" })
local highlights = {}

local function getRoot()
	    local char = player.Character
	    local hum = char and char:FindFirstChildOfClass("Humanoid")
	    local hrp = char and char:FindFirstChild("HumanoidRootPart")
	    if hum and hum.Health > 0 and hrp then return hrp end
end

local function getSpecificName(visual)
	    for _, child in ipairs(visual:GetChildren()) do
		        if child:IsA("Model") and child.Name ~= "AnimationController" and child.Name ~= "MAS_files" then
			            local lower = string.lower(child.Name)
			            if lower ~= "ticket" and not string.find(lower, "ticket", 1, true) then
				                return child.Name
			end
		end
	end
end

local function isValidTicket(obj)
	    if obj.Name ~= "Visual" then return false end
	    local curr = obj
	    while curr and curr ~= workspace do
		        if string.find(string.lower(curr.Name), "pad", 1, true) then return false end
		        curr = curr.Parent
	end
	    if not getSpecificName(obj) then return false end
	    local part = obj:IsA("BasePart") and obj or obj:FindFirstChildWhichIsA("BasePart", true)
	    return part ~= nil and part.Position.Y >= -2000 and not (part.Position.X == 0 and part.Position.Z == 0)
end

local function getPart(obj)
	    return obj:IsA("BasePart") and obj or obj:FindFirstChildWhichIsA("BasePart", true)
end

local function addESP(obj)
	    if not isValidTicket(obj) or highlights[obj] then return end
	    local h = Instance.new("Highlight")
	    h.Name = "KAI_TicketESP"
	    h.Adornee = obj
	    h.FillColor = Color3.fromRGB(0, 255, 100)
	    h.OutlineColor = Color3.fromRGB(0, 170, 255)
	    h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	    h.Parent = playerGui
	    highlights[obj] = h
end

local function removeESP(obj)
	    if highlights[obj] then highlights[obj]:Destroy(); highlights[obj] = nil end
end

local function trackTicket(obj)
	    if isValidTicket(obj) then tickets[obj] = true; addESP(obj) end
end

for _, obj in ipairs(effects:GetDescendants()) do trackTicket(obj) end

effects.DescendantAdded:Connect(function(obj)
	    task.wait(0.2)
	    if alive then trackTicket(obj) end
end)

effects.DescendantRemoving:Connect(function(obj)
	    if tickets[obj] then
		        tickets[obj] = nil
		        removeESP(obj)
		        if obj == lastTarget then
			            collected += 1
			            lastTarget = nil
		end
	end
end)

local function ensurePlatform()
	    if platform and platform.Parent then return end
	    if not platformCenter then return end
	    platform = Instance.new("Part")
	    platform.Name = "KAI_TicketFarmPlatform"
	    platform.Anchored = true
	    platform.CanCollide = true
	    platform.Size = Config.PlatformSize
	    platform.Position = platformCenter
	    platform.Material = Enum.Material.SmoothPlastic
	    platform.Color = Color3.fromRGB(35, 35, 45)
	    platform.Parent = workspace
	    if Config.PlatformImage ~= "" then
		        local decal = Instance.new("Decal")
		        decal.Texture = Config.PlatformImage
		        decal.Face = Enum.NormalId.Top
		        decal.Parent = platform
	end
end

local function buildPlatform(hrp)
	    groundCFrame = hrp.CFrame
	    platformCenter = hrp.Position + Vector3.new(0, Config.PlatformHeight, 0)
	    platformStandCFrame = CFrame.new(platformCenter + Vector3.new(0, Config.PlatformSize.Y / 2 + 3, 0))
	    ensurePlatform()
end

local function returnToPlatform(hrp)
	    if not platformStandCFrame then return end
	    ensurePlatform()
	    hrp.CFrame = platformStandCFrame
	    hrp.AssemblyLinearVelocity = Vector3.zero
end

local function removePlatform()
	    if platform then platform:Destroy(); platform = nil end
	    platformCenter, platformStandCFrame = nil, nil
end

local function findNearest(hrp, respectSkip)
	    local nearest, nearestObj, minDist = nil, nil, math.huge
	    local now = os.clock()
	    for obj in pairs(tickets) do
		        if obj.Parent and isValidTicket(obj) and (not respectSkip or (skipUntil[obj] or 0) <= now) then
			            local part = getPart(obj)
			            if part then
				                local dist = (hrp.Position - part.Position).Magnitude
				                if dist < minDist then nearest, nearestObj, minDist = part, obj, dist end
			end
		end
	end
	    return nearest, nearestObj, minDist
end

local function collectAt(hrp, part)
	    local base = part.CFrame
	    local up = base + Vector3.new(0, Config.HoverHeight, 0)
	    hrp.CFrame = up
	    hrp.AssemblyLinearVelocity = Vector3.zero
	    if Config.DipDown then
		        task.wait(0.05)
		        if not hrp.Parent then return end
		        hrp.CFrame = base
		        hrp.AssemblyLinearVelocity = Vector3.zero
		        task.wait(0.05)
		        if not hrp.Parent then return end
		        hrp.CFrame = up
		        hrp.AssemblyLinearVelocity = Vector3.zero
	end
end

-- UI
local gui = Instance.new("ScreenGui")
gui.Name = "KAI_EVADE_UI"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local icon = Instance.new("ImageButton")
icon.Name = "OpenIcon"
icon.Size = UDim2.fromOffset(50, 50)
icon.Position = UDim2.new(0, 10, 0.10, -25)
icon.Image = "rbxassetid://137742390768901"
icon.ScaleType = Enum.ScaleType.Fit
icon.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
icon.Active = true
icon.Draggable = true
icon.Parent = gui
Instance.new("UICorner", icon).CornerRadius = UDim.new(1, 0)

local frame = Instance.new("Frame")
frame.Name = "MainFrame"
frame.Size = UDim2.fromOffset(310, 285)
frame.Position = UDim2.new(0.5, -155, 0.5, -142)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
frame.Visible = false
frame.Active = true
frame.Draggable = true
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)
local frameStroke = Instance.new("UIStroke", frame)
frameStroke.Color = Color3.fromRGB(0, 170, 255)
frameStroke.Thickness = 2

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -50, 0, 38)
title.Position = UDim2.fromOffset(10, 2)
title.BackgroundTransparency = 1
title.Text = "KAI EVADE V1.0"
title.TextColor3 = Color3.fromRGB(0, 170, 255)
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = frame

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(30, 30)
close.Position = UDim2.new(1, -36, 0, 5)
close.Text = "X"
close.TextColor3 = Color3.new(1, 1, 1)
close.BackgroundColor3 = Color3.fromRGB(190, 55, 55)
close.Font = Enum.Font.GothamBold
close.Parent = frame
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 7)

local function makeButton(label, y)
	    local b = Instance.new("TextButton")
	    b.Size = UDim2.new(1, -20, 0, 40)
	    b.Position = UDim2.fromOffset(10, y)
	    b.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
	    b.TextColor3 = Color3.new(1, 1, 1)
	    b.Text = label
	    b.TextSize = 15
	    b.Font = Enum.Font.GothamBold
	    b.Parent = frame
	    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
	    return b
end

local fpsBtn = makeButton("FPS Boost: OFF", 48)
local espBtn = makeButton("Ticket ESP: ON", 96)
local farmBtn = makeButton("Auto Farm: OFF", 144)
local platformBtn = makeButton("Sky Platform: OFF", 192)
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 28)
status.Position = UDim2.fromOffset(10, 240)
status.BackgroundTransparency = 1
status.Text = "Ready | TikTok: @trawkw"
status.TextColor3 = Color3.fromRGB(220, 220, 220)
status.TextSize = 12
status.Font = Enum.Font.Gotham
status.Parent = frame

local fpsEnabled, espEnabled, platformEnabled = false, true, false
local savedLighting = {
	    GlobalShadows = Lighting.GlobalShadows,
	    Brightness = Lighting.Brightness,
	    Ambient = Lighting.Ambient,
	    OutdoorAmbient = Lighting.OutdoorAmbient,
	    ClockTime = Lighting.ClockTime,
	    FogEnd = Lighting.FogEnd,
	    FogColor = Lighting.FogColor,
}
local savedEffects = {}
for _, obj in ipairs(Lighting:GetChildren()) do
	    if obj:IsA("PostEffect") then savedEffects[obj] = obj.Enabled end
end

fpsBtn.MouseButton1Click:Connect(function()
	    fpsEnabled = not fpsEnabled
	    if fpsEnabled then
		        Lighting.GlobalShadows = false
		        Lighting.Brightness = 2
		        Lighting.Ambient = Color3.new(1, 1, 1)
		        Lighting.OutdoorAmbient = Color3.new(1, 1, 1)
		        Lighting.ClockTime = 14
		        Lighting.FogEnd = 100000
		        Lighting.FogColor = Color3.new(1, 1, 1)
		        for _, obj in ipairs(Lighting:GetChildren()) do if obj:IsA("PostEffect") then obj.Enabled = false end end
		        fpsBtn.Text = "FPS Boost: ON"
		        fpsBtn.BackgroundColor3 = Color3.fromRGB(25, 125, 65)
	else
		        Lighting.GlobalShadows = savedLighting.GlobalShadows
		        Lighting.Brightness = savedLighting.Brightness
		        Lighting.Ambient = savedLighting.Ambient
		        Lighting.OutdoorAmbient = savedLighting.OutdoorAmbient
		        Lighting.ClockTime = savedLighting.ClockTime
		        Lighting.FogEnd = savedLighting.FogEnd
		        Lighting.FogColor = savedLighting.FogColor
		        for obj, enabled in pairs(savedEffects) do if obj.Parent then obj.Enabled = enabled end end
		        fpsBtn.Text = "FPS Boost: OFF"
		        fpsBtn.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
	end
end)

espBtn.MouseButton1Click:Connect(function()
	    espEnabled = not espEnabled
	    if espEnabled then
		        for obj in pairs(tickets) do addESP(obj) end
		        espBtn.Text = "Ticket ESP: ON"
		        espBtn.BackgroundColor3 = Color3.fromRGB(25, 125, 65)
	else
		        for obj in pairs(highlights) do removeESP(obj) end
		        espBtn.Text = "Ticket ESP: OFF"
	        espBtn.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
	end
end)

local function setPlatform(state)
	    platformEnabled = state
	    if state then
		        local hrp = getRoot()
		        if not hrp then platformEnabled = false; return end
		        if not platformCenter then buildPlatform(hrp) end
		        ensurePlatform()
		        returnToPlatform(hrp)
		        platformBtn.Text = "Sky Platform: ON"
		        platformBtn.BackgroundColor3 = Color3.fromRGB(25, 125, 65)
	else
		        removePlatform()
		        platformBtn.Text = "Sky Platform: OFF"
		        platformBtn.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
	end
end

platformBtn.MouseButton1Click:Connect(function() setPlatform(not platformEnabled) end)

local function setFarming(state)
	    if state == farming then return end
	    if state then
		        local hrp = getRoot()
		        if not hrp then status.Text = "Character not ready"; return end
		        if not platformCenter then buildPlatform(hrp) end
		        ensurePlatform()
		        farming = true
		        platformEnabled = true
		        returnToPlatform(hrp)
		        platformBtn.Text = "Sky Platform: ON"
		        platformBtn.BackgroundColor3 = Color3.fromRGB(25, 125, 65)
		        farmBtn.Text = "Auto Farm: ON"
		        farmBtn.BackgroundColor3 = Color3.fromRGB(25, 125, 65)
	else
		        farming = false
		        local hrp = getRoot()
		        if hrp and groundCFrame then hrp.CFrame = groundCFrame; hrp.AssemblyLinearVelocity = Vector3.zero end
		        removePlatform()
		        platformEnabled = false
		        platformBtn.Text = "Sky Platform: OFF"
		        platformBtn.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
		        farmBtn.Text = "Auto Farm: OFF"
		        farmBtn.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
	end
end

farmBtn.MouseButton1Click:Connect(function() setFarming(not farming) end)
icon.MouseButton1Click:Connect(function() frame.Visible = not frame.Visible end)
close.MouseButton1Click:Connect(function() frame.Visible = false end)

local function farmStep()
	    local hrp = getRoot()
	    if not hrp then return end
	    ensurePlatform()
	    local part, obj = findNearest(hrp, true)
	    if not part then
		        if platformStandCFrame and (hrp.Position - platformStandCFrame.Position).Magnitude > 20 then returnToPlatform(hrp) end
		        return
	end
	    attempts[obj] = (attempts[obj] or 0) + 1
	    if attempts[obj] > Config.MaxAttempts then
		        skipUntil[obj] = os.clock() + Config.SkipSeconds
		        attempts[obj] = nil
		        return
	end
	    lastTarget = obj
	    collectAt(hrp, part)
	    task.wait(Config.StayTime)
	    local current = getRoot()
	    if current and farming then returnToPlatform(current) end
end

task.spawn(function()
	    while alive and gui.Parent do
		        if farming then
			            local ok, err = pcall(farmStep)
			            if not ok then warn("KAI Auto Farm error: " .. tostring(err)) end
			            farmBtn.Text = "Auto Farm: ON"
		end
		        task.wait(Config.FarmDelay)
	end
end)

player.CharacterAdded:Connect(function()
	    task.wait(1)
	    if farming then
		        local hrp = getRoot()
		        if hrp then returnToPlatform(hrp) end
	end
end)

gui.Destroying:Connect(function()
	    alive = false
	    farming = false
	    removePlatform()
	    for obj in pairs(highlights) do removeESP(obj) end
end)

print("KAI EVADE V1.0 loaded")
