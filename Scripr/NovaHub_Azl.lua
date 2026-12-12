--[[
    โครงสร้าง
      1) I18n     : ตารางคำแปล + ระบบสลับภาษา (ไทย / English / 中文) จำภาษาที่เลือกไว้ในไฟล์
      2) ตัวช่วย   : Tab / Group / Toggle / Slider / Dropdown / Button / Input / Label
                    สร้างองค์ประกอบพร้อมผูกข้อความกับคีย์คำแปลโดยอัตโนมัติ
      3) เนื้อหา   : แท็บตัวอย่าง (UI อย่างเดียว ระบบเกมผูกผ่านตาราง Handlers)

    เพิ่มภาษาใหม่: เพิ่มใน I18n.Languages แล้วใส่คอลัมน์ภาษานั้นในแต่ละรายการของ I18n.add{...}
    เพิ่มข้อความใหม่: I18n.add{ my_key = {th = "...", en = "...", zh = "..."} } แล้วใช้ T("my_key")
]]

local HttpService = game:GetService("HttpService")

-- ตั้งค่าหลัก
-- ขนาดเริ่มต้นของหน้าต่าง: จอใหญ่ใช้ขนาดเต็ม 840x550, จอเล็ก (มือถือ) ย่อให้เหลือสัดส่วนของจอ
-- ปรับสัดส่วนได้ที่ WIDTH_RATIO / HEIGHT_RATIO (ผู้ใช้ยังลากมุมขวาล่างปรับขนาดเองได้ตามปกติ)
local MAX_W, MAX_H = 840, 550
local MIN_W, MIN_H = 420, 300
local WIDTH_RATIO, HEIGHT_RATIO = 0.55, 0.72

local function pickWindowSize()
    local vw, vh = 1920, 1080   -- ค่าสำรองถ้าอ่านขนาดจอไม่ได้ -> ได้ขนาดเต็ม
    pcall(function()
        local vs = workspace.CurrentCamera.ViewportSize
        if vs.X > 0 and vs.Y > 0 then vw, vh = vs.X, vs.Y end
    end)
    local w = math.clamp(math.floor(vw * WIDTH_RATIO), MIN_W, MAX_W)
    local h = math.clamp(math.floor(vh * HEIGHT_RATIO), MIN_H, MAX_H)
    return w, h
end

local BASE_W, BASE_H = pickWindowSize()

-- รันซ้ำ: ปิดตัวเก่าก่อน ไม่ให้ซ้อนกัน
local genv = (type(getgenv) == "function" and getgenv()) or _G
if genv.ObsidianHubUnload then
    pcall(genv.ObsidianHubUnload)
end

---------------------------------------------------------------------
-- โหลด Obsidian
---------------------------------------------------------------------
local REPO = "https://raw.githubusercontent.com/deividcomsono/Obsidian/main/"
local okLib, Library = pcall(function()
    return loadstring(game:HttpGet(REPO .. "Library.lua"))()
end)
if not okLib or type(Library) ~= "table" then
    warn("[NovaHub] โหลด Obsidian ไม่สำเร็จ: " .. tostring(Library))
    return
end

-- ปิดฟีเจอร์ดึงกล่องย่อย (groupbox) ออกมาลอย/ลากย้าย ให้กล่องอยู่กับที่ในแท็บเสมอ
-- (ต้องตั้งก่อนสร้างกล่องใด ๆ)
Library.MakeBoxPopOut = function(box)
    if box then
        box.PoppedOut, box.PopOutEnabled = false, false
        box.PopOutFloat, box.PopOutPlaceholder = nil, nil
        pcall(function()
            box.SetPoppedOut = function() end
            box.TogglePoppedOut = function() end
            box.RefreshPopOutPlaceholder = function() end
        end)
    end
end

---------------------------------------------------------------------
-- I18N : ตารางคำแปลและระบบสลับภาษา
---------------------------------------------------------------------
local I18n = {
    Languages = {
        {id = "th", name = "ไทย"},
        {id = "en", name = "English"},
        {id = "zh", name = "中文"},
    },
    Current = "th",
    Dict = {},
    Bindings = {},
}

local LANG_DIR  = "Nova Studio Config"
local LANG_FILE = LANG_DIR .. "/Azure Latch/ตั้งค่า UI/language.txt"
local canFS = type(writefile) == "function" and type(readfile) == "function"
    and type(isfile) == "function" and type(makefolder) == "function" and type(isfolder) == "function"

