local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local VirtualUser = game:GetService("VirtualUser")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera
local mouse = player:GetMouse()

local cfg = {
	Fly = false,
	FlySpeed = 80,
	Noclip = false,
	SpeedHack = false,
	WalkSpeed = 56,
	JumpPower = 95,
	InfJump = false,
	Fullbright = false,
	ClickTP = false,
	AutoFruit = false,
	AntiAFK = true,
	SavedPos = nil
}

local origLight = {
	Ambient = Lighting.Ambient,
	Brightness = Lighting.Brightness,
	ClockTime = Lighting.ClockTime,
	FogEnd = Lighting.FogEnd
}

-- مانع الخمول (Anti-AFK)
player.Idled:Connect(function()
	if cfg.AntiAFK then
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.zero)
	end
end)

-- بناء الواجهة
local gui = Instance.new("ScreenGui")
gui.Name = "W6ndByWendStore"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 325, 0, 455)
main.Position = UDim2.new(0.04, 0, 0.17, 0)
main.BackgroundColor3 = Color3.fromRGB(15, 17, 23)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)

local mainStroke = Instance.new("UIStroke", main)
mainStroke.Thickness = 1.5
mainStroke.Color = Color3.fromRGB(0, 170, 255)

local grad = Instance.new("UIGradient", mainStroke)
grad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 185, 255)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(120, 90, 255)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 220, 170))
})

local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 48)
topBar.BackgroundColor3 = Color3.fromRGB(24, 28, 38)
topBar.BorderSizePixel = 0
topBar.Parent = main
Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 14)

local titleLbl = Instance.new("TextLabel")
titleLbl.Size = UDim2.new(1, -16, 0, 24)
titleLbl.Position = UDim2.new(0, 12, 0, 4)
titleLbl.BackgroundTransparency = 1
titleLbl.Text = "W6nd by wend store"
titleLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.Font = Enum.Font.GothamBold
titleLbl.TextSize = 16
titleLbl.Parent = topBar

local subLbl = Instance.new("TextLabel")
subLbl.Size = UDim2.new(1, -16, 0, 16)
subLbl.Position = UDim2.new(0, 12, 0, 26)
subLbl.BackgroundTransparency = 1
subLbl.Text = "All-in-One Hub | RightShift لإخفاء القائمة"
subLbl.TextColor3 = Color3.fromRGB(130, 185, 255)
subLbl.TextXAlignment = Enum.TextXAlignment.Left
subLbl.Font = Enum.Font.Gotham
subLbl.TextSize = 11
subLbl.Parent = topBar

local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -16, 1, -82)
scroll.Position = UDim2.new(0, 8, 0, 54)
scroll.BackgroundTransparency = 1
scroll.ScrollBarThickness = 4
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.Parent = main

local layout = Instance.new("UIListLayout", scroll)
layout.Padding = UDim.new(0, 6)
layout.SortOrder = Enum.SortOrder.LayoutOrder

local footer = Instance.new("TextLabel")
footer.Size = UDim2.new(1, -16, 0, 22)
footer.Position = UDim2.new(0, 8, 1, -25)
footer.BackgroundTransparency = 1
footer.Text = "الحالة: جاهز • Anti-AFK مفعل"
footer.TextColor3 = Color3.fromRGB(150, 165, 195)
footer.Font = Enum.Font.GothamSemibold
footer.TextSize = 11
footer.Parent = main

local function setStatus(txt)
	footer.Text = "الحالة: " .. txt
end

local function makeSection(name)
	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, 0, 0, 22)
	lbl.BackgroundTransparency = 1
	lbl.Text = "— " .. name .. " —"
	lbl.TextColor3 = Color3.fromRGB(120, 190, 255)
	lbl.Font = Enum.Font.GothamBold
	lbl.TextSize = 12
	lbl.Parent = scroll
end

