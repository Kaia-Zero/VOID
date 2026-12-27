--[[
	Nova UI  —  Roblox UI Library (LocalScript)
	SPECTRA compatible  ·  Theme: Midnight Purple
	RightShift = ซ่อน/แสดง
]]

local Players          = game:GetService("Players")
local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService       = game:GetService("RunService")
local Lighting         = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
local PlayerGui   = LocalPlayer:WaitForChild("PlayerGui")

--==================== THEME ====================--
local T = {
	Bg        = Color3.fromRGB(15, 12, 26),
	Sidebar   = Color3.fromRGB(10, 8, 19),
	Panel     = Color3.fromRGB(23, 18, 39),
	Row       = Color3.fromRGB(31, 24, 52),
	Stroke    = Color3.fromRGB(49, 38, 79),
	Accent    = Color3.fromRGB(150, 92, 255),
	AccentDim = Color3.fromRGB(58, 30, 112),
	Text      = Color3.fromRGB(237, 233, 250),
	Sub       = Color3.fromRGB(146, 136, 176),
	Dim       = Color3.fromRGB(82, 72, 112),
	Off       = Color3.fromRGB(46, 38, 71),
	White     = Color3.new(1, 1, 1),
	Font      = Enum.Font.Gotham,
	Medium    = Enum.Font.GothamMedium,
	Bold      = Enum.Font.GothamBold,
	ToggleKey = Enum.KeyCode.RightShift,
}
local W, H, SIDE = 660, 450, 170
local Conns = {}

-- ย่อ UI ตามขนาดจอ: ปรับเลขนี้ได้ (กว้าง/สูงไม่เกินสัดส่วนของจอ)
local MAX_W, MAX_H = .6, .7
local function ScreenSize()
	local camera = workspace.CurrentCamera
	local v = camera and camera.ViewportSize
	if v and v.X > 100 and v.Y > 100 then return v end
	return Vector2.new(1280, 720) -- กล้องยังไม่พร้อม
end
local UserScale = 1
local function CalcFit()
	local v = ScreenSize()
	local auto = math.min(1, v.X * MAX_W / W, v.Y * MAX_H / H)
	local limit = math.min(v.X * .95 / W, v.Y * .95 / H) -- ไม่ให้ล้นจอ
	return math.min(math.max(auto * UserScale, .25), limit)
end
local Fit = CalcFit()

--==================== UTILS ====================--
local function New(class, props, children)
	local obj = Instance.new(class)
	local parent
	for k, v in pairs(props or {}) do
		if k == "Parent" then parent = v else obj[k] = v end
	end
	for _, c in ipairs(children or {}) do c.Parent = obj end
	if parent then obj.Parent = parent end
	return obj
end

local function Corner(r)
	return New("UICorner", {CornerRadius = (r == "full") and UDim.new(1, 0) or UDim.new(0, r or 6)})
end

local function Stroke(color, thick, trans)
	return New("UIStroke", {
		Color = color or T.Stroke, Thickness = thick or 1, Transparency = trans or 0,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	})
end

local function Tween(obj, t, goal, style, dir, delay)
	local tw = TweenService:Create(obj, TweenInfo.new(t, style or Enum.EasingStyle.Quint,
		dir or Enum.EasingDirection.Out, 0, false, delay or 0), goal)
	tw:Play()
	return tw
end

local function Label(props)
	local base = {
		BackgroundTransparency = 1, Font = T.Font, TextColor3 = T.Text,
		TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
	}
	for k, v in pairs(props) do base[k] = v end
	return New("TextLabel", base)
end

local function Seg(parent, x, y, w, h, rot, color)
	return New("Frame", {
		Parent = parent, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(x, y),
		Size = UDim2.fromOffset(w, h), Rotation = rot or 0,
		BackgroundColor3 = color or T.White, BorderSizePixel = 0,
	}, {Corner(2)})
end

--==================== ICONS (วาดด้วยโค้ด) ====================--
local function MakeIcon(kind, parent, color, size, bg)
	local holder = New("Frame", {
		Name = "Icon_" .. kind, Parent = parent, BackgroundTransparency = 1,
		Size = UDim2.fromOffset(18, 18),
	})
	if size and size ~= 18 then New("UIScale", {Parent = holder, Scale = size / 18}) end

	local parts = {}
	local function line(x, y, w, h, rot)
		local f = Seg(holder, x, y, w, h, rot, color)
		table.insert(parts, {f, "BackgroundColor3"})
		return f
	end
	local function ring(x, y, w, h, th, rad)
		local f = New("Frame", {
			Parent = holder, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(x, y),
			Size = UDim2.fromOffset(w, h), BackgroundTransparency = 1,
		})
		New("UICorner", {Parent = f, CornerRadius = rad or UDim.new(1, 0)})
		local s = New("UIStroke", {Parent = f, Color = color, Thickness = th or 1.5})
		table.insert(parts, {s, "Color"})
		return f
	end
	local function dot(x, y, d)
		local f = line(x, y, d, d)
		f.UICorner.CornerRadius = UDim.new(1, 0)
		return f
	end
	local function knob(x, y, d)
		local f = ring(x, y, d, d, 1.5)
		f.BackgroundTransparency = 0
		f.BackgroundColor3 = bg or T.Sidebar
		return f
	end

	if kind == "eye" then
		ring(9, 9, 16, 10, 1.5); dot(9, 9, 4)
	elseif kind == "combat" then
		ring(9, 9, 11, 11, 1.5)
		line(9, 1.5, 1.5, 4); line(9, 16.5, 1.5, 4)
		line(1.5, 9, 4, 1.5); line(16.5, 9, 4, 1.5)
		dot(9, 9, 2.5)
	elseif kind == "world" then
		ring(9, 9, 16, 16, 1.5); ring(9, 9, 7, 16, 1.2); line(9, 9, 16, 1.2)
	elseif kind == "view" then
		ring(9, 7.5, 16, 11, 1.5, UDim.new(0, 2)); line(9, 13.8, 1.5, 3); line(9, 15.8, 8, 1.5)
	elseif kind == "configs" then
		for _, y in ipairs({4, 9, 14}) do line(9, y, 16, 1.5) end
		knob(5, 4, 5); knob(12.5, 9, 5); knob(7, 14, 5)
	elseif kind == "gear" then
		for i = 0, 7 do
			local a = math.rad(i * 45)
			line(9 + math.cos(a) * 6.3, 9 + math.sin(a) * 6.3, 3, 3.5, i * 45 + 90)
		end
		local r = ring(9, 9, 10, 10, 2.2)
		r.BackgroundTransparency = 0
		r.BackgroundColor3 = bg or T.Bg
	elseif kind == "close" then
		line(9, 9, 14, 1.8, 45); line(9, 9, 14, 1.8, -45)
	elseif kind == "minimize" then
		line(9, 9, 12, 1.8)
	elseif kind == "chevron" then
		line(7, 8, 6.2, 1.6, 45); line(11, 8, 6.2, 1.6, -45)
	end

	local obj = {Frame = holder}
	function obj:SetColor(c, t)
		for _, p in ipairs(parts) do
			if t then Tween(p[1], t, {[p[2]] = c}) else p[1][p[2]] = c end
		end
	end
	return obj