function I18n.add(entries)
    for key, texts in pairs(entries) do
        I18n.Dict[key] = texts
    end
end

function I18n.isValid(id)
    for _, l in ipairs(I18n.Languages) do
        if l.id == id then return true end
    end
    return false
end

-- คืนข้อความของคีย์ในภาษาที่ระบุ (ไม่ระบุ = ภาษาปัจจุบัน) ถ้าไม่มีคำแปลจะถอยไป English แล้วไทย
function I18n.t(key, lang)
    local e = I18n.Dict[key]
    if not e then return tostring(key) end
    return e[lang or I18n.Current] or e.en or e.th or tostring(key)
end

-- หาคีย์จากข้อความที่แสดงอยู่ (ไม่ว่าจะเป็นภาษาไหน) ใช้กับ Dropdown
function I18n.keyOf(keys, label)
    for _, k in ipairs(keys) do
        local e = I18n.Dict[k]
        if e then
            for _, txt in pairs(e) do
                if txt == label then return k end
            end
        end
        if k == label then return k end
    end
    return nil
end

function I18n.bind(fn)
    table.insert(I18n.Bindings, fn)
end

local function saveLang()
    if not canFS then return end
    pcall(function()
        if not isfolder(LANG_DIR) then makefolder(LANG_DIR) end
        writefile(LANG_FILE, I18n.Current)
    end)
end

local function loadLang()
    if not canFS then return end
    local ok, data = pcall(function()
        if isfile(LANG_FILE) then return readfile(LANG_FILE) end
    end)
    if ok and type(data) == "string" then
        data = string.gsub(data, "%s+", "")
        if I18n.isValid(data) then I18n.Current = data end
    end
end

local function T(key) return I18n.t(key) end

---------------------------------------------------------------------
-- คำแปล
---------------------------------------------------------------------
I18n.add({
    footer        = {th = "หลายภาษา • เปลี่ยนภาษาได้ทันที", en = "Multilingual • Switch language instantly", zh = "多语言 • 即时切换语言"},

    tab_main      = {th = "หลัก",        en = "Main",     zh = "主页"},
    tab_visual    = {th = "การมองเห็น",   en = "Visuals",  zh = "视觉"},
    tab_settings  = {th = "ตั้งค่า",      en = "Settings", zh = "设置"},

    grp_player    = {th = "ผู้เล่น",       en = "Player",   zh = "玩家"},
    grp_actions   = {th = "การกระทำ",     en = "Actions",  zh = "操作"},
    grp_display   = {th = "การแสดงผล",    en = "Display",  zh = "显示"},
    grp_colors    = {th = "สี",          en = "Colors",   zh = "颜色"},
    grp_language  = {th = "ภาษา",        en = "Language", zh = "语言"},
    grp_menu      = {th = "เมนู",         en = "Menu",     zh = "菜单"},

    tog_speed     = {th = "เปิดความเร็ว",   en = "Speed boost",  zh = "加速"},
    sld_speed     = {th = "ค่าความเร็ว",    en = "Speed value",  zh = "速度值"},
    tog_jump      = {th = "กระโดดสูง",     en = "High jump",    zh = "高跳"},
    sld_jump      = {th = "ค่าการกระโดด",   en = "Jump power",   zh = "跳跃力度"},
    tog_noclip    = {th = "ทะลุสิ่งกีดขวาง", en = "Noclip",       zh = "穿墙"},

    drp_mode      = {th = "โหมดการทำงาน",   en = "Work mode",    zh = "工作模式"},
    mode_safe     = {th = "ปลอดภัย",       en = "Safe",         zh = "安全"},
    mode_normal   = {th = "ปกติ",          en = "Normal",       zh = "普通"},
    mode_fast     = {th = "เร็ว",          en = "Fast",         zh = "快速"},

    inp_name      = {th = "ชื่อโปรไฟล์",     en = "Profile name", zh = "配置名称"},
    ph_name       = {th = "พิมพ์ชื่อ...",    en = "Type a name...", zh = "输入名称..."},
    btn_apply     = {th = "นำไปใช้",        en = "Apply",        zh = "应用"},
    btn_reset     = {th = "รีเซ็ต",         en = "Reset",        zh = "重置"},
    lbl_info      = {
        th = "เมนูนี้เปลี่ยนภาษาได้ทันทีโดยไม่ต้องรันสคริปต์ใหม่",
        en = "This menu switches language instantly without re-running the script",
        zh = "此菜单可即时切换语言，无需重新运行脚本",
    },

    tog_fps       = {th = "แสดง FPS",       en = "Show FPS",     zh = "显示 FPS"},
    sld_opacity   = {th = "ความโปร่งใส",     en = "Opacity",      zh = "透明度"},
    clr_accent    = {th = "สีหลัก",         en = "Accent color", zh = "主题色"},

    lang_label    = {th = "ภาษา",           en = "Language",     zh = "语言"},
    kb_menu       = {th = "ปุ่มลัดเมนู",     en = "Menu keybind", zh = "菜单快捷键"},
    btn_test      = {th = "ทดสอบแจ้งเตือน",  en = "Test notification", zh = "测试通知"},
    btn_unload    = {th = "ปิดสคริปต์",      en = "Unload",       zh = "卸载"},

    grp_interface = {th = "หน้าตา UI",        en = "Interface",        zh = "界面"},


    notif_lang_t  = {th = "เปลี่ยนภาษาแล้ว",  en = "Language changed", zh = "语言已切换"},
    notif_lang_d  = {th = "ใช้ภาษาไทยอยู่ตอนนี้", en = "Now using English", zh = "当前语言：中文"},
    notif_test_t  = {th = "แจ้งเตือนตัวอย่าง", en = "Sample notification", zh = "示例通知"},
    notif_test_d  = {th = "ข้อความนี้เปลี่ยนตามภาษา", en = "This text follows the language", zh = "此文字会随语言变化"},
})