local function makeToggle(text, defaultOn, callback)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, 0, 0, 32)
	btn.BackgroundColor3 = defaultOn and Color3.fromRGB(32, 130, 88) or Color3.fromRGB(30, 35, 46)
	btn.Text = text .. (defaultOn and " : ON" or " : OFF")
	btn.TextColor3 = Color3.fromRGB(240, 244, 252)
	btn.Font = Enum.Font.GothamSemibold
	btn.TextSize = 12
	btn.Parent = scroll
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

	local s = Instance.new("UIStroke", btn)
	s.Color = Color3.fromRGB(55, 65, 85)
	s.Thickness = 1

	local state = defaultOn
	btn.MouseButton1Click:Connect(function()
		state = not state
		btn.Text = text .. (state and " : ON" or " : OFF")
		btn.BackgroundColor3 = state and Color3.fromRGB(32, 130, 88) or Color3.fromRGB(30, 35, 46)
		callback(state)
	end)
end

local function makeAction(text, col, callback)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, 0, 0, 32)
	btn.BackgroundColor3 = col
	btn.Text = text
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.Font = Enum.Font.GothamSemibold
	btn.TextSize = 12
	btn.Parent = scroll
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
	btn.MouseButton1Click:Connect(callback)
end

-- نظام الطيران
local bv, bg
local function setFly(state)
	cfg.Fly = state
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChildOfClass("Humanoid")

	if state and hrp and hum then
		hum.PlatformStand = true
		bv = Instance.new("BodyVelocity", hrp)
		bv.MaxForce = Vector3.one * 1e5
		bv.Velocity = Vector3.zero

		bg = Instance.new("BodyGyro", hrp)
		bg.MaxTorque = Vector3.one * 1e5
		bg.P = 1e4
		bg.CFrame = hrp.CFrame
		setStatus("طيران مفعل (السرعة: " .. cfg.FlySpeed .. ")")
	else
		if bv then bv:Destroy() bv = nil end
		if bg then bg:Destroy() bg = nil end
		if hum then hum.PlatformStand = false end
		setStatus("تم إيقاف الطيران")
	end
end

-- التحديث المستمر
RunService.RenderStepped:Connect(function()
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChildOfClass("Humanoid")

	if hum then
		hum.UseJumpPower = true
		hum.WalkSpeed = cfg.SpeedHack and cfg.WalkSpeed or 16
		hum.JumpPower = cfg.SpeedHack and cfg.JumpPower or 50
	end

	if cfg.Noclip and char then
		for _, part in ipairs(char:GetDescendants()) do
			if part:IsA("BasePart") then
				part.CanCollide = false
			end
		end
	end

	if cfg.Fullbright then
		Lighting.Ambient = Color3.new(1, 1, 1)
		Lighting.Brightness = 2
		Lighting.ClockTime = 14
		Lighting.FogEnd = 1e5
	end

	if cfg.Fly and hrp and bv and bg then
		local dir = Vector3.zero
		if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += camera.CFrame.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= camera.CFrame.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir += camera.CFrame.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir -= camera.CFrame.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.yAxis end
		if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.yAxis end

		bv.Velocity = (dir.Magnitude > 0 and dir.Unit or Vector3.zero) * cfg.FlySpeed
		bg.CFrame = camera.CFrame
	end
end)

-- قفز لا نهائي
UserInputService.JumpRequest:Connect(function()
	if cfg.InfJump then
		local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
		if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
	end
end)

-- انتقال بالماوس (Ctrl + كليك يسار)
mouse.Button1Down:Connect(function()
	if cfg.ClickTP and UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
		local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		if hrp and mouse.Hit then
			hrp.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 3, 0))
			setStatus("انتقال سريع لمؤشر الماوس")
		end
	end
end)