end

--==================== ROOT ====================--
local Old = PlayerGui:FindFirstChild("SpectraUI")
if Old then Old:Destroy() end

local Gui = New("ScreenGui", {
	Name = "SpectraUI", ResetOnSpawn = false, IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling, Parent = PlayerGui,
})

local Holder = New("Frame", {
	Parent = Gui, AnchorPoint = Vector2.new(.5, 0), Position = UDim2.new(.5, 0, .5, -H * Fit / 2),
	Size = UDim2.fromOffset(W, H), BackgroundTransparency = 1,
})
local Scale = New("UIScale", {Parent = Holder, Scale = .88 * Fit})

-- เงา (หลายชั้น)
local Shadows = {}
for i = 1, 4 do
	local s = New("Frame", {
		Parent = Holder, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.new(.5, 0, .5, 5),
		Size = UDim2.new(1, i * 9, 1, i * 9), BackgroundColor3 = Color3.new(0, 0, 0),
		BackgroundTransparency = 1, ZIndex = 0,
	}, {Corner(10 + i * 4)})
	Shadows[i] = {s, .76 + i * .055}
end

local Main = New("CanvasGroup", {
	Parent = Holder, Size = UDim2.fromScale(1, 1), BackgroundColor3 = T.Bg,
	GroupTransparency = 1, ZIndex = 1,
}, {Corner(8)})

local Outline = New("Frame", {Parent = Holder, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 5}, {Corner(8)})
local OutlineStroke = Stroke(T.Stroke, 1, 1); OutlineStroke.Parent = Outline

--==================== POPUP SYSTEM ====================--
local Overlay = New("Frame", {Parent = Main, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 50})
local Blocker = New("TextButton", {
	Parent = Overlay, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
	Text = "", Visible = false, ZIndex = 1,
})
local ActivePopup

local function ClosePopup()
	if not ActivePopup then return end
	local p = ActivePopup; ActivePopup = nil
	Blocker.Visible = false
	if p.onClose then p.onClose() end
	Tween(p.frame, .16, {Size = UDim2.fromOffset(p.w, 0), BackgroundTransparency = 1}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	Tween(p.stroke, .16, {Transparency = 1})
	task.delay(.17, function() p.frame:Destroy() end)
end
Blocker.MouseButton1Click:Connect(ClosePopup)

local function OpenPopup(anchor, w, h, build, onClose)
	ClosePopup()
	local s = Scale.Scale
	local rel = (anchor.AbsolutePosition - Main.AbsolutePosition) / s
	local aSize = anchor.AbsoluteSize / s
	local x = math.clamp(rel.X + aSize.X - w, 8, W - w - 8)
	local below = rel.Y + aSize.Y + 4
	local up = below + h > H - 8

	local frame = New("Frame", {
		Parent = Overlay, ZIndex = 2, ClipsDescendants = true,
		AnchorPoint = Vector2.new(0, up and 1 or 0),
		Position = UDim2.fromOffset(x, up and (rel.Y - 4) or below),
		Size = UDim2.fromOffset(w, 0), BackgroundColor3 = T.Panel,
	}, {
		Corner(6),
		New("UIPadding", {
			PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4),
			PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4),
		}),
	})
	local st = Stroke(T.Stroke); st.Parent = frame
	build(frame, ClosePopup)
	Blocker.Visible = true
	ActivePopup = {frame = frame, w = w, onClose = onClose, stroke = st}
	Tween(frame, .3, {Size = UDim2.fromOffset(w, h)})
end

--==================== COMPONENTS ====================--
local Palette = {
	T.Accent, Color3.fromRGB(0, 220, 255), Color3.fromRGB(50, 120, 255), Color3.fromRGB(60, 220, 120),
	Color3.fromRGB(255, 200, 50), Color3.fromRGB(255, 130, 40), Color3.fromRGB(160, 80, 255),
	Color3.fromRGB(255, 90, 200), Color3.fromRGB(240, 240, 240), Color3.fromRGB(110, 110, 120),
}

local function MakeRow(parent, text, order, height)
	local row = New("Frame", {
		Parent = parent, LayoutOrder = order, Size = UDim2.new(1, 0, 0, height or 30),
		BackgroundColor3 = T.Row, BackgroundTransparency = 1,
	}, {Corner(5)})
	local lbl = Label({Parent = row, Position = UDim2.fromOffset(8, 0), Size = UDim2.new(.6, 0, 1, 0), Text = text})
	local right = New("Frame", {
		Parent = row, BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, .5),
		Position = UDim2.new(1, -8, .5, 0), Size = UDim2.new(.6, 0, 1, 0),
	})
	New("UIListLayout", {
		Parent = right, FillDirection = Enum.FillDirection.Horizontal,
		HorizontalAlignment = Enum.HorizontalAlignment.Right,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 10),
	})
	row.MouseEnter:Connect(function()
		Tween(row, .2, {BackgroundTransparency = 0})
		Tween(lbl, .2, {Position = UDim2.fromOffset(11, 0)})
	end)
	row.MouseLeave:Connect(function()
		Tween(row, .25, {BackgroundTransparency = 1})
		Tween(lbl, .25, {Position = UDim2.fromOffset(8, 0)})
	end)
	return row, right
end