loadLang()

---------------------------------------------------------------------
-- ตัวช่วยสลับข้อความ
---------------------------------------------------------------------
-- วิธีสำรอง: ไล่หา TextLabel/TextButton/TextBox ใน GUI ของ Obsidian แล้วสลับข้อความเก่า -> ใหม่
-- ใช้กับสิ่งที่ไลบรารีไม่มีคำสั่งเปลี่ยนข้อความ เช่น ชื่อแท็บและหัวข้อกล่อง
local warnedNoGui = false
local pendingSwaps = {}   -- ข้อความเก่า -> ข้อความใหม่ รวมไว้แล้วสลับทีเดียวหลังทุก binding ทำงานเสร็จ

local function swapText(from, to)
    if from == nil or to == nil or from == to or from == "" then return end
    pendingSwaps[from] = to
end

local function flushSwaps()
    local map = pendingSwaps
    pendingSwaps = {}
    if next(map) == nil then return end
    local root = Library.ScreenGui
    if not root then
        if not warnedNoGui then
            warnedNoGui = true
            warn("[NovaHub] ไม่พบ Library.ScreenGui — ชื่อแท็บ/หัวข้ออาจไม่เปลี่ยนภาษาทันที")
        end
        return
    end
    for _, inst in ipairs(root:GetDescendants()) do
        if inst:IsA("TextLabel") or inst:IsA("TextButton") then
            local to = map[inst.Text]
            if to then inst.Text = to end
        elseif inst:IsA("TextBox") then
            -- สลับเฉพาะ Placeholder ไม่แตะ Text เพราะเป็นสิ่งที่ผู้ใช้พิมพ์เอง
            local to = map[inst.PlaceholderText]
            if to then inst.PlaceholderText = to end
        end
    end
end

local TEXT_SETTERS = {"SetText", "SetTitle", "SetLabel"}

-- ผูกข้อความของ obj กับคีย์: ภาษาเปลี่ยน -> เรียก SetText (ถ้ามี) + สลับข้อความตรง ๆ เผื่อไว้
local function bindText(key, obj)
    I18n.bind(function(oldLang, newLang)
        local newText = I18n.t(key, newLang)
        if type(obj) == "table" then
            for _, m in ipairs(TEXT_SETTERS) do
                local fn = obj[m]
                if type(fn) == "function" then
                    if pcall(fn, obj, newText) then break end
                end
            end
        end
        swapText(I18n.t(key, oldLang), newText)
    end)
end

-- ผูกเฉพาะข้อความบนหน้าจอ (ไม่มี obj) เช่น ชื่อแท็บ หัวข้อกล่อง ส่วนท้ายหน้าต่าง
local function bindDom(key)
    I18n.bind(function(oldLang, newLang)
        swapText(I18n.t(key, oldLang), I18n.t(key, newLang))
    end)
end

