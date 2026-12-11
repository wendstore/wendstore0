local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

local vip = {
	AutoChop = false,
	ChopSpeed = 0.08, -- كلما قل الرقم زادت سرعة الضرب (انتبه لا ينزل عن 0.05 عشان ما يعلق)
	AutoFruit = false,
	Fly = false,
	FlySpeed = 85,
	Noclip = false,
	FastMove = false,
	WalkSpeed = 52,
	JumpPower = 90,
	SavedBase = nil
}

-- واجهة VIP فخمة
local gui = Instance.new("ScreenGui")
gui.Name = "W6ndChopEggVIP"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 340, 0, 480)
main.Position = UDim2.new(0.03, 0, 0.15, 0)
main.BackgroundColor3 = Color3.fromRGB(13, 14, 20)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 16)

local stroke = Instance.new("UIStroke", main)
stroke.Thickness = 1.8
stroke.Color = Color3.fromRGB(255, 195, 70)

local strokeGrad = Instance.new("UIGradient", stroke)
strokeGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 200, 75)),
	ColorSequenceKeypoint.new(0.5, ColorSequenceKeypoint.new(155, 85, 255)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 200, 75))
})

local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 56)
top.BackgroundColor3 = Color3.fromRGB(22, 24, 34)
top.BorderSizePixel = 0
top.Parent = main
Instance.new("UICorner", top).CornerRadius = UDim.new(0, 16)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -20, 0, 26)
title.Position = UDim2.new(0, 14, 0, 6)
title.BackgroundTransparency = 1
title.Text = "W6nd Chop & Egg • VIP EDITION"
title.TextColor3 = Color3.fromRGB(255, 215, 105)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBlack
title.TextSize = 16
title.Parent = top

local sub = Instance.new("TextLabel")
sub.Size = UDim2.new(1, -20, 0, 18)
sub.Position = UDim2.new(0, 14, 0, 31)
sub.BackgroundTransparency = 1
sub.Text = "by wend store | RightShift لإخفاء القائمة"
sub.TextColor3 = Color3.fromRGB(175, 180, 205)
sub.TextXAlignment = Enum.TextXAlignment.Left
sub.Font = Enum.Font.GothamMedium
sub.TextSize = 11
sub.Parent = top

local statusLbl = Instance.new("TextLabel")
statusLbl.Size = UDim2.new(1, -24, 0, 24)
statusLbl.Position = UDim2.new(0, 12, 0, 62)
statusLbl.BackgroundColor3 = Color3.fromRGB(20, 22, 31)
statusLbl.Text = "الحالة: جاهز للعمل بكفاءة عالية"
statusLbl.TextColor3 = Color3.fromRGB(120, 235, 175)
statusLbl.Font = Enum.Font.GothamSemibold
statusLbl.TextSize = 11
statusLbl.Parent = main
Instance.new("UICorner", statusLbl).CornerRadius = UDim.new(0, 8)

local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -20, 1, -98)
scroll.Position = UDim2.new(0, 10, 0, 92)
scroll.BackgroundTransparency = 1
scroll.ScrollBarThickness = 4
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.Parent = main

local layout = Instance.new("UIListLayout", scroll)
layout.Padding = UDim.new(0, 7)
layout.SortOrder = Enum.SortOrder.LayoutOrder

local function setStatus(msg, col)
	statusLbl.Text = "الحالة: " .. msg
	statusLbl.TextColor3 = col or Color3.fromRGB(120, 235, 175)
end

local function section(txt)
	local l = Instance.new("TextLabel")
	l.Size = UDim2.new(1, 0, 0, 22)
	l.BackgroundTransparency = 1
	l.Text = "◆ " .. txt .. " ◆"
	l.TextColor3 = Color3.fromRGB(255, 205, 95)
	l.Font = Enum.Font.GothamBold
	l.TextSize = 12
	l.Parent = scroll
end

local function toggleBtn(txt, cb)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, 0, 0, 34)
	b.BackgroundColor3 = Color3.fromRGB(27, 30, 42)
	b.Text = txt .. "  [ OFF ]"
	b.TextColor3 = Color3.fromRGB(235, 238, 248)
	b.Font = Enum.Font.GothamBold
	b.TextSize = 12
	b.Parent = scroll
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 9)

	local bs = Instance.new("UIStroke", b)
	bs.Color = Color3.fromRGB(65, 72, 95)
	bs.Thickness = 1

	local active = false
	b.MouseButton1Click:Connect(function()
		active = not active
		b.Text = txt .. (active and "  [ ON ]" or "  [ OFF ]")
		local targetCol = active and Color3.fromRGB(34, 138, 92) or Color3.fromRGB(27, 30, 42)
		TweenService:Create(b, TweenInfo.new(0.18), {BackgroundColor3 = targetCol}):Play()
		cb(active)
	end)
end

local function actionBtn(txt, bgCol, cb)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, 0, 0, 34)
	b.BackgroundColor3 = bgCol
	b.Text = txt
	b.TextColor3 = Color3.fromRGB(255, 255, 255)
	b.Font = Enum.Font.GothamBold
	b.TextSize = 12
	b.Parent = scroll
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 9)
	b.MouseButton1Click:Connect(cb)
end