local function MakeToggle(parent, default, callback)
	local state = default and true or false
	local btn = New("TextButton", {
		Parent = parent, LayoutOrder = 10, AutoButtonColor = false, Text = "",
		Size = UDim2.fromOffset(32, 17), BackgroundColor3 = state and T.Accent or T.Off,
	}, {Corner("full")})
	local st = Stroke(state and T.Accent or T.Stroke, 1, state and .35 or 0); st.Parent = btn
	local knob = New("Frame", {
		Parent = btn, AnchorPoint = Vector2.new(0, .5),
		Position = state and UDim2.new(1, -15, .5, 0) or UDim2.new(0, 2, .5, 0),
		Size = UDim2.fromOffset(13, 13), BackgroundColor3 = state and T.White or T.Sub,
	}, {Corner("full")})

	local function set(v, silent)
		state = v
		Tween(btn, .25, {BackgroundColor3 = v and T.Accent or T.Off})
		Tween(st, .25, {Color = v and T.Accent or T.Stroke, Transparency = v and .35 or 0})
		Tween(knob, .4, {
			Position = v and UDim2.new(1, -15, .5, 0) or UDim2.new(0, 2, .5, 0),
			BackgroundColor3 = v and T.White or T.Sub,
		}, Enum.EasingStyle.Back)
		Tween(knob, .1, {Size = UDim2.fromOffset(17, 11)}).Completed:Connect(function()
			Tween(knob, .25, {Size = UDim2.fromOffset(13, 13)}, Enum.EasingStyle.Back)
		end)
		if not silent and callback then task.spawn(callback, v) end
	end
	btn.MouseButton1Click:Connect(function() set(not state) end)
	return {Set = set, Get = function() return state end}
end

local function MakeGear(parent, callback)
	local b = New("TextButton", {
		Parent = parent, LayoutOrder = 1, AutoButtonColor = false, Text = "",
		BackgroundTransparency = 1, Size = UDim2.fromOffset(16, 16),
	})
	local ic = MakeIcon("gear", b, T.Sub, 15, T.Bg)
	ic.Frame.AnchorPoint = Vector2.new(.5, .5)
	ic.Frame.Position = UDim2.fromScale(.5, .5)
	local rot = 0
	b.MouseEnter:Connect(function()
		ic:SetColor(T.Text, .2); rot += 60
		Tween(ic.Frame, .5, {Rotation = rot})
	end)
	b.MouseLeave:Connect(function() ic:SetColor(T.Sub, .2) end)
	b.MouseButton1Click:Connect(function()
		rot += 180
		Tween(ic.Frame, .6, {Rotation = rot}, Enum.EasingStyle.Back)
		ic:SetColor(T.Accent, .15)
		task.delay(.35, function() ic:SetColor(T.Text, .2) end)
		if callback then task.spawn(callback) end
	end)
end

local function MakeSwatch(parent, color, callback)
	local cur = color
	local b = New("TextButton", {
		Parent = parent, LayoutOrder = 2, AutoButtonColor = false, Text = "",
		Size = UDim2.fromOffset(24, 13), BackgroundColor3 = cur,
	}, {Corner(4)})
	local st = Stroke(T.White, 1, .85); st.Parent = b
	b.MouseEnter:Connect(function() Tween(st, .2, {Transparency = .3}) end)
	b.MouseLeave:Connect(function() Tween(st, .2, {Transparency = .85}) end)
	b.MouseButton1Click:Connect(function()
		OpenPopup(b, 128, 53, function(pop, close)
			New("UIGridLayout", {
				Parent = pop, CellSize = UDim2.fromOffset(20, 20),
				CellPadding = UDim2.fromOffset(5, 5), SortOrder = Enum.SortOrder.LayoutOrder,
			})
			for i, c in ipairs(Palette) do
				local cb = New("TextButton", {Parent = pop, LayoutOrder = i, Text = "", AutoButtonColor = false, BackgroundColor3 = c}, {Corner(5)})
				local cs = Stroke(T.White, 1.5, c == cur and 0 or 1); cs.Parent = cb
				cb.MouseEnter:Connect(function() Tween(cs, .15, {Transparency = .3}) end)
				cb.MouseLeave:Connect(function() Tween(cs, .15, {Transparency = c == cur and 0 or 1}) end)
				cb.MouseButton1Click:Connect(function()
					cur = c
					Tween(b, .3, {BackgroundColor3 = c})
					close()
					if callback then task.spawn(callback, c) end
				end)
			end
		end)
	end)
end

local function MakeDropdown(parent, options, default, callback)
	local value = default or options[1]
	local b = New("TextButton", {
		Parent = parent, LayoutOrder = 5, AutoButtonColor = false, Text = "",
		Size = UDim2.fromOffset(0, 22), AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = T.Panel, BackgroundTransparency = 1,
	}, {Corner(5), New("UIPadding", {PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 4)})})
	local st = Stroke(T.Stroke, 1, 1); st.Parent = b
	New("UIListLayout", {
		Parent = b, FillDirection = Enum.FillDirection.Horizontal,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 3),
	})
	local txt = Label({
		Parent = b, LayoutOrder = 1, Size = UDim2.fromOffset(0, 22),
		AutomaticSize = Enum.AutomaticSize.X, TextSize = 11, TextColor3 = T.Sub, Text = value,
	})
	local chevHolder = New("Frame", {Parent = b, LayoutOrder = 2, Size = UDim2.fromOffset(14, 14), BackgroundTransparency = 1})
	local chev = MakeIcon("chevron", chevHolder, T.Sub, 14)

	b.MouseEnter:Connect(function() Tween(b, .2, {BackgroundTransparency = 0}); Tween(st, .2, {Transparency = 0}) end)
	b.MouseLeave:Connect(function() Tween(b, .2, {BackgroundTransparency = 1}); Tween(st, .2, {Transparency = 1}) end)

	b.MouseButton1Click:Connect(function()
		Tween(chev.Frame, .3, {Rotation = 180}); chev:SetColor(T.Accent, .2)
		Tween(txt, .2, {TextColor3 = T.Text})
		OpenPopup(b, math.max(120, b.AbsoluteSize.X), #options * 24 + 8, function(pop, close)
			New("UIListLayout", {Parent = pop, SortOrder = Enum.SortOrder.LayoutOrder})
			for i, opt in ipairs(options) do
				local sel = (opt == value)
				local ob = New("TextButton", {
					Parent = pop, LayoutOrder = i, AutoButtonColor = false, Text = "",
					Size = UDim2.new(1, 0, 0, 24), BackgroundColor3 = T.Row, BackgroundTransparency = 1,
				}, {Corner(4)})
				local ol = Label({
					Parent = ob, Position = UDim2.fromOffset(sel and 18 or 10, 0), Size = UDim2.new(1, -12, 1, 0),
					TextSize = 12, Text = opt, TextColor3 = sel and T.Accent or T.Text,
				})
				if sel then
					New("Frame", {
						Parent = ob, AnchorPoint = Vector2.new(0, .5), Position = UDim2.new(0, 8, .5, 0),
						Size = UDim2.fromOffset(4, 4), BackgroundColor3 = T.Accent,
					}, {Corner("full")})
				end
				local baseX = sel and 18 or 10
				ob.MouseEnter:Connect(function()
					Tween(ob, .15, {BackgroundTransparency = 0})
					Tween(ol, .2, {Position = UDim2.fromOffset(baseX + 4, 0)})
				end)
				ob.MouseLeave:Connect(function()
					Tween(ob, .15, {BackgroundTransparency = 1})
					Tween(ol, .2, {Position = UDim2.fromOffset(baseX, 0)})
				end)
				ob.MouseButton1Click:Connect(function()
					value = opt; txt.Text = opt
					close()
					if callback then task.spawn(callback, opt) end
				end)
			end
		end, function()
			Tween(chev.Frame, .3, {Rotation = 0}); chev:SetColor(T.Sub, .2)
			Tween(txt, .2, {TextColor3 = T.Sub})
		end)
	end)
	return {Get = function() return value end, Set = function(v) value = v; txt.Text = v end}