function I18n.set(id)
    if not I18n.isValid(id) or id == I18n.Current then return end
    local old = I18n.Current
    I18n.Current = id
    for _, fn in ipairs(I18n.Bindings) do
        local ok, err = pcall(fn, old, id)
        if not ok then warn("[NovaHub] i18n binding error: " .. tostring(err)) end
    end
    local okFlush, flushErr = pcall(flushSwaps)
    if not okFlush then warn("[NovaHub] i18n swap error: " .. tostring(flushErr)) end
    saveLang()
end

---------------------------------------------------------------------
-- Handlers : ผูกระบบเกมของคุณที่นี่ (ค่าที่ส่งมาเป็นค่าของตัวเลือก)
--   Handlers.speed_enabled = function(v) ... end
--   Handlers.mode = function(modeKey) ... end   -- modeKey = "mode_safe" | "mode_normal" | "mode_fast"
---------------------------------------------------------------------
local Handlers = {}
local function cb(id)
    return function(...)
        local f = Handlers[id]
        if f then return f(...) end
    end
end

---------------------------------------------------------------------
-- หน้าต่าง
---------------------------------------------------------------------
local Window = Library:CreateWindow({
    Title = "Obsidian Hub",
    Footer = T("footer"),
    Size = UDim2.fromOffset(BASE_W, BASE_H),
    Center = true,
    NotifySide = "Right",
    ShowCustomCursor = false,
    ShowMobileButtons = false,   -- ปิดปุ่ม Toggle/Lock มาตรฐาน ใช้ปุ่มลอยด้านล่างแทน
    ToggleKeybind = Enum.KeyCode.RightControl,
    -- แถบแท็บด้านซ้ายแสดงเฉพาะไอคอน (ถ้าอยากให้กลับมามีข้อความ: ตั้ง SidebarCompacted = false)
    EnableCompacting = true,
    SidebarCompacted = true,
    EnableSidebarResize = false,
})
bindDom("footer")

-- ใช้ขนาดหน้าต่างคงที่จาก BASE_W และ BASE_H
local connections = {}

---------------------------------------------------------------------
-- ปุ่มเปิด-ปิด UI แบบลอยลากได้ (ใช้แทนปุ่ม Toggle มาตรฐานของ Obsidian)
---------------------------------------------------------------------
local TOGGLE_ICON_ID = 124116752283304   -- เปลี่ยนไอคอนปุ่มที่นี่
local TweenService = game:GetService("TweenService")
local toggleGui = nil

local function destroyToggle()
    if toggleGui then
        pcall(function() toggleGui:Destroy() end)
        toggleGui = nil
    end
end

local function CreateToggleButton(iconId)
    local gui = Instance.new("ScreenGui")
    gui.Name = "FallensToggle"
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    pcall(function() gui.Parent = game:GetService("CoreGui") end)
    if not gui.Parent then
        -- CoreGui ใช้ไม่ได้ -> ถอยไป PlayerGui
        local lp = game:GetService("Players").LocalPlayer
        gui.Parent = lp and lp:FindFirstChildOfClass("PlayerGui")
    end

    local btn = Instance.new("TextButton")
    btn.Name = "ToggleButton"
    btn.Text = ""
    btn.AutoButtonColor = false
    btn.Size = UDim2.fromOffset(46, 46)
    btn.Position = UDim2.fromOffset(15, 120)
    btn.BackgroundColor3 = Color3.fromRGB(18, 12, 14)
    btn.BackgroundTransparency = 0.05
    btn.ClipsDescendants = true
    btn.Parent = gui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = btn

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(255, 255, 255)
    stroke.Thickness = 1.2
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = btn

    local glow = Instance.new("UIStroke")
    glow.Color = Color3.fromRGB(255, 255, 255)
    glow.Thickness = 4
    glow.Transparency = 0.6
    glow.Parent = btn

    local holder = Instance.new("Frame")
    holder.Size = UDim2.fromScale(0.75, 0.75)
    holder.Position = UDim2.fromScale(0.125, 0.125)
    holder.BackgroundTransparency = 1
    holder.ClipsDescendants = true
    holder.Parent = btn

    local img = Instance.new("ImageLabel")
    img.BackgroundTransparency = 1
    img.Size = UDim2.fromScale(1, 1)
    img.Position = UDim2.fromScale(0, 0)
    img.ScaleType = Enum.ScaleType.Fit
    local okIcon = pcall(function()
        local icon = Library:GetCustomIcon(iconId)
        assert(icon and icon.Url, "icon not found")
        img.Image = icon.Url
        img.ImageRectOffset = icon.ImageRectOffset
        img.ImageRectSize = icon.ImageRectSize
    end)
    if not okIcon then
        -- ไลบรารีหาไอคอนให้ไม่ได้ -> ใช้ asset ID ตรง ๆ
        img.Image = "rbxassetid://" .. tostring(iconId)
        img.ImageRectOffset = Vector2.zero
        img.ImageRectSize = Vector2.zero
    end
    img.Parent = holder

    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(.15), {BackgroundColor3 = Color3.fromRGB(35, 15, 20)}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(.15), {BackgroundColor3 = Color3.fromRGB(18, 12, 14)}):Play()
    end)
    btn.MouseButton1Click:Connect(function()
        TweenService:Create(btn, TweenInfo.new(.08), {Size = UDim2.fromOffset(40, 40)}):Play()
        task.wait(.08)
        TweenService:Create(btn, TweenInfo.new(.08), {Size = UDim2.fromOffset(46, 46)}):Play()
        Library:Toggle()
    end)

    pcall(function() Library:MakeDraggable(btn, btn, true) end)
    return gui