-- ضرب سريع وتكرار التفعيل مع الأشجار والأدوات القريبة
local function triggerNearbyChop()
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if not char or not hrp then return end

	-- 1) تفعيل الأداة الحالية (فأس / أداة تقطيع)
	local tool = char:FindFirstChildOfClass("Tool")
	if tool then
		pcall(function()
			tool:Activate()
		end)
	end

	-- 2) تفعيل ClickDetector أو ProximityPrompt على الأشجار/القطع القريبة بأمان
	local count = 0
	for _, obj in ipairs(workspace:GetDescendants()) do
		if count >= 25 then break end -- حد أقصى لكل دورة لمنع التعليق والكراش
		if obj:IsA("ClickDetector") and obj.Parent and obj.Parent:IsA("BasePart") then
			if (obj.Parent.Position - hrp.Position).Magnitude <= 35 then
				pcall(function() fireclickdetector(obj) end)
				count += 1
			end
		elseif obj:IsA("ProximityPrompt") and obj.Parent and obj.Parent:IsA("BasePart") then
			if (obj.Parent.Position - hrp.Position).Magnitude <= 35 then
				pcall(function() fireproximityprompt(obj) end)
				count += 1
			end
		end
	end
end

task.spawn(function()
	while true do
		if vip.AutoChop then
			triggerNearbyChop()
		end
		task.wait(vip.ChopSpeed)
	end
end)

-- سحب الفواكه القريبة لتسريع التجميع
task.spawn(function()
	while task.wait(0.35) do
		if vip.AutoFruit then
			local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
			if hrp then
				local pulled = 0
				for _, obj in ipairs(workspace:GetDescendants()) do
					if pulled >= 20 then break end
					if obj:IsA("BasePart") and not obj.Anchored then
						local n = string.lower(obj.Name)
						if string.find(n, "fruit") or string.find(n, "apple") or string.find(n, "banana") or string.find(n, "berry") or string.find(n, "seed") then
							if (obj.Position - hrp.Position).Magnitude <= 150 then
								pcall(function()
									obj.CFrame = hrp.CFrame
								end)
								pulled += 1
							end
						end
					end
				end
			end
		end
	end
end)

-- الطيران
local bv, bg
local function setFly(state)
	vip.Fly = state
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
		setStatus("الطيران مفعل (السرعة: " .. vip.FlySpeed .. ")")
	else
		if bv then bv:Destroy() bv = nil end
		if bg then bg:Destroy() bg = nil end
		if hum then hum.PlatformStand = false end
		setStatus("تم إيقاف الطيران")
	end
end

RunService.RenderStepped:Connect(function()
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChildOfClass("Humanoid")

	if hum then
		hum.UseJumpPower = true
		hum.WalkSpeed = vip.FastMove and vip.WalkSpeed or 16
		hum.JumpPower = vip.FastMove and vip.JumpPower or 50
	end

	if vip.Noclip and char then
		for _, part in ipairs(char:GetDescendants()) do
			if part:IsA("BasePart") then
				part.CanCollide = false
			end
		end
	end

	if vip.Fly and hrp and bv and bg then
		local dir = Vector3.zero
		if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += camera.CFrame.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= camera.CFrame.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir += camera.CFrame.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir -= camera.CFrame.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.yAxis end
		if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.yAxis end

		bv.Velocity = (dir.Magnitude > 0 and dir.Unit or Vector3.zero) * vip.FlySpeed
		bg.CFrame = camera.CFrame
	end
end)

player.CharacterAdded:Connect(function()
	task.wait(0.6)
	if vip.Fly then setFly(false) end
end)

-- الأقسام
section("التقطيع والجمع")
toggleBtn("ضرب فائق التتابع (Turbo Chop)", function(v)
	vip.AutoChop = v
	setStatus(v and "الضرب السريع مفعل (ضغط متواصل)" or "الضرب السريع متوقف")
end)
actionBtn("تبديل سرعة الضرب (0.06s - 0.20s)", Color3.fromRGB(115, 72, 25), function()
	if vip.ChopSpeed <= 0.06 then
		vip.ChopSpeed = 0.20
	elseif vip.ChopSpeed <= 0.12 then
		vip.ChopSpeed = 0.06
	else
		vip.ChopSpeed = 0.10
	end
	setStatus("فاصل الضرب الحالي: " .. tostring(vip.ChopSpeed) .. "s")
end)
toggleBtn("سحب الفواكه القريبة تلقائياً", function(v)
	vip.AutoFruit = v
	setStatus(v and "سحب الفواكه مفعل" or "سحب الفواكه متوقف")
end)

section("الحركة والعودة للبيضة")
toggleBtn("طيران VIP (F)", function(v)
	setFly(v)
end)
toggleBtn("اختراق الجدران (G)", function(v)
	vip.Noclip = v
	setStatus(v and "اختراق الجدران مفعل" or "اختراق الجدران متوقف")
end)
toggleBtn("سرعة وقفز عالي", function(v)
	vip.FastMove = v
	setStatus(v and "السرعة والقفز العالي مفعل" or "السرعة الطبيعية")
end)
actionBtn("حفظ موقع القاعدة / البيضة", Color3.fromRGB(45, 95, 175), function()
	local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if hrp then
		vip.SavedBase = hrp.CFrame
		setStatus("تم حفظ موقع القاعدة بنجاح")
	end
end)
actionBtn("عودة سريعة للقاعدة / البيضة", Color3.fromRGB(102, 58, 175), function()
	local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if hrp and vip.SavedBase then
		hrp.CFrame = vip.SavedBase + Vector3.new(0, 3, 0)
		setStatus("تمت العودة إلى القاعدة")
	else
		setStatus("احفظ موقع القاعدة أولاً", Color3.fromRGB(255, 170, 80))
	end
end)

UserInputService.InputBegan:Connect(function(input, gp)
	if gp then return end
	if input.KeyCode == Enum.KeyCode.F then
		setFly(not vip.Fly)
	elseif input.KeyCode == Enum.KeyCode.G then
		vip.Noclip = not vip.Noclip
		setStatus(vip.Noclip and "اختراق الجدران مفعل" or "اختراق الجدران متوقف")
	elseif input.KeyCode == Enum.KeyCode.RightShift then
		main.Visible = not main.Visible
	end
end)