end

local function MakeSlider(container, text, min, max, default, suffix, callback, order)
	local row = New("Frame", {
		Parent = container, LayoutOrder = order, Size = UDim2.new(1, 0, 0, 46),
		BackgroundColor3 = T.Row, BackgroundTransparency = 1,
	}, {Corner(5)})
	Label({Parent = row, Position = UDim2.fromOffset(8, 4), Size = UDim2.new(1, -70, 0, 20), Text = text})
	local valLbl = Label({
		Parent = row, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 4),
		Size = UDim2.fromOffset(60, 20), TextXAlignment = Enum.TextXAlignment.Right,
		Font = T.Bold, TextSize = 12, TextColor3 = T.Accent, Text = "",
	})
	local hit = New("TextButton", {
		Parent = row, AutoButtonColor = false, Text = "", BackgroundTransparency = 1,
		Position = UDim2.new(0, 8, 0, 24), Size = UDim2.new(1, -16, 0, 16),
	})
	local track = New("Frame", {
		Parent = hit, AnchorPoint = Vector2.new(0, .5), Position = UDim2.fromScale(0, .5),
		Size = UDim2.new(1, 0, 0, 4), BackgroundColor3 = T.Off, BorderSizePixel = 0,
	}, {Corner("full")})
	local fill = New("Frame", {Parent = track, Size = UDim2.fromScale(0, 1), BackgroundColor3 = T.Accent, BorderSizePixel = 0}, {Corner("full")})
	local knob = New("Frame", {
		Parent = track, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(0, .5),
		Size = UDim2.fromOffset(12, 12), BackgroundColor3 = T.White,
	}, {Corner("full"), Stroke(T.Accent, 2)})

	local value
	local function set(v, silent)
		v = math.clamp(math.floor(v + .5), min, max)
		if v == value then return end
		value = v
		local p = (v - min) / (max - min)
		Tween(fill, .12, {Size = UDim2.fromScale(p, 1)})
		Tween(knob, .12, {Position = UDim2.fromScale(p, .5)})
		valLbl.Text = tostring(v) .. (suffix or "")
		if not silent and callback then task.spawn(callback, v) end
	end
	set(default or min, true)

	local dragging, slideInput = false, nil
	local function fromX(x)
		set(min + math.clamp((x - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1) * (max - min))
	end
	hit.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging, slideInput = true, i
			Tween(knob, .2, {Size = UDim2.fromOffset(16, 16)}, Enum.EasingStyle.Back)
			fromX(i.Position.X)
		end
	end)
	table.insert(Conns, UserInputService.InputChanged:Connect(function(i)
		if dragging and (i == slideInput or (slideInput.UserInputType == Enum.UserInputType.MouseButton1 and i.UserInputType == Enum.UserInputType.MouseMovement)) then
			fromX(i.Position.X)
		end
	end))
	table.insert(Conns, UserInputService.InputEnded:Connect(function(i)
		if dragging and (i == slideInput or i.UserInputType == Enum.UserInputType.MouseButton1) then
			dragging = false
			Tween(knob, .2, {Size = UDim2.fromOffset(12, 12)})
		end
	end))
	row.MouseEnter:Connect(function() Tween(row, .2, {BackgroundTransparency = 0}) end)
	row.MouseLeave:Connect(function() Tween(row, .25, {BackgroundTransparency = 1}) end)
	return {Set = set, Get = function() return value end}
end

local function MakeButton(container, text, callback, order)
	local b = New("TextButton", {
		Parent = container, LayoutOrder = order, AutoButtonColor = false, Text = "",
		ClipsDescendants = true, Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = T.Row,
	}, {Corner(6)})
	local st = Stroke(T.Stroke); st.Parent = b
	local l = Label({
		Parent = b, Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center,
		Font = T.Medium, TextSize = 12, Text = text,
	})
	b.MouseEnter:Connect(function() Tween(st, .2, {Color = T.Accent}); Tween(l, .2, {TextColor3 = T.White}) end)
	b.MouseLeave:Connect(function() Tween(st, .2, {Color = T.Stroke}); Tween(l, .2, {TextColor3 = T.Text}) end)
	b.MouseButton1Click:Connect(function()
		local m = UserInputService:GetMouseLocation()
		local rx = m.X - b.AbsolutePosition.X
		local c = New("Frame", {
			Parent = b, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.new(0, rx, .5, 0),
			Size = UDim2.fromOffset(0, 0), BackgroundColor3 = T.Accent, BackgroundTransparency = .6,
		}, {Corner("full")})
		local s = b.AbsoluteSize.X * 2
		Tween(c, .55, {Size = UDim2.fromOffset(s, s), BackgroundTransparency = 1}, Enum.EasingStyle.Quad)
		task.delay(.6, function() c:Destroy() end)
		if callback then task.spawn(callback) end
	end)
end