end

toggleGui = CreateToggleButton(TOGGLE_ICON_ID)

local function notify(titleKey, descKey, time)
    local info = {Title = T(titleKey), Description = T(descKey), Time = time or 3}
    if not pcall(function() Library:Notify(info) end) then
        pcall(function() Library:Notify(info.Title .. " — " .. info.Description, info.Time) end)
    end
end

---------------------------------------------------------------------
-- ตัวสร้างองค์ประกอบ (สร้างพร้อมผูกคำแปลให้อัตโนมัติ)
---------------------------------------------------------------------
local function AddTab(key, icon)
    local tab = Window:AddTab(T(key), icon)
    bindDom(key)
    return tab
end

local function AddGroup(tab, key, icon, side)
    local g
    if side == "right" then
        g = tab:AddRightGroupbox(T(key), icon)
    else
        g = tab:AddLeftGroupbox(T(key), icon)
    end
    bindDom(key)
    return g
end

local function AddToggle(group, id, key, default)
    local o = group:AddToggle(id, {Text = T(key), Default = default or false, Callback = cb(id)})
    bindText(key, o)
    return o
end

local function AddSlider(group, id, key, default, min, max, rounding, suffix)
    local o = group:AddSlider(id, {
        Text = T(key), Default = default, Min = min, Max = max,
        Rounding = rounding or 0, Suffix = suffix, Callback = cb(id),
    })
    bindText(key, o)
    return o
end

local function AddButton(group, key, func)
    local o = group:AddButton({Text = T(key), Func = func})
    bindText(key, o)
    return o
end

local function AddLabel(group, key, wrap)
    local o = group:AddLabel(T(key), wrap or false)
    bindText(key, o)
    return o
end

local function AddInput(group, id, key, placeholderKey)
    local o = group:AddInput(id, {
        Text = T(key), Default = "", Placeholder = placeholderKey and T(placeholderKey) or "",
        Finished = true, Callback = cb(id),
    })
    bindText(key, o)
    if placeholderKey then bindDom(placeholderKey) end
    return o
end

-- ตัวเลือกใน Dropdown เก็บเป็นคีย์ ส่วนที่แสดงเป็นคำแปล -> Handlers ได้รับ "คีย์" ไม่ขึ้นกับภาษา
local function AddDropdown(group, id, key, itemKeys, defaultKey)
    local rebuilding = false   -- SetValue ตอนสลับภาษาจะยิง Callback เอง ต้องกันไม่ให้ไปเรียก Handlers
    local function labels()
        local t = {}
        for i, k in ipairs(itemKeys) do t[i] = T(k) end
        return t
    end
    local o = group:AddDropdown(id, {
        Text = T(key),
        Values = labels(),
        Default = table.find(itemKeys, defaultKey) or 1,
        Multi = false,
        Callback = function(label)
            if rebuilding then return end
            local f = Handlers[id]
            if f then f(I18n.keyOf(itemKeys, label) or label) end
        end,
    })
    bindText(key, o)
    I18n.bind(function()
        local current = I18n.keyOf(itemKeys, o.Value) or defaultKey
        rebuilding = true
        pcall(function() o:SetValues(labels()) end)
        pcall(function() o:SetValue(T(current)) end)
        task.defer(function() rebuilding = false end)
    end)
    return o
end