-- سحب الفواكه القريبة (مفيد في Chop a Tree and Grow an Egg)
task.spawn(function()
	while task.wait(0.35) do
		if cfg.AutoFruit then
			local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
			if hrp then
				for _, obj in ipairs(workspace:GetDescendants()) do
					if obj:IsA("BasePart") and not obj.Anchored then
						local n = string.lower(obj.Name)
						if string.find(n, "fruit") or string.find(n, "apple") or string.find(n, "banana") or string.find(n, "berry") then
							if (obj.Position - hrp.Position).Magnitude < 140 then
								obj.CFrame = hrp.CFrame
							end
						end
					end
				end
			end
		end
	end
end)

player.CharacterAdded:Connect(function()
	task.wait(0.6)
	if cfg.Fly then setFly(false) end
end)

-- الأقسام والأزرار
makeSection("الحركة والطيران")
makeToggle("طيران حر (F)", false, setFly)
makeToggle("اختراق الجدران (G)", false, function(v)
	cfg.Noclip = v
	setStatus(v and "اختراق الجدران مفعل" or "اختراق الجدران متوقف")
end)
makeToggle("سرعة وقفز عالي", false, function(v)
	cfg.SpeedHack = v
	setStatus(v and "السرعة والقفز العالي مفعل" or "السرعة الطبيعية")
end)
makeToggle("قفز لا نهائي (Inf Jump)", false, function(v)
	cfg.InfJump = v
	setStatus(v and "القفز اللانهائي مفعل" or "القفز اللانهائي متوقف")
end)
makeAction("تغيير سرعة الطيران (+20)", Color3.fromRGB(58, 74, 108), function()
	cfg.FlySpeed = (cfg.FlySpeed >= 200) and 60 or (cfg.FlySpeed + 20)
	setStatus("سرعة الطيران: " .. cfg.FlySpeed)
end)

makeSection("الانتقال والجمع")
makeToggle("انتقال بالماوس (Ctrl+Click)", false, function(v)
	cfg.ClickTP = v
	setStatus(v and "اضغط Ctrl + كليك يسار" or "الانتقال بالماوس متوقف")
end)
makeToggle("سحب الفواكه القريبة", false, function(v)
	cfg.AutoFruit = v
	setStatus(v and "سحب الفواكه مفعل" or "سحب الفواكه متوقف")
end)
makeAction("حفظ موقعي الحالي", Color3.fromRGB(45, 92, 165), function()
	local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if hrp then cfg.SavedPos = hrp.CFrame; setStatus("تم حفظ الموقع") end
end)
makeAction("انتقال للموقع المحفوظ", Color3.fromRGB(92, 62, 155), function()
	local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if hrp and cfg.SavedPos then hrp.CFrame = cfg.SavedPos + Vector3.new(0, 3, 0); setStatus("تم الانتقال للموقع المحفوظ") else setStatus("احفظ موقعاً أولاً") end
end)

makeSection("الإضاءة والحماية")
makeToggle("إضاءة كاملة (Fullbright)", false, function(v)
	cfg.Fullbright = v
	if not v then
		Lighting.Ambient = origLight.Ambient
		Lighting.Brightness = origLight.Brightness
		Lighting.ClockTime = origLight.ClockTime
		Lighting.FogEnd = origLight.FogEnd
	end
	setStatus(v and "إضاءة كاملة مفعلة" or "إضاءة الماب الأصلية")
end)
makeToggle("منع الطرد عند الخمول (Anti-AFK)", true, function(v)
	cfg.AntiAFK = v
	setStatus(v and "Anti-AFK مفعل" or "Anti-AFK متوقف")
end)

UserInputService.InputBegan:Connect(function(input, gp)
	if gp then return end
	if input.KeyCode == Enum.KeyCode.F then
		setFly(not cfg.Fly)
	elseif input.KeyCode == Enum.KeyCode.G then
		cfg.Noclip = not cfg.Noclip
		setStatus(cfg.Noclip and "اختراق الجدران مفعل" or "اختراق الجدران متوقف")
	elseif input.KeyCode == Enum.KeyCode.RightShift then
		main.Visible = not main.Visible
	end
end)