local function SectionAPI(items)
	local S, n = {}, 0
	local function o() n += 1; return n end
	function S:Toggle(text, default, opt)
		opt = opt or {}
		local _, right = MakeRow(items, text, o())
		local tg = MakeToggle(right, default, opt.Callback)
		if opt.Gear then MakeGear(right, opt.OnGear) end
		if opt.Color then MakeSwatch(right, opt.Color, opt.OnColor) end
		return tg
	end
	function S:Dropdown(text, list, default, cb)
		local _, right = MakeRow(items, text, o())
		return MakeDropdown(right, list, default, cb)
	end
	function S:Slider(text, min, max, def, suffix, cb)
		return MakeSlider(items, text, min, max, def, suffix, cb, o())
	end
	function S:Button(text, cb) return MakeButton(items, text, cb, o()) end
	function S:Holder(height)
		return New("Frame", {Parent = items, LayoutOrder = o(), Size = UDim2.new(1, 0, 0, height), BackgroundTransparency = 1})
	end
	--==== NEW COMPONENTS ====--
	function S:Divider()
		return New("Frame", {
			Parent = items, LayoutOrder = o(), Size = UDim2.new(1, 0, 0, 1),
			BackgroundColor3 = T.Stroke, BorderSizePixel = 0,
		})
	end
	function S:Label(text)
		local l = Label({
			Parent = items, LayoutOrder = o(), Size = UDim2.new(1, 0, 0, 0),
			TextSize = 12, TextColor3 = T.Sub, Text = text,
		})
		l.AutomaticSize = Enum.AutomaticSize.Y
		l.TextWrapped = true
		New("UIPadding", {Parent = l, PaddingLeft = UDim.new(0, 8), PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4)})
		return {Set = function(v) l.Text = tostring(v) end, Get = function() return l.Text end}
	end
	function S:Input(text, placeholder, default, cb)
		local _, right = MakeRow(items, text, o())
		local box = New("TextBox", {
			Parent = right, Size = UDim2.fromOffset(110, 22), BackgroundColor3 = T.Panel,
			BorderSizePixel = 0, ClearTextOnFocus = false, Font = T.Font, TextSize = 11,
			TextColor3 = T.Text, PlaceholderText = placeholder or "", PlaceholderColor3 = T.Dim,
			Text = default or "",
		}, {Corner(5)})
		local st = Stroke(T.Stroke); st.Parent = box
		box.Focused:Connect(function() Tween(st, .2, {Color = T.Accent}) end)
		box.FocusLost:Connect(function()
			Tween(st, .2, {Color = T.Stroke})
			if cb then task.spawn(cb, box.Text) end
		end)
		return {Set = function(v) box.Text = tostring(v) end, Get = function() return box.Text end}
	end
	function S:Keybind(text, default, cb)
		local _, right = MakeRow(items, text, o())
		local key, waiting = default, false
		local b = New("TextButton", {
			Parent = right, AutoButtonColor = false, Size = UDim2.fromOffset(70, 22),
			BackgroundColor3 = T.Panel, Font = T.Medium, TextSize = 11, TextColor3 = T.Sub,
			Text = key and key.Name or "None",
		}, {Corner(5)})
		b.MouseButton1Click:Connect(function()
			waiting = true
			b.Text, b.TextColor3 = "...", T.Accent
		end)
		table.insert(Conns, UserInputService.InputBegan:Connect(function(input, gp)
			if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
			if waiting then
				waiting = false
				key = input.KeyCode ~= Enum.KeyCode.Escape and input.KeyCode or nil
				b.Text, b.TextColor3 = key and key.Name or "None", T.Sub
			elseif not gp and key and input.KeyCode == key and cb then
				task.spawn(cb, key)
			end
		end))
		return {Get = function() return key end, Set = function(v) key = v; b.Text = v and v.Name or "None" end}
	end
	function S:ColorPicker(text, default, cb)
		local _, right = MakeRow(items, text, o())
		MakeSwatch(right, default or T.Accent, cb)
	end
	function S:Progress(text, default)
		local holder = New("Frame", {Parent = items, LayoutOrder = o(), Size = UDim2.new(1, 0, 0, 36), BackgroundTransparency = 1})
		Label({Parent = holder, Position = UDim2.fromOffset(8, 2), Size = UDim2.new(1, -70, 0, 20), Text = text})
		local pct = Label({
			Parent = holder, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 2),
			Size = UDim2.fromOffset(60, 20), TextXAlignment = Enum.TextXAlignment.Right,
			Font = T.Bold, TextSize = 12, TextColor3 = T.Accent, Text = "0%",
		})
		local track = New("Frame", {
			Parent = holder, Position = UDim2.fromOffset(8, 25), Size = UDim2.new(1, -16, 0, 5),
			BackgroundColor3 = T.Off, BorderSizePixel = 0,
		}, {Corner("full")})
		local fill = New("Frame", {Parent = track, Size = UDim2.fromScale(0, 1), BackgroundColor3 = T.Accent, BorderSizePixel = 0}, {Corner("full")})
		local value = 0
		local function set(v)
			value = math.clamp(v, 0, 100)
			pct.Text = math.floor(value + .5) .. "%"
			Tween(fill, .25, {Size = UDim2.fromScale(value / 100, 1)})
		end
		set(default or 0)
		return {Set = set, Get = function() return value end}
	end
	return S
end

--==================== SIDEBAR ====================--
local Sidebar = New("Frame", {Parent = Main, Size = UDim2.new(0, SIDE, 1, 0), BackgroundColor3 = T.Sidebar, BorderSizePixel = 0})
New("Frame", {
	Parent = Sidebar, AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0),
	Size = UDim2.new(0, 1, 1, 0), BackgroundColor3 = T.Stroke, BorderSizePixel = 0,
})

local LogoArea = New("Frame", {Parent = Sidebar, Size = UDim2.new(1, 0, 0, 78), BackgroundTransparency = 1})
local LogoPulse = New("Frame", {
	Parent = LogoArea, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(31, 33),
	Size = UDim2.fromOffset(34, 34), BackgroundTransparency = 1,
}, {Corner("full"), Stroke(T.Accent, 1.5, 1)})
local Logo = New("Frame", {
	Parent = LogoArea, Position = UDim2.fromOffset(14, 16), Size = UDim2.fromOffset(34, 34),
	BackgroundColor3 = T.White,
}, {
	Corner("full"),
	New("UIGradient", {Rotation = 45, Color = ColorSequence.new(Color3.fromRGB(176, 124, 255), Color3.fromRGB(66, 30, 140))}),
})
Seg(Logo, 13.5, 16.5, 17, 3, -65)
Seg(Logo, 20.5, 16.5, 17, 3, 65)
Seg(Logo, 17, 21, 7, 2.5, 0)