---------------------------------------------------------------------
-- เนื้อหา
---------------------------------------------------------------------
local Tabs = {
    Main     = AddTab("tab_main", "house"),
    Visual   = AddTab("tab_visual", "eye"),
    Settings = AddTab("tab_settings", "settings"),
}

-- ===== หลัก =====
local gPlayer = AddGroup(Tabs.Main, "grp_player", "user", "left")
AddToggle(gPlayer, "speed_enabled", "tog_speed")
AddSlider(gPlayer, "speed_value", "sld_speed", 16, 16, 100, 0)
AddToggle(gPlayer, "jump_enabled", "tog_jump")
AddSlider(gPlayer, "jump_value", "sld_jump", 50, 50, 200, 0)
AddToggle(gPlayer, "noclip", "tog_noclip")

local gActions = AddGroup(Tabs.Main, "grp_actions", "zap", "right")
AddDropdown(gActions, "mode", "drp_mode", {"mode_safe", "mode_normal", "mode_fast"}, "mode_normal")
AddInput(gActions, "profile_name", "inp_name", "ph_name")
AddButton(gActions, "btn_apply", cb("btn_apply"))
AddButton(gActions, "btn_reset", cb("btn_reset"))
AddLabel(gActions, "lbl_info", true)

-- ===== การมองเห็น =====
local gDisplay = AddGroup(Tabs.Visual, "grp_display", "monitor", "left")
AddToggle(gDisplay, "show_fps", "tog_fps")
AddSlider(gDisplay, "opacity", "sld_opacity", 100, 10, 100, 0, "%")

local gColors = AddGroup(Tabs.Visual, "grp_colors", "palette", "right")
do
    local lbl = gColors:AddLabel(T("clr_accent"))
    bindText("clr_accent", lbl)
    lbl:AddColorPicker("accent_color", {
        Default = Color3.fromRGB(142, 125, 255),
        Title = T("clr_accent"),
        Callback = cb("accent_color"),
    })
end

-- ===== ตั้งค่า =====
local gLang = AddGroup(Tabs.Settings, "grp_language", "languages", "left")

local langNames, langIdByName, langNameById = {}, {}, {}
for i, l in ipairs(I18n.Languages) do
    langNames[i] = l.name
    langIdByName[l.name] = l.id
    langNameById[l.id] = l.name
end

local langDropdown = gLang:AddDropdown("language", {
    Text = T("lang_label"),
    Values = langNames,                      -- ชื่อภาษาเป็นภาษาของตัวเองเสมอ ไม่ถูกแปล
    Default = table.find(langNames, langNameById[I18n.Current]) or 1,
    Multi = false,
    Callback = function(name)
        local id = langIdByName[name]
        if id and id ~= I18n.Current then
            I18n.set(id)
            notify("notif_lang_t", "notif_lang_d", 2.5)
        end
    end,
})
bindText("lang_label", langDropdown)

local gMenu = AddGroup(Tabs.Settings, "grp_menu", "wrench", "right")
do
    local kbLabel = gMenu:AddLabel(T("kb_menu"))
    bindText("kb_menu", kbLabel)
    kbLabel:AddKeyPicker("menu_keybind", {
        Default = "RightControl",
        NoUI = true,
        Text = T("kb_menu"),
    })
    local opt = Library.Options and Library.Options.menu_keybind
    if opt then Library.ToggleKeybind = opt end
end
AddButton(gMenu, "btn_test", function() notify("notif_test_t", "notif_test_d", 3) end)
AddButton(gMenu, "btn_unload", function() Library:Unload() end)

-- เริ่มต้น: ถ้าภาษาที่จำไว้ไม่ใช่ภาษาที่ตั้งตอนสร้าง ไม่ต้องทำอะไร (สร้างด้วยภาษาปัจจุบันอยู่แล้ว)

---------------------------------------------------------------------
-- ปิด/ล้าง
---------------------------------------------------------------------
genv.ObsidianHubUnload = function()
    for _, c in ipairs(connections) do pcall(function() c:Disconnect() end) end
    table.clear(connections)
    destroyToggle()
    pcall(function() Library:Unload() end)
    genv.ObsidianHubUnload = nil
end
pcall(function()
    Library:OnUnload(function()
        for _, c in ipairs(connections) do pcall(function() c:Disconnect() end) end
        table.clear(connections)
        destroyToggle()
        genv.ObsidianHubUnload = nil
    end)
end)

return {
    Library = Library,
    Window = Window,
    I18n = I18n,
    Handlers = Handlers,
    SetLanguage = I18n.set,
}