Label({
	Parent = LogoArea, Position = UDim2.fromOffset(56, 15), Size = UDim2.fromOffset(110, 16),
	RichText = true, Font = T.Bold, TextSize = 15, Text = '<font color="#EB2646">Nova</font>  HUB',
})
Label({
	Parent = LogoArea, Position = UDim2.fromOffset(56, 32), Size = UDim2.fromOffset(110, 10),
	Font = T.Medium, TextSize = 8, TextColor3 = T.Sub, Text = "Violence District",
})
New("Frame", {
	Parent = LogoArea, Position = UDim2.fromOffset(56, 46), Size = UDim2.fromOffset(0, 13),
	AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = T.AccentDim,
}, {
	Corner(3),
	New("UIPadding", {PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5)}),
	Label({
		Size = UDim2.fromScale(0, 1), AutomaticSize = Enum.AutomaticSize.X, Font = T.Bold,
		TextSize = 8, TextColor3 = Color3.fromRGB(205, 180, 255), Text = "Nova 2.0  |   By KAIA",
	}),
})
New("Frame", {
	Parent = Sidebar, Position = UDim2.fromOffset(14, 78), Size = UDim2.new(1, -28, 0, 1),
	BackgroundColor3 = T.Stroke, BorderSizePixel = 0,
})

task.spawn(function()
	while Gui.Parent do
		LogoPulse.Size = UDim2.fromOffset(34, 34)
		LogoPulse.UIStroke.Transparency = .1
		Tween(LogoPulse, 1.6, {Size = UDim2.fromOffset(54, 54)}, Enum.EasingStyle.Quad)
		Tween(LogoPulse.UIStroke, 1.6, {Transparency = 1}, Enum.EasingStyle.Quad)
		task.wait(2.4)
	end
end)

local TabHolder = New("Frame", {Parent = Sidebar, Position = UDim2.fromOffset(0, 92), Size = UDim2.new(1, 0, 1, -130), BackgroundTransparency = 1})
local Highlight = New("Frame", {
	Parent = TabHolder, Position = UDim2.fromOffset(8, 0), Size = UDim2.new(1, -16, 0, 34),
	BackgroundColor3 = T.Row,
}, {Corner(6), New("UIGradient", {Transparency = NumberSequence.new(0, .85)})})
local Indicator = New("Frame", {
	Parent = TabHolder, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 7),
	Size = UDim2.fromOffset(3, 20), BackgroundColor3 = T.Accent, BorderSizePixel = 0, ZIndex = 3,
}, {Corner(2), Stroke(T.Accent, 2, .7)})

Label({
	Parent = Sidebar, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 14, 1, -12),
	Size = UDim2.new(1, -20, 0, 10), TextSize = 8, Font = T.Medium, TextColor3 = T.Dim,
	Text = "VERSION 2.0.0  ·  Violence District",
})

--==================== CONTENT ====================--
local Content = New("Frame", {Parent = Main, Position = UDim2.fromOffset(SIDE, 0), Size = UDim2.new(1, -SIDE, 1, 0), BackgroundTransparency = 1})
local TopBar = New("Frame", {Parent = Content, Size = UDim2.new(1, 0, 0, 44), BackgroundTransparency = 1})
local Title = Label({Parent = TopBar, Position = UDim2.fromOffset(18, 0), Size = UDim2.new(1, -100, 1, 0), Font = T.Bold, TextSize = 15, Text = ""})

local Pages = New("Frame", {Parent = Content, Position = UDim2.fromOffset(0, 44), Size = UDim2.new(1, 0, 1, -44), BackgroundTransparency = 1})

--==================== WINDOW / TABS ====================--
local Window, Tabs, Current = {}, {}, nil

local function NewColumn(page, side)
	return New("ScrollingFrame", {
		Parent = page,
		Position = side == 1 and UDim2.fromOffset(16, 0) or UDim2.new(.5, 6, 0, 0),
		Size = UDim2.new(.5, -22, 1, -10), BackgroundTransparency = 1, BorderSizePixel = 0,
		ScrollBarThickness = 2, ScrollBarImageColor3 = T.Accent, CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y,
	}, {
		New("UIListLayout", {Padding = UDim.new(0, 14), SortOrder = Enum.SortOrder.LayoutOrder}),
		New("UIPadding", {PaddingTop = UDim.new(0, 2), PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 6), PaddingBottom = UDim.new(0, 10)}),
	})
end

function Window:Select(tab)
	if Current == tab then return end
	ClosePopup()
	local old = Current
	Current = tab
	if old then
		old.Icon:SetColor(T.Sub, .25)
		Tween(old.Label, .25, {TextColor3 = T.Sub, Position = UDim2.fromOffset(48, 0)})
		local op = old.Page
		Tween(op, .15, {GroupTransparency = 1, Position = UDim2.fromOffset(0, -6)}).Completed:Connect(function()
			if Current ~= old then op.Visible = false end
		end)
	end
	tab.Icon:SetColor(T.White, .25)
	Tween(tab.Label, .25, {TextColor3 = T.White, Position = UDim2.fromOffset(52, 0)})

	local y = tab.Y
	Tween(Highlight, .4, {Position = UDim2.fromOffset(8, y)})
	Tween(Indicator, .45, {Position = UDim2.new(1, 0, 0, y + 7)}, Enum.EasingStyle.Back)
	Tween(Indicator, .12, {Size = UDim2.fromOffset(3, 28)}).Completed:Connect(function()
		Tween(Indicator, .3, {Size = UDim2.fromOffset(3, 20)}, Enum.EasingStyle.Back)
	end)

	Tween(Title, .12, {TextTransparency = 1}).Completed:Connect(function()
		Title.Text = Current and Current.Name or ""
		Tween(Title, .25, {TextTransparency = 0})
	end)

	local p = tab.Page
	p.Visible = true
	p.GroupTransparency = 1
	p.Position = UDim2.fromOffset(0, 12)
	Tween(p, .4, {GroupTransparency = 0, Position = UDim2.fromOffset(0, 0)}, nil, nil, .06)
end

function Window:AddTab(name, icon, atBottom)
	local i = #Tabs + 1
	local tabY = atBottom and (H - 130 - 34) or (i - 1) * 38
	local btn = New("TextButton", {
		Parent = TabHolder, AutoButtonColor = false, Text = "", BackgroundTransparency = 1,
		Position = UDim2.fromOffset(0, tabY), Size = UDim2.new(1, 0, 0, 34), ZIndex = 2,
	})
	local ic = MakeIcon(icon, btn, T.Sub, 16, T.Sidebar)
	ic.Frame.AnchorPoint = Vector2.new(0, .5)
	ic.Frame.Position = UDim2.new(0, 20, .5, 0)
	local lbl = Label({
		Parent = btn, Position = UDim2.fromOffset(48, 0), Size = UDim2.new(1, -48, 1, 0),
		Font = T.Medium, TextSize = 13, TextColor3 = T.Sub, Text = name,
	})
	local page = New("CanvasGroup", {Parent = Pages, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false, GroupTransparency = 1})

	local tab = {Name = name, Button = btn, Icon = ic, Label = lbl, Page = page, Index = i, Y = tabY}
	tab.LeftCol, tab.RightCol = NewColumn(page, 1), NewColumn(page, 2)

	function tab:Section(side, title)
		local col = (side == "Right") and tab.RightCol or tab.LeftCol
		local sec = New("Frame", {
			Parent = col, LayoutOrder = #col:GetChildren(), Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1,
		})
		New("UIListLayout", {Parent = sec, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder})
		-- กรอบของกล่อง (ปรับสี/ความหนา/ความมนได้ตรงนี้)
		Corner(10).Parent = sec
		Stroke(Color3.fromRGB(82, 62, 130), 1.5).Parent = sec
		New("UIPadding", {
			Parent = sec, PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 6),
			PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6),
		})
		Label({
			Parent = sec, LayoutOrder = 0, Size = UDim2.new(1, 0, 0, 24), Font = T.Medium,
			TextSize = 12, TextColor3 = T.Sub, Text = title,
		}, nil).Parent = sec
		sec:FindFirstChildOfClass("TextLabel"):ClearAllChildren()
		New("UIPadding", {Parent = sec:FindFirstChildOfClass("TextLabel"), PaddingLeft = UDim.new(0, 8)})
		return SectionAPI(sec)
	end

	btn.MouseEnter:Connect(function()
		if Current ~= tab then
			Tween(lbl, .2, {TextColor3 = Color3.fromRGB(202, 192, 232), Position = UDim2.fromOffset(51, 0)})
			ic:SetColor(Color3.fromRGB(202, 192, 232), .2)
		end
	end)
	btn.MouseLeave:Connect(function()
		if Current ~= tab then
			Tween(lbl, .2, {TextColor3 = T.Sub, Position = UDim2.fromOffset(48, 0)})
			ic:SetColor(T.Sub, .2)
		end
	end)
	btn.MouseButton1Click:Connect(function() Window:Select(tab) end)

	table.insert(Tabs, tab)
	if not Current then Window:Select(tab) end
	return tab
end

--==================== TARGET PREVIEW ====================--
local function BuildPreview(parent, figColor)
	local box = New("Frame", {
		Parent = parent, Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.fromRGB(12, 9, 22), ClipsDescendants = true,
	}, {Corner(6), Stroke(T.Stroke)})

	for i = 1, 8 do
		New("Frame", {Parent = box, Position = UDim2.new(i / 9, 0, 0, 0), Size = UDim2.new(0, 1, 1, 0), BackgroundColor3 = T.White, BackgroundTransparency = .97, BorderSizePixel = 0})
	end
	for j = 1, 5 do
		New("Frame", {Parent = box, Position = UDim2.new(0, 0, j / 6, 0), Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = T.White, BackgroundTransparency = .97, BorderSizePixel = 0})
	end
	local scan = New("Frame", {
		Parent = box, Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = T.Accent, BorderSizePixel = 0,
	}, {New("UIGradient", {Rotation = 90, Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, .82),
	})})})
	Label({Parent = box, Position = UDim2.fromOffset(10, 6), Size = UDim2.fromOffset(100, 12), TextSize = 9, Font = T.Medium, TextColor3 = T.Sub, Text = "TARGET PREVIEW"})

	local tgt = New("Frame", {
		Parent = box, AnchorPoint = Vector2.new(.5, 0), Position = UDim2.new(.5, 0, 0, 34),
		Size = UDim2.fromOffset(60, 96), BackgroundTransparency = 1,
	})
	Label({
		Parent = tgt, AnchorPoint = Vector2.new(.5, 1), Position = UDim2.new(.5, 0, 0, -3),
		Size = UDim2.fromOffset(100, 12), TextXAlignment = Enum.TextXAlignment.Center,
		Font = T.Bold, TextSize = 9, Text = "TARGET_01",
	})

	local corners = {
		Seg(tgt, 5, 0, 10, 1.5), Seg(tgt, 0, 5, 1.5, 10),
		Seg(tgt, 55, 0, 10, 1.5), Seg(tgt, 60, 5, 1.5, 10),
		Seg(tgt, 5, 96, 10, 1.5), Seg(tgt, 0, 91, 1.5, 10),
		Seg(tgt, 55, 96, 10, 1.5), Seg(tgt, 60, 91, 1.5, 10),
	}

	local hb = New("Frame", {
		Parent = tgt, Position = UDim2.fromOffset(-9, 0), Size = UDim2.fromOffset(3, 96),
		BackgroundColor3 = Color3.fromRGB(35, 35, 40), BorderSizePixel = 0,
	}, {Corner(2)})
	local hf = New("Frame", {
		Parent = hb, AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1),
		Size = UDim2.fromScale(1, .24), BackgroundColor3 = Color3.fromRGB(255, 150, 40), BorderSizePixel = 0,
	}, {Corner(2)})
	local hpText = Label({
		Parent = tgt, Position = UDim2.new(1, 8, .5, -10), Size = UDim2.fromOffset(30, 20),
		Font = T.Bold, TextSize = 16, TextColor3 = T.Accent, Text = "24",
	})
	Label({
		Parent = tgt, AnchorPoint = Vector2.new(.5, 0), Position = UDim2.new(.5, 0, 1, 5),
		Size = UDim2.fromOffset(100, 12), TextXAlignment = Enum.TextXAlignment.Center,
		TextSize = 9, Font = T.Medium, TextColor3 = T.Sub, Text = "DIST 20m",
	})

	-- ตัวละคร stick figure
	local fig = New("Frame", {Parent = tgt, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1})
	local head = New("Frame", {
		Parent = fig, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(30, 14),
		Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1,
	}, {Corner("full")})
	local headStroke = Stroke(figColor, 1.5); headStroke.Parent = head
	local body = Seg(fig, 30, 38, 2, 34, 0, figColor)
	local armL = Seg(fig, 23, 36, 21, 2, 131, figColor)
	local armR = Seg(fig, 37, 36, 21, 2, 49, figColor)
	local legL = Seg(fig, 24.5, 69.5, 31, 2, 111, figColor)
	local legR = Seg(fig, 35.5, 69.5, 31, 2, 69, figColor)
	local limbs = {body, armL, armR, legL, legR}

	local t0, hp, targetHp = os.clock(), 24, 24
	local conn = RunService.RenderStepped:Connect(function(dt)
		local t = os.clock() - t0
		fig.Position = UDim2.fromOffset(0, math.sin(t * 2) * 1.5)
		armL.Rotation = 131 + math.sin(t * 3) * 6
		armR.Rotation = 49 - math.sin(t * 3) * 6
		scan.Position = UDim2.fromOffset(0, (t * 45) % 180 - 30)
		hp += (targetHp - hp) * math.min(dt * 4, 1)
		hf.Size = UDim2.fromScale(1, hp / 100)
		hf.BackgroundColor3 = Color3.fromRGB(255, 60, 60):Lerp(Color3.fromRGB(70, 230, 120), hp / 100)
		hpText.Text = tostring(math.floor(hp + .5))
		local a = .15 + (math.sin(t * 4) + 1) * .18
		for _, c in ipairs(corners) do c.BackgroundTransparency = a end
	end)
	table.insert(Conns, conn)
	task.spawn(function()
		while conn.Connected do
			task.wait(2.5)
			targetHp = math.random(8, 100)
		end
	end)

	return {
		SetColor = function(c)
			Tween(headStroke, .3, {Color = c})
			for _, l in ipairs(limbs) do Tween(l, .3, {BackgroundColor3 = c}) end
		end,
	}
end

--==================== DRAG ====================--
local dragging, dragStart, startPos, dragInput = false, nil, nil, nil
local function ClampPosition(sx, ox, sy, oy)
	local v = ScreenSize()
	local half = W * Fit / 2
	local maxX = math.max(0, v.X / 2 - half)
	local x = math.clamp(sx * v.X + ox - v.X / 2, -maxX, maxX)
	local y = math.clamp(sy * v.Y + oy, 0, math.max(0, v.Y - 78 * Fit))
	return UDim2.new(.5, x, 0, y)
end
local function SamePointer(start, input)
	if not start then return false end
	if start.UserInputType == Enum.UserInputType.Touch then return input == start end
	return input.UserInputType == Enum.UserInputType.MouseMovement
end
local function HookDrag(obj)
	obj.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging, dragStart, startPos, dragInput = true, input.Position, Holder.Position, input
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)
end
HookDrag(LogoArea); HookDrag(TopBar)
table.insert(Conns, UserInputService.InputChanged:Connect(function(input)
	if dragging and SamePointer(dragInput, input) then
		local d = input.Position - dragStart
		local goal = ClampPosition(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		Tween(Holder, .14, {Position = goal}, Enum.EasingStyle.Quad)
	end
end))

--==================== OPEN / CLOSE / MINIMIZE ====================--
local Visible, Minimized = false, false
local function SetVisible(v)
	Visible = v
	if v then
		Holder.Visible = true
		Tween(Scale, .5, {Scale = Fit}, Enum.EasingStyle.Back)
		Tween(Main, .3, {GroupTransparency = 0})
		Tween(OutlineStroke, .3, {Transparency = 0})
		for _, s in ipairs(Shadows) do Tween(s[1], .45, {BackgroundTransparency = s[2]}) end
		for i, tab in ipairs(Tabs) do
			tab.Button.Position = UDim2.fromOffset(-24, tab.Y)
			Tween(tab.Button, .5, {Position = UDim2.fromOffset(0, tab.Y)}, nil, nil, .05 * i)
		end
	else
		ClosePopup()
		Tween(Scale, .25, {Scale = .9 * Fit}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		Tween(Main, .22, {GroupTransparency = 1})
		Tween(OutlineStroke, .22, {Transparency = 1})
		for _, s in ipairs(Shadows) do Tween(s[1], .22, {BackgroundTransparency = 1}) end
		task.delay(.26, function() if not Visible then Holder.Visible = false end end)
	end
end

table.insert(Conns, UserInputService.InputBegan:Connect(function(input, gp)
	if gp then return end
	if input.KeyCode == T.ToggleKey then SetVisible(not Visible) end
end))

--==================== AUTO RESIZE ====================--
local function Refit()
	ClosePopup()
	Fit = CalcFit()
	dragging = false
	Scale.Scale = Visible and Fit or .9 * Fit
	Holder.Position = UDim2.new(.5, 0, .5, -H * Fit / 2)
end

local viewConn
local function WatchCamera()
	if viewConn then viewConn:Disconnect() end
	local camera = workspace.CurrentCamera
	if camera then
		viewConn = camera:GetPropertyChangedSignal("ViewportSize"):Connect(Refit)
	end
	Refit()
end
table.insert(Conns, workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(WatchCamera))
WatchCamera()
Gui.Destroying:Connect(function()
	if viewConn then viewConn:Disconnect() end
end)

--==================== PUBLIC API ====================--
Gui.Destroying:Connect(function()
	for _, c in ipairs(Conns) do c:Disconnect() end
end)

local Toasts
function Window:Notify(title, text, seconds)
	if not Toasts then
		Toasts = New("Frame", {
			Parent = Gui, BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.new(1, -12, 1, -12), Size = UDim2.fromOffset(230, 300), ZIndex = 50,
		})
		New("UIListLayout", {Parent = Toasts, VerticalAlignment = Enum.VerticalAlignment.Bottom, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder})
	end
	local card = New("Frame", {Parent = Toasts, Size = UDim2.new(1, 0, 0, 48), BackgroundColor3 = T.Panel}, {Corner(8)})
	local st = Stroke(T.Accent, 1, .3); st.Parent = card
	Label({Parent = card, Position = UDim2.fromOffset(10, 5), Size = UDim2.new(1, -20, 0, 18), Font = T.Bold, TextSize = 12, TextColor3 = T.Accent, Text = title or "Nova"})
	Label({Parent = card, Position = UDim2.fromOffset(10, 24), Size = UDim2.new(1, -20, 0, 18), TextSize = 11, Text = text or ""})
	task.delay(seconds or 3, function() card:Destroy() end)
end
Window.Preview = BuildPreview
function Window:Show() SetVisible(true) end
function Window:Hide() SetVisible(false) end
function Window:Toggle() SetVisible(not Visible) end
function Window:SetScale(multiplier)
	UserScale = math.clamp(multiplier, .6, 1.4)
	Refit()
end
function Window:SetLogo(image)
	local picture = Logo:FindFirstChild("LogoImage") or New("ImageLabel", {
		Name = "LogoImage", Parent = Logo, Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Crop, ZIndex = 2,
	}, {Corner("full")})
	picture.Image = image
	for _, child in ipairs(Logo:GetChildren()) do
		if child:IsA("Frame") then child.Visible = false end -- ซ่อนตัว A เดิม
	end
end
function Window:ResetPosition()
	Holder.Position = UDim2.new(.5, 0, .5, -H * Fit / 2)
end
function Window:Destroy()
	SetVisible(false)
	task.delay(.3, function() Gui:Destroy() end)
end

return Window
