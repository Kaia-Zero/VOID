local function __Nexara_LoadBitUI()
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local SoundService = game:GetService("SoundService")
local TeleportService = game:GetService("TeleportService")
local StatsService = game:GetService("Stats")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer

local function LoadCustomImage(urlOrAsset, defaultAsset)
    defaultAsset = defaultAsset or "rbxassetid://111408613812113"
    if not urlOrAsset or urlOrAsset == "" then return defaultAsset end

    local assetNum = urlOrAsset:match("%d+")
    if urlOrAsset:find("roblox%.com") and assetNum then
        return "rbxassetid://" .. assetNum
    end
    if string.find(urlOrAsset, "^rbxassetid://") or tonumber(urlOrAsset) then
        return tonumber(urlOrAsset) and ("rbxassetid://" .. urlOrAsset) or urlOrAsset
    end

    if string.find(urlOrAsset, "^http") and writefile and isfile then
        local safeName = "starhub_custom_logo_" .. tostring(math.abs(urlOrAsset:len() * 37 + (urlOrAsset:byte(1) or 0) * 17)) .. ".png"
        pcall(function()
            if not isfile(safeName) then
                local res = game:HttpGet(urlOrAsset)
                if res and #res > 100 then
                    writefile(safeName, res)
                end
            end
        end)
        if isfile and isfile(safeName) then
            if getcustomasset then
                return getcustomasset(safeName)
            elseif getsynasset then
                return getsynasset(safeName)
            end
        end
    end
    return urlOrAsset
end

local BitUI = {
    Version = "1.1.0",
    Settings = {
        AutoSaveEnabled = true,
        SoundEnabled = true,
        SoundVolume = 0.55,
        SoundTheme = "Apple iOS Bubble",
        WindowTransparency = 0,
        AcrylicEnabled = true,
        ShowFloatingToggle = true,
        FloatIconId = "rbxassetid://111408613812113", 
        FloatSize = 52,                            
        ControlsPosition = "Left",
        KeybindMode = "Toggle",
        ToggleKey = "RightControl",
        CurrentTheme = "NeverloseCrimson",
        AccentStyle = "Gradient",
        CustomColor1 = "",
        CustomColor2 = "",
        WallpaperTransparency = 0.92,
        WallpaperDimming = 0.35,
        BackgroundEffect = "Floating Bubbles",
        CustomWallpaperId = "",
        CustomLogoUrl = "https://raw.githubusercontent.com/Kaia-Zero/Owjs/refs/heads/main/dev.png"
    },
    Themes = {
        NeverloseCrimson = {
            Name        = "Neverlose Crimson",
            Grad1       = Color3.fromRGB(235, 55, 75),
            Grad2       = Color3.fromRGB(255, 110, 80),
            Accent      = Color3.fromRGB(235, 55, 75),
            AccentLight = Color3.fromRGB(255, 110, 130),
            Background  = Color3.fromRGB(13, 14, 18),
            Sidebar     = Color3.fromRGB(10, 11, 14),
            Box         = Color3.fromRGB(18, 19, 25),
            SubBox      = Color3.fromRGB(24, 26, 34),
            Border      = Color3.fromRGB(36, 35, 46),
            BorderLight = Color3.fromRGB(58, 52, 68),
            TextTitle   = Color3.fromRGB(255, 255, 255),
            TextBody    = Color3.fromRGB(220, 218, 228),
            TextDim     = Color3.fromRGB(140, 136, 150),
            TextMuted   = Color3.fromRGB(90, 85, 98),
            Success     = Color3.fromRGB(34, 197, 94),
            Danger      = Color3.fromRGB(235, 55, 75)
        },
        StarHubGold = {
            Name        = "StarHub Gold",
            Grad1       = Color3.fromRGB(245, 158, 11),
            Grad2       = Color3.fromRGB(251, 191, 36),
            Accent      = Color3.fromRGB(245, 158, 11),
            AccentLight = Color3.fromRGB(251, 191, 36),
            Background  = Color3.fromRGB(14, 13, 10),
            Sidebar     = Color3.fromRGB(11, 10, 8),
            Box         = Color3.fromRGB(21, 19, 15),
            SubBox      = Color3.fromRGB(28, 25, 19),
            Border      = Color3.fromRGB(44, 39, 30),
            BorderLight = Color3.fromRGB(64, 56, 42),
            TextTitle   = Color3.fromRGB(255, 255, 255),
            TextBody    = Color3.fromRGB(230, 225, 212),
            TextDim     = Color3.fromRGB(145, 138, 125),
            TextMuted   = Color3.fromRGB(95, 88, 78),
            Success     = Color3.fromRGB(16, 185, 129),
            Danger      = Color3.fromRGB(239, 68, 68)
        },
        CyberCyan = {
            Name        = "Cyber Cyan",
            Grad1       = Color3.fromRGB(6, 182, 212),
            Grad2       = Color3.fromRGB(139, 92, 246),
            Accent      = Color3.fromRGB(6, 182, 212),
            AccentLight = Color3.fromRGB(56, 189, 248),
            Background  = Color3.fromRGB(10, 13, 18),
            Sidebar     = Color3.fromRGB(8, 10, 14),
            Box         = Color3.fromRGB(16, 21, 30),
            SubBox      = Color3.fromRGB(22, 28, 40),
            Border      = Color3.fromRGB(32, 42, 60),
            BorderLight = Color3.fromRGB(48, 68, 96),
            TextTitle   = Color3.fromRGB(250, 252, 255),
            TextBody    = Color3.fromRGB(215, 225, 238),
            TextDim     = Color3.fromRGB(130, 145, 170),
            TextMuted   = Color3.fromRGB(80, 95, 115),
            Success     = Color3.fromRGB(34, 197, 94),
            Danger      = Color3.fromRGB(239, 68, 68)
        },
        MatrixEmerald = {
            Name        = "Matrix Emerald",
            Grad1       = Color3.fromRGB(16, 185, 129),
            Grad2       = Color3.fromRGB(52, 211, 153),
            Accent      = Color3.fromRGB(16, 185, 129),
            AccentLight = Color3.fromRGB(52, 211, 153),
            Background  = Color3.fromRGB(10, 14, 12),
            Sidebar     = Color3.fromRGB(8, 11, 10),
            Box         = Color3.fromRGB(16, 22, 19),
            SubBox      = Color3.fromRGB(22, 30, 26),
            Border      = Color3.fromRGB(28, 44, 36),
            BorderLight = Color3.fromRGB(44, 68, 54),
            TextTitle   = Color3.fromRGB(245, 255, 250),
            TextBody    = Color3.fromRGB(210, 230, 220),
            TextDim     = Color3.fromRGB(120, 145, 130),
            TextMuted   = Color3.fromRGB(75, 95, 85),
            Success     = Color3.fromRGB(16, 185, 129),
            Danger      = Color3.fromRGB(239, 68, 68)
        },
        ObsidianViolet = {
            Name        = "Obsidian Violet",
            Grad1       = Color3.fromRGB(124, 58, 237),
            Grad2       = Color3.fromRGB(192, 132, 252),
            Accent      = Color3.fromRGB(124, 58, 237),
            AccentLight = Color3.fromRGB(144, 97, 249),
            Background  = Color3.fromRGB(12, 14, 19),
            Sidebar     = Color3.fromRGB(9, 10, 14),
            Box         = Color3.fromRGB(18, 20, 28),
            SubBox      = Color3.fromRGB(24, 27, 38),
            Border      = Color3.fromRGB(34, 38, 52),
            BorderLight = Color3.fromRGB(52, 60, 80),
            TextTitle   = Color3.fromRGB(255, 255, 255),
            TextBody    = Color3.fromRGB(215, 218, 230),
            TextDim     = Color3.fromRGB(125, 130, 150),
            TextMuted   = Color3.fromRGB(80, 85, 102),
            Success     = Color3.fromRGB(16, 185, 129),
            Danger      = Color3.fromRGB(239, 68, 68)
        },
        SakuraBlossom = {
            Name        = "Sakura Blossom",
            Grad1       = Color3.fromRGB(244, 63, 94),
            Grad2       = Color3.fromRGB(251, 113, 133),
            Accent      = Color3.fromRGB(244, 63, 94),
            AccentLight = Color3.fromRGB(251, 113, 133),
            Background  = Color3.fromRGB(18, 12, 16),
            Sidebar     = Color3.fromRGB(14, 9, 12),
            Box         = Color3.fromRGB(26, 18, 23),
            SubBox      = Color3.fromRGB(34, 24, 30),
            Border      = Color3.fromRGB(52, 34, 44),
            BorderLight = Color3.fromRGB(78, 48, 64),
            TextTitle   = Color3.fromRGB(255, 250, 252),
            TextBody    = Color3.fromRGB(235, 215, 225),
            TextDim     = Color3.fromRGB(155, 130, 142),
            TextMuted   = Color3.fromRGB(105, 80, 92),
            Success     = Color3.fromRGB(34, 197, 94),
            Danger      = Color3.fromRGB(239, 68, 68)
        },
        GlacierIce = {
            Name        = "Glacier Ice",
            Grad1       = Color3.fromRGB(2, 132, 199),
            Grad2       = Color3.fromRGB(56, 189, 248),
            Accent      = Color3.fromRGB(2, 132, 199),
            AccentLight = Color3.fromRGB(56, 189, 248),
            Background  = Color3.fromRGB(10, 14, 20),
            Sidebar     = Color3.fromRGB(8, 11, 16),
            Box         = Color3.fromRGB(15, 22, 32),
            SubBox      = Color3.fromRGB(20, 30, 44),
            Border      = Color3.fromRGB(30, 48, 70),
            BorderLight = Color3.fromRGB(45, 75, 110),
            TextTitle   = Color3.fromRGB(245, 252, 255),
            TextBody    = Color3.fromRGB(210, 230, 245),
            TextDim     = Color3.fromRGB(130, 150, 175),
            TextMuted   = Color3.fromRGB(80, 100, 125),
            Success     = Color3.fromRGB(34, 197, 94),
            Danger      = Color3.fromRGB(239, 68, 68)
        },
        SunsetFlame = {
            Name        = "Sunset Flame",
            Grad1       = Color3.fromRGB(234, 88, 12),
            Grad2       = Color3.fromRGB(245, 158, 11),
            Accent      = Color3.fromRGB(234, 88, 12),
            AccentLight = Color3.fromRGB(251, 146, 60),
            Background  = Color3.fromRGB(16, 12, 10),
            Sidebar     = Color3.fromRGB(13, 9, 8),
            Box         = Color3.fromRGB(24, 18, 14),
            SubBox      = Color3.fromRGB(32, 24, 18),
            Border      = Color3.fromRGB(50, 36, 26),
            BorderLight = Color3.fromRGB(75, 52, 36),
            TextTitle   = Color3.fromRGB(255, 250, 245),
            TextBody    = Color3.fromRGB(235, 220, 210),
            TextDim     = Color3.fromRGB(155, 135, 125),
            TextMuted   = Color3.fromRGB(105, 85, 75),
            Success     = Color3.fromRGB(34, 197, 94),
            Danger      = Color3.fromRGB(239, 68, 68)
        },
        ElectricLime = {
            Name        = "Electric Lime",
            Grad1       = Color3.fromRGB(132, 204, 22),
            Grad2       = Color3.fromRGB(163, 230, 53),
            Accent      = Color3.fromRGB(132, 204, 22),
            AccentLight = Color3.fromRGB(163, 230, 53),
            Background  = Color3.fromRGB(11, 14, 10),
            Sidebar     = Color3.fromRGB(9, 11, 8),
            Box         = Color3.fromRGB(17, 22, 15),
            SubBox      = Color3.fromRGB(23, 30, 20),
            Border      = Color3.fromRGB(36, 48, 30),
            BorderLight = Color3.fromRGB(54, 72, 44),
            TextTitle   = Color3.fromRGB(250, 255, 245),
            TextBody    = Color3.fromRGB(220, 235, 215),
            TextDim     = Color3.fromRGB(135, 150, 130),
            TextMuted   = Color3.fromRGB(85, 100, 80),
            Success     = Color3.fromRGB(132, 204, 22),
            Danger      = Color3.fromRGB(239, 68, 68)
        },
        MidnightStealth = {
            Name        = "Midnight Stealth",
            Grad1       = Color3.fromRGB(148, 163, 184),
            Grad2       = Color3.fromRGB(203, 213, 225),
            Accent      = Color3.fromRGB(148, 163, 184),
            AccentLight = Color3.fromRGB(226, 232, 240),
            Background  = Color3.fromRGB(11, 12, 14),
            Sidebar     = Color3.fromRGB(9, 9, 11),
            Box         = Color3.fromRGB(17, 18, 22),
            SubBox      = Color3.fromRGB(23, 24, 30),
            Border      = Color3.fromRGB(34, 36, 44),
            BorderLight = Color3.fromRGB(52, 55, 66),
            TextTitle   = Color3.fromRGB(255, 255, 255),
            TextBody    = Color3.fromRGB(220, 222, 228),
            TextDim     = Color3.fromRGB(135, 140, 150),
            TextMuted   = Color3.fromRGB(85, 90, 100),
            Success     = Color3.fromRGB(34, 197, 94),
            Danger      = Color3.fromRGB(239, 68, 68)
        }
    },
    Icons = {
        Logo        = "rbxassetid://10709819149",
        Search      = "rbxassetid://10734943674",
        Close       = "rbxassetid://10747384394",
        Minimize    = "rbxassetid://10709791185",
        Settings    = "rbxassetid://10734950309",
        ChevronDown = "rbxassetid://10709790948",
        Palette     = "rbxassetid://10734910430",
        Save        = "rbxassetid://10734941499",
        Skull       = "rbxassetid://10734962068",
        Dashboard   = "rbxassetid://10709752035",
        Combat      = "rbxassetid://10709818534",
        Visuals     = "rbxassetid://10747375132",
        Teleport    = "rbxassetid://10723404337",
        Refresh     = "rbxassetid://10734933222",
        Server      = "rbxassetid://10734963400",
        Copy        = "rbxassetid://10709812159",
        Sound       = "rbxassetid://10709810814",
        SoundMute   = "rbxassetid://10709810619",
        Bell        = "rbxassetid://10709752996",
        Info        = "rbxassetid://10709752996",
        Check       = "rbxassetid://10709790644",
        Zap         = "rbxassetid://10709791882"
    }
}

local Theme = (BitUI.Settings.CurrentTheme and BitUI.Themes[BitUI.Settings.CurrentTheme]) or BitUI.Themes.NeverloseCrimson

local ThemeRegistry = {
    Gradients = {},
    Accents = {},
    Backgrounds = {},
    Sidebars = {},
    Boxes = {},
    SubBoxes = {},
    Borders = {},
    ModeSelectors = {}
}

local function RegisterElement(category, obj)
    if ThemeRegistry[category] then
        table.insert(ThemeRegistry[category], obj)
    end
end

local function ApplyGradient(parentObj, color1, color2, rotation)
    if parentObj:IsA("TextLabel") or parentObj:IsA("TextButton") then
        parentObj.TextColor3 = Color3.fromRGB(255, 255, 255)
    end
    local isSolid = (BitUI.Settings.AccentStyle == "Solid")
    color1 = color1 or Theme.Grad1
    color2 = isSolid and color1 or (color2 or Theme.Grad2)
    rotation = rotation or 0
    local grad = parentObj:FindFirstChildOfClass("UIGradient")
    if not grad then
        grad = Instance.new("UIGradient")
        grad.Parent = parentObj
    end
    grad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, color1),
        ColorSequenceKeypoint.new(1, color2)
    })
    grad.Rotation = rotation
    RegisterElement("Gradients", grad)
    return grad
end

local function UpdateLiveTheme()
    local isSolid = (BitUI.Settings.AccentStyle == "Solid")
    local c1 = Theme.Grad1 or Theme.Accent
    local c2 = isSolid and c1 or (Theme.Grad2 or Theme.AccentLight)

    for _, g in ipairs(ThemeRegistry.Gradients) do
        if g and g.Parent then
            if g.Name == "ChasingRingGrad" then
                g.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0.00, c1),
                    ColorSequenceKeypoint.new(0.50, c2),
                    ColorSequenceKeypoint.new(1.00, c1)
                })
            else
                g.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, c1),
                    ColorSequenceKeypoint.new(1, c2)
                })
            end
            if g.Parent:IsA("TextLabel") or g.Parent:IsA("TextButton") then
                g.Parent.TextColor3 = Color3.fromRGB(255, 255, 255)
            end
        end
    end
    for _, item in ipairs(ThemeRegistry.Accents) do
        if item and item.Parent then
            if item:IsA("UIStroke") then
                item.Color = Theme.Accent
            elseif item:IsA("ImageLabel") or item:IsA("ImageButton") then
                item.ImageColor3 = Theme.AccentLight
            elseif item:IsA("TextLabel") or item:IsA("TextButton") then
                if item:FindFirstChildOfClass("UIGradient") then
                    item.TextColor3 = Color3.fromRGB(255, 255, 255)
                else
                    item.TextColor3 = Theme.AccentLight
                end
            elseif item:IsA("Frame") then
                item.BackgroundColor3 = Theme.Accent
            end
        end
    end
    for _, bg in ipairs(ThemeRegistry.Backgrounds) do
        if bg and bg.Parent then bg.BackgroundColor3 = Theme.Background end
    end
    for _, sb in ipairs(ThemeRegistry.Sidebars) do
        if sb and sb.Parent then sb.BackgroundColor3 = Theme.Sidebar end
    end
    for _, bx in ipairs(ThemeRegistry.Boxes) do
        if bx and bx.Parent then bx.BackgroundColor3 = Theme.Box end
    end
    for _, sb in ipairs(ThemeRegistry.SubBoxes) do
        if sb and sb.Parent then sb.BackgroundColor3 = Theme.SubBox end
    end
    for _, st in ipairs(ThemeRegistry.Borders) do
        if st and st.Parent then
            if st:IsA("UIStroke") then
                st.Color = Theme.Border
            elseif st:IsA("Frame") then
                st.BackgroundColor3 = Theme.Border
            end
        end
    end

    pcall(function()
        if BitUI.CurrentMainWindow and BitUI.CurrentMainWindow.Parent then
            for _, child in ipairs(BitUI.CurrentMainWindow:GetDescendants()) do
                if child.Name == "ActiveGlow" and child:IsA("Frame") then
                    child.BackgroundColor3 = Theme.Accent
                    local ag = child:FindFirstChildOfClass("UIGradient")
                    if ag then ag.Color = ColorSequence.new(Theme.Accent) end
                elseif child.Name == "RightIndicator" and child:IsA("ImageLabel") then
                    child.ImageColor3 = Theme.AccentLight
                end
            end
        end
        if BitUI.CurrentWindowObj and BitUI.CurrentWindowObj.ActiveTab then
            local act = BitUI.CurrentWindowObj.ActiveTab
            local btn = act.Button
            if btn then
                local ts = btn:FindFirstChild("TabStroke")
                if ts then ts.Color = Theme.Accent end
                local ib = btn:FindFirstChild("IconBadge")
                if ib then
                    ib.BackgroundColor3 = Theme.Accent
                    local ibs = ib:FindFirstChild("BadgeStroke")
                    if ibs then ibs.Color = Theme.AccentLight end
                end
                local ri = btn:FindFirstChild("RightIndicator")
                if ri then ri.ImageColor3 = Theme.AccentLight end
            end
        end

        for _, fn in ipairs(ThemeRegistry.ModeSelectors) do
            pcall(fn)
        end
    end)
end

local function Tween(obj, duration, props, style, dir)
    style = style or Enum.EasingStyle.Quart
    dir = dir or Enum.EasingDirection.Out
    local tw = TweenService:Create(obj, TweenInfo.new(duration, style, dir), props)
    tw:Play()
    return tw
end

local function MicroBounce(obj)
    local s = obj:FindFirstChildOfClass("UIScale")
    if not s then s = Instance.new("UIScale", obj) end
    Tween(s, 0.08, {Scale = 0.94}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    task.delay(0.08, function()
        Tween(s, 0.2, {Scale = 1}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    end)
end

local BubbleSoundMap = {
    Click     = { id = "rbxassetid://6895079853", pitch = 1.10, vol = 0.32 },
    ToggleOn  = { id = "rbxassetid://6895079853", pitch = 1.40, vol = 0.35 },
    ToggleOff = { id = "rbxassetid://6895079853", pitch = 0.88, vol = 0.28 },
    TabSwitch = { id = "rbxassetid://6895079853", pitch = 1.25, vol = 0.30 },
    Dropdown  = { id = "rbxassetid://6895079853", pitch = 1.00, vol = 0.30 },
    Notify    = { id = "rbxassetid://4590662766", pitch = 1.35, vol = 0.38 }
}

local function PlaySound(name)
    if not BitUI.Settings.SoundEnabled then return end
    local conf = BubbleSoundMap[name] or BubbleSoundMap.Click
    pcall(function()
        local s = Instance.new("Sound")
        s.SoundId = conf.id
        s.Volume = conf.vol * (BitUI.Settings.SoundVolume or 0.55)
        s.PlaybackSpeed = conf.pitch
        s.Parent = SoundService
        s.Ended:Connect(function() s:Destroy() end)
        task.delay(1.5, function() if s and s.Parent then s:Destroy() end end)
        s:Play()
    end)
end

local function GetSafeGuiParent()
    local ok, p = pcall(function()
        if type(gethui) == "function" then return gethui() end
        if CoreGui then return CoreGui end
    end)
    return (ok and p) or LocalPlayer:WaitForChild("PlayerGui")
end

local function ColorToHex(col)
    return string.format("#%02x%02x%02x", math.floor(col.R * 255), math.floor(col.G * 255), math.floor(col.B * 255))
end

local function HexToColor(hex)
    if not hex or type(hex) ~= "string" then return nil end
    local clean = hex:gsub("#", ""):gsub("%s+", "")
    if #clean == 6 then
        local r = tonumber(clean:sub(1, 2), 16)
        local g = tonumber(clean:sub(3, 4), 16)
        local b = tonumber(clean:sub(5, 6), 16)
        if r and g and b then
            return Color3.fromRGB(r, g, b)
        end
    end
    return nil
end

local ConfigFileName = "BitUI_Config.json"
local autoSaveDebounce = nil

function BitUI:SaveConfig()
    pcall(function()
        if writefile then
            local data = {}
            for k, v in pairs(BitUI.Settings) do
                data[k] = v
            end
            local json = HttpService:JSONEncode(data)
            writefile(ConfigFileName, json)
        end
    end)
end

function BitUI:LoadConfig()
    local loaded = false
    pcall(function()
        if isfile and readfile and isfile(ConfigFileName) then
            local raw = readfile(ConfigFileName)
            if raw and raw ~= "" then
                local data = HttpService:JSONDecode(raw)
                if type(data) == "table" then
                    for k, v in pairs(data) do
                        if BitUI.Settings[k] ~= nil then
                            BitUI.Settings[k] = v
                        end
                    end
                    loaded = true
                end
            end
        end
    end)

    if loaded then
        pcall(function()
            if BitUI.Settings.CurrentTheme and BitUI.Themes[BitUI.Settings.CurrentTheme] then
                Theme = BitUI.Themes[BitUI.Settings.CurrentTheme]
            else
                Theme = BitUI.Themes.NeverloseCrimson
            end
            if BitUI.Settings.CurrentTheme == "Custom" then
                if BitUI.Settings.CustomColor1 and BitUI.Settings.CustomColor1 ~= "" then
                    local c1 = HexToColor(BitUI.Settings.CustomColor1)
                    if c1 then
                        Theme.Accent = c1
                        Theme.Grad1 = c1
                    end
                end
                if BitUI.Settings.CustomColor2 and BitUI.Settings.CustomColor2 ~= "" then
                    local c2 = HexToColor(BitUI.Settings.CustomColor2)
                    if c2 then
                        Theme.AccentLight = c2
                        Theme.Grad2 = c2
                    end
                end
            end
            UpdateLiveTheme()
        end)
    end
    return loaded
end

function BitUI:AutoSave()
    if BitUI.Settings.AutoSaveEnabled == false then return end
    if autoSaveDebounce then task.cancel(autoSaveDebounce) end
    autoSaveDebounce = task.delay(0.35, function()
        BitUI:SaveConfig()
        autoSaveDebounce = nil
    end)
end

BitUI:LoadConfig()

local ActiveDiscordNotification = nil

function BitUI:Notify(cfg)
    cfg = cfg or {}
    local title = cfg.Title or "NOTIFICATION"
    local desc = cfg.Content or cfg.Description or ""
    local duration = cfg.Duration or 3.5
    local iconId = cfg.Icon or BitUI.Icons.Bell or BitUI.Icons.Logo or "rbxassetid://10709752996"
    local badgeText = cfg.Badge or "INFO"
    local badgeCol = cfg.BadgeColor or (badgeText == "COPIED" and Color3.fromRGB(34, 197, 94) or Theme.AccentLight)

    PlaySound("Notify")

    if ActiveDiscordNotification and ActiveDiscordNotification.Parent then
        pcall(function() ActiveDiscordNotification:Destroy() end)
        ActiveDiscordNotification = nil
    end

    local targetParent = nil
    local isProtruding = false
    if BitUI.CurrentMainWindow and BitUI.CurrentMainWindow.Parent and BitUI.CurrentMainWindow.Visible then
        targetParent = BitUI.CurrentMainWindow
        isProtruding = true
    else
        local host = GetSafeGuiParent():FindFirstChild("BitUI_Host")
        targetParent = host or GetSafeGuiParent()
        isProtruding = false
    end

    if not targetParent then return end

    local modal = nil
    pcall(function()
        modal = Instance.new("Frame", targetParent)
        modal.Name = "DiscordNotificationModal"
        modal.AnchorPoint = Vector2.new(0.5, 0)
        modal.Size = UDim2.new(0, 390, 0, 58)
        modal.BackgroundColor3 = Color3.fromRGB(18, 16, 26)
        modal.BackgroundTransparency = 0.05
        modal.ZIndex = 5000
        modal.ClipsDescendants = true
        Instance.new("UICorner", modal).CornerRadius = UDim.new(0, 14)

        local mStroke = Instance.new("UIStroke", modal)
        mStroke.Thickness = 1.4
        mStroke.Color = Theme.BorderLight
        ApplyGradient(mStroke, Theme.Grad1, Theme.Grad2, 45)

        local pGlow = Instance.new("Frame", modal)
        pGlow.Name = "ModalGlow"
        pGlow.Size = UDim2.new(1, 0, 1, 0)
        pGlow.BackgroundColor3 = Theme.Accent
        pGlow.BackgroundTransparency = 0.95
        pGlow.BorderSizePixel = 0
        pGlow.ZIndex = 5000
        Instance.new("UICorner", pGlow).CornerRadius = UDim.new(0, 14)
        RegisterElement("Accents", pGlow)

        local icBadge = Instance.new("Frame", modal)
        icBadge.Size = UDim2.new(0, 36, 0, 36)
        icBadge.Position = UDim2.new(0, 12, 0.5, -18)
        icBadge.BackgroundColor3 = Theme.SubBox
        icBadge.BackgroundTransparency = 0.2
        icBadge.BorderSizePixel = 0
        icBadge.ZIndex = 5001
        Instance.new("UICorner", icBadge).CornerRadius = UDim.new(0, 10)
        local ibStroke = Instance.new("UIStroke", icBadge)
        ibStroke.Color = Theme.Border
        ibStroke.Thickness = 0.8
        ibStroke.Transparency = 0.5

        local icImg = Instance.new("ImageLabel", icBadge)
        icImg.Size = UDim2.new(0, 20, 0, 20)
        icImg.Position = UDim2.new(0.5, -10, 0.5, -10)
        icImg.BackgroundTransparency = 1
        icImg.Image = tostring(iconId)
        icImg.ImageColor3 = Theme.AccentLight
        icImg.ZIndex = 5002
        RegisterElement("Accents", icImg)

        local tL = Instance.new("TextLabel", modal)
        tL.Size = UDim2.new(1, -145, 0, 16)
        tL.Position = UDim2.new(0, 58, 0, 11)
        tL.BackgroundTransparency = 1
        tL.Font = Enum.Font.GothamBold
        tL.TextSize = 11
        tL.TextColor3 = Theme.TextTitle
        tL.TextXAlignment = Enum.TextXAlignment.Left
        tL.TextTruncate = Enum.TextTruncate.AtEnd
        tL.Text = string.upper(title)
        tL.ZIndex = 5001

        local sL = Instance.new("TextLabel", modal)
        sL.Size = UDim2.new(1, -145, 0, 16)
        sL.Position = UDim2.new(0, 58, 0, 29)
        sL.BackgroundTransparency = 1
        sL.Font = Enum.Font.GothamMedium
        sL.TextSize = 9.5
        sL.TextColor3 = Theme.AccentLight
        sL.TextXAlignment = Enum.TextXAlignment.Left
        sL.TextTruncate = Enum.TextTruncate.AtEnd
        sL.Text = desc
        sL.ZIndex = 5001
        RegisterElement("Accents", sL)

        local tag = Instance.new("Frame", modal)
        tag.Size = UDim2.new(0, 64, 0, 22)
        tag.Position = UDim2.new(1, -76, 0.5, -11)
        tag.BackgroundColor3 = badgeCol
        tag.BackgroundTransparency = 0.82
        tag.ZIndex = 5001
        Instance.new("UICorner", tag).CornerRadius = UDim.new(1, 0)
        local tagStroke = Instance.new("UIStroke", tag)
        tagStroke.Color = badgeCol
        tagStroke.Thickness = 0.8
        tagStroke.Transparency = 0.4

        local tagText = Instance.new("TextLabel", tag)
        tagText.Size = UDim2.new(1, 0, 1, 0)
        tagText.BackgroundTransparency = 1
        tagText.Font = Enum.Font.GothamBold
        tagText.TextSize = 8.5
        tagText.TextColor3 = badgeCol
        tagText.Text = string.upper(badgeText)
        tagText.ZIndex = 5002

        local clickBtn = Instance.new("TextButton", modal)
        clickBtn.Size = UDim2.new(1, 0, 1, 0)
        clickBtn.BackgroundTransparency = 1
        clickBtn.Text = ""
        clickBtn.ZIndex = 5005

        ActiveDiscordNotification = modal

        local startY = isProtruding and -75 or -60
        local targetY = isProtruding and -36 or 24
        local exitY = isProtruding and -75 or -60

        modal.Position = UDim2.new(0.5, 0, 0, startY)
        Tween(modal, 0.35, {Position = UDim2.new(0.5, 0, 0, targetY)}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

        local isDismissed = false
        local function Dismiss()
            if isDismissed then return end
            isDismissed = true
            pcall(function()
                local tw = Tween(modal, 0.25, {Position = UDim2.new(0.5, 0, 0, exitY), BackgroundTransparency = 1}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
                tw.Completed:Connect(function()
                    if modal and modal.Parent then modal:Destroy() end
                    if ActiveDiscordNotification == modal then ActiveDiscordNotification = nil end
                end)
            end)
            task.delay(0.28, function()
                if modal and modal.Parent then modal:Destroy() end
                if ActiveDiscordNotification == modal then ActiveDiscordNotification = nil end
            end)
        end

        clickBtn.MouseButton1Click:Connect(Dismiss)
        task.delay(duration, Dismiss)
        task.delay(duration + 0.8, function()
            if modal and modal.Parent then modal:Destroy() end
        end)
    end)
end

local TrackedConnections = {}
local function GlobalConnect(signal, fn)
    local c = signal:Connect(fn)
    table.insert(TrackedConnections, c)
    return c
end

local function SafeCall(fn, ...)
    if type(fn) ~= "function" then return end
    local ok, err = pcall(fn, ...)
    if not ok then warn("[BitUI] callback error: " .. tostring(err)) end
end

-- คำนวณตำแหน่งที่ถูกจำกัดให้อยู่ในจอ (คิดจาก Size/AnchorPoint/UIScale โดยตรง)
-- ถ้าส่ง parentSize มา จะจำกัดภายในกรอบแม่ (หน่วยไม่รวมสเกล) เช่น กล่องเลือกสีในหน้าต่าง
local function ClampedPosition(target, pos, parentSize)
    local vp, sc
    if parentSize then
        vp, sc = parentSize, 1
    else
        local g = target:FindFirstAncestorOfClass("ScreenGui")
        if not g then return pos end
        vp = g.AbsoluteSize
        local us = target:FindFirstChildOfClass("UIScale")
        sc = us and us.Scale or 1
    end
    local w = (target.Size.X.Offset + (parentSize and parentSize.X or vp.X) * target.Size.X.Scale) * sc
    local h = (target.Size.Y.Offset + (parentSize and parentSize.Y or vp.Y) * target.Size.Y.Scale) * sc
    local a = target.AnchorPoint
    local px = vp.X * pos.X.Scale + pos.X.Offset
    local py = vp.Y * pos.Y.Scale + pos.Y.Offset
    local minX, maxX = a.X * w, vp.X - (1 - a.X) * w
    local minY, maxY = a.Y * h, vp.Y - (1 - a.Y) * h
    -- ถ้าหน้าต่างใหญ่กว่าพื้นที่ที่มองเห็น ให้ลากดูได้ทั้งขอบบนและขอบล่าง (ไม่ล็อกตำแหน่งตายตัว)
    if maxX < minX then minX, maxX = maxX, minX end
    if maxY < minY then minY, maxY = maxY, minY end
    local cx = math.clamp(px, minX, maxX)
    local cy = math.clamp(py, minY, maxY)
    return UDim2.new(pos.X.Scale, pos.X.Offset + (cx - px), pos.Y.Scale, pos.Y.Offset + (cy - py))
end

function BitUI:CreateWindow(cfg)
    cfg = cfg or {}
    local WinTitle = cfg.Title or "StarHub UI"
    local WinSubTitle = cfg.SubTitle or "Minimal Edition"
    local WinSize = cfg.Size or UDim2.new(0, 720, 0, 485)
    local savedKey = nil
    if BitUI.Settings.ToggleKey and type(BitUI.Settings.ToggleKey) == "string" then
        pcall(function() savedKey = Enum.KeyCode[BitUI.Settings.ToggleKey] end)
    end
    local ToggleKey = savedKey or cfg.ToggleKey or Enum.KeyCode.RightControl
    local LogoInput = cfg.Logo or BitUI.Settings.CustomLogoUrl or "https://raw.githubusercontent.com/nibamako08-code/xd/main/content.png"
    local ResolvedLogo = LoadCustomImage(LogoInput, BitUI.Icons.Logo)

    local GuiParent = GetSafeGuiParent()

    pcall(function()
        local old = GuiParent:FindFirstChild("BitUI_Host")
        if old then old:Destroy() end
    end)

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "BitUI_Host"
    BitUI._Host = ScreenGui
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Parent = GuiParent
    ScreenGui.Destroying:Connect(function()
        for _, c in ipairs(TrackedConnections) do
            pcall(function() c:Disconnect() end)
        end
        table.clear(TrackedConnections)
    end)

    local MainWindow = Instance.new("Frame", ScreenGui)
    MainWindow.Name = "MainWindow"
    MainWindow.Size = WinSize
    MainWindow.AnchorPoint = Vector2.new(0.5, 0)
    MainWindow.Position = UDim2.new(0.5, 0, 0.5, -WinSize.Y.Offset / 2)
    MainWindow.BackgroundColor3 = Theme.Background
    MainWindow.BackgroundTransparency = BitUI.Settings.WindowTransparency
    MainWindow.BorderSizePixel = 0
    MainWindow.ClipsDescendants = false
    Instance.new("UICorner", MainWindow).CornerRadius = UDim.new(0, 16)
    local MainStroke = Instance.new("UIStroke", MainWindow)
    MainStroke.Color = Theme.Border
    MainStroke.Thickness = 1.2
    MainStroke.Transparency = 0.2

    RegisterElement("Backgrounds", MainWindow)
    RegisterElement("Borders", MainStroke)
    BitUI.CurrentMainWindow = MainWindow

    local winScale = Instance.new("UIScale", MainWindow)

    local baseScale = 1
    local function CenterWindowPosition()
        return UDim2.new(0.5, 0, 0.5, -(WinSize.Y.Offset * baseScale) / 2)
    end

    local function UpdateResponsiveScale()
        local cam = workspace.CurrentCamera
        if not cam then return end
        local vp = cam.ViewportSize
        local isTouch = UserInputService.TouchEnabled and not (UserInputService.KeyboardEnabled and UserInputService.MouseEnabled)

        if isTouch or vp.X < 920 or vp.Y < 560 then
            local scaleX = (vp.X * 0.92) / WinSize.X.Offset
            local scaleY = (vp.Y * 0.90) / WinSize.Y.Offset
            baseScale = math.clamp(math.min(scaleX, scaleY), 0.55, 0.92)
        else
            baseScale = 1.0
        end
        if MainWindow.Visible then winScale.Scale = baseScale end
    end

    UpdateResponsiveScale()
    MainWindow.Position = CenterWindowPosition()
    pcall(function()
        if workspace.CurrentCamera then
            GlobalConnect(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), UpdateResponsiveScale)
        end
    end)

    local CustomWallpaper = Instance.new("ImageLabel", MainWindow)
    CustomWallpaper.Size = UDim2.new(1, 0, 1, 0)
    CustomWallpaper.BackgroundTransparency = 1
    CustomWallpaper.ScaleType = Enum.ScaleType.Crop
    CustomWallpaper.ImageTransparency = BitUI.Settings.WallpaperTransparency
    CustomWallpaper.ImageColor3 = Color3.fromRGB(
        math.floor(255 * (1 - BitUI.Settings.WallpaperDimming)),
        math.floor(255 * (1 - BitUI.Settings.WallpaperDimming)),
        math.floor(255 * (1 - BitUI.Settings.WallpaperDimming))
    )
    CustomWallpaper.ZIndex = 0
    Instance.new("UICorner", CustomWallpaper).CornerRadius = UDim.new(0, 16)

    local FxCanvas = Instance.new("Frame", MainWindow)
    FxCanvas.Name = "FxCanvas"
    FxCanvas.Size = UDim2.new(1, 0, 1, 0)
    FxCanvas.BackgroundTransparency = 1
    FxCanvas.ClipsDescendants = true
    FxCanvas.ZIndex = 0
    Instance.new("UICorner", FxCanvas).CornerRadius = UDim.new(0, 16)

    local NebulaCanvas = Instance.new("Frame", FxCanvas)
    NebulaCanvas.Name = "NebulaCanvas"
    NebulaCanvas.Size = UDim2.new(1, 0, 1, 0)
    NebulaCanvas.BackgroundTransparency = 1
    NebulaCanvas.ZIndex = 0
    NebulaCanvas.Visible = (BitUI.Settings.BackgroundEffect == "Subtle Ambient Glow")

    local NebulaGlow1 = Instance.new("Frame", NebulaCanvas)
    NebulaGlow1.Name = "NebulaGlow1"
    NebulaGlow1.AnchorPoint = Vector2.new(0.5, 0.5)
    NebulaGlow1.Position = UDim2.new(0.72, 0, 0.35, 0)
    NebulaGlow1.Size = UDim2.new(0.65, 0, 0.65, 0)
    NebulaGlow1.BackgroundColor3 = Theme.Accent
    NebulaGlow1.BackgroundTransparency = 0.96
    NebulaGlow1.BorderSizePixel = 0
    NebulaGlow1.ZIndex = 0
    Instance.new("UICorner", NebulaGlow1).CornerRadius = UDim.new(1, 0)
    RegisterElement("Accents", NebulaGlow1)

    local NebulaGlow2 = Instance.new("Frame", NebulaCanvas)
    NebulaGlow2.Name = "NebulaGlow2"
    NebulaGlow2.AnchorPoint = Vector2.new(0.5, 0.5)
    NebulaGlow2.Position = UDim2.new(0.28, 0, 0.70, 0)
    NebulaGlow2.Size = UDim2.new(0.55, 0, 0.55, 0)
    NebulaGlow2.BackgroundColor3 = Theme.AccentLight
    NebulaGlow2.BackgroundTransparency = 0.97
    NebulaGlow2.BorderSizePixel = 0
    NebulaGlow2.ZIndex = 0
    Instance.new("UICorner", NebulaGlow2).CornerRadius = UDim.new(1, 0)
    RegisterElement("Accents", NebulaGlow2)

    local BubbleCanvas = Instance.new("Frame", FxCanvas)
    BubbleCanvas.Name = "BubbleCanvas"
    BubbleCanvas.Size = UDim2.new(1, 0, 1, 0)
    BubbleCanvas.BackgroundTransparency = 1
    BubbleCanvas.ZIndex = 0
    BubbleCanvas.Visible = (BitUI.Settings.BackgroundEffect == "Floating Bubbles")

    local bubbles = {}
    for i = 1, 16 do
        local sz = math.random(14, 38)
        local b = Instance.new("Frame", BubbleCanvas)
        b.Name = "Bubble_" .. i
        b.Size = UDim2.new(0, sz, 0, sz)
        b.AnchorPoint = Vector2.new(0.5, 0.5)
        local startX = math.random(4, 96) / 100
        local startY = math.random(5, 105) / 100
        b.Position = UDim2.new(startX, 0, startY, 0)
        b.BackgroundColor3 = Theme.AccentLight
        b.BackgroundTransparency = math.random(88, 94) / 100
        b.BorderSizePixel = 0
        b.ZIndex = 0
        Instance.new("UICorner", b).CornerRadius = UDim.new(1, 0)

        local bStroke = Instance.new("UIStroke", b)
        bStroke.Color = Theme.AccentLight
        bStroke.Thickness = 1
        bStroke.Transparency = 0.82

        local bGloss = Instance.new("Frame", b)
        bGloss.Size = UDim2.new(0.35, 0, 0.35, 0)
        bGloss.Position = UDim2.new(0.2, 0, 0.15, 0)
        bGloss.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        bGloss.BackgroundTransparency = 0.65
        bGloss.BorderSizePixel = 0
        bGloss.ZIndex = 0
        Instance.new("UICorner", bGloss).CornerRadius = UDim.new(1, 0)

        RegisterElement("Accents", b)
        RegisterElement("Accents", bStroke)

        table.insert(bubbles, {
            Obj = b,
            Speed = math.random(18, 36) / 100,
            BaseX = startX,
            Phase = math.random() * math.pi * 2,
            SwayFreq = math.random(12, 25) / 10,
            SwayAmp = math.random(8, 20) / 1000
        })
    end

    local MatrixCanvas = Instance.new("Frame", FxCanvas)
    MatrixCanvas.Name = "MatrixCanvas"
    MatrixCanvas.Size = UDim2.new(1, 0, 1, 0)
    MatrixCanvas.BackgroundTransparency = 1
    MatrixCanvas.ZIndex = 0
    MatrixCanvas.Visible = (BitUI.Settings.BackgroundEffect == "Matrix Cyber Rain")

    local matrixChars = {"0", "1", "X", "Z", "7", "4", "A", "F", "9", "3", "#", "*", "+", "§", "%", "0", "1"}
    local matrixDrops = {}
    for i = 1, 16 do
        local colX = (i - 0.5) / 16
        local startY = math.random(0, 100) / 100
        local lbl = Instance.new("TextLabel", MatrixCanvas)
        lbl.Name = "MatrixDrop_" .. i
        lbl.Size = UDim2.new(0, 16, 0, 16)
        lbl.AnchorPoint = Vector2.new(0.5, 0.5)
        lbl.Position = UDim2.new(colX, 0, startY, 0)
        lbl.BackgroundTransparency = 1
        lbl.Font = Enum.Font.Code
        lbl.TextSize = 11.5
        lbl.TextColor3 = Theme.AccentLight
        lbl.TextTransparency = math.random(25, 75) / 100
        lbl.Text = matrixChars[math.random(1, #matrixChars)]
        lbl.ZIndex = 0
        RegisterElement("Accents", lbl)

        table.insert(matrixDrops, {
            Obj = lbl,
            Speed = math.random(14, 38) / 100,
            NextCharTime = tick() + math.random(10, 40) / 100
        })
    end

    local FireflyCanvas = Instance.new("Frame", FxCanvas)
    FireflyCanvas.Name = "FireflyCanvas"
    FireflyCanvas.Size = UDim2.new(1, 0, 1, 0)
    FireflyCanvas.BackgroundTransparency = 1
    FireflyCanvas.ZIndex = 0
    FireflyCanvas.Visible = (BitUI.Settings.BackgroundEffect == "Starlight Fireflies")

    local fireflies = {}
    for i = 1, 18 do
        local sz = math.random(5, 10)
        local f = Instance.new("Frame", FireflyCanvas)
        f.Name = "Firefly_" .. i
        f.Size = UDim2.new(0, sz, 0, sz)
        f.AnchorPoint = Vector2.new(0.5, 0.5)
        local startX = math.random(5, 95) / 100
        local startY = math.random(8, 92) / 100
        f.Position = UDim2.new(startX, 0, startY, 0)
        f.BackgroundColor3 = Theme.AccentLight
        f.BackgroundTransparency = math.random(30, 70) / 100
        f.BorderSizePixel = 0
        f.ZIndex = 0
        Instance.new("UICorner", f).CornerRadius = UDim.new(1, 0)

        local fStroke = Instance.new("UIStroke", f)
        fStroke.Color = Color3.fromRGB(255, 255, 255)
        fStroke.Thickness = 0.8
        fStroke.Transparency = 0.55

        RegisterElement("Accents", f)

        table.insert(fireflies, {
            Obj = f,
            BaseX = startX,
            BaseY = startY,
            FreqX = math.random(4, 12) / 10,
            FreqY = math.random(5, 14) / 10,
            AmpX = math.random(25, 65) / 1000,
            AmpY = math.random(25, 65) / 1000,
            Phase = math.random() * math.pi * 2,
            PulseSpeed = math.random(15, 30) / 10,
            BaseTrans = math.random(30, 60) / 100
        })
    end

    local EmberCanvas = Instance.new("Frame", FxCanvas)
    EmberCanvas.Name = "EmberCanvas"
    EmberCanvas.Size = UDim2.new(1, 0, 1, 0)
    EmberCanvas.BackgroundTransparency = 1
    EmberCanvas.ZIndex = 0
    EmberCanvas.Visible = (BitUI.Settings.BackgroundEffect == "Fire Embers")

    local embers = {}
    for i = 1, 18 do
        local sz = math.random(4, 8)
        local e = Instance.new("Frame", EmberCanvas)
        e.Name = "Ember_" .. i
        e.Size = UDim2.new(0, sz, 0, sz)
        e.AnchorPoint = Vector2.new(0.5, 0.5)
        local startX = math.random(4, 96) / 100
        local startY = math.random(10, 105) / 100
        e.Position = UDim2.new(startX, 0, startY, 0)
        e.BackgroundColor3 = Color3.fromRGB(255, math.random(120, 200), 50)
        e.BackgroundTransparency = math.random(30, 65) / 100
        e.BorderSizePixel = 0
        e.ZIndex = 0
        Instance.new("UICorner", e).CornerRadius = UDim.new(1, 0)

        table.insert(embers, {
            Obj = e,
            Speed = math.random(25, 55) / 100,
            BaseX = startX,
            JitterFreq = math.random(18, 36) / 10,
            JitterAmp = math.random(6, 16) / 1000,
            Phase = math.random() * math.pi * 2
        })
    end

    local SnowCanvas = Instance.new("Frame", FxCanvas)
    SnowCanvas.Name = "SnowCanvas"
    SnowCanvas.Size = UDim2.new(1, 0, 1, 0)
    SnowCanvas.BackgroundTransparency = 1
    SnowCanvas.ZIndex = 0
    SnowCanvas.Visible = (BitUI.Settings.BackgroundEffect == "Snowfall Drift")

    local snowflakes = {}
    for i = 1, 20 do
        local sz = math.random(3, 7)
        local s = Instance.new("Frame", SnowCanvas)
        s.Name = "Snowflake_" .. i
        s.Size = UDim2.new(0, sz, 0, sz)
        s.AnchorPoint = Vector2.new(0.5, 0.5)
        local startX = math.random(2, 98) / 100
        local startY = math.random(-5, 95) / 100
        s.Position = UDim2.new(startX, 0, startY, 0)
        s.BackgroundColor3 = Color3.fromRGB(240, 245, 255)
        s.BackgroundTransparency = math.random(35, 75) / 100
        s.BorderSizePixel = 0
        s.ZIndex = 0
        Instance.new("UICorner", s).CornerRadius = UDim.new(1, 0)

        table.insert(snowflakes, {
            Obj = s,
            Speed = math.random(12, 28) / 100,
            BaseX = startX,
            DriftFreq = math.random(8, 18) / 10,
            DriftAmp = math.random(10, 25) / 1000,
            Phase = math.random() * math.pi * 2
        })
    end

    local fxAcc = 0
    GlobalConnect(RunService.RenderStepped, function(dt)
        if not MainWindow.Visible then return end
        local currentMode = BitUI.Settings.BackgroundEffect or "Floating Bubbles"
        if currentMode == "Off (Clean Minimal)" or currentMode == "Off" then return end
        fxAcc = fxAcc + dt
        if fxAcc < 1 / 30 then return end
        local k = math.min(fxAcc * 60, 4)
        fxAcc = 0

        local t = tick()
        local h = MainWindow.AbsoluteSize.Y
        if h <= 0 then h = 485 end

        if NebulaCanvas.Visible then
            NebulaGlow1.BackgroundTransparency = 0.96 + math.sin(t * 1.2) * 0.015
            NebulaGlow2.BackgroundTransparency = 0.97 + math.cos(t * 0.9) * 0.015
        end

        if BubbleCanvas.Visible then
            for _, bData in ipairs(bubbles) do
                local curPos = bData.Obj.Position
                local newY = curPos.Y.Scale - (bData.Speed / h) * k
                local newX = bData.BaseX + math.sin(t * bData.SwayFreq + bData.Phase) * bData.SwayAmp
                if newY < -0.08 then
                    newY = 1.05
                    bData.BaseX = math.random(4, 96) / 100
                    bData.Obj.BackgroundTransparency = math.random(88, 94) / 100
                end
                bData.Obj.Position = UDim2.new(newX, 0, newY, 0)
            end
        elseif MatrixCanvas.Visible then
            for _, mData in ipairs(matrixDrops) do
                local curPos = mData.Obj.Position
                local newY = curPos.Y.Scale + (mData.Speed / h) * k
                if newY > 1.06 then
                    newY = -0.06
                    mData.Obj.Text = matrixChars[math.random(1, #matrixChars)]
                    mData.Obj.TextTransparency = math.random(25, 75) / 100
                end
                if t >= mData.NextCharTime then
                    mData.Obj.Text = matrixChars[math.random(1, #matrixChars)]
                    mData.NextCharTime = t + math.random(15, 50) / 100
                end
                mData.Obj.Position = UDim2.new(curPos.X.Scale, 0, newY, 0)
            end
        elseif FireflyCanvas.Visible then
            for _, fData in ipairs(fireflies) do
                local x = fData.BaseX + math.sin(t * fData.FreqX + fData.Phase) * fData.AmpX
                local y = fData.BaseY + math.cos(t * fData.FreqY + fData.Phase) * fData.AmpY
                fData.Obj.Position = UDim2.new(x, 0, y, 0)
                fData.Obj.BackgroundTransparency = fData.BaseTrans + math.sin(t * fData.PulseSpeed + fData.Phase) * 0.22
            end
        elseif EmberCanvas.Visible then
            for _, eData in ipairs(embers) do
                local curPos = eData.Obj.Position
                local newY = curPos.Y.Scale - (eData.Speed / h) * k
                local newX = eData.BaseX + math.sin(t * eData.JitterFreq + eData.Phase) * eData.JitterAmp
                if newY < -0.06 then
                    newY = 1.05
                    eData.BaseX = math.random(4, 96) / 100
                    eData.Obj.BackgroundTransparency = math.random(30, 65) / 100
                end
                eData.Obj.Position = UDim2.new(newX, 0, newY, 0)
            end
        elseif SnowCanvas.Visible then
            for _, sData in ipairs(snowflakes) do
                local curPos = sData.Obj.Position
                local newY = curPos.Y.Scale + (sData.Speed / h) * k
                local newX = sData.BaseX + math.sin(t * sData.DriftFreq + sData.Phase) * sData.DriftAmp
                if newY > 1.06 then
                    newY = -0.06
                    sData.BaseX = math.random(2, 98) / 100
                end
                sData.Obj.Position = UDim2.new(newX, 0, newY, 0)
            end
        end
    end)

    local function SetBackgroundEffect(mode)
        BitUI.Settings.BackgroundEffect = mode
        NebulaCanvas.Visible = false
        BubbleCanvas.Visible = false
        MatrixCanvas.Visible = false
        FireflyCanvas.Visible = false
        EmberCanvas.Visible = false
        SnowCanvas.Visible = false

        if mode == "Off (Clean Minimal)" or mode == "Off" then
        elseif mode == "Subtle Ambient Glow" then
            NebulaCanvas.Visible = true
        elseif mode == "Matrix Cyber Rain" then
            MatrixCanvas.Visible = true
        elseif mode == "Starlight Fireflies" then
            FireflyCanvas.Visible = true
        elseif mode == "Fire Embers" then
            EmberCanvas.Visible = true
        elseif mode == "Snowfall Drift" then
            SnowCanvas.Visible = true
        else
            BubbleCanvas.Visible = true
        end
    end

    SetBackgroundEffect(BitUI.Settings.BackgroundEffect or "Floating Bubbles")

    local function ApplyGlobalFont(fontName)
        BitUI.Settings.FontFamily = fontName
        local fontMap = {
            ["Gotham"] = { Reg = Enum.Font.Gotham, Med = Enum.Font.GothamMedium, Bold = Enum.Font.GothamBold },
            ["Roboto"] = { Reg = Enum.Font.Roboto, Med = Enum.Font.RobotoMedium, Bold = Enum.Font.RobotoBold },
            ["SourceSans"] = { Reg = Enum.Font.SourceSans, Med = Enum.Font.SourceSansSemibold, Bold = Enum.Font.SourceSansBold },
            ["Ubuntu"] = { Reg = Enum.Font.Ubuntu, Med = Enum.Font.UbuntuMedium, Bold = Enum.Font.UbuntuBold },
            ["Arial"] = { Reg = Enum.Font.Arial, Med = Enum.Font.ArialBold, Bold = Enum.Font.ArialBold },
            ["FredokaOne"] = { Reg = Enum.Font.FredokaOne, Med = Enum.Font.FredokaOne, Bold = Enum.Font.FredokaOne },
        }
        local entry = fontMap[fontName] or fontMap["Gotham"]
        for _, desc in ipairs(MainWindow:GetDescendants()) do
            if desc:IsA("TextLabel") or desc:IsA("TextButton") or desc:IsA("TextBox") then
                local f = desc.Font
                if f == Enum.Font.GothamBold or f == Enum.Font.RobotoBold or f == Enum.Font.SourceSansBold or f == Enum.Font.UbuntuBold or f == Enum.Font.ArialBold or f == Enum.Font.FredokaOne then
                    desc.Font = entry.Bold
                elseif f == Enum.Font.GothamMedium or f == Enum.Font.RobotoMedium or f == Enum.Font.SourceSansSemibold or f == Enum.Font.UbuntuMedium then
                    desc.Font = entry.Med
                else
                    desc.Font = entry.Reg
                end
            end
        end
    end

    -- target = สิ่งที่ถูกลาก (ค่าเริ่มต้นคือหน้าต่างหลัก) / parentSize = จำกัดภายในกรอบแม่
    -- คืนฟังก์ชันบอกว่าเพิ่งลากจริงหรือแค่แตะ (ใช้กันคลิกซ้อนตอนลาก)
    local function AttachDrag(handle, target, parentSize)
        target = target or MainWindow
        local dragging, moved = false, false
        local dragStart, startPos
        handle.InputBegan:Connect(function(inp)
            if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                dragging, moved = true, false
                dragStart = inp.Position
                startPos = target.Position
                inp.Changed:Connect(function()
                    if inp.UserInputState == Enum.UserInputState.End then dragging = false end
                end)
            end
        end)
        GlobalConnect(UserInputService.InputChanged, function(inp)
            if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
                local delta = inp.Position - dragStart
                if delta.Magnitude > 6 then moved = true end
                if moved then
                    target.Position = ClampedPosition(target, UDim2.new(
                        startPos.X.Scale, startPos.X.Offset + delta.X,
                        startPos.Y.Scale, startPos.Y.Offset + delta.Y), parentSize)
                end
            end
        end)
        return function() return moved end
    end

    local BodyContainer = nil
    local Header = Instance.new("Frame", MainWindow)
    Header.Name = "Header"
    Header.Size = UDim2.new(1, 0, 0, 44)
    Header.BackgroundTransparency = 1
    AttachDrag(Header)

    local HeaderLine = Instance.new("Frame", Header)
    HeaderLine.Size = UDim2.new(1, 0, 0, 1)
    HeaderLine.Position = UDim2.new(0, 0, 1, -1)
    HeaderLine.BackgroundColor3 = Theme.Border
    HeaderLine.BorderSizePixel = 0
    RegisterElement("Borders", HeaderLine)

    local TrafficContainer = Instance.new("Frame", Header)
    TrafficContainer.Name = "TrafficContainer"
    TrafficContainer.Size = UDim2.new(0, 60, 1, 0)
    TrafficContainer.Position = UDim2.new(0, 14, 0, 0)
    TrafficContainer.BackgroundTransparency = 1
    local tcLayout = Instance.new("UIListLayout", TrafficContainer)
    tcLayout.FillDirection = Enum.FillDirection.Horizontal
    tcLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    tcLayout.Padding = UDim.new(0, 7)

    local function MakeTrafficDot(col, hovCol, fn)
        local d = Instance.new("TextButton", TrafficContainer)
        d.Size = UDim2.new(0, 12, 0, 12)
        d.BackgroundColor3 = col
        d.Text = ""
        d.AutoButtonColor = false
        Instance.new("UICorner", d).CornerRadius = UDim.new(1, 0)
        local s = Instance.new("UIStroke", d)
        s.Color = hovCol
        s.Thickness = 0.5
        s.Transparency = 0.4

        d.MouseEnter:Connect(function() Tween(d, 0.15, {BackgroundColor3 = hovCol}) end)
        d.MouseLeave:Connect(function() Tween(d, 0.15, {BackgroundColor3 = col}) end)
        d.MouseButton1Click:Connect(function()
            PlaySound("Click")
            MicroBounce(d)
            fn()
        end)
        return d
    end

    local isMinimized = false
    local UpdateFloatingToggleVisual = nil

    local function ToggleMainWindow(show)
        if show == nil then show = not MainWindow.Visible end
        if show then
            MainWindow.Visible = true
            winScale.Scale = baseScale * 0.8
            MainWindow.Size = isMinimized and UDim2.new(0, WinSize.X.Offset, 0, 44) or WinSize
            if isMinimized then
                HeaderLine.Visible = false
                MainWindow.ClipsDescendants = true
            else
                HeaderLine.Visible = true
                MainWindow.ClipsDescendants = false
                if BodyContainer then BodyContainer.Visible = true end
            end
            PlaySound("ToggleOn")
            Tween(winScale, 0.35, {Scale = baseScale}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        else
            PlaySound("ToggleOff")
            local tw = Tween(winScale, 0.22, {Scale = baseScale * 0.8}, Enum.EasingStyle.Back, Enum.EasingDirection.In)
            tw.Completed:Connect(function()
                if not MainWindow.Visible or winScale.Scale <= baseScale * 0.85 then
                    MainWindow.Visible = false
                    winScale.Scale = baseScale
                end
            end)
            task.delay(0.24, function()
                if not MainWindow.Visible or winScale.Scale <= baseScale * 0.85 then
                    MainWindow.Visible = false
                    winScale.Scale = baseScale
                end
            end)
        end
        if UpdateFloatingToggleVisual then
            pcall(UpdateFloatingToggleVisual)
        end
        if BitUI._OnToggle then pcall(BitUI._OnToggle, show) end
    end
    BitUI._SetVisible = ToggleMainWindow

    MakeTrafficDot(Color3.fromRGB(255, 95, 87), Color3.fromRGB(255, 130, 120), function()
        ToggleMainWindow(false)
    end)

    MakeTrafficDot(Color3.fromRGB(254, 188, 46), Color3.fromRGB(255, 215, 80), function()
        isMinimized = not isMinimized
        PlaySound(isMinimized and "ToggleOff" or "ToggleOn")
        if isMinimized then
            if BodyContainer then BodyContainer.Visible = false end
            HeaderLine.Visible = false
            MainWindow.ClipsDescendants = true
            Tween(MainWindow, 0.25, {Size = UDim2.new(0, WinSize.X.Offset, 0, 44)}, Enum.EasingStyle.Quart)
        else
            MainWindow.ClipsDescendants = false
            HeaderLine.Visible = true
            Tween(MainWindow, 0.3, {Size = UDim2.new(0, WinSize.X.Offset, 0, WinSize.Y.Offset)}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
            task.delay(0.05, function()
                if not isMinimized and BodyContainer then BodyContainer.Visible = true end
            end)
        end
    end)

    MakeTrafficDot(Color3.fromRGB(39, 201, 63), Color3.fromRGB(75, 235, 100), function()
        PlaySound("Click")
        Tween(MainWindow, 0.32, {Position = CenterWindowPosition()}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    end)

    local sep1 = Instance.new("Frame", Header)
    sep1.Size = UDim2.new(0, 1, 0, 16)
    sep1.Position = UDim2.new(0, 84, 0.5, -8)
    sep1.BackgroundColor3 = Theme.Border
    sep1.BorderSizePixel = 0
    sep1.Visible = false
    RegisterElement("Borders", sep1)

    local TitleLabel = Instance.new("TextLabel", Header)
    TitleLabel.AutomaticSize = Enum.AutomaticSize.X
    TitleLabel.Size = UDim2.new(0, 0, 0, 16)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Font = Enum.Font.GothamBold
    TitleLabel.TextSize = 13
    TitleLabel.TextColor3 = Theme.TextTitle
    TitleLabel.Text = WinTitle

    local SubLabel = Instance.new("TextLabel", Header)
    SubLabel.AutomaticSize = Enum.AutomaticSize.X
    SubLabel.Size = UDim2.new(0, 0, 0, 12)
    SubLabel.BackgroundTransparency = 1
    SubLabel.Font = Enum.Font.Gotham
    SubLabel.TextSize = 9.5
    SubLabel.TextColor3 = Theme.TextDim
    SubLabel.Text = WinSubTitle

    local function SetControlsPosition(pos)
        BitUI.Settings.ControlsPosition = pos
        sep1.Visible = false
        if pos == "Right" then
            TrafficContainer.Position = UDim2.new(1, -78, 0, 0)
            TitleLabel.AnchorPoint = Vector2.new(0, 0)
            TitleLabel.Position = UDim2.new(0, 18, 0, 8)
            TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
            SubLabel.AnchorPoint = Vector2.new(0, 0)
            SubLabel.Position = UDim2.new(0, 18, 0, 24)
            SubLabel.TextXAlignment = Enum.TextXAlignment.Left
        else
            TrafficContainer.Position = UDim2.new(0, 14, 0, 0)
            TitleLabel.AnchorPoint = Vector2.new(1, 0)
            TitleLabel.Position = UDim2.new(1, -18, 0, 8)
            TitleLabel.TextXAlignment = Enum.TextXAlignment.Right
            SubLabel.AnchorPoint = Vector2.new(1, 0)
            SubLabel.Position = UDim2.new(1, -18, 0, 24)
            SubLabel.TextXAlignment = Enum.TextXAlignment.Right
        end
    end
    SetControlsPosition(BitUI.Settings.ControlsPosition)

    BodyContainer = Instance.new("Frame", MainWindow)
    BodyContainer.Name = "BodyContainer"
    BodyContainer.Size = UDim2.new(1, 0, 1, -44)
    BodyContainer.Position = UDim2.new(0, 0, 0, 44)
    BodyContainer.BackgroundTransparency = 1

    local Sidebar = Instance.new("Frame", BodyContainer)
    Sidebar.Name = "Sidebar"
    Sidebar.Size = UDim2.new(0, 175, 1, 0)
    Sidebar.BackgroundColor3 = Theme.Sidebar
    Sidebar.BorderSizePixel = 0
    Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 16)
    RegisterElement("Sidebars", Sidebar)

    local SideLine = Instance.new("Frame", Sidebar)
    SideLine.Size = UDim2.new(0, 1, 1, 0)
    SideLine.Position = UDim2.new(1, -1, 0, 0)
    SideLine.BackgroundColor3 = Theme.Border
    SideLine.BorderSizePixel = 0
    RegisterElement("Borders", SideLine)

    local LogoHolder = Instance.new("Frame", Sidebar)
    LogoHolder.Size = UDim2.new(1, 0, 0, 94)
    LogoHolder.Position = UDim2.new(0, 0, 0, 6)
    LogoHolder.BackgroundTransparency = 1

    local BrandSquircle = Instance.new("TextButton", LogoHolder)
    BrandSquircle.Size = UDim2.new(0, 74, 0, 74)
    BrandSquircle.Position = UDim2.new(0.5, -37, 0.5, -37)
    BrandSquircle.BackgroundColor3 = Theme.Box
    BrandSquircle.Text = ""
    BrandSquircle.AutoButtonColor = false
    Instance.new("UICorner", BrandSquircle).CornerRadius = UDim.new(0, 20)
    local bsStroke = Instance.new("UIStroke", BrandSquircle)
    bsStroke.Thickness = 1.6
    ApplyGradient(bsStroke, Theme.Grad1, Theme.Grad2, 45)
    RegisterElement("Boxes", BrandSquircle)
    RegisterElement("Borders", bsStroke)

    local BrandIcon = Instance.new("ImageLabel", BrandSquircle)
    BrandIcon.Size = UDim2.new(0, 62, 0, 62)
    BrandIcon.Position = UDim2.new(0.5, -31, 0.5, -31)
    BrandIcon.BackgroundTransparency = 1
    BrandIcon.ScaleType = Enum.ScaleType.Fit
    BrandIcon.Image = ResolvedLogo
    BrandIcon.ImageColor3 = Color3.fromRGB(255, 255, 255)

    BrandSquircle.MouseEnter:Connect(function()
        Tween(BrandSquircle, 0.15, {Size = UDim2.new(0, 80, 0, 80), Position = UDim2.new(0.5, -40, 0.5, -40)})
    end)
    BrandSquircle.MouseLeave:Connect(function()
        Tween(BrandSquircle, 0.15, {Size = UDim2.new(0, 74, 0, 74), Position = UDim2.new(0.5, -37, 0.5, -37)})
    end)
    BrandSquircle.MouseButton1Click:Connect(function()
        MicroBounce(BrandSquircle)
        PlaySound("Click")
    end)

    local SearchBox = Instance.new("Frame", Sidebar)
    SearchBox.Size = UDim2.new(1, -16, 0, 28)
    SearchBox.Position = UDim2.new(0, 8, 0, 104)
    SearchBox.BackgroundColor3 = Theme.Box
    Instance.new("UICorner", SearchBox).CornerRadius = UDim.new(0, 9)
    local sStroke = Instance.new("UIStroke", SearchBox)
    sStroke.Color = Theme.Border
    RegisterElement("Boxes", SearchBox)
    RegisterElement("Borders", sStroke)

    local sIcon = Instance.new("ImageLabel", SearchBox)
    sIcon.Size = UDim2.new(0, 13, 0, 13)
    sIcon.Position = UDim2.new(0, 8, 0.5, -6.5)
    sIcon.BackgroundTransparency = 1
    sIcon.Image = BitUI.Icons.Search
    sIcon.ImageColor3 = Theme.TextMuted

    local SearchInput = Instance.new("TextBox", SearchBox)
    SearchInput.Size = UDim2.new(1, -44, 1, 0)
    SearchInput.Position = UDim2.new(0, 26, 0, 0)
    SearchInput.BackgroundTransparency = 1
    SearchInput.Font = Enum.Font.Gotham
    SearchInput.TextSize = 10.5
    SearchInput.TextColor3 = Theme.TextTitle
    SearchInput.PlaceholderColor3 = Theme.TextMuted
    SearchInput.PlaceholderText = "Search..."
    SearchInput.ClearTextOnFocus = false
    SearchInput.Text = ""

    local sClear = Instance.new("TextButton", SearchBox)
    sClear.Size = UDim2.new(0, 16, 0, 16)
    sClear.Position = UDim2.new(1, -20, 0.5, -8)
    sClear.BackgroundTransparency = 1
    sClear.Text = "X"
    sClear.Font = Enum.Font.GothamBold
    sClear.TextSize = 9
    sClear.TextColor3 = Theme.TextMuted
    sClear.Visible = false

    sClear.MouseButton1Click:Connect(function()
        SearchInput.Text = ""
        sClear.Visible = false
    end)

    local NavScroll = Instance.new("ScrollingFrame", Sidebar)
    NavScroll.Name = "NavScroll"
    NavScroll.Size = UDim2.new(1, -8, 1, -146)
    NavScroll.Position = UDim2.new(0, 4, 0, 140)
    NavScroll.BackgroundTransparency = 1
    NavScroll.BorderSizePixel = 0
    NavScroll.ScrollBarThickness = 2
    NavScroll.ScrollBarImageColor3 = Theme.Border
    NavScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    NavScroll.CanvasSize = UDim2.new(0, 0, 0, 0)

    local navLayout = Instance.new("UIListLayout", NavScroll)
    navLayout.SortOrder = Enum.SortOrder.LayoutOrder
    navLayout.Padding = UDim.new(0, 4)

    local navPad = Instance.new("UIPadding", NavScroll)
    navPad.PaddingLeft = UDim.new(0, 4)
    navPad.PaddingRight = UDim.new(0, 4)
    navPad.PaddingTop = UDim.new(0, 4)
    navPad.PaddingBottom = UDim.new(0, 12)

    local ContentArea = Instance.new("Frame", BodyContainer)
    ContentArea.Name = "ContentArea"
    ContentArea.Size = UDim2.new(1, -175, 1, 0)
    ContentArea.Position = UDim2.new(0, 175, 0, 0)
    ContentArea.BackgroundTransparency = 1

    -- ── 128bitUI Floating Toggle (สี่เหลี่ยมมน ไม่มีขอบ) ──────────────
    local _fSize = BitUI.Settings.FloatSize or 52
    local FloatingSquircle = Instance.new("Frame", ScreenGui)
    FloatingSquircle.Name = "BitUI_FloatingSquircle"
    FloatingSquircle.Size = UDim2.new(0, _fSize, 0, _fSize)
    FloatingSquircle.Position = UDim2.new(0, 20, 0.45, 0)
    FloatingSquircle.BackgroundColor3 = Color3.fromRGB(12, 13, 17)
    FloatingSquircle.BackgroundTransparency = 0.05
    FloatingSquircle.Visible = BitUI.Settings.ShowFloatingToggle
    -- สี่เหลี่ยมมน: CornerRadius = UDim.new(0, 12) แทน UDim.new(1, 0) (ทรงกลม)
    Instance.new("UICorner", FloatingSquircle).CornerRadius = UDim.new(0, 12)

    local flScale = Instance.new("UIScale", FloatingSquircle)
    flScale.Scale = 1

    -- ไม่มีขอบ (borderless) — stroke hidden โดย default, hover แสดง subtle glow แทน
    local flCircleStroke = Instance.new("UIStroke", FloatingSquircle)
    flCircleStroke.Color = Color3.fromRGB(255, 255, 255)
    flCircleStroke.Thickness = 0
    flCircleStroke.Transparency = 1

    local flGrad = Instance.new("UIGradient", flCircleStroke)
    flGrad.Name = "ChasingRingGrad"
    local c1 = Theme.Grad1 or Theme.Accent
    local c2 = Theme.Grad2 or Theme.AccentLight
    flGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, c1),
        ColorSequenceKeypoint.new(0.50, c2),
        ColorSequenceKeypoint.new(1.00, c1)
    })
    flGrad.Rotation = 0
    RegisterElement("Gradients", flGrad)

    RegisterElement("Boxes", FloatingSquircle)

    local flAura = Instance.new("Frame", FloatingSquircle)
    flAura.Name = "AuraGlow"
    flAura.AnchorPoint = Vector2.new(0.5, 0.5)
    flAura.Position = UDim2.new(0.5, 0, 0.5, 0)
    flAura.Size = UDim2.new(1, 10, 1, 10)
    flAura.BackgroundColor3 = Theme.Accent
    flAura.BackgroundTransparency = 0.88
    flAura.BorderSizePixel = 0
    flAura.ZIndex = 0
    Instance.new("UICorner", flAura).CornerRadius = UDim.new(0, 14)  -- ตาม shape สี่เหลี่ยมมน
    RegisterElement("Accents", flAura)

    task.spawn(function()
        while FloatingSquircle and FloatingSquircle.Parent do
            Tween(flAura, 1.4, {Size = UDim2.new(1, 16, 1, 16), BackgroundTransparency = 0.82}, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
            task.wait(1.4)
            if not FloatingSquircle or not FloatingSquircle.Parent then break end
            Tween(flAura, 1.4, {Size = UDim2.new(1, 8, 1, 8), BackgroundTransparency = 0.94}, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
            task.wait(1.4)
        end
    end)

    local flLogoGlow = Instance.new("Frame", FloatingSquircle)
    flLogoGlow.Name = "LogoUnderglow"
    flLogoGlow.AnchorPoint = Vector2.new(0.5, 0.5)
    flLogoGlow.Position = UDim2.new(0.5, 0, 0.5, 0)
    flLogoGlow.Size = UDim2.new(0, 30, 0, 30)
    flLogoGlow.BackgroundColor3 = Theme.Accent
    flLogoGlow.BackgroundTransparency = 0.75
    flLogoGlow.BorderSizePixel = 0
    flLogoGlow.ZIndex = 3
    Instance.new("UICorner", flLogoGlow).CornerRadius = UDim.new(0, 8)  -- สี่เหลี่ยมมนเล็ก
    RegisterElement("Accents", flLogoGlow)

    -- icon: ใช้ FloatIconId ถ้าตั้งไว้ ไม่งั้น fallback เป็น logo หลัก
    local _floatIcon = (BitUI.Settings.FloatIconId and BitUI.Settings.FloatIconId ~= "")
        and BitUI.Settings.FloatIconId
        or ResolvedLogo

    local flIconShadow = Instance.new("ImageLabel", FloatingSquircle)
    flIconShadow.Name = "IconShadow"
    flIconShadow.AnchorPoint = Vector2.new(0.5, 0.5)
    flIconShadow.Size = UDim2.new(0, 28, 0, 28)
    flIconShadow.Position = UDim2.new(0.5, 1, 0.5, 2)
    flIconShadow.BackgroundTransparency = 1
    flIconShadow.ScaleType = Enum.ScaleType.Fit
    flIconShadow.Image = _floatIcon
    flIconShadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
    flIconShadow.ImageTransparency = 0.6
    flIconShadow.ZIndex = 5

    local flIcon = Instance.new("ImageLabel", FloatingSquircle)
    flIcon.Name = "MainLogo"
    flIcon.AnchorPoint = Vector2.new(0.5, 0.5)
    flIcon.Size = UDim2.new(0, 28, 0, 28)
    flIcon.Position = UDim2.new(0.5, 0, 0.5, 0)
    flIcon.BackgroundTransparency = 1
    flIcon.ScaleType = Enum.ScaleType.Fit
    flIcon.Image = _floatIcon
    flIcon.ImageColor3 = Color3.fromRGB(255, 255, 255)
    flIcon.Rotation = 0
    flIcon.ZIndex = 10
    local flIconScale = Instance.new("UIScale", flIcon)

    GlobalConnect(RunService.RenderStepped, function()
        if flGrad and flGrad.Parent then
            flGrad.Rotation = (tick() * 120) % 360
        end
    end)

    local flBtn = Instance.new("TextButton", FloatingSquircle)
    flBtn.Name = "HitboxButton"
    flBtn.Size = UDim2.new(1, 0, 1, 0)
    flBtn.BackgroundTransparency = 1
    flBtn.Text = ""
    flBtn.ZIndex = 25

    local FloatDragged = AttachDrag(flBtn, FloatingSquircle)
    local function ReclampAll()
        if MainWindow and MainWindow.Parent then
            MainWindow.Position = ClampedPosition(MainWindow, MainWindow.Position)
        end
        if FloatingSquircle and FloatingSquircle.Parent then
            FloatingSquircle.Position = ClampedPosition(FloatingSquircle, FloatingSquircle.Position)
        end
    end
    pcall(function()
        if workspace.CurrentCamera then
            GlobalConnect(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), function()
                task.defer(ReclampAll)
            end)
        end
    end)

    UpdateFloatingToggleVisual = function()
        if not FloatingSquircle or not FloatingSquircle.Parent then return end
        local isOpen = MainWindow and MainWindow.Visible
        if isOpen then
            Tween(FloatingSquircle, 0.25, {BackgroundTransparency = 0.05})
            Tween(flAura, 0.25, {BackgroundTransparency = 0.80})
            Tween(flLogoGlow, 0.25, {BackgroundTransparency = 0.65})
        else
            Tween(FloatingSquircle, 0.25, {BackgroundTransparency = 0.20})
            Tween(flAura, 0.25, {BackgroundTransparency = 0.90})
            Tween(flLogoGlow, 0.25, {BackgroundTransparency = 0.85})
        end
    end

    flBtn.MouseEnter:Connect(function()
        Tween(flScale, 0.2, {Scale = 1.1}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        Tween(FloatingSquircle, 0.2, {BackgroundTransparency = 0.0})  -- เข้มขึ้นตอน hover
        Tween(flAura, 0.2, {BackgroundTransparency = 0.70, Size = UDim2.new(1, 18, 1, 18)})
        Tween(flLogoGlow, 0.2, {BackgroundTransparency = 0.55})
    end)

    flBtn.MouseLeave:Connect(function()
        Tween(flScale, 0.2, {Scale = 1.0}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        UpdateFloatingToggleVisual()
    end)

    flBtn.MouseButton1Click:Connect(function()
        if FloatDragged() then return end
        Tween(flScale, 0.06, {Scale = 0.88}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        task.delay(0.06, function()
            Tween(flScale, 0.22, {Scale = 1.0}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        end)

        flIconScale.Scale = 0.84
        Tween(flIconScale, 0.3, {Scale = 1}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

        local ripple = Instance.new("Frame", FloatingSquircle)
        ripple.AnchorPoint = Vector2.new(0.5, 0.5)
        ripple.Position = UDim2.new(0.5, 0, 0.5, 0)
        ripple.Size = UDim2.new(0, 10, 0, 10)
        ripple.BackgroundColor3 = Theme.AccentLight
        ripple.BackgroundTransparency = 0.35
        ripple.BorderSizePixel = 0
        ripple.ZIndex = 1
        Instance.new("UICorner", ripple).CornerRadius = UDim.new(1, 0)
        local ripTw = Tween(ripple, 0.45, {
            Size = UDim2.new(2.4, 0, 2.4, 0),
            BackgroundTransparency = 1
        }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
        ripTw.Completed:Connect(function() ripple:Destroy() end)
        task.delay(0.5, function() if ripple and ripple.Parent then ripple:Destroy() end end)

        ToggleMainWindow()
        UpdateFloatingToggleVisual()
    end)

    local WindowObj = {
        ScreenGui = ScreenGui,
        MainWindow = MainWindow,
        FloatingCircle = FloatingSquircle,
        FloatingSquircle = FloatingSquircle,
        CustomWallpaper = CustomWallpaper,
        Tabs = {},
        ActiveTab = nil,
        Keybind = ToggleKey,
        AllSearchableItems = {}
    }
    BitUI.CurrentWindowObj = WindowObj

    function WindowObj:ShowDiscordModal(inviteUrl)
        inviteUrl = inviteUrl or "discord.gg/XtWGvQfxaW"
        pcall(function() setclipboard(inviteUrl) end)
        BitUI:Notify({
            Title = "DISCORD SERVER COPIED",
            Content = inviteUrl,
            Icon = BitUI.Icons.Copy,
            Badge = "COPIED",
            BadgeColor = Color3.fromRGB(34, 197, 94),
            Duration = 3.5
        })
    end

    function WindowObj:Notify(notifCfg)
        BitUI:Notify(notifCfg)
    end

    SearchInput:GetPropertyChangedSignal("Text"):Connect(function()
        local q = string.lower(SearchInput.Text)
        sClear.Visible = (q ~= "")
        for _, item in ipairs(WindowObj.AllSearchableItems) do
            if item.Frame and item.SearchText then
                item.Frame.Visible = (q == "" or string.find(item.SearchText, q, 1, true) ~= nil)
            end
        end
    end)

    GlobalConnect(UserInputService.InputBegan, function(inp, gpe)
        if not gpe and inp.KeyCode == WindowObj.Keybind then
            if BitUI.Settings.KeybindMode == "Toggle" then
                ToggleMainWindow()
            elseif BitUI.Settings.KeybindMode == "Hold" then
                ToggleMainWindow(true)
            end
        end
    end)

    GlobalConnect(UserInputService.InputEnded, function(inp, gpe)
        if not gpe and inp.KeyCode == WindowObj.Keybind then
            if BitUI.Settings.KeybindMode == "Hold" then
                ToggleMainWindow(false)
            end
        end
    end)

    function WindowObj:AddNavHeader(titleText, order)
        local hFrame = Instance.new("Frame", NavScroll)
        hFrame.Name = "NavHeader_" .. titleText
        hFrame.Size = UDim2.new(1, -4, 0, 24)
        hFrame.BackgroundTransparency = 1
        hFrame.LayoutOrder = order or 1

        local h = Instance.new("TextLabel", hFrame)
        h.Size = UDim2.new(0, 80, 1, 0)
        h.Position = UDim2.new(0, 6, 0, 0)
        h.BackgroundTransparency = 1
        h.Font = Enum.Font.GothamBold
        h.TextSize = 9
        h.TextColor3 = Theme.TextDim
        h.TextXAlignment = Enum.TextXAlignment.Left
        h.Text = string.upper(titleText)

        local divLine = Instance.new("Frame", hFrame)
        divLine.Size = UDim2.new(1, -92, 0, 1)
        divLine.Position = UDim2.new(0, 88, 0.5, 0)
        divLine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        divLine.BorderSizePixel = 0
        local dGrad = Instance.new("UIGradient", divLine)
        dGrad.Color = ColorSequence.new(Theme.Border)
        dGrad.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.35),
            NumberSequenceKeypoint.new(1, 1)
        })
        RegisterElement("Borders", divLine)

        return hFrame
    end

    local ColorPickerModal = Instance.new("Frame", MainWindow)
    ColorPickerModal.Name = "ColorPickerModal"
    ColorPickerModal.Size = UDim2.new(0, 350, 0, 265)
    ColorPickerModal.Position = UDim2.new(0.5, -175, 0.5, -132)
    ColorPickerModal.BackgroundColor3 = Color3.fromRGB(24, 21, 33)
    ColorPickerModal.BorderSizePixel = 0
    ColorPickerModal.Visible = false
    ColorPickerModal.ZIndex = 100
    ColorPickerModal.ClipsDescendants = true
    Instance.new("UICorner", ColorPickerModal).CornerRadius = UDim.new(0, 14)
    local cpStroke = Instance.new("UIStroke", ColorPickerModal)
    cpStroke.Color = Color3.fromRGB(62, 54, 82)
    cpStroke.Thickness = 1.2

    local cpHeader = Instance.new("Frame", ColorPickerModal)
    cpHeader.Size = UDim2.new(1, 0, 0, 36)
    cpHeader.BackgroundTransparency = 1
    cpHeader.ZIndex = 101
    AttachDrag(cpHeader, ColorPickerModal, Vector2.new(WinSize.X.Offset, WinSize.Y.Offset))

    local cpTitle = Instance.new("TextLabel", cpHeader)
    cpTitle.Size = UDim2.new(1, -50, 1, 0)
    cpTitle.Position = UDim2.new(0, 14, 0, 0)
    cpTitle.BackgroundTransparency = 1
    cpTitle.Font = Enum.Font.GothamBold
    cpTitle.TextSize = 13
    cpTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
    cpTitle.TextXAlignment = Enum.TextXAlignment.Left
    cpTitle.Text = "Colorpicker"
    cpTitle.ZIndex = 101

    local cpClose = Instance.new("TextButton", cpHeader)
    cpClose.Size = UDim2.new(0, 22, 0, 22)
    cpClose.Position = UDim2.new(1, -30, 0.5, -11)
    cpClose.BackgroundColor3 = Color3.fromRGB(36, 32, 48)
    cpClose.Text = "X"
    cpClose.Font = Enum.Font.GothamBold
    cpClose.TextSize = 10
    cpClose.TextColor3 = Color3.fromRGB(180, 175, 195)
    cpClose.ZIndex = 102
    Instance.new("UICorner", cpClose).CornerRadius = UDim.new(1, 0)

    local currH, currS, currV = 0.45, 1, 0.9
    local oldColor = Color3.fromRGB(0, 255, 140)
    local activeColor = oldColor
    local activeColorCallback = nil
    local isUpdatingInternal = false

    local SVBox = Instance.new("Frame", ColorPickerModal)
    SVBox.Name = "SVBox"
    SVBox.Size = UDim2.new(0, 155, 0, 125)
    SVBox.Position = UDim2.new(0, 14, 0, 42)
    SVBox.BackgroundColor3 = Color3.fromHSV(currH, 1, 1)
    SVBox.BorderSizePixel = 0
    SVBox.ClipsDescendants = true
    SVBox.ZIndex = 101
    Instance.new("UICorner", SVBox).CornerRadius = UDim.new(0, 6)

    local WhiteOverlay = Instance.new("Frame", SVBox)
    WhiteOverlay.Size = UDim2.new(1, 0, 1, 0)
    WhiteOverlay.BackgroundColor3 = Color3.new(1, 1, 1)
    WhiteOverlay.BorderSizePixel = 0
    WhiteOverlay.ZIndex = 102
    local wGrad = Instance.new("UIGradient", WhiteOverlay)
    wGrad.Color = ColorSequence.new(Color3.new(1, 1, 1))
    wGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(1, 1)
    })
    wGrad.Rotation = 0

    local BlackOverlay = Instance.new("Frame", SVBox)
    BlackOverlay.Size = UDim2.new(1, 0, 1, 0)
    BlackOverlay.BackgroundColor3 = Color3.new(0, 0, 0)
    BlackOverlay.BorderSizePixel = 0
    BlackOverlay.ZIndex = 103
    local bGrad = Instance.new("UIGradient", BlackOverlay)
    bGrad.Color = ColorSequence.new(Color3.new(0, 0, 0))
    bGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(1, 0)
    })
    bGrad.Rotation = 90

    local SVCursor = Instance.new("Frame", SVBox)
    SVCursor.Size = UDim2.new(0, 11, 0, 11)
    SVCursor.AnchorPoint = Vector2.new(0.5, 0.5)
    SVCursor.Position = UDim2.new(currS, 0, 1 - currV, 0)
    SVCursor.BackgroundTransparency = 1
    SVCursor.ZIndex = 104
    Instance.new("UICorner", SVCursor).CornerRadius = UDim.new(1, 0)
    local curStroke = Instance.new("UIStroke", SVCursor)
    curStroke.Color = Color3.new(1, 1, 1)
    curStroke.Thickness = 1.6

    local HueBar = Instance.new("Frame", ColorPickerModal)
    HueBar.Name = "HueBar"
    HueBar.Size = UDim2.new(0, 11, 0, 125)
    HueBar.Position = UDim2.new(0, 178, 0, 42)
    HueBar.BackgroundColor3 = Color3.new(1, 1, 1)
    HueBar.BorderSizePixel = 0
    HueBar.ZIndex = 101
    Instance.new("UICorner", HueBar).CornerRadius = UDim.new(1, 0)
    local hueGrad = Instance.new("UIGradient", HueBar)
    hueGrad.Rotation = 90
    hueGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
        ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
        ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
        ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
        ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
        ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0))
    })

    local HueKnob = Instance.new("Frame", HueBar)
    HueKnob.Size = UDim2.new(1, 6, 0, 6)
    HueKnob.AnchorPoint = Vector2.new(0.5, 0.5)
    HueKnob.Position = UDim2.new(0.5, 0, currH, 0)
    HueKnob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    HueKnob.ZIndex = 104
    Instance.new("UICorner", HueKnob).CornerRadius = UDim.new(1, 0)
    local hkStroke = Instance.new("UIStroke", HueKnob)
    hkStroke.Color = Color3.fromRGB(40, 36, 52)
    hkStroke.Thickness = 1.2

    local InputsContainer = Instance.new("Frame", ColorPickerModal)
    InputsContainer.Size = UDim2.new(1, -204, 0, 125)
    InputsContainer.Position = UDim2.new(0, 198, 0, 42)
    InputsContainer.BackgroundTransparency = 1
    InputsContainer.ZIndex = 101

    local inLayout = Instance.new("UIListLayout", InputsContainer)
    inLayout.SortOrder = Enum.SortOrder.LayoutOrder
    inLayout.Padding = UDim.new(0, 6)

    local function MakeField(labelName, order)
        local row = Instance.new("Frame", InputsContainer)
        row.Size = UDim2.new(1, 0, 0, 26)
        row.BackgroundTransparency = 1
        row.LayoutOrder = order
        row.ZIndex = 101

        local box = Instance.new("TextBox", row)
        box.Size = UDim2.new(1, -44, 1, 0)
        box.Position = UDim2.new(0, 0, 0, 0)
        box.BackgroundColor3 = Color3.fromRGB(36, 31, 50)
        box.TextColor3 = Color3.fromRGB(255, 255, 255)
        box.Font = Enum.Font.GothamBold
        box.TextSize = 10.5
        box.ClearTextOnFocus = false
        box.ZIndex = 102
        Instance.new("UICorner", box).CornerRadius = UDim.new(0, 6)
        local bSt = Instance.new("UIStroke", box)
        bSt.Color = Color3.fromRGB(56, 48, 76)
        bSt.Thickness = 1

        local lbl = Instance.new("TextLabel", row)
        lbl.Size = UDim2.new(0, 40, 1, 0)
        lbl.Position = UDim2.new(1, -40, 0, 0)
        lbl.BackgroundTransparency = 1
        lbl.Font = Enum.Font.GothamMedium
        lbl.TextSize = 9.5
        lbl.TextColor3 = Color3.fromRGB(180, 175, 195)
        lbl.TextXAlignment = Enum.TextXAlignment.Center
        lbl.Text = labelName
        lbl.ZIndex = 102

        return box
    end

    local hexInput   = MakeField("Hex", 1)
    local redInput   = MakeField("Red", 2)
    local greenInput = MakeField("Green", 3)
    local blueInput  = MakeField("Blue", 4)

    local SwatchRow = Instance.new("Frame", ColorPickerModal)
    SwatchRow.Size = UDim2.new(0, 175, 0, 24)
    SwatchRow.Position = UDim2.new(0, 14, 0, 176)
    SwatchRow.BackgroundTransparency = 1
    SwatchRow.ZIndex = 101

    local oldSwatch = Instance.new("TextButton", SwatchRow)
    oldSwatch.Size = UDim2.new(0.5, -4, 1, 0)
    oldSwatch.Position = UDim2.new(0, 0, 0, 0)
    oldSwatch.BackgroundColor3 = oldColor
    oldSwatch.Text = ""
    oldSwatch.AutoButtonColor = false
    oldSwatch.ZIndex = 102
    Instance.new("UICorner", oldSwatch).CornerRadius = UDim.new(0, 6)
    local osSt = Instance.new("UIStroke", oldSwatch)
    osSt.Color = Color3.fromRGB(62, 54, 82)
    osSt.Thickness = 1

    local newSwatch = Instance.new("Frame", SwatchRow)
    newSwatch.Size = UDim2.new(0.5, -4, 1, 0)
    newSwatch.Position = UDim2.new(0.5, 4, 0, 0)
    newSwatch.BackgroundColor3 = activeColor
    newSwatch.ZIndex = 102
    Instance.new("UICorner", newSwatch).CornerRadius = UDim.new(0, 6)
    local nsSt = Instance.new("UIStroke", newSwatch)
    nsSt.Color = Color3.fromRGB(255, 255, 255)
    nsSt.Thickness = 1
    nsSt.Transparency = 0.5

    local btnRow = Instance.new("Frame", ColorPickerModal)
    btnRow.Size = UDim2.new(1, -28, 0, 32)
    btnRow.Position = UDim2.new(0, 14, 1, -44)
    btnRow.BackgroundTransparency = 1
    btnRow.ZIndex = 101

    local doneBtn = Instance.new("TextButton", btnRow)
    doneBtn.Size = UDim2.new(0.5, -5, 1, 0)
    doneBtn.Position = UDim2.new(0, 0, 0, 0)
    doneBtn.BackgroundColor3 = Color3.fromRGB(38, 33, 52)
    doneBtn.Text = "Done"
    doneBtn.Font = Enum.Font.GothamBold
    doneBtn.TextSize = 11
    doneBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    doneBtn.AutoButtonColor = false
    doneBtn.ZIndex = 102
    Instance.new("UICorner", doneBtn).CornerRadius = UDim.new(0, 8)
    local dbSt = Instance.new("UIStroke", doneBtn)
    dbSt.Color = Color3.fromRGB(62, 54, 82)

    local cancelBtn = Instance.new("TextButton", btnRow)
    cancelBtn.Size = UDim2.new(0.5, -5, 1, 0)
    cancelBtn.Position = UDim2.new(0.5, 5, 0, 0)
    cancelBtn.BackgroundColor3 = Color3.fromRGB(38, 33, 52)
    cancelBtn.Text = "Cancel"
    cancelBtn.Font = Enum.Font.GothamBold
    cancelBtn.TextSize = 11
    cancelBtn.TextColor3 = Color3.fromRGB(180, 175, 195)
    cancelBtn.AutoButtonColor = false
    cancelBtn.ZIndex = 102
    Instance.new("UICorner", cancelBtn).CornerRadius = UDim.new(0, 8)
    local cbSt = Instance.new("UIStroke", cancelBtn)
    cbSt.Color = Color3.fromRGB(62, 54, 82)

    doneBtn.MouseEnter:Connect(function() Tween(doneBtn, 0.15, {BackgroundColor3 = Color3.fromRGB(48, 42, 68)}) end)
    doneBtn.MouseLeave:Connect(function() Tween(doneBtn, 0.15, {BackgroundColor3 = Color3.fromRGB(38, 33, 52)}) end)
    cancelBtn.MouseEnter:Connect(function() Tween(cancelBtn, 0.15, {BackgroundColor3 = Color3.fromRGB(48, 42, 68)}) end)
    cancelBtn.MouseLeave:Connect(function() Tween(cancelBtn, 0.15, {BackgroundColor3 = Color3.fromRGB(38, 33, 52)}) end)

    local function RefreshVisuals(fromInputs)
        activeColor = Color3.fromHSV(currH, currS, currV)
        SVBox.BackgroundColor3 = Color3.fromHSV(currH, 1, 1)
        SVCursor.Position = UDim2.new(currS, 0, 1 - currV, 0)
        HueKnob.Position = UDim2.new(0.5, 0, currH, 0)
        newSwatch.BackgroundColor3 = activeColor

        if not fromInputs then
            isUpdatingInternal = true
            hexInput.Text = ColorToHex(activeColor)
            redInput.Text = tostring(math.floor(activeColor.R * 255))
            greenInput.Text = tostring(math.floor(activeColor.G * 255))
            blueInput.Text = tostring(math.floor(activeColor.B * 255))
            isUpdatingInternal = false
        end
    end

    local svDragging = false
    local hueDragging = false

    local function UpdateSV(x, y)
        local w = SVBox.AbsoluteSize.X
        local h = SVBox.AbsoluteSize.Y
        local relX = math.clamp(x - SVBox.AbsolutePosition.X, 0, w)
        local relY = math.clamp(y - SVBox.AbsolutePosition.Y, 0, h)
        currS = relX / w
        currV = 1 - (relY / h)
        RefreshVisuals(false)
    end

    local function UpdateHue(y)
        local h = HueBar.AbsoluteSize.Y
        local relY = math.clamp(y - HueBar.AbsolutePosition.Y, 0, h)
        currH = relY / h
        RefreshVisuals(false)
    end

    SVBox.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            svDragging = true
            UpdateSV(inp.Position.X, inp.Position.Y)
        end
    end)

    HueBar.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            hueDragging = true
            UpdateHue(inp.Position.Y)
        end
    end)

    GlobalConnect(UserInputService.InputEnded, function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            svDragging = false
            hueDragging = false
        end
    end)

    GlobalConnect(UserInputService.InputChanged, function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
            if svDragging then UpdateSV(inp.Position.X, inp.Position.Y) end
            if hueDragging then UpdateHue(inp.Position.Y) end
        end
    end)

    hexInput.FocusLost:Connect(function()
        if isUpdatingInternal then return end
        local parsed = HexToColor(hexInput.Text)
        if parsed then
            currH, currS, currV = Color3.toHSV(parsed)
            RefreshVisuals(false)
        else
            hexInput.Text = ColorToHex(activeColor)
        end
    end)

    local function HandleRGBInput()
        if isUpdatingInternal then return end
        local r = math.clamp(tonumber(redInput.Text) or 0, 0, 255)
        local g = math.clamp(tonumber(greenInput.Text) or 0, 0, 255)
        local b = math.clamp(tonumber(blueInput.Text) or 0, 0, 255)
        local parsed = Color3.fromRGB(r, g, b)
        currH, currS, currV = Color3.toHSV(parsed)
        RefreshVisuals(false)
    end

    redInput.FocusLost:Connect(HandleRGBInput)
    greenInput.FocusLost:Connect(HandleRGBInput)
    blueInput.FocusLost:Connect(HandleRGBInput)

    oldSwatch.MouseButton1Click:Connect(function()
        PlaySound("Click")
        currH, currS, currV = Color3.toHSV(oldColor)
        RefreshVisuals(false)
    end)

    doneBtn.MouseButton1Click:Connect(function()
        PlaySound("Click")
        MicroBounce(doneBtn)
        ColorPickerModal.Visible = false
        if activeColorCallback then
            pcall(activeColorCallback, activeColor, ColorToHex(activeColor))
        end
    end)

    cancelBtn.MouseButton1Click:Connect(function()
        PlaySound("Click")
        ColorPickerModal.Visible = false
    end)

    cpClose.MouseButton1Click:Connect(function()
        ColorPickerModal.Visible = false
    end)

    function WindowObj:OpenColorPicker(initialColor, onColorChange, titleText)
        initialColor = initialColor or Theme.Accent
        oldColor = initialColor
        currH, currS, currV = Color3.toHSV(initialColor)
        oldSwatch.BackgroundColor3 = oldColor
        activeColorCallback = onColorChange
        cpTitle.Text = titleText or "Colorpicker"
        RefreshVisuals(false)
        ColorPickerModal.Position = UDim2.new(0.5, -175, 0.5, -132)
        ColorPickerModal.Visible = true
    end

    function WindowObj:CreateTab(tabConfig)
        tabConfig = tabConfig or {}
        local TabTitle = tabConfig.Title or "Tab"
        local TabIcon = tabConfig.IconId or BitUI.Icons.Dashboard
        local BadgeText = tabConfig.BadgeText
        local LayoutOrder = tabConfig.LayoutOrder or (#WindowObj.Tabs + 5)

        local Page = Instance.new("ScrollingFrame", ContentArea)
        Page.Name = "Page_" .. TabTitle
        Page.Size = UDim2.new(1, 0, 1, 0)
        Page.BackgroundTransparency = 1
        Page.BorderSizePixel = 0
        Page.ScrollBarThickness = 2
        Page.ScrollBarImageColor3 = Theme.Border
        Page.AutomaticCanvasSize = Enum.AutomaticSize.Y
        Page.CanvasSize = UDim2.new(0, 0, 0, 0)
        Page.Visible = false

        local pagePad = Instance.new("UIPadding", Page)
        pagePad.PaddingLeft = UDim.new(0, 10)
        pagePad.PaddingRight = UDim.new(0, 10)
        pagePad.PaddingTop = UDim.new(0, 10)
        pagePad.PaddingBottom = UDim.new(0, 20)

        local pageLayout = Instance.new("UIListLayout", Page)
        pageLayout.SortOrder = Enum.SortOrder.LayoutOrder
        pageLayout.Padding = UDim.new(0, 10)

        local TopContainer = Instance.new("Frame", Page)
        TopContainer.Name = "TopContainer"
        TopContainer.Size = UDim2.new(1, 0, 0, 0)
        TopContainer.BackgroundTransparency = 1
        TopContainer.AutomaticSize = Enum.AutomaticSize.Y
        TopContainer.LayoutOrder = 1

        local topLayout = Instance.new("UIListLayout", TopContainer)
        topLayout.SortOrder = Enum.SortOrder.LayoutOrder
        topLayout.Padding = UDim.new(0, 8)

        local Columns = Instance.new("Frame", Page)
        Columns.Name = "Columns"
        Columns.Size = UDim2.new(1, 0, 0, 0)
        Columns.BackgroundTransparency = 1
        Columns.AutomaticSize = Enum.AutomaticSize.Y
        Columns.LayoutOrder = 2

        local LeftCol = Instance.new("Frame", Columns)
        LeftCol.Name = "LeftColumn"
        LeftCol.Size = UDim2.new(0.488, 0, 0, 0)
        LeftCol.Position = UDim2.new(0, 0, 0, 0)
        LeftCol.BackgroundTransparency = 1
        LeftCol.AutomaticSize = Enum.AutomaticSize.Y

        local leftLayout = Instance.new("UIListLayout", LeftCol)
        leftLayout.SortOrder = Enum.SortOrder.LayoutOrder
        leftLayout.Padding = UDim.new(0, 10)

        local RightCol = Instance.new("Frame", Columns)
        RightCol.Name = "RightColumn"
        RightCol.Size = UDim2.new(0.488, 0, 0, 0)
        RightCol.Position = UDim2.new(0.512, 0, 0, 0)
        RightCol.BackgroundTransparency = 1
        RightCol.AutomaticSize = Enum.AutomaticSize.Y

        local rightLayout = Instance.new("UIListLayout", RightCol)
        rightLayout.SortOrder = Enum.SortOrder.LayoutOrder
        rightLayout.Padding = UDim.new(0, 10)

        local TabBtn = Instance.new("TextButton", NavScroll)
        TabBtn.Name = "Nav_" .. TabTitle
        TabBtn.Size = UDim2.new(1, 0, 0, 38)
        TabBtn.BackgroundColor3 = Theme.SubBox
        TabBtn.BackgroundTransparency = 0.85
        TabBtn.Text = ""
        TabBtn.AutoButtonColor = false
        TabBtn.LayoutOrder = LayoutOrder
        Instance.new("UICorner", TabBtn).CornerRadius = UDim.new(0, 10)

        local tabStroke = Instance.new("UIStroke", TabBtn)
        tabStroke.Name = "TabStroke"
        tabStroke.Color = Theme.Border
        tabStroke.Thickness = 1
        tabStroke.Transparency = 0.75

        local activeGlow = Instance.new("Frame", TabBtn)
        activeGlow.Name = "ActiveGlow"
        activeGlow.Size = UDim2.new(1, 0, 1, 0)
        activeGlow.BackgroundColor3 = Theme.Accent
        activeGlow.BackgroundTransparency = 0.8
        activeGlow.BorderSizePixel = 0
        activeGlow.Visible = false
        Instance.new("UICorner", activeGlow).CornerRadius = UDim.new(0, 10)
        local agGrad = Instance.new("UIGradient", activeGlow)
        agGrad.Color = ColorSequence.new(Theme.Accent)
        agGrad.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.65),
            NumberSequenceKeypoint.new(1, 1)
        })
        RegisterElement("Accents", activeGlow)

        local iconBadge = Instance.new("Frame", TabBtn)
        iconBadge.Name = "IconBadge"
        iconBadge.Size = UDim2.new(0, 26, 0, 26)
        iconBadge.Position = UDim2.new(0, 8, 0.5, -13)
        iconBadge.BackgroundColor3 = Theme.SubBox
        iconBadge.BackgroundTransparency = 0.45
        iconBadge.BorderSizePixel = 0
        Instance.new("UICorner", iconBadge).CornerRadius = UDim.new(0, 8)
        local ibStroke = Instance.new("UIStroke", iconBadge)
        ibStroke.Name = "BadgeStroke"
        ibStroke.Color = Theme.Border
        ibStroke.Thickness = 1
        ibStroke.Transparency = 0.6

        local tIcon = Instance.new("ImageLabel", iconBadge)
        tIcon.Name = "TabIcon"
        tIcon.Size = UDim2.new(0, 15, 0, 15)
        tIcon.Position = UDim2.new(0.5, -7.5, 0.5, -7.5)
        tIcon.BackgroundTransparency = 1
        tIcon.Image = TabIcon
        tIcon.ImageColor3 = Theme.TextDim

        local tName = Instance.new("TextLabel", TabBtn)
        tName.Name = "TabName"
        tName.Size = UDim2.new(1, -70, 1, 0)
        tName.Position = UDim2.new(0, 40, 0, 0)
        tName.BackgroundTransparency = 1
        tName.Font = Enum.Font.GothamMedium
        tName.TextSize = 11.5
        tName.TextColor3 = Theme.TextDim
        tName.TextXAlignment = Enum.TextXAlignment.Left
        tName.Text = TabTitle

        local rightIndicator = Instance.new("ImageLabel", TabBtn)
        rightIndicator.Name = "RightIndicator"
        rightIndicator.Size = UDim2.new(0, 12, 0, 12)
        rightIndicator.Position = UDim2.new(1, -16, 0.5, -6)
        rightIndicator.BackgroundTransparency = 1
        rightIndicator.Image = BitUI.Icons.ChevronDown
        rightIndicator.Rotation = -90
        rightIndicator.ImageColor3 = Theme.AccentLight
        rightIndicator.ImageTransparency = 1
        rightIndicator.Visible = false
        RegisterElement("Accents", rightIndicator)

        if BadgeText then
            local bTag = Instance.new("Frame", TabBtn)
            bTag.Name = "BadgeTag"
            bTag.Size = UDim2.new(0, 46, 0, 18)
            bTag.Position = UDim2.new(1, -52, 0.5, -9)
            bTag.BackgroundColor3 = Color3.fromRGB(15, 26, 20)
            bTag.BackgroundTransparency = 0.25
            bTag.BorderSizePixel = 0
            Instance.new("UICorner", bTag).CornerRadius = UDim.new(1, 0)

            local btStroke = Instance.new("UIStroke", bTag)
            btStroke.Color = Color3.fromRGB(34, 197, 94)
            btStroke.Transparency = 0.5
            btStroke.Thickness = 1

            local bText = Instance.new("TextLabel", bTag)
            bText.BackgroundTransparency = 1
            bText.Font = Enum.Font.GothamBold
            bText.TextSize = 8.5
            bText.TextColor3 = Color3.fromRGB(34, 197, 94)
            bText.Text = BadgeText

            if BadgeText == "LIVE" then
                bText.Size = UDim2.new(1, -17, 1, 0)
                bText.Position = UDim2.new(0, 16, 0, 0)
                bText.TextXAlignment = Enum.TextXAlignment.Left

                local liveDot = Instance.new("Frame", bTag)
                liveDot.Size = UDim2.new(0, 6, 0, 6)
                liveDot.Position = UDim2.new(0, 6, 0.5, -3)
                liveDot.BackgroundColor3 = Color3.fromRGB(34, 197, 94)
                liveDot.BorderSizePixel = 0
                Instance.new("UICorner", liveDot).CornerRadius = UDim.new(1, 0)

                task.spawn(function()
                    while bTag and bTag.Parent do
                        Tween(liveDot, 0.5, {BackgroundTransparency = 0.85}, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
                        task.wait(0.5)
                        if not bTag or not bTag.Parent then break end
                        Tween(liveDot, 0.5, {BackgroundTransparency = 0}, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
                        task.wait(0.5)
                    end
                end)
            else
                bText.Size = UDim2.new(1, 0, 1, 0)
                bText.Position = UDim2.new(0, 0, 0, 0)
                bText.TextXAlignment = Enum.TextXAlignment.Center
            end
        end

        local TabObj = {
            Page = Page,
            Button = TabBtn,
            Title = TabTitle,
            TopContainer = TopContainer,
            Columns = Columns,
            LeftCol = LeftCol,
            RightCol = RightCol
        }

        TabBtn.MouseEnter:Connect(function()
            if WindowObj.ActiveTab ~= TabObj then
                Tween(tabStroke, 0.18, {Color = Theme.BorderLight, Transparency = 0.2, Thickness = 1.2})
                Tween(TabBtn, 0.18, {BackgroundColor3 = Theme.SubBox, BackgroundTransparency = 0.35})
                Tween(iconBadge, 0.18, {Position = UDim2.new(0, 11, 0.5, -13), BackgroundTransparency = 0.25})
                Tween(ibStroke, 0.18, {Color = Theme.BorderLight, Transparency = 0.25})
                Tween(tName, 0.18, {Position = UDim2.new(0, 44, 0, 0), TextColor3 = Theme.TextTitle})
                Tween(tIcon, 0.18, {ImageColor3 = Color3.fromRGB(255, 255, 255)})
            else
                Tween(tabStroke, 0.18, {Color = Theme.AccentLight, Transparency = 0.1, Thickness = 1.4})
                Tween(tName, 0.18, {Position = UDim2.new(0, 43, 0, 0)})
                Tween(iconBadge, 0.18, {Position = UDim2.new(0, 10, 0.5, -13)})
                if rightIndicator and not BadgeText then
                    rightIndicator.ImageColor3 = Theme.AccentLight
                    Tween(rightIndicator, 0.18, {Position = UDim2.new(1, -14, 0.5, -6), ImageTransparency = 0.1})
                end
            end
        end)

        TabBtn.MouseLeave:Connect(function()
            if WindowObj.ActiveTab ~= TabObj then
                Tween(tabStroke, 0.18, {Color = Theme.Border, Transparency = 0.75, Thickness = 1})
                Tween(TabBtn, 0.18, {BackgroundColor3 = Theme.SubBox, BackgroundTransparency = 0.85})
                Tween(iconBadge, 0.18, {Position = UDim2.new(0, 8, 0.5, -13), BackgroundTransparency = 0.45})
                Tween(ibStroke, 0.18, {Color = Theme.Border, Transparency = 0.6})
                Tween(tName, 0.18, {Position = UDim2.new(0, 40, 0, 0), TextColor3 = Theme.TextDim})
                Tween(tIcon, 0.18, {ImageColor3 = Theme.TextDim})
            else
                Tween(tabStroke, 0.18, {Color = Theme.Accent, Transparency = 0.2, Thickness = 1.2})
                Tween(TabBtn, 0.18, {BackgroundColor3 = Theme.SubBox, BackgroundTransparency = 0.15})
                Tween(tName, 0.18, {Position = UDim2.new(0, 40, 0, 0)})
                Tween(iconBadge, 0.18, {Position = UDim2.new(0, 8, 0.5, -13)})
                if rightIndicator and not BadgeText then
                    rightIndicator.ImageColor3 = Theme.AccentLight
                    Tween(rightIndicator, 0.18, {Position = UDim2.new(1, -16, 0.5, -6), ImageTransparency = 0.35})
                end
            end
        end)

        local function Activate()
            if WindowObj.ActiveTab == TabObj then return end
            PlaySound("TabSwitch")
            MicroBounce(TabBtn)

            for _, t in ipairs(WindowObj.Tabs) do
                t.Page.Visible = false
                t.Button.BackgroundColor3 = Theme.SubBox
                t.Button.BackgroundTransparency = 0.85
                local st = t.Button:FindFirstChild("TabStroke")
                if st then
                    st.Color = Theme.Border
                    st.Transparency = 0.75
                    st.Thickness = 1
                end
                local ag = t.Button:FindFirstChild("ActiveGlow")
                if ag then ag.Visible = false end
                local ri = t.Button:FindFirstChild("RightIndicator")
                if ri then ri.Visible = false ri.ImageTransparency = 1 end
                local ib = t.Button:FindFirstChild("IconBadge")
                if ib then
                    ib.BackgroundColor3 = Theme.SubBox
                    ib.BackgroundTransparency = 0.45
                    local ibs = ib:FindFirstChild("BadgeStroke")
                    if ibs then ibs.Color = Theme.Border ibs.Transparency = 0.6 ibs.Thickness = 1 end
                    local ic = ib:FindFirstChild("TabIcon") or ib:FindFirstChildOfClass("ImageLabel")
                    if ic then ic.ImageColor3 = Theme.TextDim end
                end
                local tn = t.Button:FindFirstChild("TabName") or t.Button:FindFirstChildOfClass("TextLabel")
                if tn then
                    tn.TextColor3 = Theme.TextDim
                    tn.Font = Enum.Font.GothamMedium
                end
            end

            WindowObj.ActiveTab = TabObj

            Page.Position = UDim2.new(0, 0, 0, 6)
            Page.Visible = true
            Tween(Page, 0.22, {Position = UDim2.new(0, 0, 0, 0)}, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

            activeGlow.Visible = true
            TabBtn.BackgroundColor3 = Theme.SubBox
            TabBtn.BackgroundTransparency = 0.15
            tabStroke.Color = Theme.Accent
            tabStroke.Transparency = 0.2
            tabStroke.Thickness = 1.2

            iconBadge.BackgroundColor3 = Theme.Accent
            iconBadge.BackgroundTransparency = 0.12
            ibStroke.Color = Theme.AccentLight
            ibStroke.Transparency = 0
            ibStroke.Thickness = 1.2
            tName.TextColor3 = Theme.TextTitle
            tName.Font = Enum.Font.GothamBold
            tIcon.ImageColor3 = Color3.fromRGB(255, 255, 255)

            if rightIndicator and not BadgeText then
                rightIndicator.Visible = true
                rightIndicator.ImageColor3 = Theme.AccentLight
                Tween(rightIndicator, 0.2, {ImageTransparency = 0.35})
            end
        end

        TabBtn.MouseButton1Click:Connect(Activate)
        TabObj.Activate = Activate

        if TabTitle == "System & Theme" or TabTitle == "Settings" then SettingsTabRef = TabObj end
        table.insert(WindowObj.Tabs, TabObj)
        if #WindowObj.Tabs == 1 then Activate() end

        local groupCounter = 0
        function TabObj:CreateGroupBox(sideOrTitle, titleOrBadge, badgeOrIcon, iconOpt)
            local side, titleText, rightBadgeText, iconIdOpt
            if sideOrTitle == "Right" or sideOrTitle == "Left" or sideOrTitle == 1 or sideOrTitle == 2 then
                side = (sideOrTitle == "Right" or sideOrTitle == 2) and "Right" or "Left"
                titleText = titleOrBadge or "Group"
                rightBadgeText = badgeOrIcon
                iconIdOpt = iconOpt
            else
                groupCounter = groupCounter + 1
                side = (groupCounter % 2 == 0) and "Right" or "Left"
                titleText = sideOrTitle or "Group"
                rightBadgeText = titleOrBadge
                iconIdOpt = badgeOrIcon
            end

            local targetCol = (side == "Right") and RightCol or LeftCol
            local BoxCard = Instance.new("Frame", targetCol)
            BoxCard.Name = "GroupBox_" .. tostring(titleText)
            BoxCard.Size = UDim2.new(1, 0, 0, 36)
            BoxCard.BackgroundColor3 = Theme.Box
            BoxCard.BorderSizePixel = 0
            BoxCard.AutomaticSize = Enum.AutomaticSize.Y
            Instance.new("UICorner", BoxCard).CornerRadius = UDim.new(0, 12)
            local bStroke = Instance.new("UIStroke", BoxCard)
            bStroke.Color = Theme.Border
            bStroke.Thickness = 1

            RegisterElement("Boxes", BoxCard)
            RegisterElement("Borders", bStroke)

            local BoxHeader = Instance.new("Frame", BoxCard)
            BoxHeader.Size = UDim2.new(1, 0, 0, 34)
            BoxHeader.BackgroundTransparency = 1

            local bIcon = Instance.new("ImageLabel", BoxHeader)
            bIcon.Size = UDim2.new(0, 14, 0, 14)
            bIcon.Position = UDim2.new(0, 12, 0.5, -7)
            bIcon.BackgroundTransparency = 1
            bIcon.Image = iconIdOpt or BitUI.Icons.Logo
            bIcon.ImageColor3 = Theme.AccentLight
            RegisterElement("Accents", bIcon)

            local bTitle = Instance.new("TextLabel", BoxHeader)
            bTitle.Size = UDim2.new(1, -90, 1, 0)
            bTitle.Position = UDim2.new(0, 32, 0, 0)
            bTitle.BackgroundTransparency = 1
            bTitle.Font = Enum.Font.GothamBold
            bTitle.TextSize = 10.5
            bTitle.TextColor3 = Theme.TextTitle
            bTitle.TextXAlignment = Enum.TextXAlignment.Left
            bTitle.Text = string.upper(titleText)

            if rightBadgeText then
                local bBadge = Instance.new("TextLabel", BoxHeader)
                bBadge.Size = UDim2.new(0, 75, 0, 18)
                bBadge.Position = UDim2.new(1, -85, 0.5, -9)
                bBadge.BackgroundColor3 = Theme.SubBox
                bBadge.Font = Enum.Font.GothamBold
                bBadge.TextSize = 8.5
                bBadge.TextColor3 = Theme.Success
                bBadge.Text = string.upper(rightBadgeText)
                Instance.new("UICorner", bBadge).CornerRadius = UDim.new(1, 0)
                RegisterElement("SubBoxes", bBadge)
            end

            local line = Instance.new("Frame", BoxHeader)
            line.Size = UDim2.new(1, 0, 0, 1)
            line.Position = UDim2.new(0, 0, 1, -1)
            line.BackgroundColor3 = Theme.Border
            line.BorderSizePixel = 0
            RegisterElement("Borders", line)

            local Container = Instance.new("Frame", BoxCard)
            Container.Name = "Container"
            Container.Size = UDim2.new(1, 0, 0, 0)
            Container.Position = UDim2.new(0, 0, 0, 34)
            Container.BackgroundTransparency = 1
            Container.AutomaticSize = Enum.AutomaticSize.Y

            local cLayout = Instance.new("UIListLayout", Container)
            cLayout.SortOrder = Enum.SortOrder.LayoutOrder
            cLayout.Padding = UDim.new(0, 7)

            local cPad = Instance.new("UIPadding", Container)
            cPad.PaddingLeft = UDim.new(0, 12)
            cPad.PaddingRight = UDim.new(0, 12)
            cPad.PaddingTop = UDim.new(0, 8)
            cPad.PaddingBottom = UDim.new(0, 12)

            local BoxObj = { Card = BoxCard, Container = Container }

            function BoxObj:AddToggle(title, desc, defaultVal, callback)
                callback = callback or function() end
                local state = defaultVal or false

                local row = Instance.new("Frame", Container)
                row.Size = UDim2.new(1, 0, 0, 0)
                row.BackgroundTransparency = 1
                row.AutomaticSize = Enum.AutomaticSize.Y

                table.insert(WindowObj.AllSearchableItems, {
                    Frame = row,
                    SearchText = string.lower(title .. " " .. (desc or ""))
                })

                local textCol = Instance.new("Frame", row)
                textCol.Size = UDim2.new(1, -48, 0, 0)
                textCol.Position = UDim2.new(0, 0, 0, 2)
                textCol.BackgroundTransparency = 1
                textCol.AutomaticSize = Enum.AutomaticSize.Y

                local tcLayout = Instance.new("UIListLayout", textCol)
                tcLayout.SortOrder = Enum.SortOrder.LayoutOrder
                tcLayout.Padding = UDim.new(0, 2)

                local tLbl = Instance.new("TextLabel", textCol)
                tLbl.Size = UDim2.new(1, 0, 0, 0)
                tLbl.BackgroundTransparency = 1
                tLbl.Font = Enum.Font.GothamMedium
                tLbl.TextSize = 11
                tLbl.TextColor3 = Theme.TextBody
                tLbl.TextXAlignment = Enum.TextXAlignment.Left
                tLbl.TextWrapped = true
                tLbl.AutomaticSize = Enum.AutomaticSize.Y
                tLbl.Text = title

                if desc then
                    local dLbl = Instance.new("TextLabel", textCol)
                    dLbl.Size = UDim2.new(1, 0, 0, 0)
                    dLbl.BackgroundTransparency = 1
                    dLbl.Font = Enum.Font.Gotham
                    dLbl.TextSize = 9.5
                    dLbl.TextColor3 = Theme.TextDim
                    dLbl.TextXAlignment = Enum.TextXAlignment.Left
                    dLbl.TextWrapped = true
                    dLbl.AutomaticSize = Enum.AutomaticSize.Y
                    dLbl.Text = desc
                end

                local Pill = Instance.new("TextButton", row)
                Pill.Size = UDim2.new(0, 38, 0, 20)
                Pill.AnchorPoint = Vector2.new(1, 0.5)
                Pill.Position = UDim2.new(1, 0, 0.5, 0)
                Pill.BackgroundColor3 = state and Color3.fromRGB(255, 255, 255) or Theme.SubBox
                Pill.Text = ""
                Pill.AutoButtonColor = false
                Instance.new("UICorner", Pill).CornerRadius = UDim.new(1, 0)

                local pGrad = nil
                if state then pGrad = ApplyGradient(Pill, Theme.Grad1, Theme.Grad2, 45) end

                local Knob = Instance.new("Frame", Pill)
                Knob.Size = UDim2.new(0, 14, 0, 14)
                Knob.Position = state and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7)
                Knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                Instance.new("UICorner", Knob).CornerRadius = UDim.new(1, 0)

                local function Set(v)
                    state = v
                    PlaySound(state and "ToggleOn" or "ToggleOff")
                    MicroBounce(Pill)
                    if state then
                        Pill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                        if not pGrad then pGrad = ApplyGradient(Pill, Theme.Grad1, Theme.Grad2, 45) end
                        Tween(Knob, 0.2, {Position = UDim2.new(1, -17, 0.5, -7)})
                    else
                        if pGrad then pGrad:Destroy() pGrad = nil end
                        Pill.BackgroundColor3 = Theme.SubBox
                        Tween(Knob, 0.2, {Position = UDim2.new(0, 3, 0.5, -7)})
                    end
                    SafeCall(callback, state)
                end

                Pill.MouseButton1Click:Connect(function() Set(not state) end)
                local RowHit = Instance.new("TextButton", row)
                RowHit.Name = "RowHit"
                RowHit.Size = UDim2.new(1, -46, 1, 0)
                RowHit.BackgroundTransparency = 1
                RowHit.Text = ""
                RowHit.AutoButtonColor = false
                RowHit.MouseButton1Click:Connect(function() Set(not state) end)
                return { Set = Set, Get = function() return state end, Row = row, TextCol = textCol, Pill = Pill }
            end

            function BoxObj:AddSlider(title, minVal, maxVal, defaultVal, suffix, callback)
                callback = callback or function() end
                suffix = suffix or ""
                local currentVal = math.clamp(defaultVal or minVal, minVal, maxVal)

                local row = Instance.new("Frame", Container)
                row.Size = UDim2.new(1, 0, 0, 0)
                row.BackgroundTransparency = 1
                row.AutomaticSize = Enum.AutomaticSize.Y

                local rLayout = Instance.new("UIListLayout", row)
                rLayout.SortOrder = Enum.SortOrder.LayoutOrder
                rLayout.Padding = UDim.new(0, 5)

                local topRow = Instance.new("Frame", row)
                topRow.Size = UDim2.new(1, 0, 0, 0)
                topRow.BackgroundTransparency = 1
                topRow.AutomaticSize = Enum.AutomaticSize.Y
                topRow.LayoutOrder = 1

                local tLbl = Instance.new("TextLabel", topRow)
                tLbl.Size = UDim2.new(1, -70, 0, 0)
                tLbl.Position = UDim2.new(0, 0, 0, 0)
                tLbl.BackgroundTransparency = 1
                tLbl.Font = Enum.Font.GothamBold
                tLbl.TextSize = 10
                tLbl.TextColor3 = Theme.TextBody
                tLbl.TextXAlignment = Enum.TextXAlignment.Left
                tLbl.TextWrapped = true
                tLbl.AutomaticSize = Enum.AutomaticSize.Y
                tLbl.Text = string.upper(title)

                local valLbl = Instance.new("TextLabel", topRow)
                valLbl.Size = UDim2.new(0, 65, 0, 15)
                valLbl.Position = UDim2.new(1, -65, 0, 0)
                valLbl.BackgroundTransparency = 1
                valLbl.Font = Enum.Font.GothamBold
                valLbl.TextSize = 10
                valLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
                valLbl.TextXAlignment = Enum.TextXAlignment.Right
                valLbl.Text = tostring(currentVal) .. " " .. suffix
                ApplyGradient(valLbl, Theme.Grad1, Theme.Grad2, 0)
                RegisterElement("Accents", valLbl)

                local trackRow = Instance.new("Frame", row)
                trackRow.Size = UDim2.new(1, 0, 0, 20)
                trackRow.BackgroundTransparency = 1
                trackRow.LayoutOrder = 2

                local btnDown = Instance.new("TextButton", trackRow)
                btnDown.Size = UDim2.new(0, 20, 0, 20)
                btnDown.Position = UDim2.new(0, 0, 0, 0)
                btnDown.BackgroundColor3 = Theme.SubBox
                btnDown.Text = "-"
                btnDown.Font = Enum.Font.GothamBold
                btnDown.TextSize = 12
                btnDown.TextColor3 = Theme.TextDim
                Instance.new("UICorner", btnDown).CornerRadius = UDim.new(1, 0)
                local bdSt = Instance.new("UIStroke", btnDown)
                bdSt.Color = Theme.Border
                RegisterElement("SubBoxes", btnDown)
                RegisterElement("Borders", bdSt)

                local Track = Instance.new("Frame", trackRow)
                Track.Size = UDim2.new(1, -54, 0, 6)
                Track.Position = UDim2.new(0, 27, 0.5, -3)
                Track.BackgroundColor3 = Theme.SubBox
                Instance.new("UICorner", Track).CornerRadius = UDim.new(1, 0)

                local ratio = (currentVal - minVal) / (maxVal - minVal)
                local Fill = Instance.new("Frame", Track)
                Fill.Size = UDim2.new(ratio, 0, 1, 0)
                Fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                Instance.new("UICorner", Fill).CornerRadius = UDim.new(1, 0)
                ApplyGradient(Fill, Theme.Grad1, Theme.Grad2, 0)

                local Knob = Instance.new("Frame", Track)
                Knob.Size = UDim2.new(0, 12, 0, 12)
                Knob.Position = UDim2.new(ratio, -6, 0.5, -6)
                Knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                Instance.new("UICorner", Knob).CornerRadius = UDim.new(1, 0)

                local btnUp = Instance.new("TextButton", trackRow)
                btnUp.Size = UDim2.new(0, 20, 0, 20)
                btnUp.Position = UDim2.new(1, -20, 0, 0)
                btnUp.BackgroundColor3 = Theme.SubBox
                btnUp.Text = "+"
                btnUp.Font = Enum.Font.GothamBold
                btnUp.TextSize = 12
                btnUp.TextColor3 = Theme.TextDim
                Instance.new("UICorner", btnUp).CornerRadius = UDim.new(1, 0)
                local buSt = Instance.new("UIStroke", btnUp)
                buSt.Color = Theme.Border
                RegisterElement("SubBoxes", btnUp)
                RegisterElement("Borders", buSt)

                local function SetVal(v)
                    currentVal = math.floor(math.clamp(v, minVal, maxVal) + 0.5)
                    local r = (currentVal - minVal) / (maxVal - minVal)
                    Fill.Size = UDim2.new(r, 0, 1, 0)
                    Knob.Position = UDim2.new(r, -6, 0.5, -6)
                    valLbl.Text = tostring(currentVal) .. " " .. suffix
                    valLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
                    SafeCall(callback, currentVal)
                end

                btnDown.MouseButton1Click:Connect(function() PlaySound("Click") SetVal(currentVal - 1) end)
                btnUp.MouseButton1Click:Connect(function() PlaySound("Click") SetVal(currentVal + 1) end)

                local dragging = false
                local function UpdateFromX(x)
                    local w = math.max(Track.AbsoluteSize.X, 1)
                    local rel = math.clamp(x - Track.AbsolutePosition.X, 0, w)
                    SetVal(math.floor(minVal + (maxVal - minVal) * (rel / w) + 0.5))
                end

                -- พื้นที่แตะสูง 26px (แทน 6px ของแถบ) ใช้งานบนมือถือได้ง่ายขึ้น
                local SliderHit = Instance.new("TextButton", trackRow)
                SliderHit.Name = "SliderHit"
                SliderHit.Size = UDim2.new(1, -54, 0, 26)
                SliderHit.Position = UDim2.new(0, 27, 0.5, -13)
                SliderHit.BackgroundTransparency = 1
                SliderHit.Text = ""
                SliderHit.AutoButtonColor = false

                SliderHit.InputBegan:Connect(function(inp)
                    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                        dragging = true
                        PlaySound("Click")
                        local sf = Track:FindFirstAncestorOfClass("ScrollingFrame")
                        if sf then sf.ScrollingEnabled = false end
                        UpdateFromX(inp.Position.X)
                        local moveConn, endConn
                        moveConn = UserInputService.InputChanged:Connect(function(i2)
                            if dragging and (i2.UserInputType == Enum.UserInputType.MouseMovement or i2.UserInputType == Enum.UserInputType.Touch) then
                                UpdateFromX(i2.Position.X)
                            end
                        end)
                        endConn = inp.Changed:Connect(function()
                            if inp.UserInputState == Enum.UserInputState.End then
                                dragging = false
                                if sf then sf.ScrollingEnabled = true end
                                moveConn:Disconnect()
                                endConn:Disconnect()
                            end
                        end)
                    end
                end)
                return { Set = SetVal, Get = function() return currentVal end }
            end

            function BoxObj:AddDropdown(title, options, defaultVal, callback)
                callback = callback or function() end
                options = options or {}
                local selected = defaultVal or options[1] or ""
                local isOpen = false

                local row = Instance.new("Frame", Container)
                row.Size = UDim2.new(1, 0, 0, 48)
                row.BackgroundTransparency = 1
                row.ClipsDescendants = true

                local tLbl = Instance.new("TextLabel", row)
                tLbl.Size = UDim2.new(1, 0, 0, 14)
                tLbl.BackgroundTransparency = 1
                tLbl.Font = Enum.Font.GothamMedium
                tLbl.TextSize = 10
                tLbl.TextColor3 = Theme.TextDim
                tLbl.TextXAlignment = Enum.TextXAlignment.Left
                tLbl.Text = string.upper(title)

                local Box = Instance.new("TextButton", row)
                Box.Size = UDim2.new(1, 0, 0, 28)
                Box.Position = UDim2.new(0, 0, 0, 18)
                Box.BackgroundColor3 = Theme.SubBox
                Box.Text = ""
                Box.AutoButtonColor = false
                Instance.new("UICorner", Box).CornerRadius = UDim.new(0, 10)
                local bSt = Instance.new("UIStroke", Box)
                bSt.Color = Theme.Border
                RegisterElement("SubBoxes", Box)
                RegisterElement("Borders", bSt)

                local vLbl = Instance.new("TextLabel", Box)
                vLbl.Size = UDim2.new(1, -26, 1, 0)
                vLbl.Position = UDim2.new(0, 10, 0, 0)
                vLbl.BackgroundTransparency = 1
                vLbl.Font = Enum.Font.GothamMedium
                vLbl.TextSize = 10.5
                vLbl.TextColor3 = Theme.TextTitle
                vLbl.TextXAlignment = Enum.TextXAlignment.Left
                vLbl.Text = selected

                local chev = Instance.new("ImageLabel", Box)
                chev.Size = UDim2.new(0, 12, 0, 12)
                chev.Position = UDim2.new(1, -20, 0.5, -6)
                chev.BackgroundTransparency = 1
                chev.Image = BitUI.Icons.ChevronDown
                chev.ImageColor3 = Theme.TextDim

                local listFrame = Instance.new("Frame", row)
                listFrame.Size = UDim2.new(1, 0, 0, 0)
                listFrame.Position = UDim2.new(0, 0, 0, 50)
                listFrame.BackgroundTransparency = 1
                local lLayout = Instance.new("UIListLayout", listFrame)
                lLayout.Padding = UDim.new(0, 3)

                -- ปรับความสูงแถวทันที (ไม่ tween) กันแถวข้างล่างตามไม่ทันแล้วซ้อนทับ
                -- แล้วใช้การจางตัวเลือกเข้า/ออกแทนแอนิเมชันความสูง
                local optionItems = {}
                local openToken = 0
                local function Toggle()
                    isOpen = not isOpen
                    openToken = openToken + 1
                    local token = openToken
                    PlaySound("Dropdown")
                    Tween(chev, 0.22, {Rotation = isOpen and 180 or 0})
                    if isOpen then
                        row.Size = UDim2.new(1, 0, 0, 50 + #options * 27 + 3)
                        for _, it in ipairs(optionItems) do
                            it.btn.Visible = true
                            it.btn.BackgroundTransparency = 1
                            it.lbl.TextTransparency = 1
                            Tween(it.btn, 0.18, {BackgroundTransparency = 0})
                            Tween(it.lbl, 0.18, {TextTransparency = 0})
                        end
                    else
                        for _, it in ipairs(optionItems) do
                            Tween(it.btn, 0.1, {BackgroundTransparency = 1})
                            Tween(it.lbl, 0.1, {TextTransparency = 1})
                        end
                        task.delay(0.1, function()
                            if token == openToken and not isOpen then
                                row.Size = UDim2.new(1, 0, 0, 48)
                                for _, it in ipairs(optionItems) do it.btn.Visible = false end
                            end
                        end)
                    end
                end

                Box.MouseButton1Click:Connect(Toggle)

                local function BuildOptions()
                for i = #optionItems, 1, -1 do
                    pcall(function() optionItems[i].btn:Destroy() end)
                    optionItems[i] = nil
                end
                for _, opt in ipairs(options) do
                    local ob = Instance.new("TextButton", listFrame)
                    ob.Size = UDim2.new(1, 0, 0, 24)
                    ob.BackgroundColor3 = Theme.Box
                    ob.Text = ""
                    ob.AutoButtonColor = false
                    ob.Visible = false
                    Instance.new("UICorner", ob).CornerRadius = UDim.new(0, 8)
                    RegisterElement("Boxes", ob)

                    local ot = Instance.new("TextLabel", ob)
                    ot.Size = UDim2.new(1, -12, 1, 0)
                    ot.Position = UDim2.new(0, 10, 0, 0)
                    ot.BackgroundTransparency = 1
                    ot.Font = Enum.Font.Gotham
                    ot.TextSize = 10
                    ot.TextColor3 = Theme.TextBody
                    ot.TextXAlignment = Enum.TextXAlignment.Left
                    ot.Text = opt
                    table.insert(optionItems, {btn = ob, lbl = ot})

                    ob.MouseButton1Click:Connect(function()
                        PlaySound("Click")
                        selected = opt
                        vLbl.Text = opt
                        Toggle()
                        SafeCall(callback, opt)
                    end)
                end
                end
                BuildOptions()
                return {
                    Get = function() return selected end,
                    Set = function(v)
                        selected = v
                        vLbl.Text = tostring(v)
                        SafeCall(callback, v)
                    end,
                    Refresh = function(newOpts, newSel)
                        if type(newOpts) == "table" then options = newOpts end
                        if newSel ~= nil then selected = newSel end
                        vLbl.Text = tostring(selected)
                        BuildOptions()
                        if isOpen then
                            row.Size = UDim2.new(1, 0, 0, 50 + #options * 27 + 3)
                            for _, it in ipairs(optionItems) do it.btn.Visible = true end
                        end
                    end,
                    ValLabel = vLbl,
                    Row = row,
                }
            end

            function BoxObj:AddInput(name, placeholder, defaultVal, callback)
                local row = Instance.new("Frame", Container)
                row.Size = UDim2.new(1, 0, 0, 32)
                row.BackgroundTransparency = 1

                local lbl = Instance.new("TextLabel", row)
                lbl.Size = UDim2.new(0.4, 0, 1, 0)
                lbl.BackgroundTransparency = 1
                lbl.Font = Enum.Font.GothamBold
                lbl.TextSize = 9.5
                lbl.TextColor3 = Theme.TextTitle
                lbl.TextXAlignment = Enum.TextXAlignment.Left
                lbl.Text = string.upper(name)

                local input = Instance.new("TextBox", row)
                input.Size = UDim2.new(0.6, 0, 0, 26)
                input.Position = UDim2.new(0.4, 0, 0.5, -13)
                input.BackgroundColor3 = Theme.SubBox
                input.Text = defaultVal or ""
                input.PlaceholderText = placeholder or ""
                input.PlaceholderColor3 = Theme.TextMuted
                input.Font = Enum.Font.Gotham
                input.TextSize = 9.5
                input.TextColor3 = Theme.TextTitle
                input.TextXAlignment = Enum.TextXAlignment.Left
                input.ClearTextOnFocus = false
                Instance.new("UICorner", input).CornerRadius = UDim.new(0, 8)
                local inSt = Instance.new("UIStroke", input)
                inSt.Color = Theme.Border
                RegisterElement("SubBoxes", input)
                RegisterElement("Borders", inSt)

                local inPad = Instance.new("UIPadding", input)
                inPad.PaddingLeft = UDim.new(0, 8)
                inPad.PaddingRight = UDim.new(0, 8)

                input.FocusLost:Connect(function()
                    if callback then SafeCall(callback, input.Text) end
                end)
                return input
            end

            function BoxObj:AddColorPalette(callback)
                local row = Instance.new("Frame", Container)
                row.Size = UDim2.new(1, 0, 0, 82)
                row.BackgroundTransparency = 1

                local tLbl = Instance.new("TextLabel", row)
                tLbl.Size = UDim2.new(1, 0, 0, 16)
                tLbl.Position = UDim2.new(0, 0, 0, 0)
                tLbl.BackgroundTransparency = 1
                tLbl.Font = Enum.Font.GothamBold
                tLbl.TextSize = 9.5
                tLbl.TextColor3 = Theme.TextMuted
                tLbl.TextXAlignment = Enum.TextXAlignment.Left
                tLbl.Text = "QUICK ACCENT PALETTES (ONE-TAP)"

                local palContainer = Instance.new("Frame", row)
                palContainer.Size = UDim2.new(1, 0, 0, 58)
                palContainer.Position = UDim2.new(0, 0, 0, 20)
                palContainer.BackgroundTransparency = 1

                local pLayout = Instance.new("UIGridLayout", palContainer)
                pLayout.CellSize = UDim2.new(0.2, -6, 0, 24)
                pLayout.CellPadding = UDim2.new(0, 6, 0, 6)
                pLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
                pLayout.VerticalAlignment = Enum.VerticalAlignment.Center

                local palettes = {
                    { Name = "Crimson", Col1 = Color3.fromRGB(235, 55, 75),  Col2 = Color3.fromRGB(255, 110, 80) },
                    { Name = "Gold",    Col1 = Color3.fromRGB(245, 158, 11), Col2 = Color3.fromRGB(251, 191, 36) },
                    { Name = "Cyan",    Col1 = Color3.fromRGB(6, 182, 212),  Col2 = Color3.fromRGB(139, 92, 246) },
                    { Name = "Emerald", Col1 = Color3.fromRGB(16, 185, 129), Col2 = Color3.fromRGB(52, 211, 153) },
                    { Name = "Violet",  Col1 = Color3.fromRGB(124, 58, 237), Col2 = Color3.fromRGB(192, 132, 252) },
                    { Name = "Sakura",  Col1 = Color3.fromRGB(244, 63, 94),  Col2 = Color3.fromRGB(251, 113, 133) },
                    { Name = "Glacier", Col1 = Color3.fromRGB(2, 132, 199),  Col2 = Color3.fromRGB(56, 189, 248) },
                    { Name = "Sunset",  Col1 = Color3.fromRGB(234, 88, 12),  Col2 = Color3.fromRGB(245, 158, 11) },
                    { Name = "Lime",    Col1 = Color3.fromRGB(132, 204, 22), Col2 = Color3.fromRGB(163, 230, 53) },
                    { Name = "Stealth", Col1 = Color3.fromRGB(148, 163, 184),Col2 = Color3.fromRGB(203, 213, 225) }
                }

                for _, pal in ipairs(palettes) do
                    local cBtn = Instance.new("TextButton", palContainer)
                    cBtn.BackgroundColor3 = pal.Col1
                    cBtn.Text = ""
                    cBtn.AutoButtonColor = false
                    Instance.new("UICorner", cBtn).CornerRadius = UDim.new(0, 8)

                    local cStroke = Instance.new("UIStroke", cBtn)
                    cStroke.Color = Color3.fromRGB(255, 255, 255)
                    cStroke.Thickness = 1.2
                    cStroke.Transparency = 0.5

                    cBtn.MouseEnter:Connect(function()
                        Tween(cStroke, 0.15, {Transparency = 0, Thickness = 1.8})
                        MicroBounce(cBtn)
                    end)
                    cBtn.MouseLeave:Connect(function()
                        Tween(cStroke, 0.15, {Transparency = 0.5, Thickness = 1.2})
                    end)

                    cBtn.MouseButton1Click:Connect(function()
                        PlaySound("Click")
                        MicroBounce(cBtn)
                        Theme.Accent = pal.Col1
                        Theme.AccentLight = pal.Col2
                        Theme.Grad1 = pal.Col1
                        Theme.Grad2 = pal.Col2
                        UpdateLiveTheme()
                        if callback then SafeCall(callback, pal.Col1, pal.Col2, pal.Name) end
                        BitUI:Notify({Title = "ACCENT CHANGED", Content = "Live palette switched to: " .. pal.Name})
                    end)
                end
                return row
            end

            function BoxObj:AddColorPickerRow(name, defaultColor, callback)
                defaultColor = defaultColor or Theme.Accent
                local row = Instance.new("Frame", Container)
                row.Size = UDim2.new(1, 0, 0, 34)
                row.BackgroundTransparency = 1

                local lbl = Instance.new("TextLabel", row)
                lbl.Size = UDim2.new(0.5, 0, 1, 0)
                lbl.BackgroundTransparency = 1
                lbl.Font = Enum.Font.GothamBold
                lbl.TextSize = 9.5
                lbl.TextColor3 = Theme.TextTitle
                lbl.TextXAlignment = Enum.TextXAlignment.Left
                lbl.Text = string.upper(name)

                local rightSide = Instance.new("Frame", row)
                rightSide.Size = UDim2.new(0.5, 0, 1, 0)
                rightSide.Position = UDim2.new(0.5, 0, 0, 0)
                rightSide.BackgroundTransparency = 1

                local swatch = Instance.new("Frame", rightSide)
                swatch.Size = UDim2.new(0, 18, 0, 18)
                swatch.Position = UDim2.new(1, -95, 0.5, -9)
                swatch.BackgroundColor3 = defaultColor
                Instance.new("UICorner", swatch).CornerRadius = UDim.new(1, 0)
                local swSt = Instance.new("UIStroke", swatch)
                swSt.Color = Color3.fromRGB(255, 255, 255)
                swSt.Thickness = 1
                swSt.Transparency = 0.4

                local hexLbl = Instance.new("TextLabel", rightSide)
                hexLbl.Size = UDim2.new(0, 60, 1, 0)
                hexLbl.Position = UDim2.new(1, -70, 0, 0)
                hexLbl.BackgroundTransparency = 1
                hexLbl.Font = Enum.Font.GothamBold
                hexLbl.TextSize = 10
                hexLbl.TextColor3 = Theme.AccentLight
                hexLbl.TextXAlignment = Enum.TextXAlignment.Left
                hexLbl.Text = ColorToHex(defaultColor)
                RegisterElement("Accents", hexLbl)

                local palBtn = Instance.new("ImageLabel", rightSide)
                palBtn.Size = UDim2.new(0, 16, 0, 16)
                palBtn.Position = UDim2.new(1, -6, 0.5, -8)
                palBtn.BackgroundTransparency = 1
                palBtn.Image = BitUI.Icons.Palette
                palBtn.ImageColor3 = Theme.TextDim

                local function Open()
                    PlaySound("Click")
                    WindowObj:OpenColorPicker(swatch.BackgroundColor3, function(newCol, newHex)
                        swatch.BackgroundColor3 = newCol
                        hexLbl.Text = newHex
                        if callback then SafeCall(callback, newCol, newHex) end
                    end, name)
                end

                local clickArea = Instance.new("TextButton", row)
                clickArea.Size = UDim2.new(1, 0, 1, 0)
                clickArea.BackgroundTransparency = 1
                clickArea.Text = ""
                clickArea.MouseButton1Click:Connect(Open)

                return {
                    Row = row,
                    Set = function(c)
                        swatch.BackgroundColor3 = c
                        hexLbl.Text = ColorToHex(c)
                    end,
                    Get = function() return swatch.BackgroundColor3 end
                }
            end

            function BoxObj:AddModeSelector(name, modes, defaultMode, callback)
                local row = Instance.new("Frame", Container)
                row.Size = UDim2.new(1, 0, 0, 44)
                row.BackgroundTransparency = 1

                local lbl = Instance.new("TextLabel", row)
                lbl.Size = UDim2.new(1, 0, 0, 14)
                lbl.BackgroundTransparency = 1
                lbl.Font = Enum.Font.GothamBold
                lbl.TextSize = 9.5
                lbl.TextColor3 = Theme.TextDim
                lbl.TextXAlignment = Enum.TextXAlignment.Left
                lbl.Text = string.upper(name)

                local btnRow = Instance.new("Frame", row)
                btnRow.Size = UDim2.new(1, 0, 0, 26)
                btnRow.Position = UDim2.new(0, 0, 0, 18)
                btnRow.BackgroundTransparency = 1

                local bLayout = Instance.new("UIListLayout", btnRow)
                bLayout.FillDirection = Enum.FillDirection.Horizontal
                bLayout.Padding = UDim.new(0, 6)

                local active = defaultMode or modes[1]
                local modeButtons = {}

                local function RefreshSelector()
                    for nameMode, data in pairs(modeButtons) do
                        local isAct = (nameMode == active)
                        if isAct then
                            if BitUI.Settings.AccentStyle == "Gradient" then
                                data.Btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                if not data.Grad or not data.Grad.Parent then
                                    data.Grad = ApplyGradient(data.Btn, Theme.Grad1, Theme.Grad2, 45)
                                else
                                    data.Grad.Color = ColorSequence.new({
                                        ColorSequenceKeypoint.new(0, Theme.Grad1 or Theme.Accent),
                                        ColorSequenceKeypoint.new(1, Theme.Grad2 or Theme.AccentLight)
                                    })
                                end
                            else
                                if data.Grad then data.Grad:Destroy() data.Grad = nil end
                                data.Btn.BackgroundColor3 = Theme.Accent
                            end
                            data.Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
                            data.Stroke.Color = Theme.Accent
                        else
                            if data.Grad then data.Grad:Destroy() data.Grad = nil end
                            data.Btn.BackgroundColor3 = Theme.SubBox
                            data.Btn.TextColor3 = Theme.TextDim
                            data.Stroke.Color = Theme.Border
                        end
                    end
                end

                for _, m in ipairs(modes) do
                    local b = Instance.new("TextButton", btnRow)
                    b.Size = UDim2.new(1 / #modes, -((#modes - 1) * 6) / #modes, 1, 0)
                    b.Text = m
                    b.Font = Enum.Font.GothamBold
                    b.TextSize = 9.5
                    b.AutoButtonColor = false
                    Instance.new("UICorner", b).CornerRadius = UDim.new(1, 0)
                    local bSt = Instance.new("UIStroke", b)

                    modeButtons[m] = { Btn = b, Stroke = bSt, Grad = nil }

                    b.MouseButton1Click:Connect(function()
                        PlaySound("Click")
                        active = m
                        RefreshSelector()
                        if callback then SafeCall(callback, m) end
                    end)
                end

                RefreshSelector()
                table.insert(ThemeRegistry.ModeSelectors, RefreshSelector)
                return {
                    Set = function(m)
                        active = m
                        RefreshSelector()
                        if callback then SafeCall(callback, m) end
                    end,
                    Get = function() return active end,
                }
            end

            function BoxObj:AddActionRow(title, subtitle, iconAsset, callback)
                callback = callback or function() end
                local row = Instance.new("TextButton", Container)
                row.Size = UDim2.new(1, 0, 0, 0)
                row.AutomaticSize = Enum.AutomaticSize.Y
                row.BackgroundColor3 = Theme.SubBox
                row.Text = ""
                row.AutoButtonColor = false
                Instance.new("UICorner", row).CornerRadius = UDim.new(0, 10)
                local rStroke = Instance.new("UIStroke", row)
                rStroke.Color = Theme.Border
                RegisterElement("SubBoxes", row)
                RegisterElement("Borders", rStroke)

                local rPad = Instance.new("UIPadding", row)
                rPad.PaddingLeft = UDim.new(0, 10)
                rPad.PaddingRight = UDim.new(0, 30)
                rPad.PaddingTop = UDim.new(0, 6)
                rPad.PaddingBottom = UDim.new(0, 6)

                local rLayout = Instance.new("UIListLayout", row)
                rLayout.SortOrder = Enum.SortOrder.LayoutOrder
                rLayout.Padding = UDim.new(0, 2)

                local tLbl = Instance.new("TextLabel", row)
                tLbl.Size = UDim2.new(1, 0, 0, 0)
                tLbl.BackgroundTransparency = 1
                tLbl.Font = Enum.Font.GothamBold
                tLbl.TextSize = 10.5
                tLbl.TextColor3 = Theme.TextTitle
                tLbl.TextXAlignment = Enum.TextXAlignment.Left
                tLbl.TextWrapped = true
                tLbl.AutomaticSize = Enum.AutomaticSize.Y
                tLbl.Text = title

                if subtitle and subtitle ~= "" then
                    local sLbl = Instance.new("TextLabel", row)
                    sLbl.Size = UDim2.new(1, 0, 0, 0)
                    sLbl.BackgroundTransparency = 1
                    sLbl.Font = Enum.Font.Gotham
                    sLbl.TextSize = 8.5
                    sLbl.TextColor3 = Theme.TextDim
                    sLbl.TextXAlignment = Enum.TextXAlignment.Left
                    sLbl.TextWrapped = true
                    sLbl.AutomaticSize = Enum.AutomaticSize.Y
                    sLbl.Text = subtitle
                end

                local ic = Instance.new("ImageLabel", row)
                ic.Size = UDim2.new(0, 14, 0, 14)
                ic.AnchorPoint = Vector2.new(1, 0.5)
                ic.Position = UDim2.new(1, 22, 0.5, 0)
                ic.BackgroundTransparency = 1
                ic.Image = iconAsset or BitUI.Icons.Copy
                ic.ImageColor3 = Theme.AccentLight
                RegisterElement("Accents", ic)

                row.MouseButton1Click:Connect(function()
                    PlaySound("Click")
                    MicroBounce(row)
                    SafeCall(callback)
                end)
                return row
            end

            function BoxObj:AddDangerButton(title, subtitle, iconAsset, callback)
                local btn = Instance.new("TextButton", Container)
                btn.Size = UDim2.new(1, 0, 0, 0)
                btn.AutomaticSize = Enum.AutomaticSize.Y
                btn.BackgroundColor3 = Theme.Danger
                btn.Text = ""
                btn.AutoButtonColor = false
                Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)

                local bPad = Instance.new("UIPadding", btn)
                bPad.PaddingLeft = UDim.new(0, 32)
                bPad.PaddingRight = UDim.new(0, 10)
                bPad.PaddingTop = UDim.new(0, 7)
                bPad.PaddingBottom = UDim.new(0, 7)

                local bLayout = Instance.new("UIListLayout", btn)
                bLayout.SortOrder = Enum.SortOrder.LayoutOrder
                bLayout.Padding = UDim.new(0, 2)

                local ic = Instance.new("ImageLabel", btn)
                ic.Size = UDim2.new(0, 14, 0, 14)
                ic.AnchorPoint = Vector2.new(0, 0.5)
                ic.Position = UDim2.new(0, -22, 0.5, 0)
                ic.BackgroundTransparency = 1
                ic.Image = iconAsset or BitUI.Icons.Skull
                ic.ImageColor3 = Color3.fromRGB(255, 255, 255)

                local tLbl = Instance.new("TextLabel", btn)
                tLbl.Size = UDim2.new(1, 0, 0, 0)
                tLbl.BackgroundTransparency = 1
                tLbl.Font = Enum.Font.GothamBold
                tLbl.TextSize = 10
                tLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
                tLbl.TextXAlignment = Enum.TextXAlignment.Left
                tLbl.TextWrapped = true
                tLbl.AutomaticSize = Enum.AutomaticSize.Y
                tLbl.Text = title

                if subtitle and subtitle ~= "" then
                    local sLbl = Instance.new("TextLabel", btn)
                    sLbl.Size = UDim2.new(1, 0, 0, 0)
                    sLbl.BackgroundTransparency = 1
                    sLbl.Font = Enum.Font.Gotham
                    sLbl.TextSize = 8.5
                    sLbl.TextColor3 = Color3.fromRGB(255, 220, 220)
                    sLbl.TextXAlignment = Enum.TextXAlignment.Left
                    sLbl.TextWrapped = true
                    sLbl.AutomaticSize = Enum.AutomaticSize.Y
                    sLbl.Text = subtitle
                end

                btn.MouseButton1Click:Connect(function()
                    PlaySound("Click")
                    MicroBounce(btn)
                    SafeCall(callback)
                end)
                return btn
            end

            return BoxObj
        end
        return TabObj
    end

    function WindowObj:CreateDualColumnDashboard(tabObj)
        local targetHero = tabObj.TopContainer or tabObj.Page

        local SectionHeader = Instance.new("Frame", targetHero)
        SectionHeader.Name = "SectionHeader"
        SectionHeader.Size = UDim2.new(1, 0, 0, 24)
        SectionHeader.BackgroundTransparency = 1
        SectionHeader.LayoutOrder = 1

        local shTitle = Instance.new("TextLabel", SectionHeader)
        shTitle.Size = UDim2.new(1, 0, 0, 16)
        shTitle.BackgroundTransparency = 1
        shTitle.Font = Enum.Font.GothamBold
        shTitle.TextSize = 11.5
        shTitle.TextColor3 = Theme.TextDim
        shTitle.TextXAlignment = Enum.TextXAlignment.Left
        shTitle.Text = "ภาพรวมและข้อมูลเซิร์ฟเวอร์"

        local shLine = Instance.new("Frame", SectionHeader)
        shLine.Size = UDim2.new(0, 48, 0, 2)
        shLine.Position = UDim2.new(0, 0, 1, -2)
        shLine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        shLine.BorderSizePixel = 0
        Instance.new("UICorner", shLine).CornerRadius = UDim.new(1, 0)
        ApplyGradient(shLine, Theme.Grad1, Theme.Grad2, 0)

        local function GetThaiGreeting()
            local h = tonumber(os.date("%H")) or 12
            if h >= 5 and h < 12 then
                return "อรุณสวัสดิ์"
            elseif h >= 12 and h < 17 then
                return "สวัสดีตอนบ่าย"
            elseif h >= 17 and h < 20 then
                return "สวัสดีตอนเย็น"
            else
                return "ราตรีสวัสดิ์"
            end
        end

        local PlayerCard = Instance.new("Frame", targetHero)
        PlayerCard.Name = "PlayerGreetingCard"
        PlayerCard.Size = UDim2.new(1, 0, 0, 68)
        PlayerCard.BackgroundColor3 = Theme.Box
        PlayerCard.BorderSizePixel = 0
        PlayerCard.LayoutOrder = 2
        Instance.new("UICorner", PlayerCard).CornerRadius = UDim.new(0, 12)
        local pcStroke = Instance.new("UIStroke", PlayerCard)
        pcStroke.Color = Theme.Border
        pcStroke.Thickness = 1
        RegisterElement("Boxes", PlayerCard)
        RegisterElement("Borders", pcStroke)

        local AvatarImg = Instance.new("ImageLabel", PlayerCard)
        AvatarImg.Size = UDim2.new(0, 46, 0, 46)
        AvatarImg.Position = UDim2.new(0, 12, 0.5, -23)
        AvatarImg.BackgroundTransparency = 1
        AvatarImg.Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(LocalPlayer.UserId) .. "&w=150&h=150&filters=circular"
        Instance.new("UICorner", AvatarImg).CornerRadius = UDim.new(1, 0)
        local avStroke = Instance.new("UIStroke", AvatarImg)
        avStroke.Color = Theme.BorderLight
        avStroke.Thickness = 1

        local GreetLabel = Instance.new("TextLabel", PlayerCard)
        GreetLabel.Size = UDim2.new(0.5, -70, 0, 14)
        GreetLabel.Position = UDim2.new(0, 68, 0, 14)
        GreetLabel.BackgroundTransparency = 1
        GreetLabel.Font = Enum.Font.GothamMedium
        GreetLabel.TextSize = 10.5
        GreetLabel.TextColor3 = Theme.TextMuted
        GreetLabel.TextXAlignment = Enum.TextXAlignment.Left
        GreetLabel.Text = GetThaiGreeting()

        local NameLabel = Instance.new("TextLabel", PlayerCard)
        NameLabel.Size = UDim2.new(0.5, -70, 0, 22)
        NameLabel.Position = UDim2.new(0, 68, 0, 30)
        NameLabel.BackgroundTransparency = 1
        NameLabel.Font = Enum.Font.GothamBold
        NameLabel.TextSize = 16
        NameLabel.TextColor3 = Theme.TextTitle
        NameLabel.TextXAlignment = Enum.TextXAlignment.Left
        NameLabel.Text = LocalPlayer.DisplayName or LocalPlayer.Name

        local ClockLabel = Instance.new("TextLabel", PlayerCard)
        ClockLabel.Size = UDim2.new(0.5, 0, 0, 24)
        ClockLabel.Position = UDim2.new(0.5, -16, 0, 11)
        ClockLabel.BackgroundTransparency = 1
        ClockLabel.Font = Enum.Font.GothamBold
        ClockLabel.TextSize = 20
        ClockLabel.TextColor3 = Theme.TextTitle
        ClockLabel.TextXAlignment = Enum.TextXAlignment.Right
        ClockLabel.Text = os.date("%H:%M:%S")

        local DateLabel = Instance.new("TextLabel", PlayerCard)
        DateLabel.Size = UDim2.new(0.45, 0, 0, 14)
        DateLabel.Position = UDim2.new(0.55, -16, 0, 38)
        DateLabel.BackgroundTransparency = 1
        DateLabel.Font = Enum.Font.GothamMedium
        DateLabel.TextSize = 10.5
        DateLabel.TextColor3 = Theme.TextMuted
        DateLabel.TextXAlignment = Enum.TextXAlignment.Right
        DateLabel.Text = os.date("%d / %m / %Y")

        local placeName = "Roblox Experience"
        local creatorName = "Roblox Studio"
        local resolvedGameIcon = ""
        pcall(function()
            local MarketplaceService = game:GetService("MarketplaceService")
            local info = MarketplaceService:GetProductInfo(game.PlaceId)
            if info then
                if info.Name and info.Name ~= "" then
                    placeName = info.Name
                end
                if info.Creator and info.Creator.Name and info.Creator.Name ~= "" then
                    creatorName = info.Creator.Name
                end
                if info.IconImageAssetId and tonumber(info.IconImageAssetId) and tonumber(info.IconImageAssetId) > 0 then
                    resolvedGameIcon = "rbxassetid://" .. tostring(info.IconImageAssetId)
                end
            end
        end)

        if resolvedGameIcon == "" then
            local universeId = (game.GameId and tonumber(game.GameId) and tonumber(game.GameId) > 0) and game.GameId or nil
            if universeId then
                resolvedGameIcon = "rbxthumb://type=GameIcon&id=" .. tostring(universeId) .. "&w=150&h=150"
            else
                resolvedGameIcon = "rbxthumb://type=Asset&id=" .. tostring(game.PlaceId) .. "&w=150&h=150"
            end
        end

        local GameCard = Instance.new("CanvasGroup", targetHero)
        GameCard.Name = "GameServerCard"
        GameCard.Size = UDim2.new(1, 0, 0, 86)
        GameCard.BackgroundColor3 = Theme.Box
        GameCard.BorderSizePixel = 0
        GameCard.LayoutOrder = 3
        Instance.new("UICorner", GameCard).CornerRadius = UDim.new(0, 14)
        local gcStroke = Instance.new("UIStroke", GameCard)
        gcStroke.Color = Theme.Border
        gcStroke.Thickness = 1
        RegisterElement("Boxes", GameCard)
        RegisterElement("Borders", gcStroke)

        local BannerImg = Instance.new("ImageLabel", GameCard)
        BannerImg.Name = "MapBanner"
        BannerImg.AnchorPoint = Vector2.new(1, 0)
        BannerImg.Position = UDim2.new(1, 0, 0, 0)
        BannerImg.Size = UDim2.new(0.65, 0, 1, 0)
        BannerImg.BackgroundTransparency = 1
        BannerImg.ScaleType = Enum.ScaleType.Crop
        BannerImg.Image = resolvedGameIcon
        BannerImg.ImageTransparency = 0.70
        BannerImg.ZIndex = 1
        Instance.new("UICorner", BannerImg).CornerRadius = UDim.new(0, 14)

        local bGrad = Instance.new("UIGradient", BannerImg)
        bGrad.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.35, 0.82),
            NumberSequenceKeypoint.new(1, 0.35)
        })

        local GameThumb = Instance.new("ImageLabel", GameCard)
        GameThumb.Size = UDim2.new(0, 60, 0, 60)
        GameThumb.Position = UDim2.new(0, 12, 0.5, -30)
        GameThumb.BackgroundColor3 = Theme.SubBox
        GameThumb.BackgroundTransparency = 0.1
        GameThumb.ScaleType = Enum.ScaleType.Fit
        GameThumb.Image = resolvedGameIcon
        GameThumb.ZIndex = 3
        Instance.new("UICorner", GameThumb).CornerRadius = UDim.new(0, 14)
        local gtStroke = Instance.new("UIStroke", GameThumb)
        gtStroke.Color = Theme.BorderLight
        gtStroke.Thickness = 1

        task.spawn(function()
            pcall(function()
                game:GetService("ContentProvider"):PreloadAsync({GameThumb, BannerImg})
            end)
        end)

        local GameTitleLbl = Instance.new("TextLabel", GameCard)
        GameTitleLbl.Size = UDim2.new(1, -90, 0, 18)
        GameTitleLbl.Position = UDim2.new(0, 84, 0, 12)
        GameTitleLbl.BackgroundTransparency = 1
        GameTitleLbl.Font = Enum.Font.GothamBold
        GameTitleLbl.TextSize = 14
        GameTitleLbl.TextColor3 = Theme.TextTitle
        GameTitleLbl.TextXAlignment = Enum.TextXAlignment.Left
        GameTitleLbl.Text = placeName
        GameTitleLbl.ZIndex = 3

        local GameSubLbl = Instance.new("TextLabel", GameCard)
        GameSubLbl.Size = UDim2.new(1, -90, 0, 14)
        GameSubLbl.Position = UDim2.new(0, 84, 0, 32)
        GameSubLbl.BackgroundTransparency = 1
        GameSubLbl.Font = Enum.Font.Gotham
        GameSubLbl.TextSize = 9.5
        GameSubLbl.TextColor3 = Theme.TextDim
        GameSubLbl.TextXAlignment = Enum.TextXAlignment.Left
        GameSubLbl.Text = "โดย " .. ((creatorName and creatorName ~= "") and creatorName or "Roblox Creator")
        GameSubLbl.ZIndex = 3

        local PillsRow = Instance.new("Frame", GameCard)
        PillsRow.Size = UDim2.new(1, -90, 0, 22)
        PillsRow.Position = UDim2.new(0, 84, 0, 52)
        PillsRow.BackgroundTransparency = 1
        PillsRow.ZIndex = 3

        local prLayout = Instance.new("UIListLayout", PillsRow)
        prLayout.FillDirection = Enum.FillDirection.Horizontal
        prLayout.Padding = UDim.new(0, 6)

        local function MakePill(text, minW, col)
            local p = Instance.new("Frame", PillsRow)
            p.AutomaticSize = Enum.AutomaticSize.X
            p.Size = UDim2.new(0, minW or 60, 0, 20)
            p.BackgroundColor3 = Theme.SubBox
            p.BackgroundTransparency = 0.2
            Instance.new("UICorner", p).CornerRadius = UDim.new(1, 0)
            local ps = Instance.new("UIStroke", p)
            ps.Color = Theme.Border
            ps.Thickness = 0.8

            local t = Instance.new("TextLabel", p)
            t.AutomaticSize = Enum.AutomaticSize.X
            t.Size = UDim2.new(0, 0, 1, 0)
            t.Position = UDim2.new(0, 8, 0, 0)
            t.BackgroundTransparency = 1
            t.Font = Enum.Font.GothamBold
            t.TextSize = 8.5
            t.TextColor3 = col or Theme.TextDim
            t.Text = text
            local pad = Instance.new("UIPadding", p)
            pad.PaddingRight = UDim.new(0, 8)
            return t
        end

        local pillId = MakePill("ID " .. tostring(game.PlaceId), 90, Theme.TextDim)
        local pillPl = MakePill("ผู้เล่น " .. tostring(#Players:GetPlayers()) .. "/" .. tostring(Players.MaxPlayers), 70, Theme.TextDim)
        local pillPing = MakePill("Ping 35 ms", 60, Theme.Success)

        task.spawn(function()
            while task.wait(0.25) do
                if not PlayerCard or not PlayerCard.Parent then break end
                ClockLabel.Text = os.date("%H:%M:%S")
                DateLabel.Text = os.date("%d / %m / %Y")
                GreetLabel.Text = GetThaiGreeting()
                pillPl.Text = "ผู้เล่น " .. tostring(#Players:GetPlayers()) .. "/" .. tostring(Players.MaxPlayers)
                pcall(function()
                    local p = math.floor(StatsService.Network.ServerStatsItem["Data Ping"]:GetValue())
                    pillPing.Text = "Ping " .. tostring(p) .. " ms"
                end)
            end
        end)

        local PerfBox = tabObj:CreateGroupBox("Left", "LIVE PERFORMANCE", "SYNCHRONIZED", BitUI.Icons.Logo)

        local grid = Instance.new("Frame", PerfBox.Container)
        grid.Size = UDim2.new(1, 0, 0, 82)
        grid.BackgroundTransparency = 1

        local function MakeMetric(label, val, sub, col, row)
            local card = Instance.new("Frame", grid)
            local posX = (col == 1) and UDim.new(0, 0) or UDim.new(0.5, 3)
            local posY = (row == 1) and UDim.new(0, 0) or UDim.new(0, 42)
            card.Size = UDim2.new(0.5, -3, 0, 38)
            card.Position = UDim2.new(posX.Scale, posX.Offset, posY.Scale, posY.Offset)
            card.BackgroundColor3 = Theme.SubBox
            card.ClipsDescendants = true
            Instance.new("UICorner", card).CornerRadius = UDim.new(0, 8)
            local s = Instance.new("UIStroke", card)
            s.Color = Theme.Border
            RegisterElement("SubBoxes", card)
            RegisterElement("Borders", s)

            local lL = Instance.new("TextLabel", card)
            lL.Size = UDim2.new(1, -12, 0, 12)
            lL.Position = UDim2.new(0, 8, 0, 4)
            lL.BackgroundTransparency = 1
            lL.Font = Enum.Font.GothamBold
            lL.TextSize = 8
            lL.TextColor3 = Theme.TextMuted
            lL.TextXAlignment = Enum.TextXAlignment.Left
            lL.Text = string.upper(label)

            local vL = Instance.new("TextLabel", card)
            vL.Size = UDim2.new(0.62, 0, 0, 18)
            vL.Position = UDim2.new(0, 8, 0, 16)
            vL.BackgroundTransparency = 1
            vL.Font = Enum.Font.GothamBold
            vL.TextSize = 12.5
            vL.TextColor3 = Theme.TextTitle
            vL.TextXAlignment = Enum.TextXAlignment.Left
            vL.TextTruncate = Enum.TextTruncate.AtEnd
            vL.Text = val

            local sL = Instance.new("TextLabel", card)
            sL.Size = UDim2.new(0.38, -6, 0, 14)
            sL.Position = UDim2.new(0.62, 0, 0, 18)
            sL.BackgroundTransparency = 1
            sL.Font = Enum.Font.GothamBold
            sL.TextSize = 8
            sL.TextColor3 = Color3.fromRGB(255, 255, 255)
            sL.TextXAlignment = Enum.TextXAlignment.Right
            sL.Text = string.upper(sub)
            ApplyGradient(sL, Theme.Grad1, Theme.Grad2, 0)
            RegisterElement("Accents", sL)
            return vL
        end

        local fpsM = MakeMetric("FRAMERATE", "60.0", "FPS", 1, 1)
        local pingM = MakeMetric("LATENCY", "35 ms", "OPTIMAL", 2, 1)
        local plM = MakeMetric("PLAYERS", tostring(#Players:GetPlayers()) .. " / " .. tostring(Players.MaxPlayers), "ONLINE", 1, 2)
        local sessM = MakeMetric("SESSION", "00:00", "ACTIVE", 2, 2)

        local WaveBox = Instance.new("Frame", PerfBox.Container)
        WaveBox.Size = UDim2.new(1, 0, 0, 56)
        WaveBox.BackgroundColor3 = Theme.SubBox
        WaveBox.ClipsDescendants = true
        Instance.new("UICorner", WaveBox).CornerRadius = UDim.new(0, 10)
        local wStroke = Instance.new("UIStroke", WaveBox)
        wStroke.Color = Theme.Border
        RegisterElement("SubBoxes", WaveBox)
        RegisterElement("Borders", wStroke)

        local wTitle = Instance.new("TextLabel", WaveBox)
        wTitle.Size = UDim2.new(0.55, 0, 0, 14)
        wTitle.Position = UDim2.new(0, 10, 0, 4)
        wTitle.BackgroundTransparency = 1
        wTitle.Font = Enum.Font.GothamBold
        wTitle.TextSize = 8.5
        wTitle.TextColor3 = Theme.TextMuted
        wTitle.TextXAlignment = Enum.TextXAlignment.Left
        wTitle.Text = "FRAME BUFFER ACTIVITY"

        local wSub = Instance.new("TextLabel", WaveBox)
        wSub.Size = UDim2.new(0.45, -10, 0, 14)
        wSub.Position = UDim2.new(0.55, 0, 0, 4)
        wSub.BackgroundTransparency = 1
        wSub.Font = Enum.Font.GothamBold
        wSub.TextSize = 8.5
        wSub.TextColor3 = Theme.AccentLight
        wSub.TextXAlignment = Enum.TextXAlignment.Right
        wSub.Text = "REALTIME | 60 FPS"
        RegisterElement("Accents", wSub)

        local barBox = Instance.new("Frame", WaveBox)
        barBox.Size = UDim2.new(1, -20, 0, 28)
        barBox.Position = UDim2.new(0, 10, 0, 22)
        barBox.BackgroundTransparency = 1
        barBox.ClipsDescendants = true

        local bLayout = Instance.new("UIListLayout", barBox)
        bLayout.FillDirection = Enum.FillDirection.Horizontal
        bLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        bLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
        bLayout.Padding = UDim.new(0, 3)

        local graphBars = {}
        for i = 1, 22 do
            local b = Instance.new("Frame", barBox)
            b.Size = UDim2.new(0, 6, 0.6, 0)
            b.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            b.BorderSizePixel = 0
            Instance.new("UICorner", b).CornerRadius = UDim.new(1, 0)
            ApplyGradient(b, Theme.Grad1, Theme.Grad2, 90)
            table.insert(graphBars, b)
        end

        local fpsHistory = {}
        for i = 1, 22 do
            fpsHistory[i] = 60
        end

        local currentFPS = 60
        local frameCount = 0
        local lastCheck = tick()
        local startTime = tick()
        local maxObservedFPS = 60

        GlobalConnect(RunService.RenderStepped, function()
            frameCount = frameCount + 1
            local now = tick()
            local elapsed = now - lastCheck
            if elapsed >= 0.18 then
                currentFPS = math.clamp(math.floor((frameCount / elapsed) + 0.5), 1, 360)
                fpsM.Text = string.format("%.1f", currentFPS)
                wSub.Text = "REALTIME | " .. tostring(currentFPS) .. " FPS"
                frameCount = 0
                lastCheck = now

                if currentFPS > maxObservedFPS then
                    maxObservedFPS = math.max(60, currentFPS)
                end

                table.remove(fpsHistory, 1)
                table.insert(fpsHistory, currentFPS)

                for i, bar in ipairs(graphBars) do
                    local sample = fpsHistory[i] or 60
                    local targetHeight = math.clamp(sample / maxObservedFPS, 0.12, 0.98)
                    Tween(bar, 0.16, {Size = UDim2.new(0, 6, targetHeight, 0)}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                end
            end
        end)

        task.spawn(function()
            while task.wait(0.5) do
                if not MainWindow or not MainWindow.Parent then break end
                local elapsed = math.floor(tick() - startTime)
                sessM.Text = string.format("%02d:%02d", math.floor(elapsed / 60), elapsed % 60)
                plM.Text = tostring(#Players:GetPlayers()) .. " / " .. tostring(Players.MaxPlayers)
                pcall(function()
                    local p = math.floor(StatsService.Network.ServerStatsItem["Data Ping"]:GetValue())
                    pingM.Text = tostring(p) .. " ms"
                end)
            end
        end)

        local QuickBox = tabObj:CreateGroupBox("Right", "QUICK INSTANCE CONTROL", nil, BitUI.Icons.Refresh)
        QuickBox:AddActionRow("Reconnect Instance", "Rejoin current place server directly", BitUI.Icons.Refresh, function()
            BitUI:Notify({Title = "TELEPORT", Content = "Reconnecting to server...", Duration = 3})
            TeleportService:Teleport(game.PlaceId, LocalPlayer)
        end)
        QuickBox:AddActionRow("Server Hop", "Relocate to lowest ping active instance", BitUI.Icons.Server, function()
            BitUI:Notify({Title = "SERVER HOP", Content = "Routing to optimal cluster instance...", Duration = 3})
            TeleportService:Teleport(game.PlaceId, LocalPlayer)
        end)
        QuickBox:AddActionRow("Discord Community", "Copy encrypted access link to clipboard", BitUI.Icons.Copy, function()
            WindowObj:ShowDiscordModal("discord.gg/XtWGvQfxaW")
        end)
    end

    function WindowObj:CreateDualColumnSettings(tabObj)
        local ThemeBox = tabObj:CreateGroupBox("Left", "THEMES & ACCENT COLOR", "PALETTE", BitUI.Icons.Palette)

        ThemeBox:AddModeSelector("ACCENT COLOR STYLE", {"Gradient Mode", "Solid Mode"},
            (BitUI.Settings.AccentStyle == "Solid") and "Solid Mode" or "Gradient Mode",
            function(choice)
                BitUI.Settings.AccentStyle = choice:find("Solid") and "Solid" or "Gradient"
                UpdateLiveTheme()
                BitUI:Notify({
                    Title = "ACCENT STYLE CHANGED",
                    Content = "Rendering in " .. BitUI.Settings.AccentStyle .. " accent mode"
                })
                BitUI:AutoSave()
            end
        )

        local tList = {}
        for _, v in pairs(BitUI.Themes) do table.insert(tList, v.Name) end
        table.sort(tList)

        local p1Row, p2Row

        ThemeBox:AddDropdown("READY-MADE THEME PRESET", tList, Theme.Name, function(sel)
            for k, v in pairs(BitUI.Themes) do
                if v.Name == sel then
                    BitUI.Settings.CurrentTheme = k
                    Theme = v
                    UpdateLiveTheme()
                    if p1Row and p1Row.Set then p1Row.Set(Theme.Grad1 or Theme.Accent) end
                    if p2Row and p2Row.Set then p2Row.Set(Theme.Grad2 or Theme.AccentLight) end
                    BitUI:Notify({Title = "THEME CHANGED", Content = "Applied preset: " .. v.Name})
                    BitUI:AutoSave()
                    break
                end
            end
        end)

        ThemeBox:AddColorPalette(function(col1, col2, name)
            BitUI.Settings.CurrentTheme = "Custom"
            BitUI.Settings.CustomColor1 = ColorToHex(col1)
            BitUI.Settings.CustomColor2 = ColorToHex(col2)
            if p1Row and p1Row.Set then p1Row.Set(col1) end
            if p2Row and p2Row.Set then p2Row.Set(col2) end
            BitUI:AutoSave()
        end)

        p1Row = ThemeBox:AddColorPickerRow("PRIMARY ACCENT (COLOR 1)", Theme.Grad1 or Theme.Accent, function(newCol, hex)
            Theme.Accent = newCol
            Theme.Grad1 = newCol
            BitUI.Settings.CurrentTheme = "Custom"
            BitUI.Settings.CustomColor1 = hex
            if BitUI.Settings.AccentStyle == "Solid" then
                Theme.Grad2 = newCol
                Theme.AccentLight = newCol
                BitUI.Settings.CustomColor2 = hex
                if p2Row and p2Row.Set then p2Row.Set(newCol) end
            end
            UpdateLiveTheme()
            BitUI:Notify({Title = "PRIMARY COLOR 1 SET", Content = "Color 1 updated to: " .. hex})
            BitUI:AutoSave()
        end)

        p2Row = ThemeBox:AddColorPickerRow("SECONDARY ACCENT (COLOR 2)", Theme.Grad2 or Theme.AccentLight, function(newCol, hex)
            Theme.Grad2 = newCol
            Theme.AccentLight = newCol
            BitUI.Settings.CurrentTheme = "Custom"
            BitUI.Settings.CustomColor2 = hex
            UpdateLiveTheme()
            BitUI:Notify({Title = "SECONDARY COLOR 2 SET", Content = "Color 2 updated to: " .. hex})
            BitUI:AutoSave()
        end)

        local GlassBox = tabObj:CreateGroupBox("Left", "INTERFACE & WINDOW CONTROLS", nil, BitUI.Icons.Visuals)

        GlassBox:AddModeSelector("CONTROLS ALIGNMENT", {"Left (macOS)", "Right (Windows)"}, BitUI.Settings.ControlsPosition == "Left" and "Left (macOS)" or "Right (Windows)", function(pos)
            local p = pos:find("Left") and "Left" or "Right"
            SetControlsPosition(p)
            BitUI.Settings.ControlsPosition = p
            BitUI:Notify({Title = "LAYOUT CHANGED", Content = "Controls moved to: " .. pos})
            BitUI:AutoSave()
        end)

        GlassBox:AddActionRow("TEST NOTIFICATION", "Send sample Discord-style breakout notification", BitUI.Icons.Bell, function()
            BitUI:Notify({
                Title = "DISCORD STYLE NOTIFICATION",
                Content = "Breakout notification modal verified & active!",
                Duration = 3.5,
                Badge = "VERIFIED",
                BadgeColor = Color3.fromRGB(34, 197, 94),
                Icon = BitUI.Icons.Bell
            })
        end)

        GlassBox:AddActionRow("RESPONSIVE AUTO-SCALE", "Locked for PC (100%) & Auto-Fit for Mobile", BitUI.Icons.Zap, function()
            UpdateResponsiveScale()
            BitUI:Notify({Title = "RESPONSIVE SCALE", Content = "Display scale re-synchronized!", Badge = "SYSTEM"})
        end)

        GlassBox:AddToggle("SHOW FLOATING TOGGLE BUTTON", "Displays draggable Logo Squircle to open/close...", BitUI.Settings.ShowFloatingToggle, function(v)
            BitUI.Settings.ShowFloatingToggle = v
            FloatingSquircle.Visible = v
            BitUI:AutoSave()
        end)

        GlassBox:AddToggle("ACRYLIC GLASS EFFECT", "Enables translucent glowing backdrop...", BitUI.Settings.AcrylicEnabled, function(v)
            BitUI.Settings.AcrylicEnabled = v
            BitUI:AutoSave()
        end)

        GlassBox:AddSlider("WINDOW TRANSPARENCY", 0, 80, math.floor((BitUI.Settings.WindowTransparency or 0) * 100), "%", function(v)
            BitUI.Settings.WindowTransparency = v / 100
            MainWindow.BackgroundTransparency = v / 100
            BitUI:AutoSave()
        end)

        local AudioBox = tabObj:CreateGroupBox("Left", "AUDIO & HAPTICS", nil, BitUI.Icons.Zap)

        AudioBox:AddToggle("UI SOUND EFFECTS", "Toggle interactive Apple iOS Bubble audio on clicks and switches", BitUI.Settings.SoundEnabled, function(v)
            BitUI.Settings.SoundEnabled = v
            if v then PlaySound("ToggleOn") end
            BitUI:AutoSave()
        end)

        AudioBox:AddSlider("SOUND VOLUME", 0, 100, math.floor((BitUI.Settings.SoundVolume or 0.55) * 100), "%", function(v)
            BitUI.Settings.SoundVolume = v / 100
            BitUI:AutoSave()
        end)

        AudioBox:AddActionRow("TEST BUBBLE SOUND", "Play Apple iOS Bubble audio sequence", BitUI.Icons.Bell, function()
            PlaySound("ToggleOn")
            task.delay(0.16, function() PlaySound("Click") end)
            task.delay(0.32, function() PlaySound("Notify") end)
        end)

        local BrandBox = tabObj:CreateGroupBox("Right", "BRANDING & BACKGROUND", nil, BitUI.Icons.Logo)

        BrandBox:AddDropdown("BACKGROUND EFFECT", {
            "Floating Bubbles",
            "Matrix Cyber Rain",
            "Starlight Fireflies",
            "Fire Embers",
            "Snowfall Drift",
            "Subtle Ambient Glow",
            "Off (Clean Minimal)"
        }, BitUI.Settings.BackgroundEffect or "Floating Bubbles", function(sel)
            SetBackgroundEffect(sel)
            BitUI.Settings.BackgroundEffect = sel
            BitUI:Notify({Title = "BACKGROUND EFFECT", Content = "Active mode: " .. sel, Badge = "EFFECT"})
            BitUI:AutoSave()
        end)

        BrandBox:AddInput("CUSTOM LOGO...", "https://... or Decal ID", BitUI.Settings.CustomLogoUrl or "", function(txt)
            if txt and txt ~= "" then
                local res = LoadCustomImage(txt, BitUI.Icons.Logo)
                BrandIcon.Image = res
                flIcon.Image = res
                BitUI.Settings.CustomLogoUrl = txt
                BitUI:AutoSave()
            end
        end)

        BrandBox:AddInput("BACKGROUND...", "https://... or Decal ID", BitUI.Settings.CustomWallpaperId or "", function(txt)
            if txt and txt ~= "" then
                local res = LoadCustomImage(txt, "")
                CustomWallpaper.Image = res
                BitUI.Settings.CustomWallpaperId = txt
                BitUI:AutoSave()
            end
        end)

        BrandBox:AddSlider("BACKGROUND TRANSPARENCY", 0, 100, math.floor((BitUI.Settings.WallpaperTransparency or 0.92) * 100), "%", function(v)
            BitUI.Settings.WallpaperTransparency = v / 100
            CustomWallpaper.ImageTransparency = v / 100
            BitUI:AutoSave()
        end)

        BrandBox:AddSlider("WALLPAPER DIMMING", 0, 100, math.floor((BitUI.Settings.WallpaperDimming or 0.35) * 100), "%", function(v)
            BitUI.Settings.WallpaperDimming = v / 100
            local f = 1 - (v / 100)
            CustomWallpaper.ImageColor3 = Color3.fromRGB(math.floor(255 * f), math.floor(255 * f), math.floor(255 * f))
            BitUI:AutoSave()
        end)

        local ConfigBox = tabObj:CreateGroupBox("Right", "CONFIG & SYSTEM", nil, BitUI.Icons.Settings)

        ConfigBox:AddToggle("REAL-TIME AUTO SAVE", "Automatically saves all configuration changes to disk", BitUI.Settings.AutoSaveEnabled ~= false, function(v)
            BitUI.Settings.AutoSaveEnabled = v
            if v then
                BitUI:SaveConfig()
                BitUI:Notify({Title = "AUTO SAVE ENABLED", Content = "Real-time configuration auto-saving active!", Badge = "CONFIG"})
            else
                BitUI:Notify({Title = "AUTO SAVE PAUSED", Content = "Auto-save disabled. Use manual save button.", Badge = "CONFIG"})
            end
        end)

        ConfigBox:AddModeSelector("KEYBIND MODE", {"Toggle", "Hold", "Always"}, BitUI.Settings.KeybindMode, function(m)
            BitUI.Settings.KeybindMode = m
            BitUI:Notify({Title = "KEYBIND_MODE", Content = "Mode active: " .. m})
            BitUI:AutoSave()
        end)

        local kBtn = Instance.new("TextButton", ConfigBox.Container)
        kBtn.Size = UDim2.new(1, 0, 0, 28)
        kBtn.BackgroundColor3 = Theme.SubBox
        kBtn.Text = "TOGGLE KEY: " .. WindowObj.Keybind.Name
        kBtn.Font = Enum.Font.GothamBold
        kBtn.TextSize = 9.5
        kBtn.TextColor3 = Theme.AccentLight
        Instance.new("UICorner", kBtn).CornerRadius = UDim.new(0, 8)
        local kbStroke = Instance.new("UIStroke", kBtn)
        kbStroke.Color = Theme.Border
        RegisterElement("SubBoxes", kBtn)
        RegisterElement("Borders", kbStroke)
        RegisterElement("Accents", kBtn)

        local listening = false
        kBtn.MouseButton1Click:Connect(function()
            if listening then return end
            listening = true
            kBtn.Text = "PRESS ANY KEY..."
            kBtn.TextColor3 = Theme.TextTitle

            local conn
            conn = UserInputService.InputBegan:Connect(function(inp)
                if inp.UserInputType == Enum.UserInputType.Keyboard then
                    WindowObj.Keybind = inp.KeyCode
                    BitUI.Settings.ToggleKey = inp.KeyCode.Name
                    kBtn.Text = "TOGGLE KEY: " .. inp.KeyCode.Name
                    if KeyPill and KeyPill.Parent then KeyPill.Text = inp.KeyCode.Name end
                    BitUI:Notify({Title = "KEYBIND UPDATED", Content = "Hub bind set to: " .. inp.KeyCode.Name})
                    BitUI:AutoSave()
                    conn:Disconnect()
                    listening = false
                end
            end)
        end)

        ConfigBox:AddActionRow("Save UI Settings", "Manually writes configuration to BitUI_Config.json", BitUI.Icons.Save, function()
            BitUI:SaveConfig()
            BitUI:Notify({Title = "CONFIG SAVED", Content = "Preferences saved to BitUI_Config.json!", Badge = "SAVED", Icon = BitUI.Icons.Save})
        end)

        ConfigBox:AddActionRow("Reset All Settings", "Deletes saved configuration and restores defaults", BitUI.Icons.Refresh, function()
            pcall(function()
                if isfile and delfile and isfile(ConfigFileName) then
                    delfile(ConfigFileName)
                end
            end)
            BitUI:Notify({Title = "RESET DEFAULTS", Content = "Saved config deleted! Reopen UI to apply defaults.", Badge = "RESET"})
        end)

        ConfigBox:AddDangerButton("Unload Script Hub", "Completely unloads UI and disconnects hooks", BitUI.Icons.Skull, function()
            local tw = Tween(MainWindow, 0.22, {Size = UDim2.new(0, 0, 0, 0), Position = UDim2.new(0.5, 0, 0.5, 0)})
            tw.Completed:Connect(function() ScreenGui:Destroy() end)
        end)
    end

    return WindowObj
end

return BitUI
end

local function CreateNexaraCustomUI(ctx)
    ctx.Bit = {}
    ctx = ctx or {}
    local Config = ctx.Config or _G.Nexara_Config or (getgenv and getgenv().Config) or {}
    local ApplyFullbrightNow = ctx.ApplyFullbrightNow
    local RestoreOriginalLighting = ctx.RestoreOriginalLighting
    local ApplyCustomRedStainNow = ctx.ApplyCustomRedStainNow
    local TofCombat = ctx.TofCombat or _G.TofCombat or (getgenv and getgenv().TofCombat) or _G.Nexara_VD_TofCombat or {}
    local AutoParry = ctx.AutoParry or _G.AutoParry or (getgenv and getgenv().AutoParry) or _G.Nexara_VD_AutoParry or {}
    local PumpkinAuras = ctx.PumpkinAuras
    _G.Nexara_IsCapturingKeybind = false

    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer

    local ConfigSys = {
        Folder = "Nexara Studio Config",
        CurrentProfile = "Default",
        AutoloadProfile = "none",
        Restoring = false,
        SaveToken = 0,
        PendingSave = false,
        Defaults = nil,
        SyncHandlers = {},
        KeyedWidgets = {},
    }
    do
        local HttpService = game:GetService("HttpService")
        function ConfigSys.FormatKey(key)
            if not key then return "None" end
            if key == Enum.UserInputType.MouseButton3 or key == "MouseButton3" or key == "MB3" then
                return "MB3"
            end
            if typeof(key) == "EnumItem" then return key.Name end
            return tostring(key)
        end
        function ConfigSys.ResolveKey(rawCode, rawName)
            if typeof(rawCode) == "EnumItem" then return rawCode end
            local n = (type(rawName) == "string") and rawName or (type(rawCode) == "string" and rawCode or nil)
            if not n or n == "" or n == "None" then return nil end
            if n == "MB3" or n == "Middle Click" or n == "MouseButton3" then
                return Enum.UserInputType.MouseButton3
            end
            local ok, res = pcall(function() return Enum.KeyCode[n] end)
            if ok and typeof(res) == "EnumItem" then return res end
            return nil
        end
        local function serializeVal(v)
            local tv = typeof(v)
            if tv == "Color3" then
                return { __type = "Color3", R = v.R, G = v.G, B = v.B }
            elseif tv == "EnumItem" then
                return { __type = "EnumItem", EnumType = tostring(v.EnumType), Name = v.Name }
            elseif tv == "boolean" or tv == "number" or tv == "string" then
                return v
            elseif tv == "table" and v.__type == nil then
                local sub = {}
                for sk, sv in pairs(v) do
                    if type(sk) == "string" or type(sk) == "number" then
                        local ser = serializeVal(sv)
                        if ser ~= nil then sub[sk] = ser end
                    end
                end
                return sub
            end
            return nil
        end
        function ConfigSys.Serialize(tbl)
            local out = {}
            for k, v in pairs(tbl) do
                local ser = serializeVal(v)
                if ser ~= nil then out[k] = ser end
            end
            return out
        end
        function ConfigSys.Deserialize(v)
            if type(v) == "table" and v.__type == "Color3" then
                return Color3.new(tonumber(v.R) or 1, tonumber(v.G) or 1, tonumber(v.B) or 1)
            elseif type(v) == "table" and v.__type == "EnumItem" and v.EnumType and v.Name then
                local enumName = tostring(v.EnumType):gsub("^Enum%.", "")
                local ok, res = pcall(function() return Enum[enumName][v.Name] end)
                if ok and res then return res end
            elseif type(v) == "table" then
                local sub = {}
                for sk, sv in pairs(v) do
                    sub[sk] = ConfigSys.Deserialize(sv)
                end
                return sub
            end
            return v
        end
        function ConfigSys.NormalizeConfig()
            for _, p in ipairs({ "Tof_Aim", "Veil_Aim", "AutoParry_" }) do
                local kc = ConfigSys.ResolveKey(Config[p .. "KeyCode"], Config[p .. "KeyName"])
                Config[p .. "KeyCode"] = kc
                if kc then
                    Config[p .. "KeyName"] = ConfigSys.FormatKey(kc)
                    Config[p .. "KeyType"] = (kc.EnumType == Enum.UserInputType) and "Mouse" or "Keyboard"
                else
                    Config[p .. "KeyName"] = "None"
                    Config[p .. "KeyType"] = "None"
                end
            end
            local mKey = ConfigSys.ResolveKey(Config.MenuToggleKey, type(Config.MenuToggleKey) == "string" and Config.MenuToggleKey or nil)
            Config.MenuToggleKey = mKey or Enum.KeyCode.RightControl
            if Config.NoFog ~= nil or Config.RemoveFog ~= nil then
                local nf = (Config.NoFog == true or Config.RemoveFog == true)
                Config.NoFog = nf
                Config.RemoveFog = nf
            end
            if Config.CustomFOV ~= nil or Config.CustomFOVEnabled ~= nil then
                local cf = (Config.CustomFOVEnabled == true or Config.CustomFOV == true)
                Config.CustomFOV = cf
                Config.CustomFOVEnabled = cf
            end
            if Config.FOVValue ~= nil or Config.FOV ~= nil then
                local fv = Config.FOV or Config.FOVValue or 80
                Config.FOV = fv
                Config.FOVValue = fv
            end
            if Config.ESP_WindowAura ~= nil or Config.ESP_WindowChams ~= nil then
                local wc = (Config.ESP_WindowAura == true or Config.ESP_WindowChams == true)
                Config.ESP_WindowAura = wc
                Config.ESP_WindowChams = wc
            end
            if Config.ESP_SurvivorSkills ~= nil or Config.ESP_SurvivorCooldown ~= nil then
                local sc = (Config.ESP_SurvivorSkills == true or Config.ESP_SurvivorCooldown == true)
                Config.ESP_SurvivorSkills = sc
                Config.ESP_SurvivorCooldown = sc
            end
            local scMode = Config.AutoSkillCheckMode
            if scMode ~= "Random" and scMode ~= "Perfect" and scMode ~= "Normal" then
                Config.AutoSkillCheckMode = "Perfect"
            end
            local avoidD = tonumber(Config.AutoFarm_AvoidDist)
            if not avoidD or avoidD ~= avoidD then
                Config.AutoFarm_AvoidDist = 48
            else
                Config.AutoFarm_AvoidDist = math.clamp(math.floor(avoidD + 0.5), 20, 90)
            end
            if Config.AutoFarm_SmartChase == nil then Config.AutoFarm_SmartChase = true end
            if Config.ServerHop_SameRegion == nil then Config.ServerHop_SameRegion = true end
            if Config.ConfigAutoSaveEnabled == nil then Config.ConfigAutoSaveEnabled = true end
            if Config.AvatarCopy_Enabled == nil then Config.AvatarCopy_Enabled = false end
            if Config.AvatarCopy_Username == nil then Config.AvatarCopy_Username = "" end
            if Config.AvatarCopy_BlurName == nil then Config.AvatarCopy_BlurName = false end
            if type(Config.AvatarCopy_SavedNames) ~= "table" then Config.AvatarCopy_SavedNames = {} end
        end
        function ConfigSys.GetAutoloadPaths()
            local uid = LocalPlayer and tostring(LocalPlayer.UserId) or "0"
            return ConfigSys.Folder .. "/autoload_" .. uid .. ".txt", ConfigSys.Folder .. "/autoload.txt"
        end
        function ConfigSys.SaveProfile(name)
            ConfigSys.PendingSave = false
            ConfigSys.SaveToken = ConfigSys.SaveToken + 1
            local ok = false
            pcall(function()
                if makefolder and isfolder and not isfolder(ConfigSys.Folder) then
                    makefolder(ConfigSys.Folder)
                end
                if writefile then
                    local prof = (name and name ~= "" and name) or ConfigSys.CurrentProfile or "Default"
                    local data = HttpService:JSONEncode(ConfigSys.Serialize(Config))
                    writefile(ConfigSys.Folder .. "/" .. prof .. ".json", data)
                    ok = true
                end
            end)
            return ok
        end
        local function CloneDefaultVal(v)
            if type(v) ~= "table" then return v end
            local out = {}
            for k, item in pairs(v) do
                out[k] = CloneDefaultVal(item)
            end
            return out
        end
        function ConfigSys.CaptureDefaults(onlyNew)
            if type(Config) ~= "table" then return end
            if not ConfigSys.Defaults then ConfigSys.Defaults = {} end
            for k, v in pairs(Config) do
                if not onlyNew or ConfigSys.Defaults[k] == nil then
                    ConfigSys.Defaults[k] = CloneDefaultVal(v)
                end
            end
        end
        function ConfigSys.FlushAutoSave()
            ConfigSys.SaveToken = ConfigSys.SaveToken + 1
            if not ConfigSys.PendingSave then return end
            ConfigSys.PendingSave = false
            if ConfigSys.Restoring or Config.ConfigAutoSaveEnabled == false then return end
            ConfigSys.SaveProfile(ConfigSys.CurrentProfile or "Default")
        end
        function ConfigSys.ScheduleAutoSave()
            if ConfigSys.Restoring or Config.ConfigAutoSaveEnabled == false then return end
            ConfigSys.PendingSave = true
            ConfigSys.SaveToken = ConfigSys.SaveToken + 1
            local tok = ConfigSys.SaveToken
            task.delay(0.15, function()
                if tok ~= ConfigSys.SaveToken or ConfigSys.Restoring or Config.ConfigAutoSaveEnabled == false then return end
                ConfigSys.PendingSave = false
                ConfigSys.SaveProfile(ConfigSys.CurrentProfile or "Default")
            end)
        end
        if type(Config) == "table" and Config.LockGUI == nil then Config.LockGUI = false end
        ConfigSys.CaptureDefaults()
        _G.Nexara_CaptureDefaults = ConfigSys.CaptureDefaults
        _G.Nexara_ScheduleAutoSave = ConfigSys.ScheduleAutoSave
        _G.Nexara_FlushAutoSave = ConfigSys.FlushAutoSave
        _G.Nexara_SafeCfgV2 = true
        function ConfigSys.LoadProfile(name, isStartup)
            local loaded = false
            local prof = (name and name ~= "" and name) or "Default"
            local path = ConfigSys.Folder .. "/" .. prof .. ".json"
            if not (readfile and isfile and isfile(path)) then return false end
            ConfigSys.SaveToken = ConfigSys.SaveToken + 1
            ConfigSys.PendingSave = false
            ConfigSys.Restoring = true
            pcall(function()
                local data = HttpService:JSONDecode(readfile(path))
                if type(data) == "table" then
                    if ConfigSys.Defaults then
                        for k, v in pairs(ConfigSys.Defaults) do
                            Config[k] = CloneDefaultVal(v)
                        end
                    end
                    if not isStartup then
                        Config.SelectedWorldPreset = nil
                    end
                    for k, v in pairs(data) do
                        Config[k] = ConfigSys.Deserialize(v)
                    end
                    ConfigSys.CurrentProfile = prof
                    loaded = true
                end
            end)
            ConfigSys.NormalizeConfig()
            if loaded and not isStartup then
                for _, fn in ipairs(ConfigSys.SyncHandlers) do
                    pcall(fn)
                end
                if ConfigSys.ApplySideEffects then pcall(ConfigSys.ApplySideEffects) end
                if ConfigSys.UpdateStatusLabel then pcall(ConfigSys.UpdateStatusLabel) end
            end
            ConfigSys.Restoring = false
            return loaded
        end
        do
            local B64_CHARS = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
            local B64_INV = {}
            for i = 1, 64 do B64_INV[B64_CHARS:byte(i)] = i - 1 end
            local function b64Encode(s)
                local out = {}
                local n = #s
                local i = 1
                while i <= n do
                    local a = s:byte(i) or 0
                    local b = (i + 1 <= n) and s:byte(i + 1) or nil
                    local c = (i + 2 <= n) and s:byte(i + 2) or nil
                    local triple = bit32.lshift(a, 16) + bit32.lshift(b or 0, 8) + (c or 0)
                    out[#out + 1] = B64_CHARS:sub(bit32.band(bit32.rshift(triple, 18), 63) + 1, bit32.band(bit32.rshift(triple, 18), 63) + 1)
                    out[#out + 1] = B64_CHARS:sub(bit32.band(bit32.rshift(triple, 12), 63) + 1, bit32.band(bit32.rshift(triple, 12), 63) + 1)
                    out[#out + 1] = b and B64_CHARS:sub(bit32.band(bit32.rshift(triple, 6), 63) + 1, bit32.band(bit32.rshift(triple, 6), 63) + 1) or "="
                    out[#out + 1] = c and B64_CHARS:sub(bit32.band(triple, 63) + 1, bit32.band(triple, 63) + 1) or "="
                    i = i + 3
                end
                return table.concat(out)
            end
            local function b64Decode(s)
                local out = {}
                local n = #s
                local i = 1
                while i <= n do
                    local c1 = B64_INV[s:byte(i)]
                    local c2 = B64_INV[s:byte(i + 1)]
                    if not c1 or not c2 then return nil end
                    local b3 = s:byte(i + 2)
                    local b4 = s:byte(i + 3)
                    local c3 = (b3 and b3 ~= 61) and B64_INV[b3] or nil
                    local c4 = (b4 and b4 ~= 61) and B64_INV[b4] or nil
                    local triple = bit32.lshift(c1, 18) + bit32.lshift(c2, 12) + bit32.lshift(c3 or 0, 6) + (c4 or 0)
                    out[#out + 1] = string.char(bit32.band(bit32.rshift(triple, 16), 255))
                    if c3 then out[#out + 1] = string.char(bit32.band(bit32.rshift(triple, 8), 255)) end
                    if c4 then out[#out + 1] = string.char(bit32.band(triple, 255)) end
                    i = i + 4
                end
                return table.concat(out)
            end
            local function checksum4(s)
                local h = 21661
                for i = 1, #s do
                    h = (h * 33 + s:byte(i)) % 65536
                end
                return string.format("%04X", h)
            end
            local SHARE_PRIVATE_KEYS = {
                AvatarCopy_Enabled = true, AvatarCopy_Username = true, AvatarCopy_BlurName = true, AvatarCopy_SavedNames = true,
                StreamerMode = true, PlatformMode = true, LockGUI = true, MinimizeUIOnStart = true,
                ConfigAutoSaveEnabled = true, AutoloadMode = true, UI_Language = true,
            }
            local function shareValEqual(a, b)
                local ta, tb = typeof(a), typeof(b)
                if ta ~= tb then return false end
                if ta == "Color3" then
                    return math.abs(a.R - b.R) < 0.004 and math.abs(a.G - b.G) < 0.004 and math.abs(a.B - b.B) < 0.004
                elseif ta == "EnumItem" then
                    return a == b
                elseif ta == "table" then
                    local ca, cb = 0, 0
                    for k, v in pairs(a) do ca = ca + 1; if not shareValEqual(v, b[k]) then return false end end
                    for _ in pairs(b) do cb = cb + 1 end
                    return ca == cb
                end
                return a == b
            end
            local function compactVal(v)
                local tv = typeof(v)
                if tv == "Color3" then
                    return string.format("#%02X%02X%02X", math.clamp(math.floor(v.R * 255 + 0.5), 0, 255), math.clamp(math.floor(v.G * 255 + 0.5), 0, 255), math.clamp(math.floor(v.B * 255 + 0.5), 0, 255))
                elseif tv == "EnumItem" then
                    return "@" .. tostring(v.EnumType):gsub("^Enum%.", "") .. "." .. v.Name
                elseif tv == "table" then
                    local out = {}
                    for k, item in pairs(v) do out[k] = compactVal(item) end
                    return out
                elseif tv == "boolean" or tv == "number" or tv == "string" then
                    return v
                end
                return nil
            end
            local function expandVal(v, defVal)
                local tv = type(v)
                if tv == "string" then
                    local r, g, b = v:match("^#([0-9A-Fa-f][0-9A-Fa-f])([0-9A-Fa-f][0-9A-Fa-f])([0-9A-Fa-f][0-9A-Fa-f])$")
                    if r and g and b then
                        return Color3.fromRGB(tonumber(r, 16), tonumber(g, 16), tonumber(b, 16))
                    end
                    local eType, eName = v:match("^@([%w_]+)%.([%w_]+)$")
                    if eType and eName then
                        local okE, resE = pcall(function() return Enum[eType][eName] end)
                        if okE and resE then return resE end
                        return defVal
                    end
                    return v
                elseif tv == "table" then
                    local out = {}
                    for k, item in pairs(v) do out[k] = expandVal(item, type(defVal) == "table" and defVal[k] or nil) end
                    return out
                end
                return v
            end
            function ConfigSys.GetProfileList()
                local list = { "Default" }
                pcall(function()
                    if listfiles and isfolder and isfolder(ConfigSys.Folder) then
                        for _, path in ipairs(listfiles(ConfigSys.Folder)) do
                            local name = path:match("([^/\\]+)%.json$")
                            if name and not table.find(list, name) then
                                table.insert(list, name)
                            end
                        end
                    end
                end)
                table.sort(list, function(a, b)
                    if a == "Default" then return true end
                    if b == "Default" then return false end
                    return a:lower() < b:lower()
                end)
                return list
            end
            local B62 = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"
            local function keyHash3(k)
                local h = 5381
                for i = 1, #k do h = (h * 33 + k:byte(i)) % 238328 end
                local c1 = (h % 62) + 1; h = math.floor(h / 62)
                local c2 = (h % 62) + 1; h = math.floor(h / 62)
                local c3 = (h % 62) + 1
                return B62:sub(c3, c3) .. B62:sub(c2, c2) .. B62:sub(c1, c1)
            end
            local function buildKeyMaps(defs)
                local k2h, h2k, sorted = {}, {}, {}
                for k in pairs(defs) do
                    if type(k) == "string" and not SHARE_PRIVATE_KEYS[k] then sorted[#sorted + 1] = k end
                end
                table.sort(sorted)
                for _, k in ipairs(sorted) do
                    local tag = keyHash3(k)
                    if h2k[tag] then
                        k2h[k] = k
                        h2k[k] = k
                    else
                        k2h[k] = tag
                        h2k[tag] = k
                    end
                end
                return k2h, h2k
            end
            local function encodeCompactVal(v)
                local tv = typeof(v)
                if tv == "boolean" then return v and "T" or "F"
                elseif tv == "number" then
                    local s = string.format("%.3f", v):gsub("0+$", ""):gsub("%.$", "")
                    return "n" .. s
                elseif tv == "Color3" then
                    return string.format("c%02X%02X%02X", math.clamp(math.floor(v.R * 255 + 0.5), 0, 255), math.clamp(math.floor(v.G * 255 + 0.5), 0, 255), math.clamp(math.floor(v.B * 255 + 0.5), 0, 255))
                elseif tv == "EnumItem" then
                    return "e" .. tostring(v.EnumType):gsub("^Enum%.", "") .. "." .. v.Name
                elseif tv == "string" then
                    return "s" .. tostring(#v) .. ":" .. v
                elseif tv == "table" then
                    local okJ, js = pcall(HttpService.JSONEncode, HttpService, compactVal(v))
                    if okJ and type(js) == "string" then return "j" .. tostring(#js) .. ":" .. js end
                end
                return nil
            end
            function ConfigSys.ExportShareCode(profileName)
                local srcCfg = Config
                local prof = (profileName and profileName ~= "" and profileName) or ConfigSys.CurrentProfile or "Default"
                if prof ~= (ConfigSys.CurrentProfile or "Default") then
                    local pth = ConfigSys.Folder .. "/" .. prof .. ".json"
                    if readfile and isfile and isfile(pth) then
                        local okR, raw = pcall(function() return HttpService:JSONDecode(readfile(pth)) end)
                        if okR and type(raw) == "table" then
                            local tmp = {}
                            if ConfigSys.Defaults then
                                for k, v in pairs(ConfigSys.Defaults) do tmp[k] = CloneDefaultVal(v) end
                            end
                            for k, v in pairs(raw) do tmp[k] = ConfigSys.Deserialize(v) end
                            srcCfg = tmp
                        end
                    end
                end
                local defs = ConfigSys.Defaults or {}
                local k2h = buildKeyMaps(defs)
                local parts = {}
                for k, v in pairs(srcCfg) do
                    if type(k) == "string" and not SHARE_PRIVATE_KEYS[k] and defs[k] ~= nil then
                        if not shareValEqual(v, defs[k]) then
                            local ev = encodeCompactVal(v)
                            if ev then parts[#parts + 1] = (k2h[k] or k) .. "=" .. ev end
                        end
                    end
                end
                local rawStream = table.concat(parts, ";")
                local b64 = b64Encode(rawStream)
                return "NX2:" .. checksum4(b64) .. ":" .. b64, nil
            end
            function ConfigSys.ImportShareCode(rawStr, targetName)
                if type(rawStr) ~= "string" then return false, "Empty share code" end
                local cleaned = rawStr:gsub("%s+", "")
                local ver, chk, b64 = cleaned:match("^(NX[12]):([0-9A-Fa-f][0-9A-Fa-f][0-9A-Fa-f][0-9A-Fa-f]):([A-Za-z0-9+/=]+)$")
                if not ver or not chk or not b64 then
                    return false, "Invalid code format (expect NX2:...)"
                end
                if chk:upper() ~= checksum4(b64) then
                    return false, "Incomplete or corrupted code"
                end
                local decoded = b64Decode(b64)
                if not decoded then return false, "Corrupted base64 payload" end
                local defs = ConfigSys.Defaults or {}
                local merged = {}
                for k, v in pairs(defs) do
                    if SHARE_PRIVATE_KEYS[k] and Config[k] ~= nil then
                        merged[k] = CloneDefaultVal(Config[k])
                    else
                        merged[k] = CloneDefaultVal(v)
                    end
                end
                if ver == "NX1" then
                    local okD, delta = pcall(HttpService.JSONDecode, HttpService, decoded)
                    if not okD or type(delta) ~= "table" then return false, "Invalid config payload" end
                    for k, v in pairs(delta) do
                        if type(k) == "string" and not SHARE_PRIVATE_KEYS[k] and defs[k] ~= nil then
                            local expVal = expandVal(v, defs[k])
                            if typeof(expVal) == typeof(defs[k]) then merged[k] = expVal end
                        end
                    end
                else
                    local _, h2k = buildKeyMaps(defs)
                    local pos, len = 1, #decoded
                    while pos <= len do
                        local eq = decoded:find("=", pos, true)
                        if not eq then break end
                        local tag = decoded:sub(pos, eq - 1)
                        local realK = h2k[tag] or (defs[tag] ~= nil and tag or nil)
                        local kind = decoded:sub(eq + 1, eq + 1)
                        local val, nextPos = nil, nil
                        if kind == "T" or kind == "F" then
                            val = (kind == "T")
                            nextPos = eq + 3
                        elseif kind == "s" or kind == "j" then
                            local col = decoded:find(":", eq + 2, true)
                            if not col then break end
                            local slen = tonumber(decoded:sub(eq + 2, col - 1)) or 0
                            local body = decoded:sub(col + 1, col + slen)
                            nextPos = col + slen + 2
                            if kind == "s" then
                                val = body
                            else
                                local okJ, jt = pcall(HttpService.JSONDecode, HttpService, body)
                                if okJ and type(jt) == "table" then val = expandVal(jt, realK and defs[realK] or nil) end
                            end
                        else
                            local semi = decoded:find(";", eq + 2, true)
                            local body = decoded:sub(eq + 2, semi and (semi - 1) or len)
                            nextPos = semi and (semi + 1) or (len + 1)
                            if kind == "n" then
                                val = tonumber(body)
                            elseif kind == "c" then
                                local r, g, b = body:match("^([0-9A-Fa-f][0-9A-Fa-f])([0-9A-Fa-f][0-9A-Fa-f])([0-9A-Fa-f][0-9A-Fa-f])$")
                                if r and g and b then val = Color3.fromRGB(tonumber(r, 16), tonumber(g, 16), tonumber(b, 16)) end
                            elseif kind == "e" then
                                local eType, eName = body:match("^([%w_]+)%.([%w_]+)$")
                                if eType and eName then
                                    local okE, resE = pcall(function() return Enum[eType][eName] end)
                                    if okE and resE then val = resE end
                                end
                            end
                        end
                        if realK and not SHARE_PRIVATE_KEYS[realK] and defs[realK] ~= nil and val ~= nil and typeof(val) == typeof(defs[realK]) then
                            merged[realK] = val
                        end
                        pos = nextPos or (len + 1)
                    end
                end
                local prof = tostring(targetName or ""):gsub("[^%w%-%_%s]", ""):gsub("^%s+", ""):gsub("%s+$", "")
                if prof == "" then
                    local existing = ConfigSys.GetProfileList()
                    local idx = 1
                    while table.find(existing, "Shared_" .. tostring(idx)) do idx = idx + 1 end
                    prof = "Shared_" .. tostring(idx)
                end
                local okW = false
                pcall(function()
                    if makefolder and isfolder and not isfolder(ConfigSys.Folder) then
                        makefolder(ConfigSys.Folder)
                    end
                    if writefile then
                        writefile(ConfigSys.Folder .. "/" .. prof .. ".json", HttpService:JSONEncode(ConfigSys.Serialize(merged)))
                        okW = true
                    end
                end)
                if not okW then return false, "Could not save imported file" end
                ConfigSys.LoadProfile(prof, false)
                if ConfigSys.OnProfilesChanged then pcall(ConfigSys.OnProfilesChanged) end
                if Theme and Theme.RefreshTopConfigUI then pcall(Theme.RefreshTopConfigUI) end
                return true, prof
            end
            _G.Nexara_ExportShareCode = ConfigSys.ExportShareCode
            _G.Nexara_ImportShareCode = ConfigSys.ImportShareCode
            _G.Nexara_ShareCfgV1 = true
        end
        pcall(function()
            if makefolder and isfolder and not isfolder(ConfigSys.Folder) then
                makefolder(ConfigSys.Folder)
            end
            local accPath, globalPath = ConfigSys.GetAutoloadPaths()
            local autoName, autoMode
            if isfile and isfile(accPath) then
                autoName = readfile(accPath)
                autoMode = "Current account only"
            elseif isfile and isfile(globalPath) then
                autoName = readfile(globalPath)
                autoMode = "All accounts"
            end
            local explicitNone = false
            if autoName then
                autoName = autoName:gsub("^%s+", ""):gsub("%s+$", "")
                if autoName == "none" then
                    explicitNone = true
                elseif autoName ~= "" then
                    ConfigSys.AutoloadProfile = autoName
                    if autoMode then Config.AutoloadMode = autoMode end
                    ConfigSys.LoadProfile(autoName, true)
                    if autoMode then Config.AutoloadMode = autoMode end
                    return
                end
            end
            if not explicitNone and isfile and readfile and isfile(ConfigSys.Folder .. "/Default.json") then
                local okDef, defData = pcall(function()
                    return HttpService:JSONDecode(readfile(ConfigSys.Folder .. "/Default.json"))
                end)
                if okDef and type(defData) == "table" and defData.ConfigAutoSaveEnabled ~= false then
                    ConfigSys.LoadProfile("Default", true)
                end
            end
        end)
    end

    local function ApplyNexaraNameBlur(guiObj, enabled)
        if not guiObj then return end
        local isTextObj = false
        pcall(function()
            isTextObj = guiObj:IsA("TextLabel") or guiObj:IsA("TextBox") or guiObj:IsA("TextButton")
        end)
        if not isTextObj then return end
        local txt = tostring(guiObj.Text or "")
        local shouldBlur = (enabled == true) and (txt ~= "") and (txt ~= "None")
        if shouldBlur then
            if guiObj:GetAttribute("Nexara_OrigTextTrans") == nil then
                guiObj:SetAttribute("Nexara_OrigTextTrans", guiObj.TextTransparency)
            end
            if guiObj:GetAttribute("Nexara_OrigStrokeTrans") == nil then
                guiObj:SetAttribute("Nexara_OrigStrokeTrans", guiObj.TextStrokeTransparency)
            end
            guiObj.TextTransparency = 1
            guiObj.TextStrokeTransparency = 1
            local blurFrame = guiObj:FindFirstChild("Nexara_NameBlur")
            local tSize = tonumber(guiObj.TextSize) or 12
            local charCount = math.clamp(#txt, 4, 20)
            local tbW = 0
            pcall(function()
                if guiObj.TextBounds and guiObj.TextBounds.X > 4 then
                    tbW = guiObj.TextBounds.X
                end
            end)
            local estW = math.floor(charCount * math.max(6.2, tSize * 0.54))
            local w = math.clamp((tbW > 0 and math.ceil(tbW) or estW), 44, 160)
            local h = math.clamp(math.floor(tSize + 4), 12, 20)
            if not blurFrame then
                blurFrame = Instance.new("Frame")
                blurFrame.Name = "Nexara_NameBlur"
                blurFrame.BackgroundTransparency = 1
                blurFrame.BorderSizePixel = 0
                local blurCol = Color3.fromRGB(220, 225, 235)
                local outerHalo = Instance.new("Frame")
                outerHalo.Name = "OuterHalo"
                outerHalo.Size = UDim2.new(1, 16, 1, 10)
                outerHalo.Position = UDim2.fromOffset(-8, -5)
                outerHalo.BackgroundColor3 = blurCol
                outerHalo.BackgroundTransparency = 0.85
                outerHalo.BorderSizePixel = 0
                outerHalo.Parent = blurFrame
                local ohCorner = Instance.new("UICorner")
                ohCorner.CornerRadius = UDim.new(1, 0)
                ohCorner.Parent = outerHalo
                local ohGrad = Instance.new("UIGradient")
                ohGrad.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(0.14, 0.2),
                    NumberSequenceKeypoint.new(0.86, 0.2),
                    NumberSequenceKeypoint.new(1, 1),
                })
                ohGrad.Parent = outerHalo
                local midHalo = Instance.new("Frame")
                midHalo.Name = "MidHalo"
                midHalo.Size = UDim2.new(1, 8, 1, 6)
                midHalo.Position = UDim2.fromOffset(-4, -3)
                midHalo.BackgroundColor3 = blurCol
                midHalo.BackgroundTransparency = 0.70
                midHalo.BorderSizePixel = 0
                midHalo.Parent = blurFrame
                local mhCorner = Instance.new("UICorner")
                mhCorner.CornerRadius = UDim.new(1, 0)
                mhCorner.Parent = midHalo
                local mhGrad = Instance.new("UIGradient")
                mhGrad.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(0.10, 0.1),
                    NumberSequenceKeypoint.new(0.90, 0.1),
                    NumberSequenceKeypoint.new(1, 1),
                })
                mhGrad.Parent = midHalo
                local coreBar = Instance.new("Frame")
                coreBar.Name = "CoreBar"
                coreBar.Size = UDim2.new(1, 0, 0.76, 0)
                coreBar.Position = UDim2.new(0, 0, 0.12, 0)
                coreBar.BackgroundColor3 = blurCol
                coreBar.BackgroundTransparency = 0.48
                coreBar.BorderSizePixel = 0
                coreBar.Parent = blurFrame
                local cbCorner = Instance.new("UICorner")
                cbCorner.CornerRadius = UDim.new(1, 0)
                cbCorner.Parent = coreBar
                local cbGrad = Instance.new("UIGradient")
                cbGrad.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.9),
                    NumberSequenceKeypoint.new(0.08, 0),
                    NumberSequenceKeypoint.new(0.48, 0.18),
                    NumberSequenceKeypoint.new(0.76, 0),
                    NumberSequenceKeypoint.new(0.92, 0.12),
                    NumberSequenceKeypoint.new(1, 0.9),
                })
                cbGrad.Parent = coreBar
                for idx, spec in ipairs({
                    { Name = "Blob1", Pos = UDim2.new(0.05, 0, 0.2, 0), Size = UDim2.new(0.32, 0, 0.6, 0) },
                    { Name = "Blob2", Pos = UDim2.new(0.36, 0, 0.18, 0), Size = UDim2.new(0.34, 0, 0.64, 0) },
                    { Name = "Blob3", Pos = UDim2.new(0.69, 0, 0.22, 0), Size = UDim2.new(0.25, 0, 0.56, 0) },
                }) do
                    local blob = Instance.new("Frame")
                    blob.Name = spec.Name
                    blob.Position = spec.Pos
                    blob.Size = spec.Size
                    blob.BackgroundColor3 = blurCol
                    blob.BackgroundTransparency = 0.36
                    blob.BorderSizePixel = 0
                    blob.Parent = blurFrame
                    local bCorner = Instance.new("UICorner")
                    bCorner.CornerRadius = UDim.new(1, 0)
                    bCorner.Parent = blob
                end
                blurFrame.Parent = guiObj
            end
            if guiObj.TextXAlignment == Enum.TextXAlignment.Left then
                blurFrame.AnchorPoint = Vector2.new(0, 0.5)
                blurFrame.Position = UDim2.new(0, 2, 0.5, 0)
            elseif guiObj.TextXAlignment == Enum.TextXAlignment.Right then
                blurFrame.AnchorPoint = Vector2.new(1, 0.5)
                blurFrame.Position = UDim2.new(1, -2, 0.5, 0)
            else
                blurFrame.AnchorPoint = Vector2.new(0.5, 0.5)
                blurFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
            end
            blurFrame.Size = UDim2.fromOffset(w, h)
            blurFrame.ZIndex = (guiObj.ZIndex or 1) + 2
            blurFrame.Visible = true
        else
            local blurFrame = guiObj:FindFirstChild("Nexara_NameBlur")
            if blurFrame then
                blurFrame.Visible = false
            end
            local origT = guiObj:GetAttribute("Nexara_OrigTextTrans")
            if origT ~= nil then
                guiObj.TextTransparency = origT
                guiObj:SetAttribute("Nexara_OrigTextTrans", nil)
            end
            local origS = guiObj:GetAttribute("Nexara_OrigStrokeTrans")
            if origS ~= nil then
                guiObj.TextStrokeTransparency = origS
                guiObj:SetAttribute("Nexara_OrigStrokeTrans", nil)
            end
        end
    end
    _G.Nexara_ApplyNameBlur = ApplyNexaraNameBlur

    local UserInputService = game:GetService("UserInputService")
    local TweenService = game:GetService("TweenService")
    local RunService = game:GetService("RunService")
    local CoreGui = game:GetService("CoreGui")

    local function EnsureCap()
        if _G.Nexara_SafeExecMode then return end
        pcall(function()
            local g = (type(getgenv) == "function" and getgenv()) or _G
            if setthreadidentity then
                setthreadidentity(8)
            elseif g and g.syn and g.syn.set_thread_identity then
                g.syn.set_thread_identity(8)
            elseif setidentity then
                setidentity(8)
            end
        end)
    end
    EnsureCap()

    _G._Nexara_UI_InputConns = _G._Nexara_UI_InputConns or {}
    local UI_Connections = {}
    local function ConnectUI(event, fn)
        local conn = event:Connect(function(...)
            EnsureCap()
            return fn(...)
        end)
        table.insert(UI_Connections, conn)
        table.insert(_G._Nexara_UI_InputConns, conn)
        return conn
    end

    pcall(function()
        if _G.Nexara_CustomUI_Cleanup then
            local oldClean = _G.Nexara_CustomUI_Cleanup
            _G.Nexara_CustomUI_Cleanup = nil
            oldClean()
        elseif _G._Nexara_UI_InputConns then
            for _, c in ipairs(_G._Nexara_UI_InputConns) do
                pcall(function() c:Disconnect() end)
            end
            table.clear(_G._Nexara_UI_InputConns)
        end
        local parent = (gethui and gethui()) or CoreGui or (LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui"))
        if parent then
            local old = parent:FindFirstChild("Nexara_CustomUI_Screen")
            if old then old:Destroy() end
        end
    end)

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "Nexara_CustomUI_Screen"
    ScreenGui.AutoLocalize = false
    ScreenGui.ResetOnSpawn = false
    ScreenGui.DisplayOrder = 999999
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    pcall(function() ScreenGui.ScreenInsets = Enum.ScreenInsets.None end)
    pcall(function()
        if gethui then ScreenGui.Parent = gethui()
        elseif syn and syn.protect_gui then syn.protect_gui(ScreenGui); ScreenGui.Parent = CoreGui
        elseif CoreGui then ScreenGui.Parent = CoreGui
        else ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end
    end)

    local Theme = {
        Background = Color3.fromRGB(18, 18, 22),
        Sidebar = Color3.fromRGB(13, 13, 17),
        Card = Color3.fromRGB(24, 24, 30),
        CardStroke = Color3.fromRGB(36, 36, 44),
        FlyoutBg = Color3.fromRGB(22, 22, 28),
        FlyoutStroke = Color3.fromRGB(48, 48, 60),
        Accent = Color3.fromRGB(124, 92, 252),
        AccentHover = Color3.fromRGB(145, 115, 255),
        Text = Color3.fromRGB(245, 245, 250),
        TextDim = Color3.fromRGB(160, 160, 175),
        TextMuted = Color3.fromRGB(95, 95, 110),
        Input = Color3.fromRGB(28, 28, 36),
        Track = Color3.fromRGB(36, 36, 46),
        Success = Color3.fromRGB(75, 220, 130),
        Font = "Gotham",
        _fontOptions = {
            "Gotham",
            "BuilderSans",
            "Ubuntu",
            "Nunito",
            "Jura",
            "Roboto",
            "RobotoMono",
            "Code",
            "SourceSans",
            "Arimo",
            "TitilliumWeb",
            "Sarpanch",
            "Michroma",
            "Oswald",
            "FredokaOne",
        },
        _fontCache = {},
        _dropdownPopups = {},
        _accentTargets = {},
        _accentHooks = {},
    }
    do
        local function getFontFaces(fontName)
            local key = tostring(fontName or "Gotham")
            if Theme._fontCache[key] then
                return Theme._fontCache[key], key
            end
            local okEnum, enumItem = pcall(function() return Enum.Font[key] end)
            if not okEnum or typeof(enumItem) ~= "EnumItem" then
                key = "Gotham"
                enumItem = Enum.Font.Gotham
                if Theme._fontCache[key] then
                    return Theme._fontCache[key], key
                end
            end
            local okFam, baseFont = pcall(function() return Font.fromEnum(enumItem) end)
            local family = (okFam and baseFont and baseFont.Family) or Font.fromEnum(Enum.Font.Gotham).Family
            local pack = {
                Regular = Font.new(family, Enum.FontWeight.Regular),
                Medium = Font.new(family, Enum.FontWeight.Medium),
                Bold = Font.new(family, Enum.FontWeight.Bold),
            }
            Theme._fontCache[key] = pack
            return pack, key
        end

        local function readWeightName(inst)
            local attr = inst:GetAttribute("NexaraFontWeight")
            if attr == "Regular" or attr == "Medium" or attr == "Bold" then
                return attr
            end
            local wName = "Regular"
            pcall(function()
                local w = inst.FontFace.Weight
                if w == Enum.FontWeight.Bold or w == Enum.FontWeight.ExtraBold or w == Enum.FontWeight.Heavy then
                    wName = "Bold"
                elseif w == Enum.FontWeight.Medium or w == Enum.FontWeight.SemiBold then
                    wName = "Medium"
                end
            end)
            inst:SetAttribute("NexaraFontWeight", wName)
            return wName
        end

        function Theme.ApplyFontToObject(inst)
            if typeof(inst) ~= "Instance" then return end
            if not (inst:IsA("TextLabel") or inst:IsA("TextButton") or inst:IsA("TextBox")) then return end
            if inst:GetAttribute("NexaraFontIgnore") then return end
            local wName = readWeightName(inst)
            local faces = getFontFaces(Theme.Font)
            pcall(function()
                inst.FontFace = faces[wName] or faces.Regular
            end)
        end

        function Theme.SetTextWeight(inst, weightName)
            if typeof(inst) ~= "Instance" then return end
            local wName = (weightName == "Bold" or weightName == "Medium") and weightName or "Regular"
            inst:SetAttribute("NexaraFontWeight", wName)
            local faces = getFontFaces(Theme.Font)
            pcall(function()
                inst.FontFace = faces[wName] or faces.Regular
            end)
        end

        local fontContainers = {}
        local hookedFontContainers = {}
        local externalFontTargets = {
            Nexara_ChamsContainer = true,
            Nexara_TopKillerSkillGui = true,
            Nexara_MaskAlertGui = true,
            Nexara_BlindProgressGui = true,
        }

        local function hookFontContainer(container)
            if typeof(container) ~= "Instance" or hookedFontContainers[container] then return end
            hookedFontContainers[container] = true
            table.insert(fontContainers, container)
            for _, d in ipairs(container:GetDescendants()) do
                Theme.ApplyFontToObject(d)
            end
            ConnectUI(container.DescendantAdded, function(inst)
                if not (inst:IsA("TextLabel") or inst:IsA("TextButton") or inst:IsA("TextBox")) then return end
                if inst:GetAttribute("NexaraFontIgnore") then return end
                Theme.ApplyFontToObject(inst)
                task.defer(function()
                    if not inst or not inst.Parent or inst:GetAttribute("NexaraFontIgnore") then return end
                    local faces = getFontFaces(Theme.Font)
                    local curFam = ""
                    pcall(function() curFam = inst.FontFace.Family end)
                    if curFam ~= faces.Regular.Family then
                        inst:SetAttribute("NexaraFontWeight", nil)
                        Theme.ApplyFontToObject(inst)
                    end
                end)
            end)
        end
        Theme.SyncFontContainer = hookFontContainer

        function Theme.ApplyFont(fontName)
            local _, validName = getFontFaces(fontName)
            Theme.Font = validName
            for i = #fontContainers, 1, -1 do
                local c = fontContainers[i]
                if c and c.Parent then
                    for _, d in ipairs(c:GetDescendants()) do
                        Theme.ApplyFontToObject(d)
                    end
                else
                    hookedFontContainers[c] = nil
                    table.remove(fontContainers, i)
                end
            end
        end

        hookFontContainer(ScreenGui)
        if ScreenGui.Parent then
            for _, ch in ipairs(ScreenGui.Parent:GetChildren()) do
                if ch ~= ScreenGui and externalFontTargets[ch.Name] then
                    hookFontContainer(ch)
                end
            end
            ConnectUI(ScreenGui.Parent.ChildAdded, function(ch)
                if ch ~= ScreenGui and externalFontTargets[ch.Name] then
                    hookFontContainer(ch)
                end
            end)
        end

        function Theme.CloseAllDropdownPopups(exceptPopup)
            for i = #Theme._dropdownPopups, 1, -1 do
                local entry = Theme._dropdownPopups[i]
                if not entry or not entry.popup or not entry.popup.Parent then
                    table.remove(Theme._dropdownPopups, i)
                elseif entry.popup ~= exceptPopup and entry.isOpen() then
                    pcall(entry.close)
                end
            end
        end

        function Theme.HasOpenDropdownPopup()
            for _, entry in ipairs(Theme._dropdownPopups) do
                if entry.popup and entry.popup.Parent and entry.isOpen() then
                    return true
                end
            end
            return false
        end

        function Theme.IsPosInsideOpenDropdownPopup(pos)
            local function hit(gui)
                if typeof(gui) ~= "Instance" or not gui.Parent or not gui.Visible then return false end
                local ap, as = gui.AbsolutePosition, gui.AbsoluteSize
                return pos.X >= ap.X and pos.X <= ap.X + as.X and pos.Y >= ap.Y and pos.Y <= ap.Y + as.Y
            end
            for _, entry in ipairs(Theme._dropdownPopups) do
                if entry.popup and entry.popup.Parent and entry.isOpen() then
                    if hit(entry.popup) or hit(entry.button) then
                        return true
                    end
                end
            end
            return false
        end

        function Theme.RegisterAccent(obj, prop)
            if typeof(obj) ~= "Instance" or type(prop) ~= "string" then return end
            pcall(function() obj[prop] = Theme.Accent end)
            table.insert(Theme._accentTargets, { obj = obj, prop = prop })
        end
        function Theme.HookAccent(fn)
            if type(fn) ~= "function" then return end
            table.insert(Theme._accentHooks, fn)
        end
        function Theme.ApplyAccent(col)
            if typeof(col) ~= "Color3" then return end
            Theme.Accent = col
            Theme.AccentHover = col:Lerp(Color3.new(1, 1, 1), 0.18)
            for i = #Theme._accentTargets, 1, -1 do
                local t = Theme._accentTargets[i]
                if t.obj and t.obj.Parent then
                    pcall(function() t.obj[t.prop] = col end)
                else
                    table.remove(Theme._accentTargets, i)
                end
            end
            for _, fn in ipairs(Theme._accentHooks) do
                pcall(fn, col)
            end
            if ctx.UpdateKeybindsHUD then pcall(ctx.UpdateKeybindsHUD) end
        end
    end
    if type(Config.UI_Font) == "string" and Config.UI_Font ~= "" then
        Theme.ApplyFont(Config.UI_Font)
    end
    if typeof(Config.UI_AccentColor) == "Color3" then
        Theme.Accent = Config.UI_AccentColor
        Theme.AccentHover = Config.UI_AccentColor:Lerp(Color3.new(1, 1, 1), 0.18)
    end

    -- Use plain Frame on Mobile to avoid expensive offscreen CanvasGroup re-rasterization hitches over 3,000+ UI descendants.
    local MainFrame = Instance.new(((_G.Nexara_IsMobileDevice and _G.Nexara_IsMobileDevice() == true)
        or (UserInputService.TouchEnabled and (not UserInputService.KeyboardEnabled or not UserInputService.MouseEnabled))) and "Frame" or "CanvasGroup")
    Theme._mainIsCanvas = MainFrame:IsA("CanvasGroup")
    MainFrame.Name = "MainFrame"
    MainFrame.Size = UDim2.fromOffset(900, 560)
    MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
    MainFrame.BackgroundColor3 = Theme.Background
    MainFrame.BorderSizePixel = 0
    MainFrame.Active = true
    if Theme._mainIsCanvas then
        MainFrame.GroupTransparency = 0
    else
        MainFrame.ClipsDescendants = true
    end
    ctx.Bit.Hidden = Instance.new("ScreenGui")
    ctx.Bit.Hidden.Name = "Nexara_HiddenHost"
    ctx.Bit.Hidden.ResetOnSpawn = false
    ctx.Bit.Hidden.Enabled = false
    ctx.Bit.Hidden.Parent = ScreenGui.Parent
    MainFrame.Parent = ctx.Bit.Hidden

    local MainCorner = Instance.new("UICorner")
    MainCorner.CornerRadius = UDim.new(0, 10)
    MainCorner.Parent = MainFrame

    local MainStroke = Instance.new("UIStroke")
    MainStroke.Color = Theme.CardStroke
    MainStroke.Thickness = 1
    MainStroke.Parent = MainFrame

    local MainScale = Instance.new("UIScale")
    MainScale.Name = "MainScale"
    MainScale.Scale = 1.0
    MainScale.Parent = MainFrame

    Theme._layoutRefreshers = {}
    function Theme._getGuiBounds()
        if ScreenGui and ScreenGui.AbsoluteSize and ScreenGui.AbsoluteSize.X > 0 and ScreenGui.AbsoluteSize.Y > 0 then
            return ScreenGui.AbsoluteSize
        end
        local cam = workspace.CurrentCamera
        return cam and cam.ViewportSize or Vector2.new(1280, 720)
    end
    -- Convert AbsolutePosition (inset-adjusted) to ScreenGui-local offset (needed when ScreenInsets = None).
    function Theme._toGuiLocal(absX, absY)
        local origin = (ScreenGui and ScreenGui.AbsolutePosition) or Vector2.zero
        return absX - origin.X, absY - origin.Y
    end
    function Theme._getMainScale()
        return math.max((MainScale and MainScale.Scale) or 1, 0.25)
    end
    function Theme._refreshScaledLayouts()
        for _, fn in ipairs(Theme._layoutRefreshers) do
            pcall(fn)
        end
    end
    function Theme._clampMainPos(pos, targetScale)
        local vp = Theme._getGuiBounds()
        local s = math.max(targetScale or (MainScale and MainScale.Scale) or 1, 0.25)
        local fw = (UIState and UIState.FrameW) or 900
        local fh = (UIState and UIState.FrameH) or 560
        local halfW = math.floor((fw * 0.5) * s + 0.5)
        local halfH = math.floor((fh * 0.5) * s + 0.5)
        local minX = math.min(halfW + 6, math.floor(vp.X * 0.5))
        local maxX = math.max(minX, math.floor(vp.X - halfW - 6))
        local minY = math.min(halfH + 6, math.floor(vp.Y * 0.5))
        local maxY = math.max(minY, math.floor(vp.Y - halfH - 6))
        local ax = pos.X.Scale * vp.X + pos.X.Offset
        local ay = pos.Y.Scale * vp.Y + pos.Y.Offset
        local cx = math.clamp(ax, minX, maxX)
        local cy = math.clamp(ay, minY, maxY)
        return UDim2.new(0.5, math.floor(cx - vp.X * 0.5 + 0.5), 0.5, math.floor(cy - vp.Y * 0.5 + 0.5))
    end
    function Theme._clampMobBtnPos(pos)
        local vp = Theme._getGuiBounds()
        local ax = pos.X.Scale * vp.X + pos.X.Offset
        local ay = pos.Y.Scale * vp.Y + pos.Y.Offset
        local cx = math.clamp(math.floor(ax + 0.5), 8, math.max(8, math.floor(vp.X - 54)))
        local cy = math.clamp(math.floor(ay + 0.5), 8, math.max(8, math.floor(vp.Y - 54)))
        return UDim2.fromOffset(cx, cy)
    end

    local function IsTouchMobileDevice()
        local okP, plat = pcall(function()
            return UserInputService:GetPlatform()
        end)
        if okP and plat ~= nil then
            local pName = tostring(plat)
            if plat == Enum.Platform.Android or plat == Enum.Platform.IOS or pName:find("Android", 1, true) or pName:find("IOS", 1, true) then
                return true
            end
            if plat == Enum.Platform.Windows or plat == Enum.Platform.OSX or pName:find("Windows", 1, true) or pName:find("OSX", 1, true) or pName:find("Linux", 1, true) or pName:find("UWP", 1, true) then
                return UserInputService.TouchEnabled and (not UserInputService.MouseEnabled) and (not UserInputService.KeyboardEnabled)
            end
        end
        if not UserInputService.TouchEnabled then
            return false
        end
        if not UserInputService.MouseEnabled or not UserInputService.KeyboardEnabled then
            return true
        end
        local okLast, lastType = pcall(function()
            return UserInputService:GetLastInputType()
        end)
        if okLast and lastType == Enum.UserInputType.Touch then
            return true
        end
        local cam = workspace.CurrentCamera
        if cam and cam.ViewportSize.Y > 0 and cam.ViewportSize.Y < 620 then
            return true
        end
        return UserInputService.AccelerometerEnabled == true
    end

    local UIState = {
        _adaptiveMobileV4 = true,
        Animating = false,
        Capturing = false,
        Token = 0,
        Tweens = {},
        Visible = not (Config.MinimizeUIOnStart == true),
        SavedPos = UDim2.new(0.5, 0, 0.5, 0),
        Touch = IsTouchMobileDevice(),
        UserSetPlatform = false,
        BaseScale = 1.0,
        FrameW = 900,
        FrameH = 560,
        SidebarW = 205,
        StackCols = false,
        LayoutTargets = {},
    }

    function Theme._applyResponsiveGeometry()
        local fw = UIState.FrameW or 900
        local fh = UIState.FrameH or 560
        local sw = UIState.SidebarW or 205
        MainFrame.Size = UDim2.fromOffset(fw, fh)
        local t = UIState.LayoutTargets
        if t.Sidebar then t.Sidebar.Size = UDim2.new(0, sw, 1, 0) end
        if t.TopBar then
            t.TopBar.Size = UDim2.new(1, -sw, 0, 52)
            t.TopBar.Position = UDim2.new(0, sw, 0, 0)
        end
        if t.SearchFrame then
            local availMid = (fw - sw) - 62 - 134
            if t.ConfigPill then
                if availMid < 164 then
                    t.SearchFrame.Visible = false
                    local pillW = math.clamp(availMid, 82, 160)
                    t.ConfigPill.Position = UDim2.new(0, 62, 0.5, -16)
                    t.ConfigPill.Size = UDim2.new(0, pillW, 0, 32)
                else
                    t.SearchFrame.Visible = true
                    local pillW = math.clamp(math.floor(availMid * 0.36), 88, 168)
                    local searchW = math.clamp(availMid - pillW - 10, 68, 250)
                    t.SearchFrame.Size = UDim2.new(0, searchW, 0, 32)
                    t.ConfigPill.Position = UDim2.new(0, 62 + searchW + 10, 0.5, -16)
                    t.ConfigPill.Size = UDim2.new(0, pillW, 0, 32)
                end
            else
                t.SearchFrame.Visible = true
                t.SearchFrame.Size = UDim2.new(0, math.clamp((fw - sw) - 150, 80, 260), 0, 32)
            end
        end
        if t.Breadcrumb then
            t.Breadcrumb.Size = UDim2.new(1, -(sw + 35), 0, 24)
            t.Breadcrumb.Position = UDim2.new(0, sw + 15, 0, 52)
        end
        if t.Content then
            t.Content.Size = UDim2.new(1, -(sw + 30), 1, -82)
            t.Content.Position = UDim2.new(0, sw + 15, 0, 78)
        end
    end

    local function SafeMainAccess()
        EnsureCap()
        if pcall(function() return MainFrame.Position end) then return true end
        -- Re-parent ScreenGui to PlayerGui if this callback thread lacks CoreGui/gethui Plugin capability.
        pcall(function()
            local pg = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")
            if pg and ScreenGui then ScreenGui.Parent = pg end
        end)
        return pcall(function() return MainFrame.Position end)
    end

    local function UpdateResponsiveScale()
        local vp = Theme._getGuiBounds()
        local isMobile = (Config.PlatformMode == "Mobile") or (UIState.Touch and Config.PlatformMode ~= "PC") or (UIState.Touch and not UIState.UserSetPlatform)

        if isMobile then
            -- Keep compact ~65-74% phone footprint while preserving readable 0.58-0.74 UIScale text/tap sizes.
            local isPhone = (vp.Y < 600) or (vp.X < 920)
            local availW = isPhone and math.max(260, math.min(vp.X - 28, vp.X * 0.68)) or math.max(420, math.min(vp.X - 48, vp.X * 0.72))
            local availH = isPhone and math.max(200, math.min(vp.Y - 20, vp.Y * 0.74)) or math.max(300, math.min(vp.Y - 48, vp.Y * 0.70))
            local s = isPhone
                and math.clamp(math.min(availW / 780, availH / 390), 0.58, 0.74)
                or math.clamp(math.min(availW / 900, availH / 560), 0.62, 0.85)
            local fw = math.min(900, math.max(360, math.floor(availW / s)))
            local fh = math.min(560, math.max(240, math.floor(availH / s)))
            local sw = (fw >= 840) and 205 or ((fw >= 660) and 178 or 155)
            UIState.BaseScale = s
            UIState.FrameW = fw
            UIState.FrameH = fh
            UIState.SidebarW = sw
            UIState.StackCols = ((fw - (sw + 30)) < 460)
        elseif vp.X < 940 or vp.Y < 600 then
            local availW = math.max(300, vp.X - 40)
            local availH = math.max(260, vp.Y - 40)
            UIState.BaseScale = math.clamp(math.min(availW / 900, availH / 560), 0.45, 1.0)
            UIState.FrameW = 900
            UIState.FrameH = 560
            UIState.SidebarW = 205
            UIState.StackCols = false
        else
            UIState.BaseScale = 1.0
            UIState.FrameW = 900
            UIState.FrameH = 560
            UIState.SidebarW = 205
            UIState.StackCols = false
        end
        SafeMainAccess()
        Theme._applyResponsiveGeometry()
        if not UIState.Animating then
            pcall(function()
                MainScale.Scale = UIState.BaseScale
                MainFrame.Position = Theme._clampMainPos(MainFrame.Position, UIState.BaseScale)
                UIState.SavedPos = MainFrame.Position
            end)
        end
        if MobileToggleBtn then
            pcall(function()
                MobileToggleBtn.Position = Theme._clampMobBtnPos(MobileToggleBtn.Position)
            end)
        end
        task.defer(Theme._refreshScaledLayouts)
        if Theme and Theme._syncMobileButtons then
            Theme._syncMobileButtons()
        end
    end

    if workspace.CurrentCamera then
        ConnectUI(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), UpdateResponsiveScale)
    end
    ConnectUI(ScreenGui:GetPropertyChangedSignal("AbsoluteSize"), UpdateResponsiveScale)
    task.defer(UpdateResponsiveScale)

    local WindowObjRef
    local MobileToggleBtn

    local function ToggleUI(forceState)
        EnsureCap()
        SafeMainAccess()
        local okVis, realVis = pcall(function() return MainFrame.Visible and (not Theme._mainIsCanvas or MainFrame.GroupTransparency < 0.95) end)
        local effVisible = okVis and realVis or UIState.Visible
        local targetState = (forceState ~= nil) and forceState or (not effVisible)
        if targetState == effVisible and targetState == UIState.Visible and not UIState.Animating then return end

        UIState.Token = UIState.Token + 1
        local myToken = UIState.Token
        for _, tw in ipairs(UIState.Tweens) do
            pcall(function() tw:Cancel() end)
        end
        table.clear(UIState.Tweens)

        UIState.Animating = true
        UIState.Visible = targetState
        if ctx.Bit.SetVisible then pcall(ctx.Bit.SetVisible, targetState) end
        if WindowObjRef then
            WindowObjRef.Visible = targetState
        end
        if ctx.UpdateMouseUnlock then
            pcall(ctx.UpdateMouseUnlock)
        elseif _G.Nexara_UpdateMouseUnlock then
            pcall(_G.Nexara_UpdateMouseUnlock)
        end

        local curBaseScale = UIState.BaseScale or 1.0

        if targetState then
            if Theme._closeAllFlyouts then pcall(Theme._closeAllFlyouts) end

            local openTargetPos = Theme._clampMainPos(UIState.SavedPos or UDim2.new(0.5, 0, 0.5, 0), curBaseScale)
            UIState.SavedPos = openTargetPos
            local openStartPos = UDim2.new(openTargetPos.X.Scale, openTargetPos.X.Offset, openTargetPos.Y.Scale, openTargetPos.Y.Offset + 18)

            pcall(function()
                MainFrame.Position = openStartPos
                MainScale.Scale = curBaseScale * 0.90
                if Theme._mainIsCanvas then MainFrame.GroupTransparency = 1 end
                MainFrame.Visible = true
            end)

            local openProps = Theme._mainIsCanvas and { Position = openTargetPos, GroupTransparency = 0 } or { Position = openTargetPos }
            local okTw, tOpen, sOpen = pcall(function()
                return TweenService:Create(MainFrame, TweenInfo.new(0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), openProps),
                    TweenService:Create(MainScale, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                        Scale = curBaseScale
                    })
            end)
            if okTw and tOpen and sOpen then
                table.insert(UIState.Tweens, tOpen)
                table.insert(UIState.Tweens, sOpen)
                tOpen:Play()
                sOpen:Play()
                task.delay(0.24, function()
                    SafeMainAccess()
                    if myToken ~= UIState.Token then return end
                    UIState.Animating = false
                    pcall(function()
                        MainFrame.Position = openTargetPos
                        MainScale.Scale = UIState.BaseScale or curBaseScale
                        if Theme._mainIsCanvas then MainFrame.GroupTransparency = 0 end
                    end)
                    Theme._refreshScaledLayouts()
                end)
            else
                UIState.Animating = false
                pcall(function()
                    MainFrame.Position = openTargetPos
                    MainScale.Scale = UIState.BaseScale or curBaseScale
                    if Theme._mainIsCanvas then MainFrame.GroupTransparency = 0 end
                    MainFrame.Visible = true
                end)
                Theme._refreshScaledLayouts()
            end
        else
            if Theme._closeAllFlyouts then pcall(Theme._closeAllFlyouts) end

            local okPos, curPos = pcall(function() return MainFrame.Position end)
            UIState.SavedPos = (okPos and curPos) or UIState.SavedPos or UDim2.new(0.5, 0, 0.5, 0)
            local closeTargetPos = UDim2.new(UIState.SavedPos.X.Scale, UIState.SavedPos.X.Offset, UIState.SavedPos.Y.Scale, UIState.SavedPos.Y.Offset + 18)

            local function finishClose()
                SafeMainAccess()
                if myToken ~= UIState.Token then return end
                if not UIState.Visible then
                    pcall(function() MainFrame.Visible = false end)
                end
                UIState.Animating = false
                -- Never trap touch users without an on-screen reopen button.
                if MobileToggleBtn and (Config.PlatformMode == "Mobile" or UIState.Touch or UIState.SawTouch or (UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled)) then
                    pcall(function()
                        MobileToggleBtn.Position = Theme._clampMobBtnPos(MobileToggleBtn.Position)
                        MobileToggleBtn.Visible = true
                    end)
                end
            end

            local closeProps = Theme._mainIsCanvas and { Position = closeTargetPos, GroupTransparency = 1 } or { Position = closeTargetPos }
            local okTw, tClose, sClose = pcall(function()
                return TweenService:Create(MainFrame, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In), closeProps),
                    TweenService:Create(MainScale, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        Scale = curBaseScale * 0.90
                    })
            end)
            if okTw and tClose and sClose then
                table.insert(UIState.Tweens, tClose)
                table.insert(UIState.Tweens, sClose)
                tClose:Play()
                sClose:Play()
                task.delay(0.18, finishClose)
            else
                finishClose()
            end
        end
    end

    -- Detect touch at runtime even if executor spoofed GetPlatform/MouseEnabled at startup.
    ConnectUI(UserInputService.InputBegan, function(input)
        if input.UserInputType == Enum.UserInputType.Touch and not UIState.SawTouch then
            UIState.SawTouch = true
            if not UIState.Touch and not UIState.UserSetPlatform then
                UIState.Touch = true
                if Config.PlatformMode ~= "Mobile" then
                    Config.PlatformMode = "Mobile"
                    if UIState.SyncPlatformBtn then pcall(UIState.SyncPlatformBtn, "Mobile") end
                end
                if MobileToggleBtn then
                    pcall(function()
                        MobileToggleBtn.Position = Theme._clampMobBtnPos(MobileToggleBtn.Position)
                        MobileToggleBtn.Visible = true
                    end)
                end
                UpdateResponsiveScale()
            end
        end
    end)

    local InnerContainer = Instance.new("Frame")
    InnerContainer.Name = "InnerContainer"
    InnerContainer.Size = UDim2.new(1, 0, 1, 0)
    InnerContainer.BackgroundTransparency = 1
    InnerContainer.ClipsDescendants = true
    InnerContainer.Parent = MainFrame

    local InnerCorner = Instance.new("UICorner")
    InnerCorner.CornerRadius = UDim.new(0, 10)
    InnerCorner.Parent = InnerContainer

    local dragging, dragInput, dragStart, startPos
    MainFrame.InputBegan:Connect(function(input)
        if Config.LockGUI then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            local mPos = input.Position
            local curScale = MainScale and MainScale.Scale or 1
            if (mPos.Y - MainFrame.AbsolutePosition.Y) <= (52 * curScale) then
                dragging = true
                dragInput = input
                dragStart = input.Position
                startPos = MainFrame.Position
                if Theme._closeAllFlyouts then pcall(Theme._closeAllFlyouts) end
                input.Changed:Connect(function()
                    if input.UserInputState == Enum.UserInputState.End then
                        dragging = false
                        UIState.SavedPos = MainFrame.Position
                    end
                end)
            end
        end
    end)
    MainFrame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    ConnectUI(UserInputService.InputChanged, function(input)
        if input == dragInput and dragging then
            local curScale = MainScale and MainScale.Scale or 1
            local delta = (input.Position - dragStart) / curScale
            MainFrame.Position = Theme._clampMainPos(UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y), curScale)
        end
    end)

    MobileToggleBtn = Instance.new("ImageButton")
    MobileToggleBtn.Name = "MobileToggleBtn"
    MobileToggleBtn.Size = UDim2.fromOffset(46, 46)
    MobileToggleBtn.Position = Theme._clampMobBtnPos(UDim2.new(0, 16, 0.5, -23))
    MobileToggleBtn.BackgroundColor3 = Theme.Sidebar
    MobileToggleBtn.BorderSizePixel = 0
    MobileToggleBtn.AutoButtonColor = false
    MobileToggleBtn.ClipsDescendants = true
    MobileToggleBtn.Visible = (Config.PlatformMode == "Mobile") or (UIState.Touch and Config.PlatformMode ~= "PC")
    MobileToggleBtn.Parent = ScreenGui
    MobileToggleBtn.ZIndex = 1000

    local MobCorner = Instance.new("UICorner")
    MobCorner.CornerRadius = UDim.new(1, 0)
    MobCorner.Parent = MobileToggleBtn

    local MobStroke = Instance.new("UIStroke")
    MobStroke.Color = Theme.Accent
    MobStroke.Thickness = 1.5
    MobStroke.Parent = MobileToggleBtn
    Theme.RegisterAccent(MobStroke, "Color")

    local MobIcon = Instance.new("ImageLabel")
    MobIcon.Name = "Icon"
    MobIcon.Active = false
    MobIcon.Size = UDim2.fromScale(1, 1)
    MobIcon.Position = UDim2.fromScale(0, 0)
    MobIcon.BackgroundTransparency = 1
    MobIcon.Image = "rbxassetid://90559595473272"
    MobIcon.ScaleType = Enum.ScaleType.Fit
    MobIcon.ZIndex = 1001
    MobIcon.Parent = MobileToggleBtn

    local MobIconCorner = Instance.new("UICorner")
    MobIconCorner.CornerRadius = UDim.new(1, 0)
    MobIconCorner.Parent = MobIcon

    do
        local _mobToggleV2 = true
        local mobDragging = false
        local mobMoved = false
        local mobDragInput, mobDragStart, mobStartPos
        local mobLastToggle = 0
        local function fireMobToggle()
            local now = os.clock()
            if (now - mobLastToggle) < 0.25 then return end
            mobLastToggle = now
            pcall(ToggleUI)
        end
        local function finishMobInput(wasCancel)
            if not mobDragging then return end
            local moved = mobMoved
            mobDragging = false
            mobDragInput = nil
            if not moved and not wasCancel then
                fireMobToggle()
            end
        end
        ConnectUI(MobileToggleBtn.InputBegan, function(input)
            if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
                mobDragging = true
                mobMoved = false
                mobDragInput = input
                mobDragStart = input.Position
                mobStartPos = MobileToggleBtn.Position
                input.Changed:Connect(function()
                    if input ~= mobDragInput then return end
                    if input.UserInputState == Enum.UserInputState.End then
                        finishMobInput(false)
                    elseif input.UserInputState == Enum.UserInputState.Cancel then
                        finishMobInput(true)
                    end
                end)
            end
        end)
        ConnectUI(UserInputService.InputChanged, function(input)
            if not mobDragging or not mobDragStart or Config.LockGUI then return end
            local isTouch = (input.UserInputType == Enum.UserInputType.Touch)
            if isTouch then
                if mobDragInput and mobDragInput.UserInputType == Enum.UserInputType.Touch and input ~= mobDragInput then return end
            elseif input.UserInputType ~= Enum.UserInputType.MouseMovement then
                return
            end
            local delta = input.Position - mobDragStart
            local thresh = isTouch and 14 or 6
            if not mobMoved and delta.Magnitude >= thresh then mobMoved = true end
            if mobMoved then
                MobileToggleBtn.Position = Theme._clampMobBtnPos(UDim2.new(mobStartPos.X.Scale, mobStartPos.X.Offset + delta.X, mobStartPos.Y.Scale, mobStartPos.Y.Offset + delta.Y))
            end
        end)
        ConnectUI(UserInputService.InputEnded, function(input)
            if not mobDragging then return end
            if input.UserInputType == Enum.UserInputType.Touch then
                if mobDragInput and mobDragInput.UserInputType == Enum.UserInputType.Touch and input ~= mobDragInput then return end
            elseif input.UserInputType ~= Enum.UserInputType.MouseButton1 then
                return
            end
            finishMobInput(input.UserInputState == Enum.UserInputState.Cancel)
        end)
        ConnectUI(MobileToggleBtn.Activated, function()
            if not mobMoved then
                fireMobToggle()
            end
        end)
    end

    local Sidebar = Instance.new("Frame")
    Sidebar.Name = "Sidebar"
    Sidebar.Size = UDim2.new(0, 205, 1, 0)
    Sidebar.BackgroundColor3 = Theme.Sidebar
    Sidebar.BorderSizePixel = 0
    Sidebar.Parent = InnerContainer

    local SidebarCorner = Instance.new("UICorner")
    SidebarCorner.CornerRadius = UDim.new(0, 10)
    SidebarCorner.Parent = Sidebar

    local SidebarRightCover = Instance.new("Frame")
    SidebarRightCover.Size = UDim2.new(0, 10, 1, 0)
    SidebarRightCover.Position = UDim2.new(1, -10, 0, 0)
    SidebarRightCover.BackgroundColor3 = Theme.Sidebar
    SidebarRightCover.BorderSizePixel = 0
    SidebarRightCover.Parent = Sidebar

    local SidebarDivider = Instance.new("Frame")
    SidebarDivider.Size = UDim2.new(0, 1, 1, 0)
    SidebarDivider.Position = UDim2.new(1, -1, 0, 0)
    SidebarDivider.BackgroundColor3 = Theme.CardStroke
    SidebarDivider.BorderSizePixel = 0
    SidebarDivider.Parent = Sidebar

    local LogoContainer = Instance.new("Frame")
    LogoContainer.Size = UDim2.new(1, 0, 0, 52)
    LogoContainer.BackgroundTransparency = 1
    LogoContainer.Parent = Sidebar

    local LogoTitle = Instance.new("TextLabel")
    LogoTitle.Text = "NEXARA"
    LogoTitle.Font = Enum.Font.GothamBold
    LogoTitle.TextSize = 15
    LogoTitle.TextColor3 = Theme.Text
    LogoTitle.TextXAlignment = Enum.TextXAlignment.Left
    LogoTitle.Size = UDim2.new(1, -50, 1, 0)
    LogoTitle.Position = UDim2.new(0, 20, 0, 0)
    LogoTitle.BackgroundTransparency = 1
    LogoTitle.Parent = LogoContainer

    local LogoBadge = Instance.new("TextLabel")
    LogoBadge.Text = "VD"
    LogoBadge.Font = Enum.Font.GothamBold
    LogoBadge.TextSize = 10
    LogoBadge.TextColor3 = Theme.Accent
    LogoBadge.BackgroundColor3 = Theme.Input
    LogoBadge.Size = UDim2.fromOffset(26, 18)
    LogoBadge.Position = UDim2.new(1, -40, 0.5, -9)
    LogoBadge.Parent = LogoContainer
    Theme.RegisterAccent(LogoBadge, "TextColor3")
    local LogoBadgeCorner = Instance.new("UICorner")
    LogoBadgeCorner.CornerRadius = UDim.new(0, 4)
    LogoBadgeCorner.Parent = LogoBadge

    local TabScroll = Instance.new("ScrollingFrame")
    TabScroll.Name = "TabScroll"
    TabScroll.Size = UDim2.new(1, 0, 1, -56)
    TabScroll.Position = UDim2.new(0, 0, 0, 52)
    TabScroll.BackgroundTransparency = 1
    TabScroll.BorderSizePixel = 0
    TabScroll.ScrollBarThickness = 2
    TabScroll.ScrollBarImageColor3 = Theme.CardStroke
    TabScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    TabScroll.Parent = Sidebar

    local TabListLayout = Instance.new("UIListLayout")
    TabListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    TabListLayout.Padding = UDim.new(0, 4)
    TabListLayout.Parent = TabScroll

    local TabPadding = Instance.new("UIPadding")
    TabPadding.PaddingLeft = UDim.new(0, 10)
    TabPadding.PaddingRight = UDim.new(0, 10)
    TabPadding.PaddingTop = UDim.new(0, 6)
    TabPadding.Parent = TabScroll

    table.insert(Theme._layoutRefreshers, function()
        TabScroll.CanvasSize = UDim2.new(0, 0, 0, math.ceil(TabListLayout.AbsoluteContentSize.Y / Theme._getMainScale()) + 16)
    end)
    TabListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(Theme._layoutRefreshers[#Theme._layoutRefreshers])

    local TopBar = Instance.new("Frame")
    TopBar.Name = "TopBar"
    TopBar.Size = UDim2.new(1, -205, 0, 52)
    TopBar.Position = UDim2.new(0, 205, 0, 0)
    TopBar.BackgroundTransparency = 1
    TopBar.ZIndex = 15
    TopBar.Parent = InnerContainer

    local MenuToggleBtn = Instance.new("TextButton")
    MenuToggleBtn.Text = ""
    MenuToggleBtn.BackgroundColor3 = Theme.Input
    MenuToggleBtn.Size = UDim2.fromOffset(32, 32)
    MenuToggleBtn.Position = UDim2.new(0, 20, 0.5, -16)
    MenuToggleBtn.BorderSizePixel = 0
    MenuToggleBtn.AutoButtonColor = false
    MenuToggleBtn.Parent = TopBar
    local MenuCorner = Instance.new("UICorner")
    MenuCorner.CornerRadius = UDim.new(0, 6)
    MenuCorner.Parent = MenuToggleBtn

    local MenuIcon = Instance.new("ImageLabel")
    MenuIcon.Name = "MenuIcon"
    MenuIcon.Size = UDim2.fromOffset(16, 16)
    MenuIcon.Position = UDim2.new(0.5, -8, 0.5, -8)
    MenuIcon.BackgroundTransparency = 1
    MenuIcon.Image = "rbxassetid://10734887784"
    MenuIcon.ImageColor3 = Theme.TextDim
    MenuIcon.Parent = MenuToggleBtn

    local SearchFrame = Instance.new("Frame")
    SearchFrame.Name = "SearchFrame"
    SearchFrame.Size = UDim2.new(0, 260, 0, 32)
    SearchFrame.Position = UDim2.new(0, 62, 0.5, -16)
    SearchFrame.BackgroundColor3 = Theme.Input
    SearchFrame.BorderSizePixel = 0
    SearchFrame.Parent = TopBar

    local SearchCorner = Instance.new("UICorner")
    SearchCorner.CornerRadius = UDim.new(0, 6)
    SearchCorner.Parent = SearchFrame

    local SearchStroke = Instance.new("UIStroke")
    SearchStroke.Color = Theme.CardStroke
    SearchStroke.Thickness = 1
    SearchStroke.Parent = SearchFrame

    local SearchIcon = Instance.new("ImageLabel")
    SearchIcon.Name = "SearchIcon"
    SearchIcon.Size = UDim2.fromOffset(15, 15)
    SearchIcon.Position = UDim2.new(0, 10, 0.5, -7.5)
    SearchIcon.BackgroundTransparency = 1
    SearchIcon.Image = "rbxassetid://10723366550"
    SearchIcon.ImageColor3 = Theme.TextMuted
    SearchIcon.Parent = SearchFrame

    local SearchInput = Instance.new("TextBox")
    SearchInput.Name = "SearchInput"
    SearchInput.Size = UDim2.new(1, -38, 1, 0)
    SearchInput.Position = UDim2.new(0, 32, 0, 0)
    SearchInput.BackgroundTransparency = 1
    SearchInput.Font = Enum.Font.Gotham
    SearchInput.TextSize = 12
    SearchInput.TextColor3 = Theme.Text
    SearchInput.PlaceholderText = "Search features..."
    SearchInput.PlaceholderColor3 = Theme.TextMuted
    SearchInput.Text = ""
    SearchInput.TextXAlignment = Enum.TextXAlignment.Left
    SearchInput.ClearTextOnFocus = false
    SearchInput.Parent = SearchFrame

    -- Neverlose-style TopBar Config Pill & Share/Import Popover (100% Lucide icons, zero emojis)
    local ConfigPill = Instance.new("Frame")
    do
    ConfigPill.Name = "Nexara_ConfigPill"
    ConfigPill.Size = UDim2.fromOffset(162, 32)
    ConfigPill.Position = UDim2.new(0, 332, 0.5, -16)
    ConfigPill.BackgroundColor3 = Theme.Input
    ConfigPill.BorderSizePixel = 0
    ConfigPill.ZIndex = 16
    ConfigPill.Parent = TopBar
    local CfgPillCorner = Instance.new("UICorner")
    CfgPillCorner.CornerRadius = UDim.new(0, 6)
    CfgPillCorner.Parent = ConfigPill
    local CfgPillStroke = Instance.new("UIStroke")
    CfgPillStroke.Color = Theme.CardStroke
    CfgPillStroke.Thickness = 1
    CfgPillStroke.Parent = ConfigPill

    local QuickSaveBtn = Instance.new("TextButton")
    QuickSaveBtn.Name = "QuickSaveBtn"
    QuickSaveBtn.Text = ""
    QuickSaveBtn.Size = UDim2.new(0, 30, 1, 0)
    QuickSaveBtn.Position = UDim2.new(0, 0, 0, 0)
    QuickSaveBtn.BackgroundTransparency = 1
    QuickSaveBtn.AutoButtonColor = false
    QuickSaveBtn.ZIndex = 17
    QuickSaveBtn.Parent = ConfigPill
    local QuickSaveIcon = Instance.new("ImageLabel")
    QuickSaveIcon.Size = UDim2.fromOffset(14, 14)
    QuickSaveIcon.Position = UDim2.new(0.5, -7, 0.5, -7)
    QuickSaveIcon.BackgroundTransparency = 1
    QuickSaveIcon.Image = "rbxassetid://10734941499"
    QuickSaveIcon.ImageColor3 = Theme.TextDim
    QuickSaveIcon.ZIndex = 18
    QuickSaveIcon.Parent = QuickSaveBtn

    local CfgPillDiv = Instance.new("Frame")
    CfgPillDiv.Size = UDim2.new(0, 1, 0, 16)
    CfgPillDiv.Position = UDim2.new(0, 30, 0.5, -8)
    CfgPillDiv.BackgroundColor3 = Theme.CardStroke
    CfgPillDiv.BorderSizePixel = 0
    CfgPillDiv.ZIndex = 17
    CfgPillDiv.Parent = ConfigPill

    local CfgDropTrigger = Instance.new("TextButton")
    CfgDropTrigger.Name = "ConfigDropTrigger"
    CfgDropTrigger.Text = ""
    CfgDropTrigger.Size = UDim2.new(1, -31, 1, 0)
    CfgDropTrigger.Position = UDim2.new(0, 31, 0, 0)
    CfgDropTrigger.BackgroundTransparency = 1
    CfgDropTrigger.AutoButtonColor = false
    CfgDropTrigger.ZIndex = 17
    CfgDropTrigger.Parent = ConfigPill

    local CfgPillLabel = Instance.new("TextLabel")
    CfgPillLabel.Name = "ProfileName"
    CfgPillLabel.Size = UDim2.new(1, -26, 1, 0)
    CfgPillLabel.Position = UDim2.new(0, 8, 0, 0)
    CfgPillLabel.BackgroundTransparency = 1
    CfgPillLabel.Font = Enum.Font.GothamMedium
    CfgPillLabel.TextSize = 11.5
    CfgPillLabel.TextColor3 = Theme.Text
    CfgPillLabel.TextXAlignment = Enum.TextXAlignment.Left
    CfgPillLabel.TextTruncate = Enum.TextTruncate.AtEnd
    CfgPillLabel.Text = ConfigSys.CurrentProfile or "Default"
    CfgPillLabel.ZIndex = 18
    CfgPillLabel.Parent = CfgDropTrigger

    local CfgChevIcon = Instance.new("ImageLabel")
    CfgChevIcon.Size = UDim2.fromOffset(13, 13)
    CfgChevIcon.Position = UDim2.new(1, -19, 0.5, -6.5)
    CfgChevIcon.BackgroundTransparency = 1
    CfgChevIcon.Image = "rbxassetid://10709790948"
    CfgChevIcon.ImageColor3 = Theme.TextMuted
    CfgChevIcon.ZIndex = 18
    CfgChevIcon.Parent = CfgDropTrigger

    local CfgFlyout = Instance.new("CanvasGroup")
    CfgFlyout.Name = "Nexara_ConfigFlyout"
    CfgFlyout.Size = UDim2.fromOffset(290, 294)
    CfgFlyout.Position = UDim2.fromOffset(200, 120)
    CfgFlyout.BackgroundTransparency = 1
    CfgFlyout.BorderSizePixel = 0
    CfgFlyout.GroupTransparency = 1
    CfgFlyout.Visible = false
    CfgFlyout.ZIndex = 130
    CfgFlyout.Parent = ScreenGui
    local CfgFlyScale = Instance.new("UIScale")
    CfgFlyScale.Scale = 1
    CfgFlyScale.Parent = CfgFlyout
    local CfgFlyCard = Instance.new("Frame")
    CfgFlyCard.Name = "Card"
    CfgFlyCard.Size = UDim2.new(1, -4, 1, -4)
    CfgFlyCard.Position = UDim2.fromOffset(2, 2)
    CfgFlyCard.BackgroundColor3 = Theme.Card
    CfgFlyCard.BorderSizePixel = 0
    CfgFlyCard.ClipsDescendants = true
    CfgFlyCard.ZIndex = 130
    CfgFlyCard.Parent = CfgFlyout
    local CfgFlyCorner = Instance.new("UICorner")
    CfgFlyCorner.CornerRadius = UDim.new(0, 10)
    CfgFlyCorner.Parent = CfgFlyCard
    local CfgFlyStroke = Instance.new("UIStroke")
    CfgFlyStroke.Color = Theme.CardStroke
    CfgFlyStroke.Thickness = 1
    CfgFlyStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    CfgFlyStroke.Parent = CfgFlyCard
    local CfgFlyPad = Instance.new("UIPadding")
    CfgFlyPad.PaddingTop = UDim.new(0, 8)
    CfgFlyPad.PaddingBottom = UDim.new(0, 8)
    CfgFlyPad.PaddingLeft = UDim.new(0, 10)
    CfgFlyPad.PaddingRight = UDim.new(0, 10)
    CfgFlyPad.Parent = CfgFlyCard
    local CfgFlyLayout = Instance.new("UIListLayout")
    CfgFlyLayout.SortOrder = Enum.SortOrder.LayoutOrder
    CfgFlyLayout.Padding = UDim.new(0, 6)
    CfgFlyLayout.Parent = CfgFlyCard

    local function flashIconCheck(imgObj, origId, origCol)
        if not imgObj then return end
        imgObj.Image = "rbxassetid://10709790644"
        imgObj.ImageColor3 = Color3.fromRGB(80, 235, 130)
        task.delay(0.9, function()
            if imgObj and imgObj.Parent then
                imgObj.Image = origId
                imgObj.ImageColor3 = origCol or Theme.TextDim
            end
        end)
    end
    local function makeMiniIconBtn(parent, imgId, xOff, zIdx, baseCol)
        local b = Instance.new("TextButton")
        b.Text = ""
        b.Size = UDim2.fromOffset(24, 24)
        b.Position = UDim2.new(1, xOff, 0.5, -12)
        b.BackgroundColor3 = Theme.Input
        b.BackgroundTransparency = 0.25
        b.BorderSizePixel = 0
        b.AutoButtonColor = false
        b.ZIndex = zIdx
        b.Parent = parent
        local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 6); c.Parent = b
        local ic = Instance.new("ImageLabel")
        ic.Size = UDim2.fromOffset(13, 13)
        ic.Position = UDim2.new(0.5, -6.5, 0.5, -6.5)
        ic.BackgroundTransparency = 1
        ic.Image = imgId
        ic.ImageColor3 = baseCol or Theme.TextDim
        ic.ZIndex = zIdx + 1
        ic.Parent = b
        b.MouseEnter:Connect(function()
            TweenService:Create(b, TweenInfo.new(0.14), { BackgroundTransparency = 0 }):Play()
            TweenService:Create(ic, TweenInfo.new(0.14), { ImageColor3 = baseCol or Theme.Text }):Play()
        end)
        b.MouseLeave:Connect(function()
            TweenService:Create(b, TweenInfo.new(0.14), { BackgroundTransparency = 0.25 }):Play()
            TweenService:Create(ic, TweenInfo.new(0.14), { ImageColor3 = baseCol or Theme.TextDim }):Play()
        end)
        return b, ic
    end

    local CfgHead = Instance.new("Frame")
    CfgHead.Size = UDim2.new(1, 0, 0, 28)
    CfgHead.BackgroundTransparency = 1
    CfgHead.LayoutOrder = 1
    CfgHead.ZIndex = 131
    CfgHead.Parent = CfgFlyCard
    local CfgCloudIc = Instance.new("ImageLabel")
    CfgCloudIc.Size = UDim2.fromOffset(15, 15)
    CfgCloudIc.Position = UDim2.new(0, 2, 0.5, -7.5)
    CfgCloudIc.BackgroundTransparency = 1
    CfgCloudIc.Image = "rbxassetid://10709806740"
    CfgCloudIc.ImageColor3 = Theme.Accent
    CfgCloudIc.ZIndex = 132
    CfgCloudIc.Parent = CfgHead
    Theme.RegisterAccent(CfgCloudIc, "ImageColor3")
    local CfgHeadTitle = Instance.new("TextLabel")
    CfgHeadTitle.Size = UDim2.new(1, -106, 1, 0)
    CfgHeadTitle.Position = UDim2.new(0, 22, 0, 0)
    CfgHeadTitle.BackgroundTransparency = 1
    CfgHeadTitle.Font = Enum.Font.GothamBold
    CfgHeadTitle.TextSize = 12.5
    CfgHeadTitle.TextColor3 = Theme.Text
    CfgHeadTitle.TextXAlignment = Enum.TextXAlignment.Left
    CfgHeadTitle.Text = "Configs"
    CfgHeadTitle.ZIndex = 132
    CfgHeadTitle.Parent = CfgHead
    local CfgImportToggleBtn, CfgImportToggleIc = makeMiniIconBtn(CfgHead, "rbxassetid://10723344270", -78, 132)
    local CfgShareCurBtn, CfgShareCurIc = makeMiniIconBtn(CfgHead, "rbxassetid://10747366434", -51, 132)
    local CfgNewToggleBtn, CfgNewToggleIc = makeMiniIconBtn(CfgHead, "rbxassetid://10734924532", -24, 132)

    local CfgToast = Instance.new("TextLabel")
    CfgToast.Size = UDim2.new(1, 0, 0, 14)
    CfgToast.BackgroundTransparency = 1
    CfgToast.Font = Enum.Font.GothamMedium
    CfgToast.TextSize = 10.5
    CfgToast.TextColor3 = Color3.fromRGB(95, 235, 145)
    CfgToast.TextXAlignment = Enum.TextXAlignment.Left
    CfgToast.Text = ""
    CfgToast.Visible = false
    CfgToast.LayoutOrder = 2
    CfgToast.ZIndex = 132
    CfgToast.Parent = CfgFlyCard
    local cfgToastTok = 0
    local function showCfgToast(msg, isErr)
        cfgToastTok = cfgToastTok + 1
        local tok = cfgToastTok
        CfgToast.Text = tostring(msg or "")
        CfgToast.TextColor3 = isErr and Color3.fromRGB(255, 105, 105) or Color3.fromRGB(95, 235, 145)
        CfgToast.Visible = (msg and msg ~= "")
        task.delay(2.2, function()
            if tok == cfgToastTok and CfgToast and CfgToast.Parent then
                CfgToast.Visible = false
            end
        end)
    end

    -- Inline Import Drawer
    local CfgImportDrawer = Instance.new("Frame")
    CfgImportDrawer.Size = UDim2.new(1, 0, 0, 68)
    CfgImportDrawer.BackgroundColor3 = Theme.Input
    CfgImportDrawer.BorderSizePixel = 0
    CfgImportDrawer.Visible = false
    CfgImportDrawer.LayoutOrder = 3
    CfgImportDrawer.ZIndex = 131
    CfgImportDrawer.Parent = CfgFlyCard
    local cidCor = Instance.new("UICorner"); cidCor.CornerRadius = UDim.new(0, 7); cidCor.Parent = CfgImportDrawer
    local cidStr = Instance.new("UIStroke"); cidStr.Color = Theme.CardStroke; cidStr.Thickness = 1; cidStr.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; cidStr.Parent = CfgImportDrawer
    local hasGetClip = (type(getclipboard) == "function")
    local CfgImportBox = Instance.new("TextBox")
    CfgImportBox.Size = UDim2.new(1, hasGetClip and -34 or -12, 0, 26)
    CfgImportBox.Position = UDim2.new(0, 6, 0, 5)
    CfgImportBox.BackgroundColor3 = Theme.Card
    CfgImportBox.BorderSizePixel = 0
    CfgImportBox.Font = Enum.Font.Gotham
    CfgImportBox.TextSize = 11
    CfgImportBox.TextColor3 = Theme.Text
    CfgImportBox.PlaceholderText = "Paste NX2:... code"
    CfgImportBox.PlaceholderColor3 = Theme.TextMuted
    CfgImportBox.Text = ""
    CfgImportBox.TextXAlignment = Enum.TextXAlignment.Left
    CfgImportBox.ClearTextOnFocus = false
    CfgImportBox.ClipsDescendants = true
    CfgImportBox.ZIndex = 132
    CfgImportBox.Parent = CfgImportDrawer
    local cibCor = Instance.new("UICorner"); cibCor.CornerRadius = UDim.new(0, 5); cibCor.Parent = CfgImportBox
    local cibPad = Instance.new("UIPadding"); cibPad.PaddingLeft = UDim.new(0, 6); cibPad.PaddingRight = UDim.new(0, 6); cibPad.Parent = CfgImportBox
    if hasGetClip then
        local pasteBtn = Instance.new("TextButton")
        pasteBtn.Text = ""
        pasteBtn.Size = UDim2.fromOffset(24, 24)
        pasteBtn.Position = UDim2.new(1, -28, 0, 6)
        pasteBtn.BackgroundColor3 = Theme.Card
        pasteBtn.BorderSizePixel = 0
        pasteBtn.AutoButtonColor = false
        pasteBtn.ZIndex = 132
        pasteBtn.Parent = CfgImportDrawer
        local pCor = Instance.new("UICorner"); pCor.CornerRadius = UDim.new(0, 5); pCor.Parent = pasteBtn
        local pIc = Instance.new("ImageLabel")
        pIc.Size = UDim2.fromOffset(13, 13); pIc.Position = UDim2.new(0.5, -6.5, 0.5, -6.5)
        pIc.BackgroundTransparency = 1; pIc.Image = "rbxassetid://10709812159"; pIc.ImageColor3 = Theme.TextDim; pIc.ZIndex = 133; pIc.Parent = pasteBtn
        pasteBtn.MouseButton1Click:Connect(function()
            local okP, clip = pcall(getclipboard)
            if okP and type(clip) == "string" then
                CfgImportBox.Text = clip
                flashIconCheck(pIc, "rbxassetid://10709812159", Theme.TextDim)
            end
        end)
    end
    local CfgImportName = Instance.new("TextBox")
    CfgImportName.Size = UDim2.new(1, -76, 0, 26)
    CfgImportName.Position = UDim2.new(0, 6, 0, 36)
    CfgImportName.BackgroundColor3 = Theme.Card
    CfgImportName.BorderSizePixel = 0
    CfgImportName.Font = Enum.Font.Gotham
    CfgImportName.TextSize = 11
    CfgImportName.TextColor3 = Theme.Text
    CfgImportName.PlaceholderText = "Config name (optional)"
    CfgImportName.PlaceholderColor3 = Theme.TextMuted
    CfgImportName.Text = ""
    CfgImportName.TextXAlignment = Enum.TextXAlignment.Left
    CfgImportName.ClearTextOnFocus = false
    CfgImportName.ZIndex = 132
    CfgImportName.Parent = CfgImportDrawer
    local cinCor = Instance.new("UICorner"); cinCor.CornerRadius = UDim.new(0, 5); cinCor.Parent = CfgImportName
    local cinPad = Instance.new("UIPadding"); cinPad.PaddingLeft = UDim.new(0, 6); cinPad.PaddingRight = UDim.new(0, 6); cinPad.Parent = CfgImportName
    local CfgImportConfirm = Instance.new("TextButton")
    CfgImportConfirm.Text = "Import"
    CfgImportConfirm.Size = UDim2.new(0, 60, 0, 26)
    CfgImportConfirm.Position = UDim2.new(1, -66, 0, 36)
    CfgImportConfirm.BackgroundColor3 = Theme.Accent
    CfgImportConfirm.BorderSizePixel = 0
    CfgImportConfirm.Font = Enum.Font.GothamBold
    CfgImportConfirm.TextSize = 11
    CfgImportConfirm.TextColor3 = Color3.fromRGB(255, 255, 255)
    CfgImportConfirm.AutoButtonColor = false
    CfgImportConfirm.ZIndex = 132
    CfgImportConfirm.Parent = CfgImportDrawer
    local cicCor = Instance.new("UICorner"); cicCor.CornerRadius = UDim.new(0, 5); cicCor.Parent = CfgImportConfirm
    Theme.RegisterAccent(CfgImportConfirm, "BackgroundColor3")

    -- Inline Create Drawer
    local CfgCreateDrawer = Instance.new("Frame")
    CfgCreateDrawer.Size = UDim2.new(1, 0, 0, 36)
    CfgCreateDrawer.BackgroundColor3 = Theme.Input
    CfgCreateDrawer.BorderSizePixel = 0
    CfgCreateDrawer.Visible = false
    CfgCreateDrawer.LayoutOrder = 4
    CfgCreateDrawer.ZIndex = 131
    CfgCreateDrawer.Parent = CfgFlyCard
    local ccdCor = Instance.new("UICorner"); ccdCor.CornerRadius = UDim.new(0, 7); ccdCor.Parent = CfgCreateDrawer
    local ccdStr = Instance.new("UIStroke"); ccdStr.Color = Theme.CardStroke; ccdStr.Thickness = 1; ccdStr.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; ccdStr.Parent = CfgCreateDrawer
    local CfgCreateName = Instance.new("TextBox")
    CfgCreateName.Size = UDim2.new(1, -74, 0, 26)
    CfgCreateName.Position = UDim2.new(0, 6, 0, 5)
    CfgCreateName.BackgroundColor3 = Theme.Card
    CfgCreateName.BorderSizePixel = 0
    CfgCreateName.Font = Enum.Font.Gotham
    CfgCreateName.TextSize = 11
    CfgCreateName.TextColor3 = Theme.Text
    CfgCreateName.PlaceholderText = "New config name..."
    CfgCreateName.PlaceholderColor3 = Theme.TextMuted
    CfgCreateName.Text = ""
    CfgCreateName.TextXAlignment = Enum.TextXAlignment.Left
    CfgCreateName.ClearTextOnFocus = false
    CfgCreateName.ZIndex = 132
    CfgCreateName.Parent = CfgCreateDrawer
    local ccnCor = Instance.new("UICorner"); ccnCor.CornerRadius = UDim.new(0, 5); ccnCor.Parent = CfgCreateName
    local ccnPad = Instance.new("UIPadding"); ccnPad.PaddingLeft = UDim.new(0, 6); ccnPad.PaddingRight = UDim.new(0, 6); ccnPad.Parent = CfgCreateName
    local CfgCreateConfirm = Instance.new("TextButton")
    CfgCreateConfirm.Text = "Create"
    CfgCreateConfirm.Size = UDim2.new(0, 58, 0, 26)
    CfgCreateConfirm.Position = UDim2.new(1, -64, 0, 5)
    CfgCreateConfirm.BackgroundColor3 = Theme.Accent
    CfgCreateConfirm.BorderSizePixel = 0
    CfgCreateConfirm.Font = Enum.Font.GothamBold
    CfgCreateConfirm.TextSize = 11
    CfgCreateConfirm.TextColor3 = Color3.fromRGB(255, 255, 255)
    CfgCreateConfirm.AutoButtonColor = false
    CfgCreateConfirm.ZIndex = 132
    CfgCreateConfirm.Parent = CfgCreateDrawer
    local cccCor = Instance.new("UICorner"); cccCor.CornerRadius = UDim.new(0, 5); cccCor.Parent = CfgCreateConfirm
    Theme.RegisterAccent(CfgCreateConfirm, "BackgroundColor3")

    -- Search box inside Config Flyout
    local CfgSearchWrap = Instance.new("Frame")
    CfgSearchWrap.Size = UDim2.new(1, 0, 0, 28)
    CfgSearchWrap.BackgroundColor3 = Theme.Input
    CfgSearchWrap.BorderSizePixel = 0
    CfgSearchWrap.LayoutOrder = 5
    CfgSearchWrap.ZIndex = 131
    CfgSearchWrap.Parent = CfgFlyCard
    local cswCor = Instance.new("UICorner"); cswCor.CornerRadius = UDim.new(0, 6); cswCor.Parent = CfgSearchWrap
    local cswStr = Instance.new("UIStroke"); cswStr.Color = Theme.CardStroke; cswStr.Thickness = 1; cswStr.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; cswStr.Parent = CfgSearchWrap
    local cswIc = Instance.new("ImageLabel")
    cswIc.Size = UDim2.fromOffset(13, 13); cswIc.Position = UDim2.new(0, 8, 0.5, -6.5)
    cswIc.BackgroundTransparency = 1; cswIc.Image = "rbxassetid://10723366550"; cswIc.ImageColor3 = Theme.TextMuted; cswIc.ZIndex = 132; cswIc.Parent = CfgSearchWrap
    local CfgSearchBox = Instance.new("TextBox")
    CfgSearchBox.Size = UDim2.new(1, -30, 1, 0)
    CfgSearchBox.Position = UDim2.new(0, 26, 0, 0)
    CfgSearchBox.BackgroundTransparency = 1
    CfgSearchBox.Font = Enum.Font.Gotham
    CfgSearchBox.TextSize = 11.5
    CfgSearchBox.TextColor3 = Theme.Text
    CfgSearchBox.PlaceholderText = "Search configs..."
    CfgSearchBox.PlaceholderColor3 = Theme.TextMuted
    CfgSearchBox.Text = ""
    CfgSearchBox.TextXAlignment = Enum.TextXAlignment.Left
    CfgSearchBox.ClearTextOnFocus = false
    CfgSearchBox.ZIndex = 132
    CfgSearchBox.Parent = CfgSearchWrap

    local CfgScroll = Instance.new("ScrollingFrame")
    CfgScroll.Size = UDim2.new(1, 0, 0, 140)
    CfgScroll.BackgroundTransparency = 1
    CfgScroll.BorderSizePixel = 0
    CfgScroll.ScrollBarThickness = 3
    CfgScroll.ScrollBarImageColor3 = Theme.Accent
    CfgScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    CfgScroll.LayoutOrder = 6
    CfgScroll.ZIndex = 131
    CfgScroll.Parent = CfgFlyCard
    local CfgScrollPad = Instance.new("UIPadding")
    CfgScrollPad.PaddingTop = UDim.new(0, 2)
    CfgScrollPad.PaddingBottom = UDim.new(0, 2)
    CfgScrollPad.PaddingLeft = UDim.new(0, 2)
    CfgScrollPad.PaddingRight = UDim.new(0, 4)
    CfgScrollPad.Parent = CfgScroll
    local CfgListLayout = Instance.new("UIListLayout")
    CfgListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    CfgListLayout.Padding = UDim.new(0, 4)
    CfgListLayout.Parent = CfgScroll

    -- Footer: Auto Save toggle + Autoload scope toggle
    local CfgFooter = Instance.new("Frame")
    CfgFooter.Name = "Footer"
    CfgFooter.Size = UDim2.new(1, 0, 0, 28)
    CfgFooter.BackgroundTransparency = 1
    CfgFooter.LayoutOrder = 7
    CfgFooter.ZIndex = 131
    CfgFooter.Parent = CfgFlyCard
    local CfgFootDiv = Instance.new("Frame")
    CfgFootDiv.Size = UDim2.new(1, 0, 0, 1)
    CfgFootDiv.BackgroundColor3 = Theme.CardStroke
    CfgFootDiv.BackgroundTransparency = 0.45
    CfgFootDiv.BorderSizePixel = 0
    CfgFootDiv.ZIndex = 132
    CfgFootDiv.Parent = CfgFooter

    local CfgAutoSaveBtn = Instance.new("TextButton")
    CfgAutoSaveBtn.Name = "AutoSaveToggle"
    CfgAutoSaveBtn.Text = ""
    CfgAutoSaveBtn.Size = UDim2.new(0.54, -3, 0, 22)
    CfgAutoSaveBtn.Position = UDim2.new(0, 0, 0, 6)
    CfgAutoSaveBtn.BackgroundColor3 = Theme.Input
    CfgAutoSaveBtn.BackgroundTransparency = 0.35
    CfgAutoSaveBtn.BorderSizePixel = 0
    CfgAutoSaveBtn.AutoButtonColor = false
    CfgAutoSaveBtn.ZIndex = 132
    CfgAutoSaveBtn.Parent = CfgFooter
    local casCor = Instance.new("UICorner"); casCor.CornerRadius = UDim.new(0, 5); casCor.Parent = CfgAutoSaveBtn
    local CfgAutoSaveBox = Instance.new("Frame")
    CfgAutoSaveBox.Size = UDim2.fromOffset(13, 13)
    CfgAutoSaveBox.Position = UDim2.new(0, 6, 0.5, -6.5)
    CfgAutoSaveBox.BackgroundColor3 = Theme.Accent
    CfgAutoSaveBox.BorderSizePixel = 0
    CfgAutoSaveBox.ZIndex = 133
    CfgAutoSaveBox.Parent = CfgAutoSaveBtn
    local casbCor = Instance.new("UICorner"); casbCor.CornerRadius = UDim.new(0, 3); casbCor.Parent = CfgAutoSaveBox
    local casbStr = Instance.new("UIStroke"); casbStr.Color = Theme.CardStroke; casbStr.Thickness = 1; casbStr.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; casbStr.Parent = CfgAutoSaveBox
    local CfgAutoSaveTick = Instance.new("ImageLabel")
    CfgAutoSaveTick.Size = UDim2.fromOffset(9, 9)
    CfgAutoSaveTick.Position = UDim2.new(0.5, -4.5, 0.5, -4.5)
    CfgAutoSaveTick.BackgroundTransparency = 1
    CfgAutoSaveTick.Image = "rbxassetid://10709790644"
    CfgAutoSaveTick.ImageColor3 = Color3.fromRGB(255, 255, 255)
    CfgAutoSaveTick.ZIndex = 134
    CfgAutoSaveTick.Parent = CfgAutoSaveBox
    local CfgAutoSaveLbl = Instance.new("TextLabel")
    CfgAutoSaveLbl.Size = UDim2.new(1, -24, 1, 0)
    CfgAutoSaveLbl.Position = UDim2.new(0, 24, 0, 0)
    CfgAutoSaveLbl.BackgroundTransparency = 1
    CfgAutoSaveLbl.Font = Enum.Font.GothamMedium
    CfgAutoSaveLbl.TextSize = 10.5
    CfgAutoSaveLbl.TextColor3 = Theme.Text
    CfgAutoSaveLbl.TextXAlignment = Enum.TextXAlignment.Left
    CfgAutoSaveLbl.Text = "Auto Save"
    CfgAutoSaveLbl.ZIndex = 133
    CfgAutoSaveLbl.Parent = CfgAutoSaveBtn

    local CfgModeBtn = Instance.new("TextButton")
    CfgModeBtn.Name = "AutoloadModeToggle"
    CfgModeBtn.Size = UDim2.new(0.46, -3, 0, 22)
    CfgModeBtn.Position = UDim2.new(0.54, 3, 0, 6)
    CfgModeBtn.BackgroundColor3 = Theme.Input
    CfgModeBtn.BackgroundTransparency = 0.2
    CfgModeBtn.BorderSizePixel = 0
    CfgModeBtn.Font = Enum.Font.GothamMedium
    CfgModeBtn.TextSize = 10.5
    CfgModeBtn.TextColor3 = Theme.TextDim
    CfgModeBtn.Text = "All Acc"
    CfgModeBtn.AutoButtonColor = false
    CfgModeBtn.ZIndex = 132
    CfgModeBtn.Parent = CfgFooter
    local cmCor = Instance.new("UICorner"); cmCor.CornerRadius = UDim.new(0, 5); cmCor.Parent = CfgModeBtn
    local cmStr = Instance.new("UIStroke"); cmStr.Color = Theme.CardStroke; cmStr.Thickness = 1; cmStr.Transparency = 0.45; cmStr.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; cmStr.Parent = CfgModeBtn

    local function syncCfgFooter()
        local isAuto = (Config.ConfigAutoSaveEnabled ~= false)
        CfgAutoSaveBox.BackgroundColor3 = isAuto and Theme.Accent or Theme.Input
        CfgAutoSaveTick.Visible = isAuto
        CfgAutoSaveLbl.TextColor3 = isAuto and Theme.Text or Theme.TextDim
        CfgModeBtn.Text = (Config.AutoloadMode == "Current account only") and "This Acc" or "All Acc"
    end
    local function writeAutoloadFile(val)
        local accPath, globalPath = ConfigSys.GetAutoloadPaths()
        pcall(function()
            if makefolder and isfolder and not isfolder(ConfigSys.Folder) then makefolder(ConfigSys.Folder) end
            if writefile then
                if Config.AutoloadMode == "Current account only" then
                    writefile(accPath, val)
                    if delfile and isfile and isfile(globalPath) then delfile(globalPath) end
                else
                    writefile(globalPath, val)
                    if delfile and isfile and isfile(accPath) then delfile(accPath) end
                end
            end
        end)
    end
    syncCfgFooter()

    local cfgFlyoutOpen = false
    local cfgAnimTok = 0
    local cfgRowCount = 0
    local cfgTargetH = 294
    local function getFlyoutTargetPos()
        local okP, absPos, absSz = pcall(function() return ConfigPill.AbsolutePosition, ConfigPill.AbsoluteSize end)
        if not okP or not absPos then return nil, nil end
        local lx, ly = Theme._toGuiLocal(absPos.X, absPos.Y)
        local bounds = Theme._getGuiBounds()
        local fw = math.min(290, math.max(220, bounds.X - 16))
        local tx = math.clamp(lx - 2, 8, math.max(8, bounds.X - fw - 8))
        local ty = math.clamp(ly + absSz.Y + 4, 8, math.max(8, bounds.Y - cfgTargetH - 8))
        return tx, ty, fw
    end
    local function resizeCfgFlyout(animate)
        local rawH = math.max(CfgListLayout.AbsoluteContentSize.Y, cfgRowCount > 0 and (cfgRowCount * 36 - 4) or 0)
        local listH = math.clamp(rawH + 6, 38, 182)
        CfgScroll.Size = UDim2.new(1, 0, 0, listH)
        CfgScroll.CanvasSize = UDim2.new(0, 0, 0, rawH + 6)
        local cardH = 16 + 28 + 6 + 28 + 6 + listH + 6 + 28
        if CfgToast.Visible then cardH = cardH + 20 end
        if CfgImportDrawer.Visible then cardH = cardH + 74 end
        if CfgCreateDrawer.Visible then cardH = cardH + 42 end
        cfgTargetH = cardH + 4
        local bounds = Theme._getGuiBounds()
        local fw = math.min(290, math.max(220, bounds.X - 16))
        local targetSz = UDim2.fromOffset(fw, cfgTargetH)
        if animate and CfgFlyout.Visible then
            TweenService:Create(CfgFlyout, TweenInfo.new(0.16, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Size = targetSz }):Play()
        else
            CfgFlyout.Size = targetSz
        end
    end
    local function positionCfgFlyout(animate)
        local tx, ty = getFlyoutTargetPos()
        if not tx then return end
        local targetPos = UDim2.fromOffset(tx, ty)
        if animate and CfgFlyout.Visible then
            TweenService:Create(CfgFlyout, TweenInfo.new(0.16, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Position = targetPos }):Play()
        else
            CfgFlyout.Position = targetPos
        end
    end

    local function rebuildCfgFlyoutList(animate)
        for _, ch in ipairs(CfgScroll:GetChildren()) do
            if ch:IsA("Frame") or ch:IsA("TextButton") then ch:Destroy() end
        end
        local q = CfgSearchBox.Text:lower():gsub("^%s+", ""):gsub("%s+$", "")
        local active = ConfigSys.CurrentProfile or "Default"
        local autoProf = ConfigSys.AutoloadProfile
        local names = ConfigSys.GetProfileList()
        local order = 0
        for _, name in ipairs(names) do
            if q == "" or name:lower():find(q, 1, true) then
                order = order + 1
                local isActive = (name == active)
                local isAuto = (autoProf == name)
                local hasDel = (name ~= "Default")
                local row = Instance.new("Frame")
                row.Size = UDim2.new(1, -2, 0, 32)
                row.BackgroundColor3 = isActive and Color3.fromRGB(34, 36, 50) or Theme.Input
                row.BorderSizePixel = 0
                row.LayoutOrder = isAuto and 0 or order
                row.ZIndex = 132
                row.Parent = CfgScroll
                local rCor = Instance.new("UICorner"); rCor.CornerRadius = UDim.new(0, 7); rCor.Parent = row
                local rStr = Instance.new("UIStroke")
                rStr.Color = isActive and Theme.Accent or Theme.CardStroke
                rStr.Thickness = isActive and 1.2 or 1
                rStr.Transparency = isActive and 0.2 or 0.55
                rStr.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                rStr.Parent = row

                local loadHit = Instance.new("TextButton")
                loadHit.Text = ""
                loadHit.Size = UDim2.new(1, hasDel and -106 or -80, 1, 0)
                loadHit.BackgroundTransparency = 1
                loadHit.AutoButtonColor = false
                loadHit.ZIndex = 133
                loadHit.Parent = row
                local rLbl = Instance.new("TextLabel")
                rLbl.Size = UDim2.new(1, -12, 1, 0)
                rLbl.Position = UDim2.new(0, 10, 0, 0)
                rLbl.BackgroundTransparency = 1
                rLbl.Font = isActive and Enum.Font.GothamBold or Enum.Font.GothamMedium
                rLbl.TextSize = 11.5
                rLbl.TextColor3 = isActive and Theme.Text or Theme.TextDim
                rLbl.TextXAlignment = Enum.TextXAlignment.Left
                rLbl.TextTruncate = Enum.TextTruncate.AtEnd
                rLbl.Text = name
                rLbl.ZIndex = 134
                rLbl.Parent = loadHit
                loadHit.MouseButton1Click:Connect(function()
                    if ConfigSys.FlushAutoSave then ConfigSys.FlushAutoSave() end
                    ConfigSys.LoadProfile(name, false)
                    if ConfigSys.OnProfilesChanged then pcall(ConfigSys.OnProfilesChanged) end
                    if Theme.RefreshTopConfigUI then Theme.RefreshTopConfigUI() end
                    showCfgToast("Loaded: " .. name, false)
                end)

                local starB, _ = makeMiniIconBtn(row, "rbxassetid://10734966248", hasDel and -104 or -78, 133, isAuto and Color3.fromRGB(250, 200, 75) or nil)
                if isAuto then starB.BackgroundColor3 = Color3.fromRGB(58, 48, 22) end
                starB.MouseButton1Click:Connect(function()
                    if ConfigSys.AutoloadProfile == name then
                        ConfigSys.AutoloadProfile = "none"
                        writeAutoloadFile("none")
                        showCfgToast("Unfollowed: " .. name, false)
                    else
                        ConfigSys.AutoloadProfile = name
                        writeAutoloadFile(name)
                        if ConfigSys.CurrentProfile ~= name then
                            if ConfigSys.FlushAutoSave then ConfigSys.FlushAutoSave() end
                            ConfigSys.LoadProfile(name, false)
                        end
                        showCfgToast("Followed & Auto-load: " .. name, false)
                    end
                    if ConfigSys.OnProfilesChanged then pcall(ConfigSys.OnProfilesChanged) end
                    if Theme.RefreshTopConfigUI then Theme.RefreshTopConfigUI() end
                end)
                local shareB, shareIc = makeMiniIconBtn(row, "rbxassetid://10709812159", hasDel and -78 or -52, 133)
                shareB.MouseButton1Click:Connect(function()
                    local code, err = ConfigSys.ExportShareCode(name)
                    if code then
                        local clipFn = setclipboard or toclipboard or set_clipboard
                        if clipFn then pcall(clipFn, code) end
                        flashIconCheck(shareIc, "rbxassetid://10709812159", Theme.TextDim)
                        showCfgToast(clipFn and ("Copied code (" .. tostring(#code) .. " chars)") or "Clipboard unsupported", not clipFn)
                    else
                        showCfgToast(err or "Export failed", true)
                    end
                end)
                local saveB, saveIc = makeMiniIconBtn(row, "rbxassetid://10734941499", hasDel and -52 or -26, 133)
                saveB.MouseButton1Click:Connect(function()
                    ConfigSys.CurrentProfile = name
                    ConfigSys.SaveProfile(name)
                    flashIconCheck(saveIc, "rbxassetid://10734941499", Theme.TextDim)
                    if ConfigSys.OnProfilesChanged then pcall(ConfigSys.OnProfilesChanged) end
                    if Theme.RefreshTopConfigUI then Theme.RefreshTopConfigUI() end
                    showCfgToast("Saved: " .. name, false)
                end)
                if hasDel then
                    local delB, _ = makeMiniIconBtn(row, "rbxassetid://10747362393", -26, 133)
                    delB.MouseButton1Click:Connect(function()
                        pcall(function()
                            local pth = ConfigSys.Folder .. "/" .. name .. ".json"
                            if delfile and isfile and isfile(pth) then delfile(pth) end
                        end)
                        if ConfigSys.AutoloadProfile == name then
                            ConfigSys.AutoloadProfile = "none"
                            local accP, globP = ConfigSys.GetAutoloadPaths()
                            pcall(function()
                                if delfile and isfile and isfile(accP) then delfile(accP) end
                                if delfile and isfile and isfile(globP) then delfile(globP) end
                            end)
                        end
                        if ConfigSys.CurrentProfile == name then
                            ConfigSys.CurrentProfile = "Default"
                        end
                        if ConfigSys.OnProfilesChanged then pcall(ConfigSys.OnProfilesChanged) end
                        if Theme.RefreshTopConfigUI then Theme.RefreshTopConfigUI() end
                        showCfgToast("Deleted: " .. name, false)
                    end)
                end
            end
        end
        cfgRowCount = order
        syncCfgFooter()
        resizeCfgFlyout(animate)
        if cfgFlyoutOpen then positionCfgFlyout(animate) end
    end

    CfgAutoSaveBtn.MouseButton1Click:Connect(function()
        local newVal = not (Config.ConfigAutoSaveEnabled ~= false)
        Config.ConfigAutoSaveEnabled = newVal
        ConfigSys.SaveProfile(ConfigSys.CurrentProfile or "Default")
        syncCfgFooter()
        showCfgToast("Auto Save: " .. (newVal and "ON" or "OFF"), false)
    end)
    CfgModeBtn.MouseButton1Click:Connect(function()
        local newMode = (Config.AutoloadMode == "Current account only") and "All accounts" or "Current account only"
        Config.AutoloadMode = newMode
        if ConfigSys.AutoloadProfile and ConfigSys.AutoloadProfile ~= "none" then
            writeAutoloadFile(ConfigSys.AutoloadProfile)
        end
        syncCfgFooter()
        showCfgToast("Autoload: " .. newMode, false)
    end)

    Theme.CloseConfigFlyout = function()
        if not cfgFlyoutOpen then return end
        cfgFlyoutOpen = false
        cfgAnimTok = cfgAnimTok + 1
        local tok = cfgAnimTok
        TweenService:Create(CfgChevIcon, TweenInfo.new(0.16), { Rotation = 0 }):Play()
        TweenService:Create(CfgPillStroke, TweenInfo.new(0.16), { Color = Theme.CardStroke }):Play()
        local tOut = TweenService:Create(CfgFlyout, TweenInfo.new(0.13, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            GroupTransparency = 1,
            Position = UDim2.fromOffset(CfgFlyout.Position.X.Offset, CfgFlyout.Position.Y.Offset - 6),
        })
        TweenService:Create(CfgFlyScale, TweenInfo.new(0.13, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Scale = 0.95 }):Play()
        tOut.Completed:Connect(function()
            if tok == cfgAnimTok and not cfgFlyoutOpen then
                CfgFlyout.Visible = false
                CfgImportDrawer.Visible = false
                CfgCreateDrawer.Visible = false
            end
        end)
        tOut:Play()
    end
    Theme.RefreshTopConfigUI = function()
        CfgPillLabel.Text = ConfigSys.CurrentProfile or "Default"
        syncCfgFooter()
        if cfgFlyoutOpen then
            rebuildCfgFlyoutList(true)
        end
    end

    QuickSaveBtn.MouseEnter:Connect(function()
        TweenService:Create(QuickSaveIcon, TweenInfo.new(0.14), { ImageColor3 = Theme.Text }):Play()
    end)
    QuickSaveBtn.MouseLeave:Connect(function()
        TweenService:Create(QuickSaveIcon, TweenInfo.new(0.14), { ImageColor3 = Theme.TextDim }):Play()
    end)
    QuickSaveBtn.MouseButton1Click:Connect(function()
        local prof = ConfigSys.CurrentProfile or "Default"
        ConfigSys.SaveProfile(prof)
        flashIconCheck(QuickSaveIcon, "rbxassetid://10734941499", Theme.TextDim)
        if ConfigSys.OnProfilesChanged then pcall(ConfigSys.OnProfilesChanged) end
    end)

    CfgDropTrigger.MouseButton1Click:Connect(function()
        if cfgFlyoutOpen then
            Theme.CloseConfigFlyout()
        else
            if Theme._closeAllFlyouts then pcall(Theme._closeAllFlyouts) end
            cfgAnimTok = cfgAnimTok + 1
            cfgFlyoutOpen = true
            CfgImportDrawer.Visible = false
            CfgCreateDrawer.Visible = false
            rebuildCfgFlyoutList(false)
            local tx, ty = getFlyoutTargetPos()
            if tx then
                CfgFlyout.Position = UDim2.fromOffset(tx, ty - 8)
            end
            CfgFlyout.GroupTransparency = 1
            CfgFlyScale.Scale = 0.94
            CfgFlyout.Visible = true
            local openInfo = TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
            TweenService:Create(CfgFlyout, openInfo, {
                GroupTransparency = 0,
                Position = tx and UDim2.fromOffset(tx, ty) or CfgFlyout.Position,
            }):Play()
            TweenService:Create(CfgFlyScale, openInfo, { Scale = 1 }):Play()
            TweenService:Create(CfgChevIcon, TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Rotation = 180 }):Play()
            TweenService:Create(CfgPillStroke, TweenInfo.new(0.16), { Color = Theme.Accent }):Play()
        end
    end)

    CfgImportToggleBtn.MouseButton1Click:Connect(function()
        CfgCreateDrawer.Visible = false
        CfgImportDrawer.Visible = not CfgImportDrawer.Visible
        resizeCfgFlyout(true)
        positionCfgFlyout(true)
    end)
    CfgNewToggleBtn.MouseButton1Click:Connect(function()
        CfgImportDrawer.Visible = false
        CfgCreateDrawer.Visible = not CfgCreateDrawer.Visible
        resizeCfgFlyout(true)
        positionCfgFlyout(true)
    end)
    CfgShareCurBtn.MouseButton1Click:Connect(function()
        local prof = ConfigSys.CurrentProfile or "Default"
        local code, err = ConfigSys.ExportShareCode(prof)
        if code then
            local clipFn = setclipboard or toclipboard or set_clipboard
            if clipFn then pcall(clipFn, code) end
            flashIconCheck(CfgShareCurIc, "rbxassetid://10747366434", Theme.TextDim)
            showCfgToast(clipFn and ("Copied " .. prof .. " (" .. tostring(#code) .. " chars)") or "Clipboard unsupported", not clipFn)
        else
            showCfgToast(err or "Export failed", true)
        end
    end)
    CfgImportConfirm.MouseButton1Click:Connect(function()
        local okI, res = ConfigSys.ImportShareCode(CfgImportBox.Text, CfgImportName.Text)
        if okI then
            CfgImportBox.Text = ""
            CfgImportName.Text = ""
            CfgImportDrawer.Visible = false
            rebuildCfgFlyoutList(true)
            showCfgToast("Imported: " .. tostring(res), false)
        else
            showCfgToast(tostring(res or "Invalid code"), true)
        end
    end)
    CfgCreateConfirm.MouseButton1Click:Connect(function()
        local nm = CfgCreateName.Text:gsub("[^%w%-%_%s]", ""):gsub("^%s+", ""):gsub("%s+$", "")
        if nm == "" then nm = "Profile_" .. tostring(#ConfigSys.GetProfileList()) end
        ConfigSys.CurrentProfile = nm
        ConfigSys.SaveProfile(nm)
        CfgCreateName.Text = ""
        CfgCreateDrawer.Visible = false
        if ConfigSys.OnProfilesChanged then pcall(ConfigSys.OnProfilesChanged) end
        Theme.RefreshTopConfigUI()
        showCfgToast("Created: " .. nm, false)
    end)
    CfgSearchBox:GetPropertyChangedSignal("Text"):Connect(function()
        if cfgFlyoutOpen then rebuildCfgFlyoutList(true) end
    end)
    CfgToast:GetPropertyChangedSignal("Visible"):Connect(function()
        if cfgFlyoutOpen then resizeCfgFlyout(true); positionCfgFlyout(true) end
    end)
    ConnectUI(UserInputService.InputBegan, function(input)
        if not cfgFlyoutOpen then return end
        local ftb = UserInputService:GetFocusedTextBox()
        if ftb and ftb:IsDescendantOf(CfgFlyout) then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            local p = input.Position
            local function inBox(gui)
                if not gui or not gui.Visible then return false end
                local ap, as = gui.AbsolutePosition, gui.AbsoluteSize
                return p.X >= ap.X and p.X <= ap.X + as.X and p.Y >= ap.Y and p.Y <= ap.Y + as.Y
            end
            if not inBox(CfgFlyout) and not inBox(ConfigPill) then
                Theme.CloseConfigFlyout()
            end
        end
    end)
    end

    do
    local LangBtn = Instance.new("TextButton")
    LangBtn.Name = "Nexara_LangBtn"
    LangBtn.Text = (Config.UI_Language == "TH") and "TH" or "EN"
    LangBtn.Font = Enum.Font.GothamBold
    LangBtn.TextSize = 11.5
    LangBtn.TextColor3 = Theme.TextDim
    LangBtn.BackgroundColor3 = Theme.Input
    LangBtn.Size = UDim2.fromOffset(38, 32)
    LangBtn.Position = UDim2.new(1, -122, 0.5, -16)
    LangBtn.BorderSizePixel = 0
    LangBtn.AutoButtonColor = false
    LangBtn.ZIndex = 16
    LangBtn.Parent = TopBar
    local LangCorner = Instance.new("UICorner")
    LangCorner.CornerRadius = UDim.new(0, 6)
    LangCorner.Parent = LangBtn
    local LangStroke = Instance.new("UIStroke")
    LangStroke.Color = Theme.CardStroke
    LangStroke.Thickness = 1
    LangStroke.Parent = LangBtn

    local TH_MAP = {
        ["Search features..."] = "ค้นหาฟีเจอร์...",
        ["Player ESP"] = "มองผู้เล่น",
        ["Survivor"] = "ผู้รอดชีวิต",
        ["Killer"] = "ฆาตกร",
        ["Objects ESP"] = "มองของในแมพ",
        ["Miscellaneous"] = "ทั่วไป",
        ["General"] = "ทั่วไป",
        ["Players"] = "ผู้เล่น",
        ["Lightings"] = "แสงและภาพ",
        ["World Custom"] = "แต่งแมพ",
        ["Cosmetics"] = "คอสเมติก",
        ["Legit"] = "ช่วยเล่น",
        ["Parry"] = "แพรี่",
        ["Player list"] = "คนในห้อง",
        ["Settings"] = "ตั้งค่า",
        ["Survivor ESP"] = "มองผู้รอดชีวิต",
        ["Killer ESP"] = "มองฆาตกร",
        ["Skeleton"] = "เส้นกระดูก",
        ["Chams"] = "ออร่า",
        ["Cooldowns"] = "คูลดาวน์",
        ["Item Icon"] = "ไอคอนไอเทมใต้เท้า",
        ["Skills & Alerts"] = "สกิลและแจ้งเตือน",
        ["Effects"] = "เอฟเฟกต์",
        ["Generators"] = "เครื่องปั่นไฟ",
        ["Exit Gates"] = "ประตูทางออก",
        ["Pumpkins (Event)"] = "ฟักทอง (อีเวนต์)",
        ["Pallets & Vaults"] = "ไม้และหน้าต่าง",
        ["Traps & Hazards"] = "กับดักและซอมบี้",
        ["Camera"] = "กล้อง",
        ["Custom Camera"] = "ปรับมุมกล้อง",
        ["Camera Preset"] = "พรีเซ็ตมุมกล้อง",
        ["Position & Angle"] = "ตำแหน่งและระยะ",
        ["Lock Distance"] = "ล็อคระยะกล้อง",
        ["Wall Collision"] = "กันกล้องทะลุกำแพง",
        ["Shoulder Offset (X)"] = "เยื้องซ้าย-ขวา (X)",
        ["Height Offset (Y)"] = "ความสูงกล้อง (Y)",
        ["Depth Offset (Z)"] = "ระยะหน้า-หลัง (Z)",
        ["Reset Custom Camera"] = "รีเซ็ตมุมกล้อง",
        ["Movement Lag"] = "แรงหน่วงกล้อง (DBD)",
        ["Fast Vault"] = "ข้ามหน้าต่างไว",
        ["Vault Speed"] = "ความเร็วข้ามหน้าต่าง",
        ["Fake Perk"] = "เปิร์กจำลอง (Fake Perk)",
        ["Quick Recovery"] = "วิ่งพุ่งหลังข้ามหน้าต่าง",
        ["Perfect Landing"] = "ตกที่สูงวิ่งพุ่ง (Perfect Landing)",
        ["Boost"] = "บูสต์",
        ["Speed Boost"] = "วิ่งไวถาวร (Speed Boost)",
        ["No Turn Slow"] = "เลี้ยวไม่สโลว์ (No Turn Slow)",
        ["Flowstate"] = "ข้ามไว (Flowstate)",
        ["Cooldown"] = "คูลดาวน์",
        ["Auto Dodge"] = "หลบสกิลออโต้",
        ["Avatar Copier"] = "ก๊อปปี้ชุด",
        ["Auto Skill Check"] = "เช็คสกิลออโต้",
        ["Flashlight"] = "ไฟฉาย",
        ["Fake Look"] = "หันหลังหลอก",
        ["Auto Pallet"] = "พับไม้ออโต้",
        ["Warp to Pallet"] = "วาร์ปพับไม้",
        ["Combat"] = "ต่อสู้",
        ["Visuals"] = "การแสดงผล",
        ["Auto Parry"] = "ออโต้แพรี่",
        ["Killer Skills"] = "สกิลฆาตกร",
        ["Menu"] = "เมนู",
        ["Hit Logs"] = "ประวัติการตี",
        ["Configs"] = "คอนฟิก",
        ["Enabled"] = "เปิดใช้งาน",
        ["Boxes"] = "กรอบ",
        ["Name"] = "ชื่อ",
        ["Distance"] = "ระยะ",
        ["Status"] = "สถานะ",
        ["Thickness"] = "ความหนา",
        ["Max Distance"] = "ระยะสูงสุด",
        ["Fill Opacity"] = "ความทึบสีด้านใน",
        ["Name Killer"] = "ชื่อฆาตกร",
        ["Mask Alert"] = "เตือนสลับหน้ากาก",
        ["Lobby"] = "ล็อบบี้",
        ["Killer Reveal Popup"] = "แจ้งเตือนฆาตกรหน้าล็อบบี้",
        ["Collision"] = "การชนตัว",
        ["No Killer Collision"] = "เดินทะลุฆาตกร (กันติด 720)",
        ["Skill Cooldowns"] = "คูลดาวน์สกิล",
        ["Icon Size"] = "ขนาดไอคอน",
        ["Custom Red Stain"] = "แต่งแสงแดงฆาตกร",
        ["Progress"] = "เปอร์เซ็นต์",
        ["Tracers"] = "เส้นชี้เป้า",
        ["Pallet Chams"] = "ออร่าไม้",
        ["Pallet Name"] = "ชื่อไม้",
        ["Pallet Distance"] = "ระยะไม้",
        ["Pallet Max Distance"] = "ระยะมองไม้",
        ["Window Chams"] = "ออร่าหน้าต่าง",
        ["Window Name"] = "ชื่อหน้าต่าง",
        ["Window Distance"] = "ระยะหน้าต่าง",
        ["Window Max Distance"] = "ระยะมองหน้าต่าง",
        ["Bear Trap Chams"] = "ออร่ากับดักหมี",
        ["Bear Trap Name"] = "ชื่อกับดักหมี",
        ["Bear Trap Distance"] = "ระยะกับดักหมี",
        ["Bear Trap Max Distance"] = "ระยะมองกับดักหมี",
        ["Zombie Chams"] = "ออร่าซอมบี้",
        ["Zombie Name"] = "ชื่อซอมบี้",
        ["Zombie Distance"] = "ระยะซอมบี้",
        ["Zombie Max Distance"] = "ระยะมองซอมบี้",
        ["Field of View"] = "มุมกล้อง (FOV)",
        ["Stretched Screen"] = "ยืดหน้าจอ",
        ["Always Fast Vault"] = "ข้ามหน้าต่างไวตลอด",
        ["Auto Crouch (Abyss Slash)"] = "ก้มหลบคลื่นดาบ (Abyss)",
        ["Auto Dodge (Veil Spear)"] = "หลบหอกออโต้ (Veil)",
        ["Enable Copy Avatar"] = "เปิดก๊อปปี้ชุด",
        ["Blur Name"] = "เบลอชื่อ",
        ["Saved Usernames"] = "ชื่อที่บันทึกไว้",
        ["Copy Avatar"] = "ก๊อปปี้ชุด",
        ["Reset Avatar"] = "คืนค่าชุดเดิม",
        ["Generator Skill Check"] = "เช็คสกิลเครื่องปั่นไฟ",
        ["Bear Trap Skill Check"] = "เช็คสกิลกับดักหมี",
        ["Flashlight Blind Progress"] = "แถบส่องไฟฉาย",
        ["Flashlight Lock"] = "ล็อคไฟฉาย (หน้าฆาตกร)",
        ["Backwards Look"] = "หันหลังหลอก",
        ["Movement"] = "การเคลื่อนไหว",
        ["Moonwalk"] = "มูนวอล์ค",
        ["Anti Fall Slow"] = "กันสโลว์ตกที่สูง",
        ["Killer Distance"] = "ระยะฆาตกร",
        ["Dead Hard"] = "พุ่งตัวสั้น (Dead Hard)",
        ["Riot Shield"] = "โล่พุ่งชน (Riot Shield)",
        ["Rotation Changer"] = "ปรับความเร็วเลี้ยวโล่",
        ["Turn Speed"] = "ความเร็ว",
        ["Speed"] = "ความเร็ว",
        ["Riot Shield Aim"] = "ล็อคเป้าพุ่งโล่ (หลบสิ่งกีดขวาง)",
        ["Dash Distance"] = "ระยะพุ่ง",
        ["Dash Cooldown"] = "คูลดาวน์พุ่ง",
        ["Floating Button"] = "ปุ่มลอยบนหน้าจอ",
        ["Hook Butcher"] = "ล็อคตะขอ (Butcher)",
        ["Dash Lock"] = "ล็อคเป้าพุ่ง M2",
        ["Lunge Lock"] = "ล็อคเป้าพุ่งตี",
        ["Lighting"] = "แสงสว่าง",
        ["Fullbright"] = "แมพสว่างทั้งฉาก",
        ["No Fog"] = "ปิดหมอก",
        ["Time & Lighting"] = "เวลาและแสง",
        ["Fog & Atmosphere"] = "หมอกและบรรยากาศ",
        ["Sky & Clouds"] = "ท้องฟ้าและเมฆ",
        ["Post-Processing"] = "ปรับสีภาพ",
        ["World Surfaces & Terrain"] = "พื้นผิวและน้ำ",
        ["Map Effects"] = "เอฟเฟกต์แมพ",
        ["Enable Time & Lighting"] = "เปิดปรับเวลาและแสง",
        ["Clock Time"] = "เวลาในแมพ",
        ["Brightness"] = "ความสว่าง",
        ["Exposure"] = "ค่าแสง",
        ["Diffuse Scale"] = "แสงสะท้อนพื้นผิว",
        ["Specular Scale"] = "ความเงาวัตถุ",
        ["Disable Shadows"] = "ปิดเงา",
        ["Enable Fog & Atmosphere"] = "เปิดแต่งหมอก",
        ["Fog Distance"] = "ระยะหมอก",
        ["Fog Density"] = "ความหนาหมอก",
        ["Atmo Haze"] = "หมอกบรรยากาศ",
        ["Atmo Glare"] = "แสงสะท้อนบรรยากาศ",
        ["Enable Custom Skybox"] = "เปลี่ยนท้องฟ้า",
        ["Skybox Preset"] = "แบบท้องฟ้า",
        ["Star Count"] = "จำนวนดาว",
        ["Show Sun & Moon"] = "โชว์ดวงอาทิตย์/จันทร์",
        ["Enable Clouds"] = "เปิดเมฆ",
        ["Cloud Cover"] = "ปริมาณเมฆ",
        ["Cloud Density"] = "ความหนาเมฆ",
        ["Enable Color Grading"] = "เปิดแต่งสีภาพ",
        ["Contrast"] = "คอนทราสต์",
        ["Saturation"] = "ความสดสี",
        ["Tint Brightness"] = "ความสว่างโทนสี",
        ["Disable Blur & DoF"] = "ปิดเบลอฉากหลัง",
        ["Disable Bloom"] = "ปิดแสงฟุ้ง",
        ["Disable SunRays"] = "ปิดลำแสงอาทิตย์",
        ["Smooth World (FPS Boost)"] = "ลดพื้นผิว (เพิ่ม FPS)",
        ["Hide Scene Particles"] = "ซ่อนเอฟเฟกต์ฉาก",
        ["Custom Water"] = "แต่งน้ำ",
        ["Water Transparency"] = "ความใสน้ำ",
        ["Water Wave Size"] = "ขนาดคลื่น",
        ["Water Wave Speed"] = "ความเร็วคลื่น",
        ["Reset World Custom"] = "รีเซ็ตแต่งแมพ",
        ["Weather Mode"] = "สภาพอากาศ",
        ["Weather Intensity"] = "ความแรงอากาศ",
        ["Lightning Flash"] = "ฟ้าแลบ",
        ["Screen Vignette"] = "ขอบจอมืด",
        ["Custom Bloom"] = "แสงฟุ้ง",
        ["Bloom Intensity"] = "ความแรงแสงฟุ้ง",
        ["SunRays Boost"] = "เร่งลำแสงอาทิตย์",
        ["SunRays Intensity"] = "ความแรงลำแสง",
        ["Personal Lantern"] = "ตะเกียงส่วนตัว",
        ["Lantern Range"] = "ระยะตะเกียง",
        ["Headwear & Halo"] = "หมวกและวงแหวน",
        ["Wings"] = "ปีก",
        ["Magic Circle"] = "วงเวทย์ใต้เท้า",
        ["Body & Motion FX"] = "เอฟเฟกต์ตัวละคร",
        ["China Hat"] = "หมวกงอบ",
        ["Floating Halo"] = "วงแหวนบนหัว",
        ["Halo Style"] = "แบบวงแหวน",
        ["Enable Wings"] = "เปิดปีก",
        ["Wing Style"] = "แบบปีก",
        ["Wing Size"] = "ขนาดปีก",
        ["Underfoot Sigil"] = "วงเวทย์ใต้เท้า",
        ["Sigil Style"] = "แบบวงเวทย์",
        ["Circle Radius"] = "ขนาดวง",
        ["Rotate Speed"] = "ความเร็วหมุน",
        ["Orbiting Orbs"] = "ลูกแก้ววนรอบตัว",
        ["Jump Shockwave"] = "คลื่นตอนกระโดด",
        ["Rainbow Chroma"] = "สีรุ้ง",
        ["Silent Aim"] = "ล็อคเป้า (Silent)",
        ["Aimbot"] = "ช่วยเล็ง",
        ["FOV Circle"] = "วง FOV",
        ["FOV Radius"] = "ขนาดวง FOV",
        ["Smoothness"] = "ความเนียน",
        ["Laser Tracer"] = "เส้นเลเซอร์",
        ["Laser Size"] = "ขนาดเส้นเลเซอร์",
        ["Laser Duration"] = "เวลาเส้นเลเซอร์",
        ["Hitmarker"] = "เป้าแจ้งเตือนยิงโดน",
        ["Hitmarker Position"] = "ตำแหน่ง Hitmarker",
        ["Hitmarker Sound"] = "เสียงยิงโดน",
        ["Hit Sound Volume"] = "ความดังเสียงยิงโดน",
        ["Throw Lineup"] = "เส้นเล็งปาหอก",
        ["Auto Target"] = "สลับเป้าโล่งอัตโนมัติ",
        ["Wall Check"] = "เช็คกำแพง",
        ["Crosshair"] = "เป้าเล็ง",
        ["Crosshair Size"] = "ขนาดเป้าเล็ง",
        ["Target Name"] = "ชื่อเป้าหมาย",
        ["Parry Radius"] = "ระยะแพรี่",
        ["Radius Circle"] = "วงระยะแพรี่",
        ["Legit Mode"] = "โหมดเนียน (ยกบล็อกสมจริง)",
        ["Anti-Fake (Beta)"] = "กันหลอกสบัดหนี (Beta)",
        ["Frenzy Slash"] = "แพรี่ Frenzy Slash",
        ["Shadow Leap"] = "แพรี่ Shadow Leap",
        ["Dark Severance"] = "แพรี่ Dark Severance",
        ["Chainsaw Dash"] = "แพรี่ Chainsaw Dash",
        ["Menu Keybind"] = "ปุ่มเปิด/ปิดเมนู",
        ["Anti-AFK"] = "กันเด้ง AFK",
        ["Minimize UI on Start"] = "ย่อเมนูตอนเริ่ม",
        ["Lock GUI"] = "ล็อคเมนู (กันลากหลุด)",
        ["UI Font"] = "ฟอนต์เมนู",
        ["Unload"] = "ปิดสคริปต์",
        ["Show Keybinds List"] = "โชว์รายการคีย์ลัด",
        ["Streamer Mode"] = "โหมดสตรีมเมอร์",
        ["Spectator List"] = "รายชื่อคนดูจอ",
        ["Hit Log"] = "แจ้งเตือนการตี",
        ["Auto Save Config"] = "เซฟคอนฟิกอัตโนมัติ",
        ["Autoload mode"] = "โหลดคอนฟิกอัตโนมัติ",
        ["Refresh list"] = "รีเฟรชรายการ",
        ["Save"] = "บันทึก",
        ["Load"] = "โหลด",
        ["Delete"] = "ลบ",
        ["Create"] = "สร้างใหม่",
        ["Auto Farm"] = "ฟาร์มอัตโนมัติ",
        ["Pumpkin Farm"] = "ฟาร์มฟักทอง",
        ["Auto Farm Pumpkins"] = "เดินฟาร์มฟักทอง (Pathfinding)",
        ["Auto Crush Near Pumpkin"] = "เหยียบฟักทองใกล้อัตโนมัติ",
        ["Vault & Pallet Loop"] = "ข้ามหน้าต่าง / วนไม้ & พับไม้",
        ["Avoid Killer Radius"] = "ระยะหลบฆาตกร",
        ["Server Hop"] = "ย้ายเซิร์ฟเวอร์",
        ["Same Region First"] = "หาโซนเดียวกันก่อน",
        ["Hop Server (Starting Soon)"] = "ย้ายเซิร์ฟ (หาห้องใกล้เริ่ม)",
    }

    local function trText(s, lang)
        if lang ~= "TH" then return s end
        if TH_MAP[s] then return TH_MAP[s] end
        local a, b = s:match("^(.-)%s+>%s+(.-)$")
        if a and b then
            return (TH_MAP[a] or a) .. "  >  " .. (TH_MAP[b] or b)
        end
        return s
    end

    local function ApplyLanguage(lang)
        lang = (lang == "TH") and "TH" or "EN"
        Config.UI_Language = lang
        LangBtn.Text = lang
        LangBtn.TextColor3 = (lang == "TH") and Color3.fromRGB(255, 255, 255) or Theme.TextDim
        LangStroke.Color = (lang == "TH") and Theme.Accent or Theme.CardStroke
        if SearchInput then
            local origPh = SearchInput:GetAttribute("Nexara_OrigPh")
            if not origPh then
                origPh = SearchInput.PlaceholderText
                SearchInput:SetAttribute("Nexara_OrigPh", origPh)
            end
            SearchInput.PlaceholderText = trText(origPh, lang)
        end
        for _, inst in ipairs(MainFrame:GetDescendants()) do
            if inst ~= LangBtn and (inst:IsA("TextLabel") or inst:IsA("TextButton")) then
                local orig = inst:GetAttribute("Nexara_OrigEN")
                if not orig then
                    local cur = inst.Text
                    if type(cur) == "string" and (TH_MAP[cur] or cur:find("  >  ", 1, true)) then
                        orig = cur
                        inst:SetAttribute("Nexara_OrigEN", orig)
                    end
                end
                if orig then
                    inst.Text = trText(orig, lang)
                end
            end
        end
    end

    LangBtn.MouseEnter:Connect(function()
        TweenService:Create(LangBtn, TweenInfo.new(0.18), { BackgroundColor3 = Color3.fromRGB(40, 40, 52), TextColor3 = Color3.fromRGB(255, 255, 255) }):Play()
        TweenService:Create(LangStroke, TweenInfo.new(0.18), { Color = Theme.Accent }):Play()
    end)
    LangBtn.MouseLeave:Connect(function()
        local isTh = (Config.UI_Language == "TH")
        TweenService:Create(LangBtn, TweenInfo.new(0.18), { BackgroundColor3 = Theme.Input, TextColor3 = isTh and Color3.fromRGB(255, 255, 255) or Theme.TextDim }):Play()
        TweenService:Create(LangStroke, TweenInfo.new(0.18), { Color = isTh and Theme.Accent or Theme.CardStroke }):Play()
    end)
    Theme.TrText = trText
    Theme.ApplyLanguage = ApplyLanguage
    LangBtn.MouseButton1Click:Connect(function()
        ApplyLanguage((Config.UI_Language == "TH") and "EN" or "TH")
    end)
    end

    local SettingsBtn = Instance.new("TextButton")
    SettingsBtn.Text = ""
    SettingsBtn.BackgroundColor3 = Theme.Input
    SettingsBtn.Size = UDim2.fromOffset(32, 32)
    SettingsBtn.Position = UDim2.new(1, -78, 0.5, -16)
    SettingsBtn.BorderSizePixel = 0
    SettingsBtn.AutoButtonColor = false
    SettingsBtn.ZIndex = 16
    SettingsBtn.Parent = TopBar
    local SettingsCorner = Instance.new("UICorner")
    SettingsCorner.CornerRadius = UDim.new(0, 6)
    SettingsCorner.Parent = SettingsBtn

    local SettingsIcon = Instance.new("ImageLabel")
    SettingsIcon.Name = "SettingsIcon"
    SettingsIcon.Size = UDim2.fromOffset(16, 16)
    SettingsIcon.Position = UDim2.new(0.5, -8, 0.5, -8)
    SettingsIcon.BackgroundTransparency = 1
    SettingsIcon.Image = "rbxassetid://10734950309"
    SettingsIcon.ImageColor3 = Theme.TextDim
    SettingsIcon.Parent = SettingsBtn

    local CloseBtn = Instance.new("TextButton")
    CloseBtn.Text = ""
    CloseBtn.BackgroundColor3 = Theme.Input
    CloseBtn.Size = UDim2.fromOffset(32, 32)
    CloseBtn.Position = UDim2.new(1, -40, 0.5, -16)
    CloseBtn.BorderSizePixel = 0
    CloseBtn.AutoButtonColor = false
    CloseBtn.ZIndex = 16
    CloseBtn.Parent = TopBar
    local CloseCorner = Instance.new("UICorner")
    CloseCorner.CornerRadius = UDim.new(0, 6)
    CloseCorner.Parent = CloseBtn

    local CloseIcon = Instance.new("ImageLabel")
    CloseIcon.Name = "CloseIcon"
    CloseIcon.Size = UDim2.fromOffset(14, 14)
    CloseIcon.Position = UDim2.new(0.5, -7, 0.5, -7)
    CloseIcon.BackgroundTransparency = 1
    CloseIcon.Image = "rbxassetid://10747384394"
    CloseIcon.ImageColor3 = Theme.TextDim
    CloseIcon.Parent = CloseBtn

    SearchInput.Focused:Connect(function()
        TweenService:Create(SearchStroke, TweenInfo.new(0.2), { Color = Theme.Accent }):Play()
    end)
    SearchInput.FocusLost:Connect(function()
        TweenService:Create(SearchStroke, TweenInfo.new(0.2), { Color = Theme.CardStroke }):Play()
    end)

    local function AddTopBtnHover(btn, icon, isClose)
        btn.MouseEnter:Connect(function()
            if isClose then
                TweenService:Create(btn, TweenInfo.new(0.18), { BackgroundColor3 = Color3.fromRGB(180, 45, 55) }):Play()
                TweenService:Create(icon, TweenInfo.new(0.18), { ImageColor3 = Color3.fromRGB(255, 255, 255) }):Play()
            else
                TweenService:Create(btn, TweenInfo.new(0.18), { BackgroundColor3 = Color3.fromRGB(42, 42, 56) }):Play()
                TweenService:Create(icon, TweenInfo.new(0.18), { ImageColor3 = Color3.fromRGB(255, 255, 255) }):Play()
            end
        end)
        btn.MouseLeave:Connect(function()
            TweenService:Create(btn, TweenInfo.new(0.18), { BackgroundColor3 = Theme.Input }):Play()
            TweenService:Create(icon, TweenInfo.new(0.18), { ImageColor3 = Theme.TextDim }):Play()
        end)
    end
    AddTopBtnHover(MenuToggleBtn, MenuIcon, false)
    AddTopBtnHover(SettingsBtn, SettingsIcon, false)
    AddTopBtnHover(CloseBtn, CloseIcon, true)

    local BreadcrumbLabel = Instance.new("TextLabel")
    BreadcrumbLabel.Name = "Breadcrumb"
    BreadcrumbLabel.Text = "Player ESP  >  Survivor"
    BreadcrumbLabel.Font = Enum.Font.GothamBold
    BreadcrumbLabel.TextSize = 13
    BreadcrumbLabel.TextColor3 = Theme.TextDim
    BreadcrumbLabel.TextXAlignment = Enum.TextXAlignment.Left
    BreadcrumbLabel.Size = UDim2.new(1, -240, 0, 24)
    BreadcrumbLabel.Position = UDim2.new(0, 220, 0, 52)
    BreadcrumbLabel.BackgroundTransparency = 1
    BreadcrumbLabel.Parent = InnerContainer

    local ContentContainer = Instance.new("Frame")
    ContentContainer.Name = "ContentContainer"
    ContentContainer.Size = UDim2.new(1, -235, 1, -82)
    ContentContainer.Position = UDim2.new(0, 220, 0, 78)
    ContentContainer.BackgroundTransparency = 1
    ContentContainer.ClipsDescendants = true
    ContentContainer.Parent = InnerContainer

    UIState.LayoutTargets.Sidebar = Sidebar
    UIState.LayoutTargets.TopBar = TopBar
    UIState.LayoutTargets.SearchFrame = SearchFrame
    UIState.LayoutTargets.ConfigPill = ConfigPill
    UIState.LayoutTargets.Breadcrumb = BreadcrumbLabel
    UIState.LayoutTargets.Content = ContentContainer
    UpdateResponsiveScale()

    local VideoFadeOverlay = Instance.new("Frame")
    VideoFadeOverlay.Name = "VideoFadeOverlay"
    VideoFadeOverlay.Size = UDim2.new(1, 0, 1, 0)
    VideoFadeOverlay.Position = UDim2.new(0, 0, 0, 0)
    VideoFadeOverlay.BackgroundColor3 = Theme.Background
    VideoFadeOverlay.BackgroundTransparency = 1
    VideoFadeOverlay.BorderSizePixel = 0
    VideoFadeOverlay.ZIndex = 999
    VideoFadeOverlay.Active = false
    pcall(function() VideoFadeOverlay.Interactable = false end)
    VideoFadeOverlay.Visible = false
    VideoFadeOverlay.Parent = ContentContainer

    local OpenColorFlyout, CloseAllColorFlyouts, OpenBigPickerDirectly
    local OpenSliderFlyout, CloseAllSliderFlyouts
    local OpenKeybindFlyout, CloseAllKeybindFlyouts
    local OpenDropdownFlyout, CloseAllDropdownFlyouts
    Theme._mobileButtons = Theme._mobileButtons or {}
    Theme._openUIPill = {}

    do
    local ColorFlyout
    local BigPicker
    local SliderFlyout
    local KeybindFlyout
    local DropdownFlyout
    local DD = {}

    local DimOverlay = Instance.new("TextButton")
    DimOverlay.Name = "DimOverlay"
    DimOverlay.Size = UDim2.new(1, 0, 1, 0)
    DimOverlay.Position = UDim2.new(0, 0, 0, 0)
    DimOverlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    DimOverlay.BackgroundTransparency = 1
    DimOverlay.BorderSizePixel = 0
    DimOverlay.AutoButtonColor = false
    DimOverlay.Text = ""
    DimOverlay.ZIndex = 890
    DimOverlay.Visible = false
    DimOverlay.Active = true
    DimOverlay.Selectable = false
    DimOverlay.Parent = MainFrame

    local DimCorner = Instance.new("UICorner")
    DimCorner.CornerRadius = UDim.new(0, 10)
    DimCorner.Parent = DimOverlay

    ColorFlyout = Instance.new("TextButton")
    ColorFlyout.Name = "ColorFlyout"
    ColorFlyout.Size = UDim2.fromOffset(150, 32)
    ColorFlyout.BackgroundColor3 = Theme.FlyoutBg
    ColorFlyout.BorderSizePixel = 0
    ColorFlyout.Text = ""
    ColorFlyout.AutoButtonColor = false
    ColorFlyout.Active = true
    ColorFlyout.Selectable = false
    ColorFlyout.ZIndex = 950
    ColorFlyout.ClipsDescendants = true
    ColorFlyout.Visible = false
    ColorFlyout.Parent = ScreenGui
    ColorFlyout.MouseButton1Click:Connect(function() end)

    local FlyoutCorner = Instance.new("UICorner")
    FlyoutCorner.CornerRadius = UDim.new(0, 6)
    FlyoutCorner.Parent = ColorFlyout

    local FlyoutStroke = Instance.new("UIStroke")
    FlyoutStroke.Color = Theme.FlyoutStroke
    FlyoutStroke.Thickness = 1
    FlyoutStroke.Parent = ColorFlyout

    local FlyoutLabel = Instance.new("TextLabel")
    FlyoutLabel.Name = "FlyoutLabel"
    FlyoutLabel.Text = "Color"
    FlyoutLabel.Font = Enum.Font.Gotham
    FlyoutLabel.TextSize = 12
    FlyoutLabel.TextColor3 = Theme.TextDim
    FlyoutLabel.TextXAlignment = Enum.TextXAlignment.Left
    FlyoutLabel.Size = UDim2.new(0, 55, 1, 0)
    FlyoutLabel.Position = UDim2.new(0, 12, 0, 0)
    FlyoutLabel.BackgroundTransparency = 1
    FlyoutLabel.ZIndex = 951
    FlyoutLabel.Parent = ColorFlyout

    local SunBtn = Instance.new("TextButton")
    SunBtn.Name = "SunBtn"
    SunBtn.Size = UDim2.fromOffset(24, 24)
    SunBtn.Position = UDim2.new(1, -62, 0.5, -12)
    SunBtn.BackgroundTransparency = 1
    SunBtn.AutoButtonColor = false
    SunBtn.Text = ""
    SunBtn.ZIndex = 952
    SunBtn.Parent = ColorFlyout

    local SunIcon = Instance.new("ImageLabel")
    SunIcon.Name = "SunIcon"
    SunIcon.Size = UDim2.fromOffset(15, 15)
    SunIcon.Position = UDim2.new(0.5, -7.5, 0.5, -7.5)
    SunIcon.BackgroundTransparency = 1
    SunIcon.Image = "rbxassetid://10709791174"
    SunIcon.ImageColor3 = Theme.TextDim
    SunIcon.ZIndex = 953
    SunIcon.Parent = SunBtn

    local ColorDotBtn = Instance.new("TextButton")
    ColorDotBtn.Name = "ColorDotBtn"
    ColorDotBtn.Size = UDim2.fromOffset(18, 18)
    ColorDotBtn.Position = UDim2.new(1, -30, 0.5, -9)
    ColorDotBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    ColorDotBtn.BorderSizePixel = 0
    ColorDotBtn.AutoButtonColor = false
    ColorDotBtn.Text = ""
    ColorDotBtn.ZIndex = 952
    ColorDotBtn.Parent = ColorFlyout

    local DotCorner = Instance.new("UICorner")
    DotCorner.CornerRadius = UDim.new(1, 0)
    DotCorner.Parent = ColorDotBtn

    local DotStroke = Instance.new("UIStroke")
    DotStroke.Color = Color3.fromRGB(255, 255, 255)
    DotStroke.Transparency = 0.8
    DotStroke.Thickness = 1
    DotStroke.Parent = ColorDotBtn

    BigPicker = Instance.new("TextButton")
    BigPicker.Name = "BigPicker"
    BigPicker.Size = UDim2.fromOffset(195, 245)
    BigPicker.BackgroundColor3 = Theme.FlyoutBg
    BigPicker.BorderSizePixel = 0
    BigPicker.Text = ""
    BigPicker.AutoButtonColor = false
    BigPicker.Active = true
    BigPicker.Selectable = false
    BigPicker.ZIndex = 980
    BigPicker.ClipsDescendants = true
    BigPicker.Visible = false
    BigPicker.Parent = ScreenGui
    BigPicker.MouseButton1Click:Connect(function() end)

    local BigCorner = Instance.new("UICorner")
    BigCorner.CornerRadius = UDim.new(0, 8)
    BigCorner.Parent = BigPicker

    local BigStroke = Instance.new("UIStroke")
    BigStroke.Color = Theme.FlyoutStroke
    BigStroke.Thickness = 1
    BigStroke.Parent = BigPicker

    local BigPadding = Instance.new("UIPadding")
    BigPadding.PaddingTop = UDim.new(0, 8)
    BigPadding.PaddingBottom = UDim.new(0, 8)
    BigPadding.PaddingLeft = UDim.new(0, 10)
    BigPadding.PaddingRight = UDim.new(0, 10)
    BigPadding.Parent = BigPicker

    local BigHeader = Instance.new("Frame")
    BigHeader.Name = "BigHeader"
    BigHeader.Size = UDim2.new(1, 0, 0, 18)
    BigHeader.BackgroundTransparency = 1
    BigHeader.ZIndex = 981
    BigHeader.Parent = BigPicker

    local BigTitle = Instance.new("TextLabel")
    BigTitle.Name = "BigTitle"
    BigTitle.Text = "Color"
    BigTitle.Font = Enum.Font.GothamMedium
    BigTitle.TextSize = 12
    BigTitle.TextColor3 = Theme.Text
    BigTitle.TextXAlignment = Enum.TextXAlignment.Left
    BigTitle.Size = UDim2.new(0.6, 0, 1, 0)
    BigTitle.BackgroundTransparency = 1
    BigTitle.ZIndex = 981
    BigTitle.Parent = BigHeader

    local BigLiveSwatch = Instance.new("Frame")
    BigLiveSwatch.Name = "BigLiveSwatch"
    BigLiveSwatch.Size = UDim2.fromOffset(24, 14)
    BigLiveSwatch.Position = UDim2.new(1, -24, 0.5, -7)
    BigLiveSwatch.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    BigLiveSwatch.BorderSizePixel = 0
    BigLiveSwatch.ZIndex = 981
    BigLiveSwatch.Parent = BigHeader

    local BigLiveCorner = Instance.new("UICorner")
    BigLiveCorner.CornerRadius = UDim.new(0, 3)
    BigLiveCorner.Parent = BigLiveSwatch

    local SvBox = Instance.new("Frame")
    SvBox.Name = "SvBox"
    SvBox.Size = UDim2.new(1, 0, 0, 120)
    SvBox.Position = UDim2.new(0, 0, 0, 24)
    SvBox.BackgroundColor3 = Color3.fromHSV(0, 1, 1)
    SvBox.BorderSizePixel = 0
    SvBox.ClipsDescendants = true
    SvBox.ZIndex = 981
    SvBox.Parent = BigPicker

    local SvCorner = Instance.new("UICorner")
    SvCorner.CornerRadius = UDim.new(0, 6)
    SvCorner.Parent = SvBox

    local WhiteGradFrame = Instance.new("Frame")
    WhiteGradFrame.Size = UDim2.new(1, 0, 1, 0)
    WhiteGradFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    WhiteGradFrame.BorderSizePixel = 0
    WhiteGradFrame.ZIndex = 982
    WhiteGradFrame.Parent = SvBox

    local WhiteGrad = Instance.new("UIGradient")
    WhiteGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(1, 1)
    })
    WhiteGrad.Parent = WhiteGradFrame

    local BlackGradFrame = Instance.new("Frame")
    BlackGradFrame.Size = UDim2.new(1, 0, 1, 0)
    BlackGradFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    BlackGradFrame.BorderSizePixel = 0
    BlackGradFrame.ZIndex = 983
    BlackGradFrame.Parent = SvBox

    local BlackGrad = Instance.new("UIGradient")
    BlackGrad.Rotation = 90
    BlackGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(1, 0)
    })
    BlackGrad.Parent = BlackGradFrame

    local SvKnob = Instance.new("Frame")
    SvKnob.Name = "SvKnob"
    SvKnob.Size = UDim2.fromOffset(11, 11)
    SvKnob.AnchorPoint = Vector2.new(0.5, 0.5)
    SvKnob.Position = UDim2.new(1, 0, 0, 0)
    SvKnob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    SvKnob.BorderSizePixel = 0
    SvKnob.ZIndex = 985
    SvKnob.Parent = SvBox

    local SvKnobCorner = Instance.new("UICorner")
    SvKnobCorner.CornerRadius = UDim.new(1, 0)
    SvKnobCorner.Parent = SvKnob

    local SvKnobStroke = Instance.new("UIStroke")
    SvKnobStroke.Color = Color3.fromRGB(0, 0, 0)
    SvKnobStroke.Thickness = 1.5
    SvKnobStroke.Parent = SvKnob

    local HueBar = Instance.new("Frame")
    HueBar.Name = "HueBar"
    HueBar.Size = UDim2.new(1, 0, 0, 11)
    HueBar.Position = UDim2.new(0, 0, 0, 150)
    HueBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    HueBar.BorderSizePixel = 0
    HueBar.ZIndex = 981
    HueBar.Parent = BigPicker

    local HueCorner = Instance.new("UICorner")
    HueCorner.CornerRadius = UDim.new(0, 4)
    HueCorner.Parent = HueBar

    local HueGrad = Instance.new("UIGradient")
    HueGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
        ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
        ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
        ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
        ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
        ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0)),
    })
    HueGrad.Parent = HueBar

    local HueKnob = Instance.new("Frame")
    HueKnob.Name = "HueKnob"
    HueKnob.Size = UDim2.fromOffset(6, 15)
    HueKnob.AnchorPoint = Vector2.new(0.5, 0.5)
    HueKnob.Position = UDim2.new(0, 0, 0.5, 0)
    HueKnob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    HueKnob.BorderSizePixel = 0
    HueKnob.ZIndex = 985
    HueKnob.Parent = HueBar

    local HueKnobCorner = Instance.new("UICorner")
    HueKnobCorner.CornerRadius = UDim.new(0, 2)
    HueKnobCorner.Parent = HueKnob

    local HueKnobStroke = Instance.new("UIStroke")
    HueKnobStroke.Color = Color3.fromRGB(0, 0, 0)
    HueKnobStroke.Thickness = 1
    HueKnobStroke.Parent = HueKnob

    local AlphaBar = Instance.new("Frame")
    AlphaBar.Name = "AlphaBar"
    AlphaBar.Size = UDim2.new(1, 0, 0, 11)
    AlphaBar.Position = UDim2.new(0, 0, 0, 168)
    AlphaBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    AlphaBar.BorderSizePixel = 0
    AlphaBar.ZIndex = 981
    AlphaBar.Parent = BigPicker

    local AlphaCorner = Instance.new("UICorner")
    AlphaCorner.CornerRadius = UDim.new(0, 4)
    AlphaCorner.Parent = AlphaBar

    local AlphaGrad = Instance.new("UIGradient")
    AlphaGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))
    })
    AlphaGrad.Parent = AlphaBar

    local AlphaKnob = Instance.new("Frame")
    AlphaKnob.Name = "AlphaKnob"
    AlphaKnob.Size = UDim2.fromOffset(6, 15)
    AlphaKnob.AnchorPoint = Vector2.new(0.5, 0.5)
    AlphaKnob.Position = UDim2.new(1, 0, 0.5, 0)
    AlphaKnob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    AlphaKnob.BorderSizePixel = 0
    AlphaKnob.ZIndex = 985
    AlphaKnob.Parent = AlphaBar

    local AlphaKnobCorner = Instance.new("UICorner")
    AlphaKnobCorner.CornerRadius = UDim.new(0, 2)
    AlphaKnobCorner.Parent = AlphaKnob

    local HexContainer = Instance.new("Frame")
    HexContainer.Name = "HexContainer"
    HexContainer.Size = UDim2.new(1, 0, 0, 26)
    HexContainer.Position = UDim2.new(0, 0, 0, 186)
    HexContainer.BackgroundColor3 = Theme.Input
    HexContainer.BorderSizePixel = 0
    HexContainer.ZIndex = 981
    HexContainer.Parent = BigPicker

    local HexCorner = Instance.new("UICorner")
    HexCorner.CornerRadius = UDim.new(0, 4)
    HexCorner.Parent = HexContainer

    local HexStroke = Instance.new("UIStroke")
    HexStroke.Color = Theme.CardStroke
    HexStroke.Thickness = 1
    HexStroke.Parent = HexContainer

    local HexBox = Instance.new("TextBox")
    HexBox.Name = "HexBox"
    HexBox.Text = "#FFFFFF"
    HexBox.Font = Enum.Font.Code
    HexBox.TextSize = 11
    HexBox.TextColor3 = Theme.Text
    HexBox.Size = UDim2.new(1, -30, 1, 0)
    HexBox.Position = UDim2.new(0, 8, 0, 0)
    HexBox.BackgroundTransparency = 1
    HexBox.ClearTextOnFocus = false
    HexBox.TextXAlignment = Enum.TextXAlignment.Left
    HexBox.ZIndex = 982
    HexBox.Parent = HexContainer

    local CopyHexBtn = Instance.new("TextButton")
    CopyHexBtn.Name = "CopyHexBtn"
    CopyHexBtn.Size = UDim2.fromOffset(24, 24)
    CopyHexBtn.Position = UDim2.new(1, -26, 0.5, -12)
    CopyHexBtn.BackgroundTransparency = 1
    CopyHexBtn.Text = ""
    CopyHexBtn.AutoButtonColor = false
    CopyHexBtn.ZIndex = 982
    CopyHexBtn.Parent = HexContainer

    local CopyIcon = Instance.new("ImageLabel")
    CopyIcon.Name = "CopyIcon"
    CopyIcon.Size = UDim2.fromOffset(13, 13)
    CopyIcon.Position = UDim2.new(0.5, -6.5, 0.5, -6.5)
    CopyIcon.BackgroundTransparency = 1
    CopyIcon.Image = "rbxassetid://10709791437"
    CopyIcon.ImageColor3 = Theme.TextDim
    CopyIcon.ZIndex = 983
    CopyIcon.Parent = CopyHexBtn

    SliderFlyout = Instance.new("TextButton")
    SliderFlyout.Name = "SliderFlyout"
    SliderFlyout.Size = UDim2.fromOffset(185, 32)
    SliderFlyout.BackgroundColor3 = Theme.FlyoutBg
    SliderFlyout.BorderSizePixel = 0
    SliderFlyout.Text = ""
    SliderFlyout.AutoButtonColor = false
    SliderFlyout.Active = true
    SliderFlyout.Selectable = false
    SliderFlyout.ZIndex = 950
    SliderFlyout.ClipsDescendants = false
    SliderFlyout.Visible = false
    SliderFlyout.Parent = ScreenGui
    SliderFlyout.MouseButton1Click:Connect(function() end)

    local SFCorner = Instance.new("UICorner")
    SFCorner.CornerRadius = UDim.new(0, 6)
    SFCorner.Parent = SliderFlyout

    local SFStroke = Instance.new("UIStroke")
    SFStroke.Color = Theme.FlyoutStroke
    SFStroke.Thickness = 1
    SFStroke.Parent = SliderFlyout

    local SliderFlyoutTitle = Instance.new("TextLabel")
    SliderFlyoutTitle.Name = "SliderFlyoutTitle"
    SliderFlyoutTitle.Text = "Amount"
    SliderFlyoutTitle.Font = Enum.Font.Gotham
    SliderFlyoutTitle.TextSize = 12
    SliderFlyoutTitle.TextColor3 = Theme.TextDim
    SliderFlyoutTitle.TextXAlignment = Enum.TextXAlignment.Left
    SliderFlyoutTitle.Size = UDim2.new(0, 52, 1, 0)
    SliderFlyoutTitle.Position = UDim2.new(0, 12, 0, 0)
    SliderFlyoutTitle.BackgroundTransparency = 1
    SliderFlyoutTitle.ZIndex = 951
    SliderFlyoutTitle.Parent = SliderFlyout

    local SFTrack = Instance.new("Frame")
    SFTrack.Name = "SFTrack"
    SFTrack.Size = UDim2.new(1, -74, 0, 3)
    SFTrack.Position = UDim2.new(0, 64, 0.5, -1.5)
    SFTrack.BackgroundColor3 = Theme.Input
    SFTrack.BorderSizePixel = 0
    SFTrack.ZIndex = 951
    SFTrack.Parent = SliderFlyout

    local SFTrackCorner = Instance.new("UICorner")
    SFTrackCorner.CornerRadius = UDim.new(1, 0)
    SFTrackCorner.Parent = SFTrack

    local SFFill = Instance.new("Frame")
    SFFill.Name = "SFFill"
    SFFill.Size = UDim2.new(0.5, 0, 1, 0)
    SFFill.BackgroundColor3 = Theme.Accent
    SFFill.BorderSizePixel = 0
    SFFill.ZIndex = 952
    SFFill.Parent = SFTrack
    Theme.RegisterAccent(SFFill, "BackgroundColor3")

    local SFFillCorner = Instance.new("UICorner")
    SFFillCorner.CornerRadius = UDim.new(1, 0)
    SFFillCorner.Parent = SFFill

    local SFKnob = Instance.new("Frame")
    SFKnob.Name = "SFKnob"
    SFKnob.Size = UDim2.fromOffset(12, 12)
    SFKnob.AnchorPoint = Vector2.new(0.5, 0.5)
    SFKnob.Position = UDim2.new(0.5, 0, 0.5, 0)
    SFKnob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    SFKnob.BorderSizePixel = 0
    SFKnob.ZIndex = 955
    SFKnob.Parent = SFTrack

    local SFKnobCorner = Instance.new("UICorner")
    SFKnobCorner.CornerRadius = UDim.new(1, 0)
    SFKnobCorner.Parent = SFKnob

    local ValueBadge = Instance.new("Frame")
    ValueBadge.Name = "ValueBadge"
    ValueBadge.Size = UDim2.fromOffset(30, 18)
    ValueBadge.AnchorPoint = Vector2.new(0.5, 1)
    ValueBadge.Position = UDim2.new(0.5, 0, 0, -5)
    ValueBadge.BackgroundColor3 = Theme.FlyoutBg
    ValueBadge.BorderSizePixel = 0
    ValueBadge.Visible = true
    ValueBadge.ZIndex = 955
    ValueBadge.Parent = SFKnob

    local BadgeCorner = Instance.new("UICorner")
    BadgeCorner.CornerRadius = UDim.new(0, 4)
    BadgeCorner.Parent = ValueBadge

    local BadgeStroke = Instance.new("UIStroke")
    BadgeStroke.Color = Theme.FlyoutStroke
    BadgeStroke.Thickness = 1
    BadgeStroke.Parent = ValueBadge

    local BadgeText = Instance.new("TextLabel")
    BadgeText.Name = "BadgeText"
    BadgeText.Text = "50"
    BadgeText.Font = Enum.Font.GothamMedium
    BadgeText.TextSize = 10
    BadgeText.TextColor3 = Theme.Text
    BadgeText.Size = UDim2.new(1, 0, 1, 0)
    BadgeText.BackgroundTransparency = 1
    BadgeText.ZIndex = 956
    BadgeText.Parent = ValueBadge

    local SFHitBox = Instance.new("TextButton")
    SFHitBox.Name = "SFHitBox"
    SFHitBox.Size = UDim2.new(1, -60, 1, 0)
    SFHitBox.Position = UDim2.new(0, 60, 0, 0)
    SFHitBox.BackgroundTransparency = 1
    SFHitBox.Text = ""
    SFHitBox.AutoButtonColor = false
    SFHitBox.ZIndex = 960
    SFHitBox.Parent = SliderFlyout

    KeybindFlyout = Instance.new("TextButton")
    KeybindFlyout.Name = "KeybindFlyout"
    KeybindFlyout.Size = UDim2.fromOffset(180, 32)
    KeybindFlyout.BackgroundColor3 = Theme.FlyoutBg
    KeybindFlyout.BorderSizePixel = 0
    KeybindFlyout.Text = ""
    KeybindFlyout.AutoButtonColor = false
    KeybindFlyout.Active = true
    KeybindFlyout.Selectable = false
    KeybindFlyout.ZIndex = 950
    KeybindFlyout.ClipsDescendants = true
    KeybindFlyout.Visible = false
    KeybindFlyout.Parent = ScreenGui
    KeybindFlyout.MouseButton1Click:Connect(function() end)

    local KFCorner = Instance.new("UICorner")
    KFCorner.CornerRadius = UDim.new(0, 6)
    KFCorner.Parent = KeybindFlyout

    local KFStroke = Instance.new("UIStroke")
    KFStroke.Color = Theme.FlyoutStroke
    KFStroke.Thickness = 1
    KFStroke.Parent = KeybindFlyout

    local KeybindFlyoutTitle = Instance.new("TextLabel")
    KeybindFlyoutTitle.Name = "KeybindFlyoutTitle"
    KeybindFlyoutTitle.Text = "Keybind"
    KeybindFlyoutTitle.Font = Enum.Font.Gotham
    KeybindFlyoutTitle.TextSize = 12
    KeybindFlyoutTitle.TextColor3 = Theme.TextDim
    KeybindFlyoutTitle.TextXAlignment = Enum.TextXAlignment.Left
    KeybindFlyoutTitle.Size = UDim2.new(0, 60, 1, 0)
    KeybindFlyoutTitle.Position = UDim2.new(0, 12, 0, 0)
    KeybindFlyoutTitle.BackgroundTransparency = 1
    KeybindFlyoutTitle.ZIndex = 951
    KeybindFlyoutTitle.Parent = KeybindFlyout

    local KeybindBtn = Instance.new("TextButton")
    KeybindBtn.Name = "KeybindBtn"
    KeybindBtn.Size = UDim2.fromOffset(92, 22)
    KeybindBtn.Position = UDim2.new(1, -98, 0.5, -11)
    KeybindBtn.BackgroundColor3 = Theme.Input
    KeybindBtn.BorderSizePixel = 0
    KeybindBtn.Font = Enum.Font.GothamMedium
    KeybindBtn.Text = "[None]"
    KeybindBtn.TextColor3 = Theme.Text
    KeybindBtn.TextSize = 11.5
    KeybindBtn.AutoButtonColor = false
    KeybindBtn.ZIndex = 952
    KeybindBtn.Parent = KeybindFlyout

    local KBCorner = Instance.new("UICorner")
    KBCorner.CornerRadius = UDim.new(0, 4)
    KBCorner.Parent = KeybindBtn

    local KBStroke = Instance.new("UIStroke")
    KBStroke.Color = Theme.CardStroke
    KBStroke.Thickness = 1
    KBStroke.Parent = KeybindBtn

    DropdownFlyout = Instance.new("TextButton")
    DropdownFlyout.Name = "DropdownFlyout"
    DropdownFlyout.Size = UDim2.fromOffset(196, 38)
    DropdownFlyout.BackgroundColor3 = Theme.FlyoutBg
    DropdownFlyout.BorderSizePixel = 0
    DropdownFlyout.Text = ""
    DropdownFlyout.AutoButtonColor = false
    DropdownFlyout.Active = true
    DropdownFlyout.Selectable = false
    DropdownFlyout.ZIndex = 950
    DropdownFlyout.ClipsDescendants = true
    DropdownFlyout.Visible = false
    DropdownFlyout.Parent = ScreenGui

    local DropdownFlyoutTitle = Instance.new("TextLabel")
    local DropdownBtn = Instance.new("TextButton")
    local DBtnStroke = Instance.new("UIStroke")
    do
        local DFCorner = Instance.new("UICorner")
        DFCorner.CornerRadius = UDim.new(0, 6)
        DFCorner.Parent = DropdownFlyout

        local DFStroke = Instance.new("UIStroke")
        DFStroke.Color = Theme.FlyoutStroke
        DFStroke.Thickness = 1
        DFStroke.Parent = DropdownFlyout

        DropdownFlyoutTitle.Name = "DropdownFlyoutTitle"
        DropdownFlyoutTitle.Text = "Mode"
        DropdownFlyoutTitle.Font = Enum.Font.Gotham
        DropdownFlyoutTitle.TextSize = 12
        DropdownFlyoutTitle.TextColor3 = Theme.TextDim
        DropdownFlyoutTitle.TextXAlignment = Enum.TextXAlignment.Left
        DropdownFlyoutTitle.Size = UDim2.new(0, 55, 1, 0)
        DropdownFlyoutTitle.Position = UDim2.new(0, 12, 0, 0)
        DropdownFlyoutTitle.BackgroundTransparency = 1
        DropdownFlyoutTitle.ZIndex = 951
        DropdownFlyoutTitle.Parent = DropdownFlyout

        DropdownBtn.Name = "DropdownBtn"
        DropdownBtn.Size = UDim2.fromOffset(116, 28)
        DropdownBtn.Position = UDim2.new(1, -124, 0.5, -14)
        DropdownBtn.BackgroundColor3 = Theme.Input
        DropdownBtn.BorderSizePixel = 0
        DropdownBtn.Font = Enum.Font.GothamMedium
        DropdownBtn.Text = "Instant"
        DropdownBtn.TextColor3 = Theme.Text
        DropdownBtn.TextSize = 12
        DropdownBtn.TextXAlignment = Enum.TextXAlignment.Left
        DropdownBtn.TextTruncate = Enum.TextTruncate.AtEnd
        DropdownBtn.AutoButtonColor = false
        DropdownBtn.ZIndex = 952
        DropdownBtn.Parent = DropdownFlyout

        local DBtnPadding = Instance.new("UIPadding")
        DBtnPadding.PaddingLeft = UDim.new(0, 10)
        DBtnPadding.PaddingRight = UDim.new(0, 22)
        DBtnPadding.Parent = DropdownBtn

        local DropdownBtnArrow = Instance.new("TextLabel")
        DropdownBtnArrow.Name = "DropdownBtnArrow"
        DropdownBtnArrow.Size = UDim2.fromOffset(16, 16)
        DropdownBtnArrow.AnchorPoint = Vector2.new(0.5, 0.5)
        DropdownBtnArrow.Position = UDim2.new(1, 10, 0.5, 0)
        DropdownBtnArrow.BackgroundTransparency = 1
        DropdownBtnArrow.Font = Enum.Font.GothamBold
        DropdownBtnArrow:SetAttribute("NexaraFontIgnore", true)
        DropdownBtnArrow.Text = "▼"
        DropdownBtnArrow.TextSize = 10
        DropdownBtnArrow.TextColor3 = Theme.TextMuted
        DropdownBtnArrow.ZIndex = 953
        DropdownBtnArrow.Parent = DropdownBtn
        DD.Arrow = DropdownBtnArrow

        local DBtnCorner = Instance.new("UICorner")
        DBtnCorner.CornerRadius = UDim.new(0, 4)
        DBtnCorner.Parent = DropdownBtn

        DBtnStroke.Color = Theme.CardStroke
        DBtnStroke.Thickness = 1
        DBtnStroke.Parent = DropdownBtn

        local DropdownOptionList = Instance.new("TextButton")
        DropdownOptionList.Name = "DropdownOptionList"
        DropdownOptionList.Size = UDim2.fromOffset(196, 0)
        DropdownOptionList.BackgroundColor3 = Theme.FlyoutBg
        DropdownOptionList.BorderSizePixel = 0
        DropdownOptionList.Text = ""
        DropdownOptionList.AutoButtonColor = false
        DropdownOptionList.Active = true
        DropdownOptionList.Selectable = false
        DropdownOptionList.ZIndex = 980
        DropdownOptionList.ClipsDescendants = true
        DropdownOptionList.Visible = false
        DropdownOptionList.Parent = ScreenGui
        DropdownOptionList.MouseButton1Click:Connect(function() end)
        DD.List = DropdownOptionList

        local DOLCorner = Instance.new("UICorner")
        DOLCorner.CornerRadius = UDim.new(0, 6)
        DOLCorner.Parent = DropdownOptionList

        local DOLStroke = Instance.new("UIStroke")
        DOLStroke.Color = Theme.FlyoutStroke
        DOLStroke.Thickness = 1
        DOLStroke.Parent = DropdownOptionList

        local DropdownListHolder = Instance.new("ScrollingFrame")
        DropdownListHolder.Name = "DropdownListHolder"
        DropdownListHolder.Size = UDim2.new(1, 0, 1, 0)
        DropdownListHolder.BackgroundTransparency = 1
        DropdownListHolder.BorderSizePixel = 0
        DropdownListHolder.ScrollBarThickness = 2
        DropdownListHolder.ScrollBarImageColor3 = Theme.Accent
        DropdownListHolder.CanvasSize = UDim2.new(0, 0, 0, 0)
        DropdownListHolder.ScrollingEnabled = false
        DropdownListHolder.ZIndex = 981
        DropdownListHolder.Parent = DropdownOptionList
        DD.Holder = DropdownListHolder

        local DOLPadding = Instance.new("UIPadding")
        DOLPadding.PaddingTop = UDim.new(0, 5)
        DOLPadding.PaddingBottom = UDim.new(0, 5)
        DOLPadding.PaddingLeft = UDim.new(0, 6)
        DOLPadding.PaddingRight = UDim.new(0, 6)
        DOLPadding.Parent = DropdownListHolder

        local DOLLayout = Instance.new("UIListLayout")
        DOLLayout.SortOrder = Enum.SortOrder.LayoutOrder
        DOLLayout.Padding = UDim.new(0, 4)
        DOLLayout.Parent = DropdownListHolder
    end

    local activeRowAnchor = nil
    local activeChevronLabel = nil
    local activeCallback = nil
    local activeVisualSync = nil
    local curH, curS, curV = 0, 1, 1
    local isRainbowActive = false
    local RainbowRows = {}
    local rainbowStepConn = nil
    local draggingSv = false
    local draggingHue = false

    local activeSliderRow = nil
    local activeSliderChevron = nil
    local sfCallback = nil
    local sfMin, sfMax, sfUnit = 0, 100, ""
    local sfCur = 50
    local sfDragging = false

    local activeKeybindRow = nil
    local activeKeybindChevron = nil
    local activeKeybindCallback = nil
    local activeCurrentKey = nil
    local isKeybindListening = false
    local keybindInputConn = nil
    local keybindMenuConn = nil

    local activeDropdownRow = nil
    local activeDropdownChevron = nil
    local activeDropdownCallback = nil
    local activeDropdownOptions = {}
    local activeDropdownCurrent = nil
    DD.IsOpen = false
    DD.Token = 0
    DD.LastToggle = 0

    local function SafeVis(inst)
        return typeof(inst) == "Instance" and inst.Parent ~= nil and inst.Visible == true
    end

    local function FormatKeyName(key)
        if not key then return "None" end
        if typeof(key) == "EnumItem" then return key.Name end
        return tostring(key)
    end

    local function SetRowRainbow(rowKey, enable, initCol, cb, visSync, sunSync)
        if not rowKey then return end
        if enable then
            local h, s, v = (initCol or Color3.fromRGB(255, 0, 0)):ToHSV()
            if s < 0.15 then s = 1 end
            if v < 0.15 then v = 1 end
            RainbowRows[rowKey] = {
                h = h,
                s = s,
                v = v,
                cb = cb,
                vis = visSync,
                sun = sunSync,
            }
            if sunSync then pcall(sunSync, true) end
            if not rainbowStepConn then
                rainbowStepConn = ConnectUI(RunService.RenderStepped, function(dt)
                    if not next(RainbowRows) then
                        if rainbowStepConn then rainbowStepConn:Disconnect(); rainbowStepConn = nil end
                        return
                    end
                    local step = math.min(dt or 0.016, 0.05) * 0.5
                    for rKey, entry in pairs(RainbowRows) do
                        if not (typeof(rKey) == "Instance" and rKey.Parent) then
                            RainbowRows[rKey] = nil
                        else
                            entry.h = (entry.h + step) % 1
                            local col = Color3.fromHSV(entry.h, entry.s, entry.v)
                            if entry.vis then pcall(entry.vis, col) end
                            if entry.cb then pcall(entry.cb, col) end
                            if activeRowAnchor == rKey then
                                curH, curS, curV = entry.h, entry.s, entry.v
                                SvBox.BackgroundColor3 = Color3.fromHSV(curH, 1, 1)
                                BigLiveSwatch.BackgroundColor3 = col
                                ColorDotBtn.BackgroundColor3 = col
                                HueKnob.Position = UDim2.new(curH, 0, 0.5, 0)
                                HexBox.Text = string.format("#%02X%02X%02X", math.floor(col.R * 255 + 0.5), math.floor(col.G * 255 + 0.5), math.floor(col.B * 255 + 0.5))
                            end
                        end
                    end
                end)
            end
        else
            local existing = RainbowRows[rowKey]
            RainbowRows[rowKey] = nil
            if sunSync then
                pcall(sunSync, false)
            elseif existing and existing.sun then
                pcall(existing.sun, false)
            end
            if not next(RainbowRows) and rainbowStepConn then
                rainbowStepConn:Disconnect()
                rainbowStepConn = nil
            end
        end
    end
    Theme._toggleRainbow = function(rowKey, initCol, cb, visSync, sunSync)
        local nowOn = not (RainbowRows[rowKey] ~= nil)
        SetRowRainbow(rowKey, nowOn, initCol, cb, visSync, sunSync)
        if activeRowAnchor == rowKey then
            isRainbowActive = nowOn
            SunIcon.ImageColor3 = nowOn and Theme.Accent or Theme.TextDim
        end
        return nowOn
    end

    local function RecalculateColor(fire)
        local col = Color3.fromHSV(curH, curS, curV)
        SvBox.BackgroundColor3 = Color3.fromHSV(curH, 1, 1)
        BigLiveSwatch.BackgroundColor3 = col
        ColorDotBtn.BackgroundColor3 = col
        HexBox.Text = string.format("#%02X%02X%02X", math.floor(col.R * 255 + 0.5), math.floor(col.G * 255 + 0.5), math.floor(col.B * 255 + 0.5))
        if activeVisualSync then
            pcall(activeVisualSync, col)
        end
        if fire and activeCallback then
            pcall(activeCallback, col)
        end
    end

    local function UpdateSliderFlyoutValue(relFrac, fire)
        relFrac = math.clamp(relFrac, 0, 1)
        local rawVal = sfMin + (sfMax - sfMin) * relFrac
        local intVal = math.floor(rawVal + 0.5)
        sfCur = intVal

        local visualFrac = (sfMax > sfMin) and ((intVal - sfMin) / (sfMax - sfMin)) or 0
        SFKnob.Position = UDim2.new(visualFrac, 0, 0.5, 0)
        SFFill.Size = UDim2.new(visualFrac, 0, 1, 0)
        BadgeText.Text = tostring(intVal)

        if fire and sfCallback then
            pcall(sfCallback, intVal)
        end
    end

    CloseAllSliderFlyouts = function()
        if SafeVis(ValueBadge) then ValueBadge.Visible = false end
        if SafeVis(SliderFlyout) then
            TweenService:Create(SliderFlyout, TweenInfo.new(0.14, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
                Size = UDim2.fromOffset(0, 32)
            }):Play()
            task.delay(0.14, function()
                if SafeVis(SliderFlyout) and activeSliderRow == nil then SliderFlyout.Visible = false end
            end)
        end
        if activeSliderChevron then
            pcall(function()
                TweenService:Create(activeSliderChevron, TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                    Rotation = 0,
                    ImageColor3 = Theme.TextMuted
                }):Play()
            end)
            activeSliderChevron = nil
        end
        if SafeVis(DimOverlay) and not SafeVis(ColorFlyout) and not SafeVis(KeybindFlyout) and not SafeVis(DropdownFlyout) then
            TweenService:Create(DimOverlay, TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
                BackgroundTransparency = 1
            }):Play()
            task.delay(0.18, function()
                if not SafeVis(ColorFlyout) and not SafeVis(BigPicker) and not SafeVis(SliderFlyout) and not SafeVis(KeybindFlyout) and not SafeVis(DropdownFlyout) and typeof(DimOverlay) == "Instance" then
                    DimOverlay.Visible = false
                end
            end)
        end
        sfDragging = false
        activeSliderRow = nil
        sfCallback = nil
    end

    CloseAllColorFlyouts = function()
        if SafeVis(BigPicker) then
            TweenService:Create(BigPicker, TweenInfo.new(0.14, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
                Size = UDim2.fromOffset(195, 0)
            }):Play()
            task.delay(0.14, function()
                if SafeVis(BigPicker) and activeRowAnchor == nil then BigPicker.Visible = false end
            end)
        end
        if SafeVis(ColorFlyout) then
            TweenService:Create(ColorFlyout, TweenInfo.new(0.14, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
                Size = UDim2.fromOffset(0, 32)
            }):Play()
            task.delay(0.14, function()
                if SafeVis(ColorFlyout) and activeRowAnchor == nil then ColorFlyout.Visible = false end
            end)
        end
        if SafeVis(DimOverlay) and not SafeVis(SliderFlyout) and not SafeVis(KeybindFlyout) and not SafeVis(DropdownFlyout) then
            TweenService:Create(DimOverlay, TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
                BackgroundTransparency = 1
            }):Play()
            task.delay(0.18, function()
                if not SafeVis(ColorFlyout) and not SafeVis(BigPicker) and not SafeVis(SliderFlyout) and not SafeVis(KeybindFlyout) and not SafeVis(DropdownFlyout) and typeof(DimOverlay) == "Instance" then
                    DimOverlay.Visible = false
                end
            end)
        end
        if activeChevronLabel then
            pcall(function()
                TweenService:Create(activeChevronLabel, TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                    Rotation = 0,
                    ImageColor3 = Theme.TextMuted
                }):Play()
            end)
            activeChevronLabel = nil
        end
        isRainbowActive = false
        if SunIcon and typeof(SunIcon) == "Instance" then SunIcon.ImageColor3 = Theme.TextDim end
        activeCallback = nil
        activeVisualSync = nil
        activeRowAnchor = nil
    end

    CloseAllKeybindFlyouts = function()
        if keybindInputConn then keybindInputConn:Disconnect(); keybindInputConn = nil end
        if keybindMenuConn then keybindMenuConn:Disconnect(); keybindMenuConn = nil end
        if isKeybindListening then
            isKeybindListening = false
            UIState.Capturing = false
            _G.Nexara_IsCapturingKeybind = false
        end
        if SafeVis(KeybindFlyout) then
            TweenService:Create(KeybindFlyout, TweenInfo.new(0.14, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
                Size = UDim2.fromOffset(0, 32)
            }):Play()
            task.delay(0.14, function()
                if SafeVis(KeybindFlyout) and activeKeybindRow == nil then KeybindFlyout.Visible = false end
            end)
        end
        if SafeVis(DimOverlay) and not SafeVis(ColorFlyout) and not SafeVis(SliderFlyout) and not SafeVis(DropdownFlyout) then
            TweenService:Create(DimOverlay, TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
                BackgroundTransparency = 1
            }):Play()
            task.delay(0.18, function()
                if not SafeVis(ColorFlyout) and not SafeVis(BigPicker) and not SafeVis(SliderFlyout) and not SafeVis(KeybindFlyout) and not SafeVis(DropdownFlyout) and typeof(DimOverlay) == "Instance" then
                    DimOverlay.Visible = false
                end
            end)
        end
        if activeKeybindChevron then
            pcall(function()
                TweenService:Create(activeKeybindChevron, TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                    Rotation = 0,
                    ImageColor3 = Theme.TextMuted
                }):Play()
            end)
            activeKeybindChevron = nil
        end
        activeKeybindCallback = nil
        activeKeybindRow = nil
        Theme._activeKeybindMobEntry = nil
        if KBStroke and typeof(KBStroke) == "Instance" then KBStroke.Color = Theme.CardStroke end
    end

    DD.CloseList = function()
        DD.IsOpen = false
        DD.Token = DD.Token + 1
        local myTok = DD.Token
        if DD.Arrow then
            TweenService:Create(DD.Arrow, TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Rotation = 0,
                TextColor3 = Theme.TextMuted
            }):Play()
        end
        if DBtnStroke and typeof(DBtnStroke) == "Instance" then
            DBtnStroke.Color = Theme.CardStroke
        end
        if SafeVis(DD.List) then
            TweenService:Create(DD.List, TweenInfo.new(0.14, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
                Size = UDim2.fromOffset(196, 0)
            }):Play()
            task.delay(0.14, function()
                if not DD.IsOpen and DD.Token == myTok and typeof(DD.List) == "Instance" then
                    DD.List.Visible = false
                end
            end)
        end
    end

    CloseAllDropdownFlyouts = function()
        if DD.CloseList then DD.CloseList() end
        if SafeVis(DropdownFlyout) then
            TweenService:Create(DropdownFlyout, TweenInfo.new(0.14, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
                Size = UDim2.fromOffset(0, 38)
            }):Play()
            task.delay(0.14, function()
                if SafeVis(DropdownFlyout) and activeDropdownRow == nil then DropdownFlyout.Visible = false end
            end)
        end
        if SafeVis(DimOverlay) and not SafeVis(ColorFlyout) and not SafeVis(SliderFlyout) and not SafeVis(KeybindFlyout) then
            TweenService:Create(DimOverlay, TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
                BackgroundTransparency = 1
            }):Play()
            task.delay(0.18, function()
                if not SafeVis(ColorFlyout) and not SafeVis(BigPicker) and not SafeVis(SliderFlyout) and not SafeVis(KeybindFlyout) and not SafeVis(DropdownFlyout) and typeof(DimOverlay) == "Instance" then
                    DimOverlay.Visible = false
                end
            end)
        end
        if activeDropdownChevron then
            pcall(function()
                TweenService:Create(activeDropdownChevron, TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                    Rotation = 0,
                    ImageColor3 = Theme.TextMuted
                }):Play()
            end)
            activeDropdownChevron = nil
        end
        activeDropdownCallback = nil
        activeDropdownRow = nil
        if DBtnStroke and typeof(DBtnStroke) == "Instance" then DBtnStroke.Color = Theme.CardStroke end
    end

    Theme._closeAllFlyouts = function(keepPopups)
        if CloseAllColorFlyouts then CloseAllColorFlyouts() end
        if CloseAllSliderFlyouts then CloseAllSliderFlyouts() end
        if CloseAllKeybindFlyouts then CloseAllKeybindFlyouts() end
        if CloseAllDropdownFlyouts then CloseAllDropdownFlyouts() end
        if not keepPopups and Theme.CloseAllDropdownPopups then Theme.CloseAllDropdownPopups() end
        if Theme.CloseConfigFlyout then pcall(Theme.CloseConfigFlyout) end
    end

    local function IsPosInsideGui(pos, gui)
        if not SafeVis(gui) then return false end
        local absPos = gui.AbsolutePosition
        local absSize = gui.AbsoluteSize
        return pos.X >= absPos.X and pos.X <= (absPos.X + absSize.X)
           and pos.Y >= absPos.Y and pos.Y <= (absPos.Y + absSize.Y)
    end

    local function UpdateFlyoutPosition()
        if activeRowAnchor and activeRowAnchor.Parent then
            local rowX, rowY = Theme._toGuiLocal(activeRowAnchor.AbsolutePosition.X, activeRowAnchor.AbsolutePosition.Y)
            local rowW = activeRowAnchor.AbsoluteSize.X
            local bounds = Theme._getGuiBounds()
            local screenW = bounds.X
            local screenH = bounds.Y

            local flyoutW = 150
            local targetX = math.clamp(rowX + rowW + 10, 8, math.max(8, screenW - flyoutW - 8))
            local targetY = math.clamp(rowY - 2, 15, math.max(15, screenH - 45))
            ColorFlyout.Position = UDim2.fromOffset(targetX, targetY)

            local bigW = 195
            local bigH = 245
            local bigX = math.clamp(targetX, 8, math.max(8, screenW - bigW - 8))
            local bigY = targetY + 36
            if bigY + bigH > screenH - 12 then
                bigY = math.clamp(targetY - bigH - 6, 12, math.max(12, screenH - bigH - 12))
            end

            BigPicker.Position = UDim2.fromOffset(bigX, bigY)
        end
    end

    local function UpdateSliderFlyoutPosition()
        if activeSliderRow and activeSliderRow.Parent then
            local rowX, rowY = Theme._toGuiLocal(activeSliderRow.AbsolutePosition.X, activeSliderRow.AbsolutePosition.Y)
            local rowW = activeSliderRow.AbsoluteSize.X
            local rowH = activeSliderRow.AbsoluteSize.Y
            local bounds = Theme._getGuiBounds()
            local screenW = bounds.X
            local screenH = bounds.Y

            local flyoutW = 185
            local targetX = math.clamp(rowX + rowW + 10, 8, math.max(8, screenW - flyoutW - 8))
            local targetY = math.clamp(rowY + math.floor((rowH - 32) * 0.5), 28, math.max(28, screenH - 45))
            SliderFlyout.Position = UDim2.fromOffset(targetX, targetY)
        end
    end

    local function UpdateKeybindFlyoutPosition()
        if activeKeybindRow and activeKeybindRow.Parent then
            local rowX, rowY = Theme._toGuiLocal(activeKeybindRow.AbsolutePosition.X, activeKeybindRow.AbsolutePosition.Y)
            local rowW = activeKeybindRow.AbsoluteSize.X
            local bounds = Theme._getGuiBounds()
            local screenW = bounds.X
            local screenH = bounds.Y

            local flyoutW = 180
            local targetX = math.clamp(rowX + rowW + 10, 8, math.max(8, screenW - flyoutW - 8))
            local targetY = math.clamp(rowY - 2, 15, math.max(15, screenH - 45))
            KeybindFlyout.Position = UDim2.fromOffset(targetX, targetY)
        end
    end

    function DD.GetMetrics()
        local total = #(activeDropdownOptions or {})
        if total <= 0 then return 0, 0 end
        local visibleCount = math.min(total, 6)
        local contentH = (total * 32) + ((total - 1) * 4) + 10
        local listH = (visibleCount * 32) + ((visibleCount - 1) * 4) + 10
        return listH, contentH
    end

    local function UpdateDropdownFlyoutPosition()
        if activeDropdownRow and activeDropdownRow.Parent then
            local rowX, rowY = Theme._toGuiLocal(activeDropdownRow.AbsolutePosition.X, activeDropdownRow.AbsolutePosition.Y)
            local rowW = activeDropdownRow.AbsoluteSize.X
            local bounds = Theme._getGuiBounds()
            local screenW = bounds.X
            local screenH = bounds.Y

            local flyoutW = 196
            local flyoutH = 38
            local targetX = math.clamp(rowX + rowW + 10, 8, math.max(8, screenW - flyoutW - 8))
            local targetY = math.clamp(rowY - 4, 15, math.max(15, screenH - flyoutH - 12))
            DropdownFlyout.Position = UDim2.fromOffset(targetX, targetY)

            if DD.List then
                local listH = DD.GetMetrics()
                local listY = targetY + flyoutH + 4
                if listH > 0 and (listY + listH > screenH - 12) then
                    if targetY - listH - 4 >= 12 then
                        listY = targetY - listH - 4
                    else
                        listY = math.max(12, screenH - listH - 12)
                    end
                end
                DD.List.Position = UDim2.fromOffset(targetX, listY)
            end
        end
    end

    OpenSliderFlyout = function(anchorRow, chevronLbl, minVal, maxVal, initVal, unit, sliderTitle, callback)
        if SliderFlyout and SliderFlyout.Visible and activeSliderChevron == chevronLbl then
            CloseAllSliderFlyouts()
            return
        end

        if Theme._closeAllFlyouts then Theme._closeAllFlyouts() end

        activeSliderRow = anchorRow
        activeSliderChevron = chevronLbl
        sfCallback = callback
        sfMin = minVal or 0
        sfMax = maxVal or 100
        sfUnit = unit or ""
        SliderFlyoutTitle.Text = sliderTitle or "Amount"

        if chevronLbl then
            TweenService:Create(chevronLbl, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Rotation = 90,
                ImageColor3 = Theme.Accent
            }):Play()
        end

        local initial = math.clamp(initVal or sfMin, sfMin, sfMax)
        local initialFrac = (sfMax > sfMin) and ((initial - sfMin) / (sfMax - sfMin)) or 0
        UpdateSliderFlyoutValue(initialFrac, false)

        UpdateSliderFlyoutPosition()

        DimOverlay.Visible = true
        TweenService:Create(DimOverlay, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            BackgroundTransparency = 0.55
        }):Play()

        ValueBadge.Visible = true
        SliderFlyout.Size = UDim2.fromOffset(0, 32)
        SliderFlyout.Visible = true
        TweenService:Create(SliderFlyout, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Size = UDim2.fromOffset(185, 32)
        }):Play()
    end

    OpenColorFlyout = function(anchorRow, chevronLbl, initColor, callback, visualSync, sunSync)
        if ColorFlyout and ColorFlyout.Visible and activeRowAnchor == anchorRow then
            CloseAllColorFlyouts()
            return
        end

        if Theme._closeAllFlyouts then Theme._closeAllFlyouts() end

        activeRowAnchor = anchorRow
        activeChevronLabel = chevronLbl
        activeCallback = callback
        activeVisualSync = visualSync

        if chevronLbl then
            TweenService:Create(chevronLbl, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Rotation = 90,
                ImageColor3 = Theme.Accent
            }):Play()
        end

        local rb = RainbowRows[anchorRow]
        isRainbowActive = (rb ~= nil)
        SunIcon.ImageColor3 = isRainbowActive and Theme.Accent or Theme.TextDim
        if rb then
            rb.sun = sunSync or rb.sun
            curH, curS, curV = rb.h, rb.s, rb.v
        elseif initColor then
            curH, curS, curV = initColor:ToHSV()
        end
        SvKnob.Position = UDim2.new(curS, 0, 1 - curV, 0)
        HueKnob.Position = UDim2.new(curH, 0, 0.5, 0)
        RecalculateColor(false)

        UpdateFlyoutPosition()

        DimOverlay.Visible = true
        TweenService:Create(DimOverlay, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            BackgroundTransparency = 0.55
        }):Play()

        ColorFlyout.Size = UDim2.fromOffset(0, 32)
        ColorFlyout.Visible = true
        TweenService:Create(ColorFlyout, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Size = UDim2.fromOffset(150, 32)
        }):Play()
    end

    Theme._isMobilePlatform = function()
        return Config.PlatformMode == "Mobile"
    end

    Theme._syncMobileButtons = function()
        for _, entry in ipairs(Theme._mobileButtons or {}) do
            if entry.SyncVisibility then pcall(entry.SyncVisibility) end
            if entry.SyncState then pcall(entry.SyncState) end
        end
    end

    local function getContrastText(col)
        local lum = 0.299 * col.R + 0.587 * col.G + 0.114 * col.B
        return (lum > 0.62) and Color3.fromRGB(15, 17, 24) or Color3.fromRGB(255, 255, 255)
    end

    Theme._updateOpenUIPillVisual = function(isOn, instant)
        local p = Theme._openUIPill
        if not (p and p.Button) then return end
        local targetPos = isOn and UDim2.new(0.5, 2, 0, 2) or UDim2.new(0, 2, 0, 2)
        local indCol = isOn and Theme.Accent or Theme.Track
        local offCol = isOn and Theme.TextDim or Theme.Text
        local onCol = isOn and getContrastText(Theme.Accent) or Theme.TextDim
        local strokeCol = isOn and Theme.Accent or Theme.CardStroke
        if instant then
            p.Indicator.Position = targetPos
            p.Indicator.BackgroundColor3 = indCol
            p.OffLbl.TextColor3 = offCol
            p.OnLbl.TextColor3 = onCol
            p.Stroke.Color = strokeCol
        else
            TweenService:Create(p.Indicator, TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Position = targetPos,
                BackgroundColor3 = indCol
            }):Play()
            TweenService:Create(p.OffLbl, TweenInfo.new(0.15), { TextColor3 = offCol }):Play()
            TweenService:Create(p.OnLbl, TweenInfo.new(0.15), { TextColor3 = onCol }):Play()
            TweenService:Create(p.Stroke, TweenInfo.new(0.15), { Color = strokeCol }):Play()
        end
    end

    Theme._ensureOpenUIPill = function()
        local p = Theme._openUIPill
        if p and p.Button then return p end
        p = {}
        Theme._openUIPill = p

        local pill = Instance.new("TextButton")
        pill.Name = "OpenUIPill"
        pill.Size = UDim2.fromOffset(92, 22)
        pill.Position = UDim2.new(1, -98, 0.5, -11)
        pill.BackgroundColor3 = Theme.Input
        pill.BorderSizePixel = 0
        pill.Text = ""
        pill.AutoButtonColor = false
        pill.ZIndex = 952
        pill.Visible = false
        pill.Parent = KeybindFlyout
        p.Button = pill

        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 4)
        corner.Parent = pill

        local stroke = Instance.new("UIStroke")
        stroke.Color = Theme.CardStroke
        stroke.Thickness = 1
        stroke.Parent = pill
        p.Stroke = stroke

        local indicator = Instance.new("Frame")
        indicator.Name = "Indicator"
        indicator.Size = UDim2.new(0.5, -4, 1, -4)
        indicator.Position = UDim2.new(0, 2, 0, 2)
        indicator.BackgroundColor3 = Theme.Track
        indicator.BorderSizePixel = 0
        indicator.ZIndex = 953
        indicator.Parent = pill
        p.Indicator = indicator

        local indCorner = Instance.new("UICorner")
        indCorner.CornerRadius = UDim.new(0, 3)
        indCorner.Parent = indicator

        local offLbl = Instance.new("TextLabel")
        offLbl.Name = "OffLabel"
        offLbl.Size = UDim2.new(0.5, 0, 1, 0)
        offLbl.Position = UDim2.new(0, 0, 0, 0)
        offLbl.BackgroundTransparency = 1
        offLbl.Text = "Off"
        offLbl.Font = Enum.Font.GothamMedium
        offLbl.TextSize = 11
        offLbl.TextColor3 = Theme.Text
        offLbl.ZIndex = 954
        offLbl.Parent = pill
        p.OffLbl = offLbl

        local onLbl = Instance.new("TextLabel")
        onLbl.Name = "OnLabel"
        onLbl.Size = UDim2.new(0.5, 0, 1, 0)
        onLbl.Position = UDim2.new(0.5, 0, 0, 0)
        onLbl.BackgroundTransparency = 1
        onLbl.Text = "On"
        onLbl.Font = Enum.Font.GothamMedium
        onLbl.TextSize = 11
        onLbl.TextColor3 = Theme.TextDim
        onLbl.ZIndex = 954
        onLbl.Parent = pill
        p.OnLbl = onLbl

        Theme.HookAccent(function()
            local curP = Theme._openUIPill
            if Theme._activeKeybindMobEntry and curP and SafeVis(curP.Button) then
                Theme._updateOpenUIPillVisual(Theme._activeKeybindMobEntry.isOpen(), true)
            end
        end)

        pill.MouseButton1Click:Connect(function()
            local entry = Theme._activeKeybindMobEntry
            if not entry then return end
            local nextOpen = not entry.isOpen()
            entry.setOpen(nextOpen)
            Theme._updateOpenUIPillVisual(nextOpen, false)
            ConfigSys.ScheduleAutoSave()
        end)
        return p
    end

    Theme._registerMobileBtn = function(mobCfg, getStateFn, setStateFn)
        if not mobCfg or not mobCfg.key then return nil end
        local openKey = mobCfg.key .. "UI"
        local xKey = mobCfg.key .. "X"
        local yKey = mobCfg.key .. "Y"
        local titleText = mobCfg.title or mobCfg.key
        local orderIdx = tonumber(mobCfg.order) or (#(Theme._mobileButtons or {}) + 1)

        local Btn = Instance.new("TextButton")
        Btn.Name = "MobileBtn_" .. mobCfg.key
        Btn.Size = UDim2.fromOffset(132, 34)
        Btn.BackgroundColor3 = Theme.Sidebar
        Btn.BackgroundTransparency = 0.08
        Btn.BorderSizePixel = 0
        Btn.Text = ""
        Btn.AutoButtonColor = false
        Btn.Active = true
        Btn.Visible = false
        Btn.ZIndex = 995
        Btn.Parent = ScreenGui

        local Corner = Instance.new("UICorner")
        Corner.CornerRadius = UDim.new(0, 10)
        Corner.Parent = Btn

        local Stroke = Instance.new("UIStroke")
        Stroke.Color = Theme.FlyoutStroke
        Stroke.Thickness = 1.4
        Stroke.Transparency = 0.2
        Stroke.Parent = Btn

        local Dot = Instance.new("Frame")
        Dot.Name = "StatusDot"
        Dot.Size = UDim2.fromOffset(8, 8)
        Dot.Position = UDim2.new(0, 11, 0.5, -4)
        Dot.BackgroundColor3 = Theme.TextMuted
        Dot.BorderSizePixel = 0
        Dot.ZIndex = 996
        Dot.Parent = Btn
        local DotCorner = Instance.new("UICorner")
        DotCorner.CornerRadius = UDim.new(1, 0)
        DotCorner.Parent = Dot

        local TitleLbl = Instance.new("TextLabel")
        TitleLbl.Name = "Title"
        TitleLbl.Size = UDim2.new(1, -58, 1, 0)
        TitleLbl.Position = UDim2.new(0, 24, 0, 0)
        TitleLbl.BackgroundTransparency = 1
        TitleLbl.Text = titleText
        TitleLbl.Font = Enum.Font.GothamMedium
        TitleLbl.TextSize = 11.5
        TitleLbl.TextColor3 = Theme.TextDim
        TitleLbl.TextXAlignment = Enum.TextXAlignment.Left
        TitleLbl.TextTruncate = Enum.TextTruncate.AtEnd
        TitleLbl.ZIndex = 996
        TitleLbl.Parent = Btn

        local StateLbl = Instance.new("TextLabel")
        StateLbl.Name = "State"
        StateLbl.Size = UDim2.fromOffset(28, 16)
        StateLbl.Position = UDim2.new(1, -35, 0.5, -8)
        StateLbl.BackgroundColor3 = Theme.Input
        StateLbl.BackgroundTransparency = 0.25
        StateLbl.BorderSizePixel = 0
        StateLbl.Text = "OFF"
        StateLbl.Font = Enum.Font.GothamBold
        StateLbl.TextSize = 9.5
        StateLbl.TextColor3 = Theme.TextMuted
        StateLbl.ZIndex = 996
        StateLbl.Parent = Btn
        local StateCorner = Instance.new("UICorner")
        StateCorner.CornerRadius = UDim.new(0, 4)
        StateCorner.Parent = StateLbl

        local function getBoundsSize()
            if ScreenGui and ScreenGui.AbsoluteSize.X > 0 and ScreenGui.AbsoluteSize.Y > 0 then
                return ScreenGui.AbsoluteSize
            end
            local cam = workspace.CurrentCamera
            return cam and cam.ViewportSize or Vector2.new(1280, 720)
        end

        local function applyClampPos()
            local bounds = getBoundsSize()
            local bw, bh = 132, 34
            local sx = tonumber(Config[xKey])
            local sy = tonumber(Config[yKey])
            local defX = math.max(8, bounds.X - bw - 16)
            local defY = math.clamp(96 + (orderIdx - 1) * 42, 48, math.max(48, bounds.Y - bh - 12))
            local px = math.clamp(sx or defX, 4, math.max(4, bounds.X - bw - 4))
            local py = math.clamp(sy or defY, 4, math.max(4, bounds.Y - bh - 4))
            Btn.Position = UDim2.fromOffset(math.floor(px + 0.5), math.floor(py + 0.5))
        end

        local function syncState()
            if not (Btn and Btn.Parent) then return end
            local active = (getStateFn() == true)
            Btn.BackgroundColor3 = active and Theme.Sidebar:Lerp(Theme.Accent, 0.14) or Theme.Sidebar
            Stroke.Color = active and Theme.Accent or Theme.FlyoutStroke
            Stroke.Transparency = active and 0.08 or 0.25
            Dot.BackgroundColor3 = active and Theme.Accent or Theme.TextMuted
            TitleLbl.TextColor3 = active and Theme.Text or Theme.TextDim
            StateLbl.Text = active and "ON" or "OFF"
            StateLbl.BackgroundColor3 = active and Theme.Accent or Theme.Input
            StateLbl.BackgroundTransparency = active and 0.12 or 0.25
            StateLbl.TextColor3 = active and getContrastText(Theme.Accent) or Theme.TextMuted
        end

        local function syncVisibility()
            if not (Btn and Btn.Parent) then return end
            local show = Theme._isMobilePlatform() and (Config[openKey] == true)
            if show then
                applyClampPos()
                syncState()
            end
            Btn.Visible = show
        end

        Theme.HookAccent(function()
            syncState()
        end)

        local dragging = false
        local dragMoved = false
        local dragInput = nil
        local dragStart = nil
        local startX, startY = 0, 0
        local lastTapClock = 0

        local function finishQuickInput(wasCancel)
            if not dragging then return end
            local moved = dragMoved
            dragging = false
            dragInput = nil
            if moved then
                local pos = Btn.AbsolutePosition
                Config[xKey] = math.floor(pos.X + 0.5)
                Config[yKey] = math.floor(pos.Y + 0.5)
                ConfigSys.ScheduleAutoSave()
            elseif not wasCancel then
                local now = os.clock()
                if (now - lastTapClock) >= 0.2 then
                    lastTapClock = now
                    setStateFn(not (getStateFn() == true))
                    syncState()
                end
            end
        end

        Btn.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                dragMoved = false
                dragInput = input
                dragStart = input.Position
                local abs = Btn.AbsolutePosition
                startX, startY = abs.X, abs.Y
                input.Changed:Connect(function()
                    if input ~= dragInput then return end
                    if input.UserInputState == Enum.UserInputState.End then
                        finishQuickInput(false)
                    elseif input.UserInputState == Enum.UserInputState.Cancel then
                        finishQuickInput(true)
                    end
                end)
            end
        end)

        ConnectUI(UserInputService.InputChanged, function(input)
            if not dragging or Config.LockGUI then return end
            local isTouch = (input.UserInputType == Enum.UserInputType.Touch)
            if isTouch then
                if input ~= dragInput then return end
            elseif input.UserInputType ~= Enum.UserInputType.MouseMovement then
                return
            end
            local delta = input.Position - dragStart
            local thresh = isTouch and 14 or 6
            if not dragMoved and delta.Magnitude >= thresh then
                dragMoved = true
            end
            if dragMoved then
                local bounds = getBoundsSize()
                local bw, bh = Btn.AbsoluteSize.X, Btn.AbsoluteSize.Y
                local nx = math.clamp(math.floor(startX + delta.X + 0.5), 4, math.max(4, math.floor(bounds.X - bw - 4)))
                local ny = math.clamp(math.floor(startY + delta.Y + 0.5), 4, math.max(4, math.floor(bounds.Y - bh - 4)))
                Btn.Position = UDim2.fromOffset(nx, ny)
            end
        end)

        ConnectUI(UserInputService.InputEnded, function(input)
            if not dragging then return end
            if input.UserInputType == Enum.UserInputType.Touch then
                if dragInput and dragInput.UserInputType == Enum.UserInputType.Touch and input ~= dragInput then return end
            elseif input.UserInputType ~= Enum.UserInputType.MouseButton1 then
                return
            end
            finishQuickInput(input.UserInputState == Enum.UserInputState.Cancel)
        end)

        local entry = {
            Button = Btn,
            SyncState = syncState,
            SyncVisibility = syncVisibility,
            isOpen = function() return Config[openKey] == true end,
            setOpen = function(v)
                Config[openKey] = (v == true)
                syncVisibility()
            end,
        }
        table.insert(Theme._mobileButtons, entry)
        syncVisibility()
        return entry
    end

    OpenKeybindFlyout = function(anchorRow, chevronLbl, currentKey, callback, mobEntry)
        if KeybindFlyout and KeybindFlyout.Visible and activeKeybindChevron == chevronLbl then
            CloseAllKeybindFlyouts()
            return
        end

        if Theme._closeAllFlyouts then Theme._closeAllFlyouts() end

        activeKeybindRow = anchorRow
        activeKeybindChevron = chevronLbl
        activeKeybindCallback = callback
        activeCurrentKey = currentKey
        Theme._activeKeybindMobEntry = mobEntry

        local showMobileOpenUI = Theme._isMobilePlatform() and mobEntry ~= nil
        if showMobileOpenUI then
            local p = Theme._ensureOpenUIPill()
            KeybindFlyoutTitle.Text = "Open UI"
            KeybindBtn.Visible = false
            p.Button.Visible = true
            Theme._updateOpenUIPillVisual(mobEntry.isOpen(), true)
        else
            KeybindFlyoutTitle.Text = "Keybind"
            KeybindBtn.Visible = true
            if Theme._openUIPill and Theme._openUIPill.Button then
                Theme._openUIPill.Button.Visible = false
            end
            KeybindBtn.Text = "[" .. FormatKeyName(currentKey) .. "]"
            KeybindBtn.TextColor3 = Theme.Text
        end
        KBStroke.Color = Theme.CardStroke

        if chevronLbl then
            TweenService:Create(chevronLbl, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Rotation = 90,
                ImageColor3 = Theme.Accent
            }):Play()
        end

        UpdateKeybindFlyoutPosition()

        DimOverlay.Visible = true
        TweenService:Create(DimOverlay, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            BackgroundTransparency = 0.55
        }):Play()

        KeybindFlyout.Size = UDim2.fromOffset(0, 32)
        KeybindFlyout.Visible = true
        TweenService:Create(KeybindFlyout, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Size = UDim2.fromOffset(180, 32)
        }):Play()
    end

    KeybindBtn.MouseButton1Click:Connect(function()
        if Theme._isMobilePlatform() and Theme._activeKeybindMobEntry then return end
        if isKeybindListening then return end
        isKeybindListening = true
        UIState.Capturing = true
        _G.Nexara_IsCapturingKeybind = true
        KeybindBtn.Text = "[...]"
        KeybindBtn.TextColor3 = Color3.fromRGB(255, 210, 80)
        TweenService:Create(KBStroke, TweenInfo.new(0.18), { Color = Theme.Accent }):Play()

        if keybindInputConn then keybindInputConn:Disconnect(); keybindInputConn = nil end
        if keybindMenuConn then keybindMenuConn:Disconnect(); keybindMenuConn = nil end

        local function finishListen()
            if keybindInputConn then keybindInputConn:Disconnect(); keybindInputConn = nil end
            if keybindMenuConn then keybindMenuConn:Disconnect(); keybindMenuConn = nil end
            -- Defer clearing capture flags so UserInputService handlers on this same Escape press do not immediately close the flyout or trigger binds
            task.defer(function()
                isKeybindListening = false
                UIState.Capturing = false
                _G.Nexara_IsCapturingKeybind = false
            end)
        end

        local function clearToNone()
            if not isKeybindListening then return end
            activeCurrentKey = nil
            KeybindBtn.Text = "[None]"
            KeybindBtn.TextColor3 = Theme.Text
            TweenService:Create(KBStroke, TweenInfo.new(0.18), { Color = Theme.CardStroke }):Play()
            finishListen()
            if activeKeybindCallback then pcall(activeKeybindCallback, nil) end
            ConfigSys.ScheduleAutoSave()
        end

        keybindMenuConn = ConnectUI(game:GetService("GuiService").MenuOpened, clearToNone)

        keybindInputConn = ConnectUI(UserInputService.InputBegan, function(input, gpe)
            if input.UserInputType == Enum.UserInputType.Keyboard then
                local keyCode = input.KeyCode
                if keyCode == Enum.KeyCode.Escape or keyCode == Enum.KeyCode.Backspace or keyCode == Enum.KeyCode.Delete then
                    clearToNone()
                    return
                elseif keyCode ~= Enum.KeyCode.Unknown then
                    activeCurrentKey = keyCode
                    KeybindBtn.Text = "[" .. keyCode.Name .. "]"
                    KeybindBtn.TextColor3 = Theme.Text
                    TweenService:Create(KBStroke, TweenInfo.new(0.18), { Color = Theme.CardStroke }):Play()
                    finishListen()
                    if activeKeybindCallback then pcall(activeKeybindCallback, keyCode) end
                    ConfigSys.ScheduleAutoSave()
                    return
                end
            elseif input.UserInputType == Enum.UserInputType.MouseButton3 then
                activeCurrentKey = Enum.UserInputType.MouseButton3
                KeybindBtn.Text = "[MB3]"
                KeybindBtn.TextColor3 = Theme.Text
                TweenService:Create(KBStroke, TweenInfo.new(0.18), { Color = Theme.CardStroke }):Play()
                finishListen()
                if activeKeybindCallback then pcall(activeKeybindCallback, Enum.UserInputType.MouseButton3) end
                ConfigSys.ScheduleAutoSave()
                return
            end
        end)
    end)

    DD.Rebuild = function()
        for _, ch in ipairs(DD.Holder:GetChildren()) do
            if ch:IsA("TextButton") then
                ch:Destroy()
            end
        end
        local _, contentH = DD.GetMetrics()
        DD.Holder.CanvasSize = UDim2.new(0, 0, 0, contentH)
        DD.Holder.ScrollingEnabled = (#(activeDropdownOptions or {}) > 6)

        for i, opt in ipairs(activeDropdownOptions or {}) do
            local optStr = tostring(opt)
            local isSel = (optStr == tostring(activeDropdownCurrent))

            local OptBtn = Instance.new("TextButton")
            OptBtn.Name = "Option_" .. optStr
            OptBtn.Size = UDim2.new(1, 0, 0, 32)
            OptBtn.BackgroundColor3 = isSel and Theme.Accent or Theme.Input
            OptBtn.BackgroundTransparency = isSel and 0.82 or 0.35
            OptBtn.BorderSizePixel = 0
            OptBtn.AutoButtonColor = false
            OptBtn.LayoutOrder = i
            OptBtn.Font = isSel and Enum.Font.GothamBold or Enum.Font.Gotham
            OptBtn.Text = optStr
            OptBtn.TextSize = 12.5
            OptBtn.TextColor3 = isSel and Theme.Text or Theme.TextDim
            OptBtn.TextXAlignment = Enum.TextXAlignment.Left
            OptBtn.ZIndex = 982
            OptBtn.Parent = DD.Holder
            if Theme.SetTextWeight then
                Theme.SetTextWeight(OptBtn, isSel and "Bold" or "Regular")
            end

            local OptCorner = Instance.new("UICorner")
            OptCorner.CornerRadius = UDim.new(0, 5)
            OptCorner.Parent = OptBtn

            local OptPad = Instance.new("UIPadding")
            OptPad.PaddingLeft = UDim.new(0, 14)
            OptPad.PaddingRight = UDim.new(0, 10)
            OptPad.Parent = OptBtn

            local OptStroke = Instance.new("UIStroke")
            OptStroke.Color = isSel and Theme.Accent or Theme.CardStroke
            OptStroke.Thickness = 1
            OptStroke.Transparency = isSel and 0.25 or 0.65
            OptStroke.Parent = OptBtn

            local SelPill = Instance.new("Frame")
            SelPill.Name = "SelPill"
            SelPill.Size = UDim2.fromOffset(3, 16)
            SelPill.Position = UDim2.new(0, -9, 0.5, -8)
            SelPill.BackgroundColor3 = Theme.Accent
            SelPill.BorderSizePixel = 0
            SelPill.Visible = isSel
            SelPill.ZIndex = 983
            SelPill.Parent = OptBtn

            local PillCorner = Instance.new("UICorner")
            PillCorner.CornerRadius = UDim.new(1, 0)
            PillCorner.Parent = SelPill

            OptBtn.MouseEnter:Connect(function()
                if tostring(activeDropdownCurrent) ~= optStr then
                    TweenService:Create(OptBtn, TweenInfo.new(0.12), {
                        BackgroundTransparency = 0.15
                    }):Play()
                end
            end)
            OptBtn.MouseLeave:Connect(function()
                if tostring(activeDropdownCurrent) ~= optStr then
                    TweenService:Create(OptBtn, TweenInfo.new(0.12), {
                        BackgroundTransparency = 0.35
                    }):Play()
                end
            end)

            OptBtn.MouseButton1Click:Connect(function()
                activeDropdownCurrent = opt
                DropdownBtn.Text = optStr
                DropdownBtn.BackgroundColor3 = Theme.Accent:Lerp(Theme.Input, 0.6)
                TweenService:Create(DropdownBtn, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                    BackgroundColor3 = Theme.Input
                }):Play()

                DD.Rebuild()
                if activeDropdownCallback then
                    pcall(activeDropdownCallback, opt)
                end
                if DD.CloseList then DD.CloseList() end
            end)
        end
    end

    DD.ToggleList = function(forceState)
        if not activeDropdownOptions or #activeDropdownOptions == 0 then return end
        local wantOpen = (forceState ~= nil) and forceState or (not DD.IsOpen)
        if not wantOpen then
            DD.CloseList()
            return
        end

        DD.IsOpen = true
        DD.Token = DD.Token + 1
        DD.Rebuild()
        UpdateDropdownFlyoutPosition()

        local listH = DD.GetMetrics()
        DD.List.Size = UDim2.fromOffset(196, 0)
        DD.List.Visible = true
        TweenService:Create(DD.List, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Size = UDim2.fromOffset(196, listH)
        }):Play()

        if DD.Arrow then
            TweenService:Create(DD.Arrow, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Rotation = 180,
                TextColor3 = Theme.Accent
            }):Play()
        end
        if DBtnStroke and typeof(DBtnStroke) == "Instance" then
            TweenService:Create(DBtnStroke, TweenInfo.new(0.15), { Color = Theme.Accent }):Play()
        end
    end

    OpenDropdownFlyout = function(anchorRow, chevronLbl, options, currentOption, titleText, callback)
        if DropdownFlyout and DropdownFlyout.Visible and activeDropdownChevron == chevronLbl then
            CloseAllDropdownFlyouts()
            return
        end

        if Theme._closeAllFlyouts then Theme._closeAllFlyouts() end

        activeDropdownRow = anchorRow
        activeDropdownChevron = chevronLbl
        activeDropdownCallback = callback
        activeDropdownOptions = options or {}
        activeDropdownCurrent = currentOption or (options and options[1]) or "None"

        DropdownFlyoutTitle.Text = titleText or "Mode"
        DropdownBtn.Text = tostring(activeDropdownCurrent)
        DBtnStroke.Color = Theme.CardStroke
        if DD.Arrow then
            DD.Arrow.Rotation = 0
            DD.Arrow.TextColor3 = Theme.TextMuted
        end
        DD.Rebuild()

        if chevronLbl then
            TweenService:Create(chevronLbl, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Rotation = 90,
                ImageColor3 = Theme.Accent
            }):Play()
        end

        UpdateDropdownFlyoutPosition()

        DimOverlay.Visible = true
        TweenService:Create(DimOverlay, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            BackgroundTransparency = 0.55
        }):Play()

        DropdownFlyout.Size = UDim2.fromOffset(0, 38)
        DropdownFlyout.Visible = true
        TweenService:Create(DropdownFlyout, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Size = UDim2.fromOffset(196, 38)
        }):Play()
    end

    DropdownBtn.MouseEnter:Connect(function()
        TweenService:Create(DBtnStroke, TweenInfo.new(0.15), { Color = Theme.Accent }):Play()
    end)
    DropdownBtn.MouseLeave:Connect(function()
        if not DD.IsOpen then
            TweenService:Create(DBtnStroke, TweenInfo.new(0.15), { Color = Theme.CardStroke }):Play()
        end
    end)

    do
        local function handleDropdownBtnToggle()
            local now = os.clock()
            if now - DD.LastToggle < 0.04 then return end
            DD.LastToggle = now
            DD.ToggleList()
        end
        DropdownBtn.MouseButton1Click:Connect(handleDropdownBtnToggle)
        DropdownFlyout.MouseButton1Click:Connect(handleDropdownBtnToggle)
    end

    local function HandleSliderFlyoutInput(input)
        local trackX = SFTrack.AbsolutePosition.X
        local trackW = SFTrack.AbsoluteSize.X
        if trackW > 0 then
            local frac = (input.Position.X - trackX) / trackW
            UpdateSliderFlyoutValue(frac, true)
        end
    end

    SFHitBox.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            sfDragging = true
            HandleSliderFlyoutInput(input)
            TweenService:Create(SFKnob, TweenInfo.new(0.12, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Size = UDim2.fromOffset(15, 15)
            }):Play()
        end
    end)

    SFHitBox.MouseEnter:Connect(function()
        ValueBadge.Visible = true
        TweenService:Create(SFKnob, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Size = UDim2.fromOffset(14, 14)
        }):Play()
    end)

    SFHitBox.MouseLeave:Connect(function()
        if not sfDragging then
            TweenService:Create(SFKnob, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Size = UDim2.fromOffset(12, 12)
            }):Play()
        end
    end)

    OpenBigPickerDirectly = function()
        if BigPicker and not BigPicker.Visible then
            SvKnob.Position = UDim2.new(curS, 0, 1 - curV, 0)
            HueKnob.Position = UDim2.new(curH, 0, 0.5, 0)
            RecalculateColor(false)

            UpdateFlyoutPosition()
            BigPicker.Size = UDim2.fromOffset(195, 0)
            BigPicker.Visible = true
            TweenService:Create(BigPicker, TweenInfo.new(0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Size = UDim2.fromOffset(195, 245)
            }):Play()
        end
    end

    ColorDotBtn.MouseButton1Click:Connect(function()
        if BigPicker.Visible then
            TweenService:Create(BigPicker, TweenInfo.new(0.14, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
                Size = UDim2.fromOffset(195, 0)
            }):Play()
            task.delay(0.14, function() BigPicker.Visible = false end)
            return
        end

        SvKnob.Position = UDim2.new(curS, 0, 1 - curV, 0)
        HueKnob.Position = UDim2.new(curH, 0, 0.5, 0)
        RecalculateColor(false)

        UpdateFlyoutPosition()
        BigPicker.Size = UDim2.fromOffset(195, 0)
        BigPicker.Visible = true
        TweenService:Create(BigPicker, TweenInfo.new(0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Size = UDim2.fromOffset(195, 245)
        }):Play()
    end)

    CopyHexBtn.MouseButton1Click:Connect(function()
        if setclipboard then
            setclipboard(HexBox.Text)
        end
        CopyIcon.ImageColor3 = Theme.Success
        task.delay(0.5, function()
            CopyIcon.ImageColor3 = Theme.TextDim
        end)
    end)

    SunBtn.MouseButton1Click:Connect(function()
        local nowOn = not (activeRowAnchor and RainbowRows[activeRowAnchor] ~= nil)
        isRainbowActive = nowOn
        SunIcon.ImageColor3 = isRainbowActive and Theme.Accent or Theme.TextDim
        if activeRowAnchor then
            SetRowRainbow(activeRowAnchor, nowOn, Color3.fromHSV(curH, curS, curV), activeCallback, activeVisualSync, nil)
        end
        if not nowOn then ConfigSys.ScheduleAutoSave() end
    end)

    local function UpdateSv(x, y)
        local absPos = SvBox.AbsolutePosition
        local absSize = SvBox.AbsoluteSize
        if absSize.X <= 0 or absSize.Y <= 0 then return end
        local s = math.clamp((x - absPos.X) / absSize.X, 0, 1)
        local v = 1 - math.clamp((y - absPos.Y) / absSize.Y, 0, 1)
        curS = s
        curV = v
        if activeRowAnchor and RainbowRows[activeRowAnchor] then
            RainbowRows[activeRowAnchor].s = s
            RainbowRows[activeRowAnchor].v = v
        end
        SvKnob.Position = UDim2.new(s, 0, 1 - v, 0)
        RecalculateColor(true)
    end

    SvBox.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingSv = true
            UpdateSv(input.Position.X, input.Position.Y)
        end
    end)

    local function UpdateHue(x)
        local absPos = HueBar.AbsolutePosition
        local absSize = HueBar.AbsoluteSize
        if absSize.X <= 0 then return end
        local h = math.clamp((x - absPos.X) / absSize.X, 0, 1)
        curH = h
        if activeRowAnchor and RainbowRows[activeRowAnchor] then
            SetRowRainbow(activeRowAnchor, false, nil, nil, nil, nil)
            isRainbowActive = false
            SunIcon.ImageColor3 = Theme.TextDim
        end
        HueKnob.Position = UDim2.new(h, 0, 0.5, 0)
        RecalculateColor(true)
    end

    HueBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingHue = true
            UpdateHue(input.Position.X)
        end
    end)

    DimOverlay.MouseButton1Click:Connect(function()
        if Theme._closeAllFlyouts then Theme._closeAllFlyouts() end
    end)

    ConnectUI(UserInputService.InputBegan, function(input, gpe)
        if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == Enum.KeyCode.Escape then
            if not isKeybindListening then
                if Theme._closeAllFlyouts then Theme._closeAllFlyouts() end
            end
            return
        end

        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            local hasPopups = Theme.HasOpenDropdownPopup and Theme.HasOpenDropdownPopup()
            local anyOpen = SafeVis(ColorFlyout)
                         or SafeVis(BigPicker)
                         or SafeVis(SliderFlyout)
                         or SafeVis(KeybindFlyout)
                         or SafeVis(DropdownFlyout)
                         or SafeVis(DD.List)
                         or hasPopups

            if anyOpen then
                local pos = input.Position
                local inBig = SafeVis(BigPicker) and IsPosInsideGui(pos, BigPicker)
                local inColor = SafeVis(ColorFlyout) and IsPosInsideGui(pos, ColorFlyout)
                local inSlider = SafeVis(SliderFlyout) and IsPosInsideGui(pos, SliderFlyout)
                local inKeybind = SafeVis(KeybindFlyout) and IsPosInsideGui(pos, KeybindFlyout)
                local inDropdown = (SafeVis(DropdownFlyout) and IsPosInsideGui(pos, DropdownFlyout))
                                or (SafeVis(DD.List) and IsPosInsideGui(pos, DD.List))
                local inPopup = hasPopups and Theme.IsPosInsideOpenDropdownPopup(pos)

                local inChevron = false
                if activeChevronLabel and activeChevronLabel.Parent and IsPosInsideGui(pos, activeChevronLabel.Parent) then
                    inChevron = true
                elseif activeSliderChevron and activeSliderChevron.Parent and IsPosInsideGui(pos, activeSliderChevron.Parent) then
                    inChevron = true
                elseif activeKeybindChevron and activeKeybindChevron.Parent and IsPosInsideGui(pos, activeKeybindChevron.Parent) then
                    inChevron = true
                elseif activeDropdownChevron and activeDropdownChevron.Parent and IsPosInsideGui(pos, activeDropdownChevron.Parent) then
                    inChevron = true
                end

                if not inBig and not inColor and not inSlider and not inKeybind and not inDropdown and not inPopup and not inChevron then
                    if Theme._closeAllFlyouts then Theme._closeAllFlyouts() end
                end
            end
        end
    end)

    ConnectUI(UserInputService.InputChanged, function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            if sfDragging then
                HandleSliderFlyoutInput(input)
            elseif draggingSv then
                UpdateSv(input.Position.X, input.Position.Y)
            elseif draggingHue then
                UpdateHue(input.Position.X)
            end
        end
    end)

    ConnectUI(UserInputService.InputEnded, function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            if sfDragging then
                sfDragging = false
                TweenService:Create(SFKnob, TweenInfo.new(0.12, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                    Size = UDim2.fromOffset(12, 12)
                }):Play()
            end
            draggingSv = false
            draggingHue = false
        end
    end)

    HexBox.FocusLost:Connect(function(enterPressed)
        local txt = HexBox.Text:gsub("#", "")
        if #txt == 6 then
            local r = tonumber(txt:sub(1, 2), 16)
            local g = tonumber(txt:sub(3, 4), 16)
            local b = tonumber(txt:sub(5, 6), 16)
            if r and g and b then
                local col = Color3.fromRGB(r, g, b)
                curH, curS, curV = col:ToHSV()
                if activeRowAnchor and RainbowRows[activeRowAnchor] then
                    SetRowRainbow(activeRowAnchor, false, nil, nil, nil, nil)
                    isRainbowActive = false
                    SunIcon.ImageColor3 = Theme.TextDim
                end
                SvKnob.Position = UDim2.new(curS, 0, 1 - curV, 0)
                HueKnob.Position = UDim2.new(curH, 0, 0.5, 0)
                RecalculateColor(true)
            end
        end
    end)
    end

    local AccordionTabs = {}
    local Pages = {}
    local CurrentActivePage = nil

    local activeTweens = {}
    local currentTransitionId = 0

    local function SwitchToPage(pageName, parentName, subName)
        if Theme._closeAllFlyouts then pcall(Theme._closeAllFlyouts) end

        local targetGroup = Pages[pageName]
        if not targetGroup then return end
        if targetGroup == CurrentActivePage and targetGroup.Visible then
            return
        end

        currentTransitionId = currentTransitionId + 1
        local myTransitionId = currentTransitionId
        CurrentActivePage = targetGroup

        for _, tw in ipairs(activeTweens) do
            pcall(function() tw:Cancel() end)
        end
        activeTweens = {}

        for name, p in pairs(Pages) do
            if p ~= targetGroup then
                p.Visible = false
            end
        end

        local pageScroll = targetGroup:FindFirstChild("PageScroll")
        if pageScroll then
            pageScroll.CanvasPosition = Vector2.new(0, 0)
        end
        task.defer(Theme._refreshScaledLayouts)

        BreadcrumbLabel.TextTransparency = 0.75
        local rawBc = subName and (parentName .. "  >  " .. subName) or parentName
        BreadcrumbLabel:SetAttribute("Nexara_OrigEN", rawBc)
        BreadcrumbLabel.Text = Theme.TrText and Theme.TrText(rawBc, Config.UI_Language) or rawBc
        local bcTween = TweenService:Create(BreadcrumbLabel, TweenInfo.new(0.38, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            TextTransparency = 0
        })
        table.insert(activeTweens, bcTween)
        bcTween:Play()

        targetGroup.Position = UDim2.new(0, 0, 0, 10)
        targetGroup.Visible = true

        VideoFadeOverlay.BackgroundTransparency = 0
        VideoFadeOverlay.Visible = true

        local fadeTween = TweenService:Create(VideoFadeOverlay, TweenInfo.new(0.42, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundTransparency = 1
        })
        local slideTween = TweenService:Create(targetGroup, TweenInfo.new(0.36, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Position = UDim2.new(0, 0, 0, 0)
        })
        table.insert(activeTweens, fadeTween)
        table.insert(activeTweens, slideTween)
        fadeTween:Play()
        slideTween:Play()

        task.delay(0.42, function()
            if myTransitionId == currentTransitionId then
                VideoFadeOverlay.Visible = false
            end
        end)
    end

    local WindowObj = {}
    local orderIndex = 0

    local function CreatePageColumns(pageFrame)
        local ColContainer = Instance.new("Frame")
        ColContainer.Name = "ColContainer"
        ColContainer.Size = UDim2.new(1, 0, 1, 0)
        ColContainer.BackgroundTransparency = 1
        ColContainer.Parent = pageFrame

        local ColLeft = Instance.new("Frame")
        ColLeft.Name = "ColLeft"
        ColLeft.Size = UDim2.new(0.5, -8, 1, 0)
        ColLeft.Position = UDim2.new(0, 0, 0, 0)
        ColLeft.BackgroundTransparency = 1
        ColLeft.Parent = ColContainer

        local ColRight = Instance.new("Frame")
        ColRight.Name = "ColRight"
        ColRight.Size = UDim2.new(0.5, -8, 1, 0)
        ColRight.Position = UDim2.new(0.5, 8, 0, 0)
        ColRight.BackgroundTransparency = 1
        ColRight.Parent = ColContainer

        local ColFull = Instance.new("Frame")
        ColFull.Name = "ColFull"
        ColFull.Size = UDim2.new(1, -4, 1, 0)
        ColFull.Position = UDim2.new(0, 0, 0, 0)
        ColFull.BackgroundTransparency = 1
        ColFull.Parent = ColContainer

        local refreshing = false
        local function updatePageCanvas()
            if refreshing then return end
            refreshing = true
            local s = Theme._getMainScale()
            local leftLayout = ColLeft:FindFirstChildOfClass("UIListLayout")
            local rightLayout = ColRight:FindFirstChildOfClass("UIListLayout")
            local fullLayout = ColFull:FindFirstChildOfClass("UIListLayout")
            local leftLog = math.ceil((leftLayout and leftLayout.AbsoluteContentSize.Y or 0) / s)
            local rightLog = math.ceil((rightLayout and rightLayout.AbsoluteContentSize.Y or 0) / s)
            local fullLog = math.ceil((fullLayout and fullLayout.AbsoluteContentSize.Y or 0) / s)
            if UIState.StackCols then
                ColLeft.Size = UDim2.new(1, -4, 0, leftLog)
                ColLeft.Position = UDim2.new(0, 0, 0, 0)
                local rightY = (leftLog > 0 and rightLog > 0) and (leftLog + 12) or 0
                ColRight.Size = UDim2.new(1, -4, 0, rightLog)
                ColRight.Position = UDim2.new(0, 0, 0, rightY)
                local stackedLog = (leftLog > 0 and rightLog > 0) and (leftLog + 12 + rightLog) or math.max(leftLog, rightLog)
                pageFrame.CanvasSize = UDim2.new(0, 0, 0, math.max(stackedLog, fullLog) + 30)
            else
                ColLeft.Size = UDim2.new(0.5, -8, 1, 0)
                ColLeft.Position = UDim2.new(0, 0, 0, 0)
                ColRight.Size = UDim2.new(0.5, -8, 1, 0)
                ColRight.Position = UDim2.new(0.5, 8, 0, 0)
                pageFrame.CanvasSize = UDim2.new(0, 0, 0, math.max(leftLog, rightLog, fullLog) + 30)
            end
            refreshing = false
        end
        table.insert(Theme._layoutRefreshers, updatePageCanvas)
        for _, col in ipairs({ ColLeft, ColRight, ColFull }) do
            local layout = Instance.new("UIListLayout")
            layout.SortOrder = Enum.SortOrder.LayoutOrder
            layout.Padding = UDim.new(0, 12)
            layout.Parent = col
            layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(updatePageCanvas)
        end
        task.defer(updatePageCanvas)
    end

    -- ============================================================
    -- 128bit UI renderer: replaces Nexara's widget rendering.
    -- Same API (CreateAccordionTab / CreateModule / Add*), 128bit look.
    -- ============================================================
    ctx.Bit.order = 10
    ctx.Bit.tabs = {}
    ctx.Bit.icons = {}
    ctx.Bit.UI = __Nexara_LoadBitUI()
    ctx.Bit.UI.Settings.ToggleKey = "Unknown"
    ctx.Bit.UI.Settings.AutoSaveEnabled = false
    ctx.Bit.Win = ctx.Bit.UI:CreateWindow({
        Title = "NEXARA",
        SubTitle = "Violence District",
        Size = UDim2.new(0, 720, 0, 485),
        ToggleKey = Enum.KeyCode.Unknown
    })

    ctx.Bit.th = function()
        local S = ctx.Bit.UI.Settings
        return (S.CurrentTheme and ctx.Bit.UI.Themes[S.CurrentTheme]) or ctx.Bit.UI.Themes.NeverloseCrimson
    end
    ctx.Bit.fire = function(cb, ...)
        if cb then pcall(cb, ...) end
    end
    ctx.Bit.save = function()
        pcall(function() ConfigSys.ScheduleAutoSave() end)
    end
    ctx.Bit.quiet = function(fn)
        local S = ctx.Bit.UI.Settings
        local prev = S.SoundEnabled
        S.SoundEnabled = false
        pcall(fn)
        S.SoundEnabled = prev
    end
    ctx.Bit.conn = function(sig, fn)
        if ConnectUI then return ConnectUI(sig, fn) end
        return sig:Connect(fn)
    end
    ctx.Bit.round = function(v, lo, hi)
        return math.floor(math.clamp(tonumber(v) or lo, lo, hi) + 0.5)
    end
    ctx.Bit.round2 = function(inst, r)
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, r or 10)
        c.Parent = inst
    end
    ctx.Bit.stroke = function(inst, col)
        local s = Instance.new("UIStroke")
        s.Color = col
        s.Thickness = 1
        s.Parent = inst
        return s
    end

    -- ---------- hooks between Nexara state and the 128bit window ----------
    ctx.Bit.UI._OnToggle = function(show)
        if ctx.Bit.syncing then return end
        ctx.Bit.syncing = true
        pcall(ToggleUI, show)
        ctx.Bit.syncing = false
    end
    ctx.Bit.SetVisible = function(show)
        if ctx.Bit.syncing then return end
        if not ctx.Bit.UI._SetVisible then return end
        ctx.Bit.syncing = true
        pcall(ctx.Bit.UI._SetVisible, show)
        ctx.Bit.syncing = false
    end
    ctx.Bit.Destroy = function()
        pcall(function() if ctx.Bit.UI._Host then ctx.Bit.UI._Host:Destroy() end end)
        pcall(function() if ctx.Bit.Hidden then ctx.Bit.Hidden:Destroy() end end)
    end
    pcall(function() ScreenGui.Destroying:Connect(ctx.Bit.Destroy) end)

    -- ---------- control builders ----------
    ctx.Bit.mkToggle = function(box, label, initial, onToggle, onAfter)
        local quiet = false
        local inner = box:AddToggle(tostring(label or ""), nil, initial == true, function(v)
            if quiet then return end
            ctx.Bit.fire(onToggle, v)
            if onAfter then pcall(onAfter, v) end
            ctx.Bit.save()
        end)
        local T = { Row = inner.Row, TextCol = inner.TextCol, Get = inner.Get }
        T.Set = function(v, silent)
            v = (v == true)
            if silent then
                quiet = true
                ctx.Bit.quiet(function() inner.Set(v) end)
                quiet = false
            else
                inner.Set(v)
            end
        end
        return T
    end

    ctx.Bit.attachSwatch = function(T, label, colorVal, onColorChange)
        local cur = colorVal
        local sw = nil
        pcall(function()
            sw = Instance.new("TextButton")
            sw.Name = "ColorSwatch"
            sw.Text = ""
            sw.AutoButtonColor = false
            sw.AnchorPoint = Vector2.new(1, 0.5)
            sw.Size = UDim2.fromOffset(22, 14)
            sw.Position = UDim2.new(1, -48, 0.5, 0)
            sw.BackgroundColor3 = (typeof(cur) == "Color3") and cur or Color3.fromRGB(255, 255, 255)
            sw.Parent = T.Row
            ctx.Bit.round2(sw, 5)
            local s = ctx.Bit.stroke(sw, Color3.fromRGB(255, 255, 255))
            s.Transparency = 0.7
            if T.TextCol then T.TextCol.Size = UDim2.new(1, -80, 0, 0) end
            sw.MouseButton1Click:Connect(function()
                ctx.Bit.Win:OpenColorPicker(cur, function(newCol)
                    cur = newCol
                    sw.BackgroundColor3 = newCol
                    ctx.Bit.fire(onColorChange, newCol)
                    ctx.Bit.save()
                end, tostring(label or "Color"))
            end)
        end)
        return function(c)
            if typeof(c) == "Color3" then
                cur = c
                if sw then sw.BackgroundColor3 = c end
            end
        end
    end

    ctx.Bit.mkSlider = function(box, title, minVal, maxVal, initVal, unit, onChange)
        minVal = math.floor((tonumber(minVal) or 0) + 0.5)
        maxVal = math.floor((tonumber(maxVal) or 100) + 0.5)
        if maxVal <= minVal then maxVal = minVal + 1 end
        local cur = ctx.Bit.round(initVal, minVal, maxVal)
        local quiet = false
        local inner = box:AddSlider(tostring(title or ""), minVal, maxVal, cur, tostring(unit or ""), function(v)
            if quiet then return end
            local r = ctx.Bit.round(v, minVal, maxVal)
            if r == cur then return end
            cur = r
            ctx.Bit.fire(onChange, r)
            ctx.Bit.save()
        end)
        local S = {}
        S.Get = function() return cur end
        S.Set = function(v, silent)
            local r = ctx.Bit.round(v, minVal, maxVal)
            if silent then
                quiet = true
                ctx.Bit.quiet(function() inner.Set(r) end)
                quiet = false
                cur = r
            else
                inner.Set(r)
            end
        end
        return S
    end

    ctx.Bit.mkDropdown = function(box, title, options, default, onSelect, noAutoSave)
        local quiet = false
        local cur = default
        local rebuildCb = nil
        local inner = box:AddDropdown(tostring(title or ""), options or {}, default, function(v)
            cur = v
            if quiet then return end
            ctx.Bit.fire(onSelect, v)
            if not noAutoSave then ctx.Bit.save() end
        end)
        local D = { ValLabel = inner.ValLabel, Row = inner.Row }
        D.Get = function() return cur end
        D.Set = function(val, silent)
            if silent then
                quiet = true
                ctx.Bit.quiet(function() inner.Set(val) end)
                quiet = false
                cur = val
            else
                inner.Set(val)
            end
        end
        D.Refresh = function(newOpts, newSel)
            if newSel ~= nil then cur = newSel end
            inner.Refresh(newOpts, newSel)
            if rebuildCb then pcall(rebuildCb) end
        end
        D.SetOnRebuild = function(fn)
            rebuildCb = fn
            if fn then pcall(fn) end
        end
        return D
    end

    ctx.Bit.mkButton = function(parent, text, textColor, onClick)
        local th = ctx.Bit.th()
        local b = Instance.new("TextButton")
        b.BackgroundColor3 = th.SubBox
        b.AutoButtonColor = false
        b.Font = Enum.Font.GothamBold
        b.TextSize = 10.5
        b.TextColor3 = textColor or th.TextTitle
        b.Text = tostring(text or "Button")
        b.Parent = parent
        ctx.Bit.round2(b, 10)
        ctx.Bit.stroke(b, th.Border)
        b.MouseEnter:Connect(function() b.BackgroundColor3 = th.Border end)
        b.MouseLeave:Connect(function() b.BackgroundColor3 = th.SubBox end)
        b.MouseButton1Click:Connect(function() ctx.Bit.fire(onClick) end)
        return b
    end

    ctx.Bit.mkKeybind = function(box, title, defaultKey, onKeyChange)
        local th = ctx.Bit.th()
        local cur = defaultKey
        local row = Instance.new("Frame")
        row.Name = "Row_Keybind"
        row.Size = UDim2.new(1, 0, 0, 26)
        row.BackgroundTransparency = 1
        row.Parent = box.Container

        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, -100, 1, 0)
        lbl.BackgroundTransparency = 1
        lbl.Font = Enum.Font.GothamMedium
        lbl.TextSize = 11
        lbl.TextColor3 = th.TextBody
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.Text = tostring(title or "Keybind")
        lbl.Parent = row

        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 92, 0, 24)
        btn.AnchorPoint = Vector2.new(1, 0.5)
        btn.Position = UDim2.new(1, 0, 0.5, 0)
        btn.BackgroundColor3 = th.SubBox
        btn.AutoButtonColor = false
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 10
        btn.TextColor3 = th.TextTitle
        btn.Parent = row
        ctx.Bit.round2(btn, 8)
        local st = ctx.Bit.stroke(btn, th.Border)

        local function fmt(k)
            if k == nil then return "[None]" end
            local ok, s = pcall(function() return ConfigSys.FormatKey(k) end)
            return "[" .. tostring(ok and s or k) .. "]"
        end
        btn.Text = fmt(cur)

        local listening = false
        btn.MouseButton1Click:Connect(function()
            if listening then return end
            listening = true
            UIState.Capturing = true
            _G.Nexara_IsCapturingKeybind = true
            btn.Text = "[...]"
            btn.TextColor3 = Color3.fromRGB(255, 210, 80)
            st.Color = th.Accent
            local conn, menuConn
            local function finish()
                if conn then conn:Disconnect(); conn = nil end
                if menuConn then menuConn:Disconnect(); menuConn = nil end
                btn.TextColor3 = th.TextTitle
                st.Color = th.Border
                task.defer(function()
                    listening = false
                    UIState.Capturing = false
                    _G.Nexara_IsCapturingKeybind = false
                end)
            end
            local function clearBind()
                if not listening then return end
                cur = nil
                btn.Text = fmt(nil)
                finish()
                ctx.Bit.fire(onKeyChange, nil)
                ctx.Bit.save()
            end
            menuConn = ctx.Bit.conn(game:GetService("GuiService").MenuOpened, clearBind)
            conn = ctx.Bit.conn(game:GetService("UserInputService").InputBegan, function(input)
                if input.UserInputType == Enum.UserInputType.Keyboard then
                    local kc = input.KeyCode
                    if kc == Enum.KeyCode.Escape or kc == Enum.KeyCode.Backspace or kc == Enum.KeyCode.Delete then
                        clearBind()
                        return
                    elseif kc ~= Enum.KeyCode.Unknown then
                        cur = kc
                        btn.Text = fmt(cur)
                        finish()
                        ctx.Bit.fire(onKeyChange, cur)
                        ctx.Bit.save()
                    end
                elseif input.UserInputType == Enum.UserInputType.MouseButton3 then
                    cur = Enum.UserInputType.MouseButton3
                    btn.Text = fmt(cur)
                    finish()
                    ctx.Bit.fire(onKeyChange, cur)
                    ctx.Bit.save()
                end
            end)
        end)

        return {
            Row = row,
            Get = function() return cur end,
            Set = function(k, silent)
                cur = k
                btn.Text = fmt(k)
                if not silent then
                    ctx.Bit.fire(onKeyChange, k)
                    ctx.Bit.save()
                end
            end
        }
    end

    -- ---------- tabs / pages ----------
    function WindowObj:CreateAccordionTab(tabTitle, tabIcon, subtabs)
        local function makeTab(title, key)
            ctx.Bit.order = ctx.Bit.order + 1
            local tab = ctx.Bit.Win:CreateTab({ Title = title, IconId = tabIcon, LayoutOrder = ctx.Bit.order })
            pcall(function()
                tab.TopContainer.Name = "ColFull"
                tab.LeftCol.Name = "ColLeft"
                tab.RightCol.Name = "ColRight"
            end)
            Pages[key] = tab.Page
            ctx.Bit.tabs[key] = tab
            ctx.Bit.icons[key] = tabIcon
            if tab.Page.Visible then CurrentActivePage = tab.Page end
            tab.Page:GetPropertyChangedSignal("Visible"):Connect(function()
                if tab.Page.Visible then CurrentActivePage = tab.Page end
            end)
            return tab
        end
        if subtabs and #subtabs > 0 then
            ctx.Bit.order = ctx.Bit.order + 1
            ctx.Bit.Win:AddNavHeader(string.upper(tostring(tabTitle)), ctx.Bit.order)
            for _, sub in ipairs(subtabs) do
                makeTab(sub, tabTitle .. "_" .. sub)
            end
        else
            makeTab(tabTitle, tabTitle)
        end
        return { Title = tabTitle }
    end

    -- ---------- modules (cards) ----------
    function WindowObj:CreateModule(pageKey, columnSide, cardTitle, cardDesc)
        local tab = ctx.Bit.tabs[pageKey]
        if not tab then return nil end
        local side = tostring(columnSide or "left"):lower()
        local box = tab:CreateGroupBox(side == "right" and "Right" or "Left", tostring(cardTitle or "Module"), nil, ctx.Bit.icons[pageKey])
        local M = {}

        function M:AddCheckbox(label, initialVal, colorVal, onToggle, onColorChange)
            local T = ctx.Bit.mkToggle(box, label, initialVal, onToggle)
            local setColor = function() end
            if colorVal ~= nil then
                setColor = ctx.Bit.attachSwatch(T, label, colorVal, onColorChange)
            end
            return { Set = T.Set, Get = T.Get, SetColor = setColor, Row = T.Row }
        end

        function M:AddCheckboxWithSlider(label, initialCheckVal, minVal, maxVal, initialSliderVal, unit, sliderTitle, onToggle, onSliderChange)
            local T = ctx.Bit.mkToggle(box, label, initialCheckVal, onToggle)
            local S = ctx.Bit.mkSlider(box, sliderTitle or label, minVal, maxVal, initialSliderVal, unit, onSliderChange)
            return { Set = T.Set, Get = T.Get, SetSlider = S.Set, GetSlider = S.Get }
        end

        function M:AddCheckboxWithKeybind(label, initialCheckVal, defaultKey, onToggle, onKeyChange, mobCfg)
            local mobEntry = nil
            local T
            T = ctx.Bit.mkToggle(box, label, initialCheckVal, onToggle, function()
                if mobEntry and mobEntry.SyncState then pcall(mobEntry.SyncState) end
            end)
            if mobCfg and Theme._registerMobileBtn then
                local okM, entry = pcall(Theme._registerMobileBtn, mobCfg, function() return T.Get() end, function(v) T.Set(v, false) end)
                if okM then mobEntry = entry end
            end
            local isMobile = false
            if Theme._isMobilePlatform then
                local okP, r = pcall(Theme._isMobilePlatform)
                isMobile = (okP and r == true)
            end
            local K = nil
            local storedKey = defaultKey
            if mobEntry and isMobile then
                ctx.Bit.mkToggle(box, "On-Screen Button", mobEntry.isOpen(), function(v) mobEntry.setOpen(v) end)
            else
                K = ctx.Bit.mkKeybind(box, "Keybind", defaultKey, onKeyChange)
            end
            return {
                Set = function(v, silent)
                    T.Set(v, silent)
                    if silent and mobEntry and mobEntry.SyncState then pcall(mobEntry.SyncState) end
                end,
                Get = T.Get,
                SetKey = function(k, silent)
                    storedKey = k
                    if K then
                        K.Set(k, silent)
                    elseif not silent then
                        ctx.Bit.fire(onKeyChange, k)
                    end
                end,
                GetKey = function()
                    if K then return K.Get() end
                    return storedKey
                end
            }
        end

        function M:AddCheckboxWithDropdown(label, initialCheckVal, options, defaultOption, onToggle, onSelect, customTitle)
            local T = ctx.Bit.mkToggle(box, label, initialCheckVal, onToggle)
            local D = ctx.Bit.mkDropdown(box, customTitle or "Mode", options, defaultOption, onSelect, false)
            return { Set = T.Set, Get = T.Get, SetOption = D.Set, GetOption = D.Get }
        end

        function M:AddColorRow(label, initColor, onColorChange)
            local inner = box:AddColorPickerRow(tostring(label or ""), initColor, function(c)
                ctx.Bit.fire(onColorChange, c)
                ctx.Bit.save()
            end)
            return {
                Set = function(c) if typeof(c) == "Color3" then inner.Set(c) end end,
                Get = inner.Get
            }
        end

        function M:AddSlider(label, minVal, maxVal, initVal, unit, onChange)
            local S = ctx.Bit.mkSlider(box, label, minVal, maxVal, initVal, unit, onChange)
            return { Set = S.Set, Get = S.Get }
        end

        function M:AddButton(label, onClick, textColor)
            local b = ctx.Bit.mkButton(box.Container, label, textColor, onClick)
            b.Size = UDim2.new(1, 0, 0, 30)
        end

        function M:AddButtonRow(btn1Opts, btn2Opts)
            local row = Instance.new("Frame")
            row.Name = "Row_Buttons"
            row.Size = UDim2.new(1, 0, 0, 30)
            row.BackgroundTransparency = 1
            row.Parent = box.Container
            local lay = Instance.new("UIListLayout")
            lay.FillDirection = Enum.FillDirection.Horizontal
            lay.Padding = UDim.new(0, 6)
            lay.SortOrder = Enum.SortOrder.LayoutOrder
            lay.Parent = row
            local function mk(o, n)
                if not o then return nil end
                local b = ctx.Bit.mkButton(row, o.Name, o.TextColor3 or o.Color, o.Callback)
                b.LayoutOrder = n
                b.Size = btn2Opts and UDim2.new(0.5, -3, 1, 0) or UDim2.new(1, 0, 1, 0)
                return b
            end
            return { Btn1 = mk(btn1Opts, 1), Btn2 = mk(btn2Opts, 2) }
        end

        function M:AddPresetGrid(presets, initialSelected, onSelect)
            local names, byName = { "None" }, {}
            local startSel = "None"
            for _, p in ipairs(presets or {}) do
                local disp = tostring(p.Name or p.Id)
                table.insert(names, disp)
                byName[disp] = p
                if initialSelected ~= nil and (p.Id == initialSelected or p.Name == initialSelected) then
                    startSel = disp
                end
            end
            ctx.Bit.mkDropdown(box, "Preset", names, startSel, function(v)
                if v == "None" then
                    ctx.Bit.fire(onSelect, nil)
                else
                    ctx.Bit.fire(onSelect, byName[v])
                end
            end, false)
        end

        function M:AddKeybind(label, defaultKey, onKeyChange)
            local K = ctx.Bit.mkKeybind(box, label, defaultKey, onKeyChange)
            return { Set = K.Set, Get = K.Get }
        end

        function M:AddSegmented(label, options, defaultIdx, onSelect)
            options = options or { "PC", "Mobile" }
            local curIdx = defaultIdx or 1
            local quiet = false
            local inner = box:AddModeSelector(tostring(label or ""), options, options[curIdx], function(m)
                for i, o in ipairs(options) do
                    if o == m then curIdx = i break end
                end
                if quiet then return end
                ctx.Bit.fire(onSelect, m, curIdx)
                ctx.Bit.save()
            end)
            return {
                Set = function(optOrIdx, silent)
                    local idx = optOrIdx
                    if type(optOrIdx) == "string" then
                        idx = nil
                        for i, o in ipairs(options) do
                            if tostring(o):lower() == optOrIdx:lower() then idx = i break end
                        end
                    end
                    if idx and options[idx] then
                        if silent then
                            quiet = true
                            ctx.Bit.quiet(function() inner.Set(options[idx]) end)
                            quiet = false
                            curIdx = idx
                        else
                            inner.Set(options[idx])
                        end
                    end
                end,
                Get = function() return options[curIdx] end
            }
        end

        function M:AddInput(placeholder, defaultText, onTextChange)
            local th = ctx.Bit.th()
            local tb = Instance.new("TextBox")
            tb.Name = "Row_Input"
            tb.Size = UDim2.new(1, 0, 0, 30)
            tb.BackgroundColor3 = th.SubBox
            tb.BorderSizePixel = 0
            tb.Font = Enum.Font.Gotham
            tb.TextSize = 11
            tb.TextColor3 = th.TextTitle
            tb.PlaceholderText = tostring(placeholder or "")
            tb.PlaceholderColor3 = th.TextMuted
            tb.Text = tostring(defaultText or "")
            tb.ClearTextOnFocus = false
            tb.TextXAlignment = Enum.TextXAlignment.Left
            tb.Parent = box.Container
            ctx.Bit.round2(tb, 10)
            ctx.Bit.stroke(tb, th.Border)
            local pad = Instance.new("UIPadding")
            pad.PaddingLeft = UDim.new(0, 10)
            pad.PaddingRight = UDim.new(0, 10)
            pad.Parent = tb
            tb.FocusLost:Connect(function()
                ctx.Bit.fire(onTextChange, tb.Text)
            end)
            return {
                Get = function() return tb.Text end,
                Set = function(t) tb.Text = tostring(t or "") end,
                Box = tb
            }
        end

        function M:AddDropdown(label, options, defaultVal, onSelect, noAutoSave)
            return ctx.Bit.mkDropdown(box, label, options, defaultVal, onSelect, noAutoSave)
        end

        function M:AddLabel(text)
            local th = ctx.Bit.th()
            local l = Instance.new("TextLabel")
            l.Name = "Row_Label"
            l.Size = UDim2.new(1, 0, 0, 0)
            l.AutomaticSize = Enum.AutomaticSize.Y
            l.BackgroundTransparency = 1
            l.Font = Enum.Font.Gotham
            l.TextSize = 10.5
            l.TextWrapped = true
            l.TextColor3 = th.TextDim
            l.TextXAlignment = Enum.TextXAlignment.Left
            l.Text = tostring(text or "")
            l.Parent = box.Container
            return {
                Set = function(t) l.Text = tostring(t or "") end,
                Get = function() return l.Text end,
                Label = l
            }
        end

        return M
    end

    CloseBtn.MouseButton1Click:Connect(function()
        ToggleUI(false)
    end)

    SettingsBtn.MouseButton1Click:Connect(function()
        local settingsTab = AccordionTabs["Settings"]
        if settingsTab then
            for otherTitle, item in pairs(AccordionTabs) do
                item.Indicator.Visible = false
                item.Title.TextColor3 = Theme.TextDim
                item.Icon.ImageColor3 = Theme.TextDim
                item.Btn.BackgroundTransparency = 1
                if item.ToggleAccordion then
                    item.ToggleAccordion(false)
                end
            end
            settingsTab.Indicator.Visible = true
            settingsTab.Title.TextColor3 = Theme.Text
            settingsTab.Icon.ImageColor3 = Theme.Accent
            settingsTab.Btn.BackgroundTransparency = 0.85
            settingsTab.Btn.BackgroundColor3 = Theme.Input
            SwitchToPage("Settings", "Settings")
        end
    end)

    ConnectUI(UserInputService.InputBegan, function(input, _gpe)
        if UIState.Capturing or UserInputService:GetFocusedTextBox() then return end
        local curToggleKey = Config.MenuToggleKey or Enum.KeyCode.RightControl
        if typeof(curToggleKey) == "string" then
            curToggleKey = Enum.KeyCode[curToggleKey] or Enum.KeyCode.RightControl
        end
        local matched = false
        if typeof(curToggleKey) == "EnumItem" then
            if curToggleKey.EnumType == Enum.KeyCode and input.KeyCode == curToggleKey then
                matched = true
            elseif curToggleKey.EnumType == Enum.UserInputType and input.UserInputType == curToggleKey then
                matched = true
            end
        end
        if matched or input.KeyCode == Enum.KeyCode.Insert then
            ToggleUI()
        end
    end)

    do
    local PlayerESPTab = WindowObj:CreateAccordionTab("Player ESP", "rbxassetid://10723346959", { "Survivor", "Killer" })
    local W = {}

    local SurvESP = WindowObj:CreateModule("Player ESP_Survivor", "Left", "Survivor ESP", "")
    W.sEn = SurvESP:AddCheckbox("Enabled", Config.ESP_SurvivorEnabled, nil, function(v)
        Config.ESP_SurvivorEnabled = v
    end)
    W.sBox = SurvESP:AddCheckbox("Boxes", Config.ESP_SurvivorBoxes, Config.Color_SurvivorBox or Color3.fromRGB(80, 255, 120),
        function(v) Config.ESP_SurvivorBoxes = v end,
        function(c) Config.Color_SurvivorBox = c end
    )
    W.sNames = SurvESP:AddCheckbox("Name", Config.ESP_SurvivorNames, Config.Color_SurvivorNames or Color3.fromRGB(80, 255, 120),
        function(v)
            Config.ESP_SurvivorNames = v
        end,
        function(c)
            Config.Color_SurvivorNames = c
        end
    )
    W.sDist = SurvESP:AddCheckbox("Distance", Config.ESP_SurvivorDistance, Config.Color_SurvivorDistance or Config.Color_SurvivorNames or Color3.fromRGB(80, 255, 120),
        function(v)
            Config.ESP_SurvivorDistance = v
        end,
        function(c)
            Config.Color_SurvivorDistance = c
        end
    )
    W.sStatus = SurvESP:AddCheckbox("Status", Config.ESP_SurvivorStatus, nil, function(v)
        Config.ESP_SurvivorStatus = v
    end)

    local SurvSkel = WindowObj:CreateModule("Player ESP_Survivor", "Left", "Skeleton", "")
    W.sSkel = SurvSkel:AddCheckbox("Enabled", Config.ESP_SurvivorSkeleton, nil, function(v)
        Config.ESP_SurvivorSkeleton = v
    end)
    W.sSkelTh = SurvSkel:AddSlider("Thickness", 1, 4, math.floor(Config.SurvivorSkeletonThickness or 1), "", function(v)
        Config.SurvivorSkeletonThickness = v
    end)
    W.sSkelDist = SurvSkel:AddSlider("Max Distance", 50, 500, math.floor(Config.SkeletonMaxDistance or 180), " studs", function(v)
        Config.SkeletonMaxDistance = v
    end)
    W.sSkelCol = SurvSkel:AddColorRow("Color", Config.Color_SurvivorSkeleton or Color3.fromRGB(255, 255, 255), function(c)
        Config.Color_SurvivorSkeleton = c
    end)

    local SurvAura = WindowObj:CreateModule("Player ESP_Survivor", "Right", "Chams", "")
    W.sChams = SurvAura:AddCheckbox("Enabled", Config.ESP_SurvivorChams, nil, function(v) Config.ESP_SurvivorChams = v end)
    W.sChamsCol = SurvAura:AddColorRow("Color", Config.Color_SurvivorChams or Color3.fromRGB(255, 255, 255), function(c) Config.Color_SurvivorChams = c end)
    W.sChamsFill = SurvAura:AddSlider("Fill Opacity", 0, 100, math.floor(Config.SurvivorChamsFill or 0), "%", function(v) Config.SurvivorChamsFill = v end)

    local SurvCooldown = WindowObj:CreateModule("Player ESP_Survivor", "Right", "Cooldowns", "")
    W.sSkills = SurvCooldown:AddCheckbox("Cooldowns", Config.ESP_SurvivorSkills or Config.ESP_SurvivorCooldown, nil, function(v)
        Config.ESP_SurvivorSkills = v
        Config.ESP_SurvivorCooldown = v
    end)
    W.sItemIcon = SurvCooldown:AddCheckbox("Item Icon", Config.ESP_SurvivorItemIcon == true, nil, function(v)
        Config.ESP_SurvivorItemIcon = (v == true)
    end)
    ConfigSys.KeyedWidgets.ESP_SurvivorItemIcon = W.sItemIcon

    local KillerESP = WindowObj:CreateModule("Player ESP_Killer", "Left", "Killer ESP", "")
    W.kEn = KillerESP:AddCheckbox("Enabled", Config.ESP_KillerEnabled, nil, function(v) Config.ESP_KillerEnabled = v end)
    W.kNames = KillerESP:AddCheckbox("Name", Config.ESP_KillerNames, Config.Color_KillerNames or Color3.fromRGB(255, 60, 60),
        function(v) Config.ESP_KillerNames = v end,
        function(c) Config.Color_KillerNames = c end
    )
    W.kKillerName = KillerESP:AddCheckbox("Name Killer", Config.ESP_NameKiller, Config.Color_NameKiller or Config.Color_KillerNames or Color3.fromRGB(255, 60, 60),
        function(v) Config.ESP_NameKiller = v end,
        function(c) Config.Color_NameKiller = c end
    )
    W.kDist = KillerESP:AddCheckbox("Distance", Config.ESP_KillerDistance, Config.Color_KillerDistance or Config.Color_KillerNames or Color3.fromRGB(255, 60, 60),
        function(v) Config.ESP_KillerDistance = v end,
        function(c) Config.Color_KillerDistance = c end
    )
    W.kStatus = KillerESP:AddCheckbox("Status", Config.ESP_KillerStatus, Config.Color_KillerStatus or Color3.fromRGB(255, 60, 60),
        function(v) Config.ESP_KillerStatus = v end,
        function(c) Config.Color_KillerStatus = c end
    )

    local KillerSkel = WindowObj:CreateModule("Player ESP_Killer", "Left", "Skeleton", "")
    W.kSkel = KillerSkel:AddCheckbox("Enabled", Config.ESP_KillerSkeleton, nil, function(v) Config.ESP_KillerSkeleton = v end)
    W.kSkelTh = KillerSkel:AddSlider("Thickness", 1, 4, math.floor(Config.KillerSkeletonThickness or 1), "", function(v) Config.KillerSkeletonThickness = v end)
    W.kSkelDist = KillerSkel:AddSlider("Max Distance", 50, 500, math.floor(Config.SkeletonMaxDistance or 180), " studs", function(v) Config.SkeletonMaxDistance = v end)
    W.kSkelCol = KillerSkel:AddColorRow("Color", Config.Color_KillerSkeleton or Color3.fromRGB(255, 60, 140), function(c) Config.Color_KillerSkeleton = c end)

    local KillerAura = WindowObj:CreateModule("Player ESP_Killer", "Right", "Chams", "")
    W.kChams = KillerAura:AddCheckbox("Enabled", Config.ESP_KillerChams, nil, function(v) Config.ESP_KillerChams = v end)
    W.kChamsCol = KillerAura:AddColorRow("Color", Config.Color_KillerChams or Color3.fromRGB(255, 60, 60), function(c) Config.Color_KillerChams = c end)
    W.kChamsFill = KillerAura:AddSlider("Fill Opacity", 0, 100, math.floor(Config.KillerChamsFill or 0), "%", function(v) Config.KillerChamsFill = v end)

    local KillerSkills = WindowObj:CreateModule("Player ESP_Killer", "Right", "Skills & Alerts", "")
    W.kMask = KillerSkills:AddCheckbox("Mask Alert", Config.Alert_MaskChange, nil, function(v)
        Config.Alert_MaskChange = v
    end)
    W.kSkills = KillerSkills:AddCheckbox("Skill Cooldowns", Config.ESP_KillerSkills, Config.Color_KillerSkills or Color3.fromRGB(80, 220, 255),
        function(v) Config.ESP_KillerSkills = v end,
        function(c) Config.Color_KillerSkills = c end
    )
    W.kIconSz = KillerSkills:AddSlider("Icon Size", 12, 32, Config.TopKillerSkillSize or 16, "", function(v) Config.TopKillerSkillSize = v end)

    local KillerEffects = WindowObj:CreateModule("Player ESP_Killer", "Right", "Effects", "")
    W.kRedStain = KillerEffects:AddCheckbox("Custom Red Stain", Config.CustomRedStain, Config.Color_CustomRedStain or Color3.fromRGB(130, 120, 255),
        function(v)
            Config.CustomRedStain = v
            if ApplyCustomRedStainNow then pcall(ApplyCustomRedStainNow) end
        end,
        function(c)
            Config.Color_CustomRedStain = c
            if ApplyCustomRedStainNow then pcall(ApplyCustomRedStainNow) end
        end
    )

    table.insert(ConfigSys.SyncHandlers, function()
        W.sEn.Set(Config.ESP_SurvivorEnabled == true, true)
        W.sBox.Set(Config.ESP_SurvivorBoxes == true, true); W.sBox.SetColor(Config.Color_SurvivorBox)
        W.sChams.Set(Config.ESP_SurvivorChams == true, true)
        W.sChamsCol.Set(Config.Color_SurvivorChams)
        W.sChamsFill.Set(math.floor(Config.SurvivorChamsFill or 0), true)
        W.sNames.Set(Config.ESP_SurvivorNames == true, true); W.sNames.SetColor(Config.Color_SurvivorNames)
        W.sDist.Set(Config.ESP_SurvivorDistance == true, true); W.sDist.SetColor(Config.Color_SurvivorDistance)
        W.sStatus.Set(Config.ESP_SurvivorStatus == true, true)
        W.sSkel.Set(Config.ESP_SurvivorSkeleton == true, true)
        W.sSkelTh.Set(Config.SurvivorSkeletonThickness or 1, true)
        W.sSkelDist.Set(Config.SkeletonMaxDistance or 180, true)
        W.sSkelCol.Set(Config.Color_SurvivorSkeleton)
        W.sSkills.Set((Config.ESP_SurvivorSkills == true or Config.ESP_SurvivorCooldown == true), true)
        if W.sItemIcon then W.sItemIcon.Set(Config.ESP_SurvivorItemIcon == true, true) end
        Config.ESP_SurvivorPerks = false
        W.kEn.Set(Config.ESP_KillerEnabled == true, true)
        W.kNames.Set(Config.ESP_KillerNames == true, true); W.kNames.SetColor(Config.Color_KillerNames)
        W.kKillerName.Set(Config.ESP_NameKiller == true, true); W.kKillerName.SetColor(Config.Color_NameKiller or Config.Color_KillerNames)
        W.kDist.Set(Config.ESP_KillerDistance == true, true); W.kDist.SetColor(Config.Color_KillerDistance)
        W.kStatus.Set(Config.ESP_KillerStatus == true, true); W.kStatus.SetColor(Config.Color_KillerStatus)
        Config.ESP_KillerBoxes = false
        W.kSkel.Set(Config.ESP_KillerSkeleton == true, true)
        W.kSkelTh.Set(Config.KillerSkeletonThickness or 1, true)
        W.kSkelDist.Set(Config.SkeletonMaxDistance or 180, true)
        W.kSkelCol.Set(Config.Color_KillerSkeleton)
        W.kChams.Set(Config.ESP_KillerChams == true, true)
        W.kChamsCol.Set(Config.Color_KillerChams)
        W.kChamsFill.Set(math.floor(Config.KillerChamsFill or 0), true)
        W.kMask.Set(Config.Alert_MaskChange == true, true)
        W.kSkills.Set(Config.ESP_KillerSkills == true, true); W.kSkills.SetColor(Config.Color_KillerSkills)
        Config.ESP_KillerPerks = false
        W.kIconSz.Set(Config.TopKillerSkillSize or 16, true)
        W.kRedStain.Set(Config.CustomRedStain == true, true); W.kRedStain.SetColor(Config.Color_CustomRedStain or Color3.fromRGB(130, 120, 255))
    end)

    end

    do
    local ObjectsESPTab = WindowObj:CreateAccordionTab("Objects ESP", "rbxassetid://10709782497")
    local W = {}
    local GenModule = WindowObj:CreateModule("Objects ESP", "Left", "Generators", "")
    W.genEn = GenModule:AddCheckbox("Enabled", Config.ESP_Generators, Config.Color_Generators or Color3.fromRGB(0, 240, 255),
        function(v) Config.ESP_Generators = v end,
        function(c) Config.Color_Generators = c end
    )
    W.genName = GenModule:AddCheckbox("Name", Config.ESP_GenName, nil, function(v)
        Config.ESP_GenName = v
        Config.ESP_GenDetails = Config.ESP_GenName or Config.ESP_GenDistance or Config.ESP_GenProgress
    end)
    W.genDist = GenModule:AddCheckbox("Distance", Config.ESP_GenDistance, nil, function(v)
        Config.ESP_GenDistance = v
        Config.ESP_GenDetails = Config.ESP_GenName or Config.ESP_GenDistance or Config.ESP_GenProgress
    end)
    W.genProg = GenModule:AddCheckbox("Progress", Config.ESP_GenProgress, nil, function(v)
        Config.ESP_GenProgress = v
        Config.ESP_GenDetails = Config.ESP_GenName or Config.ESP_GenDistance or Config.ESP_GenProgress
    end)
    W.genChams = GenModule:AddCheckbox("Chams", Config.ESP_GenChams, Config.Color_GenChams or Config.Color_GenAura or Color3.fromRGB(0, 240, 255),
        function(v) Config.ESP_GenChams = v end,
        function(c)
            Config.Color_GenChams = c
            Config.Color_GenAura = c
        end
    )

    local GateModule = WindowObj:CreateModule("Objects ESP", "Left", "Exit Gates", "")
    W.gateName = GateModule:AddCheckbox("Name", Config.ESP_ExitGateNames ~= nil and Config.ESP_ExitGateNames or Config.ESP_ExitGates, Config.Color_ExitGates or Color3.fromRGB(50, 255, 120),
        function(v)
            Config.ESP_ExitGateNames = v
            Config.ESP_ExitGates = (Config.ESP_ExitGateNames == true or Config.ESP_ExitGateDistance == true)
        end,
        function(c) Config.Color_ExitGates = c end
    )
    W.gateDist = GateModule:AddCheckbox("Distance", Config.ESP_ExitGateDistance, Config.Color_ExitGates or Color3.fromRGB(50, 255, 120),
        function(v)
            Config.ESP_ExitGateDistance = v
            Config.ESP_ExitGates = (Config.ESP_ExitGateNames == true or Config.ESP_ExitGateDistance == true)
        end,
        function(c) Config.Color_ExitGates = c end
    )

    local PumpkinModule = WindowObj:CreateModule("Objects ESP", "Left", "Pumpkins (Event)", "")
    W.pmpChams = PumpkinModule:AddCheckbox("Chams", Config.ESP_PumpkinAura, Config.Color_PumpkinAura or Color3.fromRGB(255, 130, 20),
        function(v) Config.ESP_PumpkinAura = v end,
        function(c)
            Config.Color_PumpkinAura = c
            if PumpkinAuras then
                for _, hl in pairs(PumpkinAuras) do
                    pcall(function()
                        hl.FillColor = c
                        hl.OutlineColor = c
                    end)
                end
            end
        end
    )
    W.pmpName = PumpkinModule:AddCheckbox("Name", Config.ESP_PumpkinNames ~= nil and Config.ESP_PumpkinNames or Config.ESP_Pumpkins, Config.Color_PumpkinNames or Color3.fromRGB(255, 130, 20),
        function(v)
            Config.ESP_PumpkinNames = v
            Config.ESP_Pumpkins = (Config.ESP_PumpkinNames == true or Config.ESP_PumpkinDistance == true)
        end,
        function(c) Config.Color_PumpkinNames = c end
    )
    W.pmpDist = PumpkinModule:AddCheckbox("Distance", Config.ESP_PumpkinDistance, Config.Color_PumpkinDistance or Config.Color_PumpkinNames or Color3.fromRGB(255, 130, 20),
        function(v)
            Config.ESP_PumpkinDistance = v
            Config.ESP_Pumpkins = (Config.ESP_PumpkinNames == true or Config.ESP_PumpkinDistance == true)
        end,
        function(c) Config.Color_PumpkinDistance = c end
    )
    W.pmpTr = PumpkinModule:AddCheckbox("Tracers", Config.ESP_PumpkinTracer, Config.Color_PumpkinTracer or Color3.fromRGB(255, 130, 20),
        function(v) Config.ESP_PumpkinTracer = v end,
        function(c) Config.Color_PumpkinTracer = c end
    )
    W.pmpMax = PumpkinModule:AddSlider("Max Distance", 50, 3000, Config.PumpkinMaxDist or 3000, " studs", function(v)
        Config.PumpkinMaxDist = v
    end)

    local PalletModule = WindowObj:CreateModule("Objects ESP", "Right", "Pallets & Vaults", "")
    W.palAura = PalletModule:AddCheckbox("Pallet Chams", Config.ESP_PalletAura, Config.Color_PalletAura or Color3.fromRGB(255, 205, 90),
        function(v) Config.ESP_PalletAura = v end,
        function(c) Config.Color_PalletAura = c end
    )
    W.palName = PalletModule:AddCheckbox("Pallet Name", Config.ESP_PalletNames ~= nil and Config.ESP_PalletNames or Config.ESP_Pallets, Config.Color_PalletNames or Color3.fromRGB(255, 180, 50),
        function(v)
            Config.ESP_PalletNames = v
            Config.ESP_Pallets = (Config.ESP_PalletNames == true or Config.ESP_PalletDistance == true)
        end,
        function(c) Config.Color_PalletNames = c end
    )
    W.palDist = PalletModule:AddCheckbox("Pallet Distance", Config.ESP_PalletDistance, Config.Color_PalletNames or Color3.fromRGB(255, 180, 50),
        function(v)
            Config.ESP_PalletDistance = v
            Config.ESP_Pallets = (Config.ESP_PalletNames == true or Config.ESP_PalletDistance == true)
        end,
        function(c) Config.Color_PalletNames = c end
    )
    W.palMax = PalletModule:AddSlider("Pallet Max Distance", 20, 600, math.clamp(Config.PalletMaxDist or 250, 20, 600), " studs", function(v)
        Config.PalletMaxDist = v
    end)
    W.winAura = PalletModule:AddCheckbox("Window Chams", Config.ESP_WindowAura or Config.ESP_WindowChams, Config.Color_WindowAura or Color3.fromRGB(60, 200, 240),
        function(v)
            Config.ESP_WindowAura = v
            Config.ESP_WindowChams = v
        end,
        function(c) Config.Color_WindowAura = c end
    )
    W.winName = PalletModule:AddCheckbox("Window Name", Config.ESP_WindowNames ~= nil and Config.ESP_WindowNames or Config.ESP_Windows, Config.Color_WindowNames or Config.Color_Windows or Color3.fromRGB(80, 210, 255),
        function(v)
            Config.ESP_WindowNames = v
            Config.ESP_Windows = (Config.ESP_WindowNames == true or Config.ESP_WindowDistance == true)
        end,
        function(c)
            Config.Color_WindowNames = c
            Config.Color_Windows = c
        end
    )
    W.winDist = PalletModule:AddCheckbox("Window Distance", Config.ESP_WindowDistance, Config.Color_WindowNames or Config.Color_Windows or Color3.fromRGB(80, 210, 255),
        function(v)
            Config.ESP_WindowDistance = v
            Config.ESP_Windows = (Config.ESP_WindowNames == true or Config.ESP_WindowDistance == true)
        end,
        function(c)
            Config.Color_WindowNames = c
            Config.Color_Windows = c
        end
    )
    W.winMax = PalletModule:AddSlider("Window Max Distance", 20, 600, math.clamp(Config.WindowMaxDist or 250, 20, 600), " studs", function(v)
        Config.WindowMaxDist = v
    end)

    local TrapModule = WindowObj:CreateModule("Objects ESP", "Right", "Traps & Hazards", "")
    local function syncBearTrapState()
        Config.ESP_BearTraps = (Config.ESP_BearTrapChams == true or Config.ESP_BearTrapNames == true or Config.ESP_BearTrapDistance == true)
        Config.ESP_Traps = Config.ESP_BearTraps
    end
    W.btChams = TrapModule:AddCheckbox("Bear Trap Chams", Config.ESP_BearTrapChams ~= nil and Config.ESP_BearTrapChams or Config.ESP_BearTraps, Config.Color_BearTraps or Config.Color_Traps or Color3.fromRGB(255, 65, 65),
        function(v)
            Config.ESP_BearTrapChams = v
            syncBearTrapState()
        end,
        function(c)
            Config.Color_BearTraps = c
            Config.Color_Traps = c
        end
    )
    W.btName = TrapModule:AddCheckbox("Bear Trap Name", Config.ESP_BearTrapNames ~= nil and Config.ESP_BearTrapNames or Config.ESP_BearTraps, Config.Color_BearTraps or Config.Color_Traps or Color3.fromRGB(255, 65, 65),
        function(v)
            Config.ESP_BearTrapNames = v
            syncBearTrapState()
        end,
        function(c)
            Config.Color_BearTraps = c
            Config.Color_Traps = c
        end
    )
    W.btDist = TrapModule:AddCheckbox("Bear Trap Distance", Config.ESP_BearTrapDistance, Config.Color_BearTraps or Config.Color_Traps or Color3.fromRGB(255, 65, 65),
        function(v)
            Config.ESP_BearTrapDistance = v
            syncBearTrapState()
        end,
        function(c)
            Config.Color_BearTraps = c
            Config.Color_Traps = c
        end
    )
    W.btMax = TrapModule:AddSlider("Bear Trap Max Distance", 50, 2500, Config.BearTrapMaxDist or 1000, " studs", function(v)
        Config.BearTrapMaxDist = v
    end)
    local function syncZombieState()
        Config.ESP_Zombies = (Config.ESP_ZombieChams == true or Config.ESP_ZombieNames == true or Config.ESP_ZombieDistance == true)
    end
    W.zmChams = TrapModule:AddCheckbox("Zombie Chams", Config.ESP_ZombieChams ~= nil and Config.ESP_ZombieChams or Config.ESP_Zombies, Config.Color_Zombies or Color3.fromRGB(165, 90, 255),
        function(v)
            Config.ESP_ZombieChams = v
            syncZombieState()
        end,
        function(c) Config.Color_Zombies = c end
    )
    W.zmName = TrapModule:AddCheckbox("Zombie Name", Config.ESP_ZombieNames ~= nil and Config.ESP_ZombieNames or Config.ESP_Zombies, Config.Color_Zombies or Color3.fromRGB(165, 90, 255),
        function(v)
            Config.ESP_ZombieNames = v
            syncZombieState()
        end,
        function(c) Config.Color_Zombies = c end
    )
    W.zmDist = TrapModule:AddCheckbox("Zombie Distance", Config.ESP_ZombieDistance, Config.Color_Zombies or Color3.fromRGB(165, 90, 255),
        function(v)
            Config.ESP_ZombieDistance = v
            syncZombieState()
        end,
        function(c) Config.Color_Zombies = c end
    )
    W.zmMax = TrapModule:AddSlider("Zombie Max Distance", 50, 2500, Config.ZombieMaxDist or 1000, " studs", function(v)
        Config.ZombieMaxDist = v
    end)

    table.insert(ConfigSys.SyncHandlers, function()
        W.genEn.Set(Config.ESP_Generators == true, true); W.genEn.SetColor(Config.Color_Generators)
        W.genName.Set(Config.ESP_GenName == true, true)
        W.genDist.Set(Config.ESP_GenDistance == true, true)
        W.genProg.Set(Config.ESP_GenProgress == true, true)
        W.genChams.Set(Config.ESP_GenChams == true, true); W.genChams.SetColor(Config.Color_GenChams or Config.Color_GenAura)
        W.gateName.Set((Config.ESP_ExitGateNames == true or (Config.ESP_ExitGateNames == nil and Config.ESP_ExitGates == true)), true); W.gateName.SetColor(Config.Color_ExitGates)
        W.gateDist.Set(Config.ESP_ExitGateDistance == true, true); W.gateDist.SetColor(Config.Color_ExitGates)
        W.pmpChams.Set(Config.ESP_PumpkinAura == true, true); W.pmpChams.SetColor(Config.Color_PumpkinAura)
        W.pmpName.Set((Config.ESP_PumpkinNames == true or (Config.ESP_PumpkinNames == nil and Config.ESP_Pumpkins == true)), true); W.pmpName.SetColor(Config.Color_PumpkinNames)
        W.pmpDist.Set(Config.ESP_PumpkinDistance == true, true); W.pmpDist.SetColor(Config.Color_PumpkinDistance)
        W.pmpTr.Set(Config.ESP_PumpkinTracer == true, true); W.pmpTr.SetColor(Config.Color_PumpkinTracer)
        W.pmpMax.Set(Config.PumpkinMaxDist or 3000, true)
        W.palAura.Set(Config.ESP_PalletAura == true, true); W.palAura.SetColor(Config.Color_PalletAura)
        W.palName.Set((Config.ESP_PalletNames == true or (Config.ESP_PalletNames == nil and Config.ESP_Pallets == true)), true); W.palName.SetColor(Config.Color_PalletNames)
        W.palDist.Set(Config.ESP_PalletDistance == true, true); W.palDist.SetColor(Config.Color_PalletNames)
        W.palMax.Set(math.clamp(Config.PalletMaxDist or 250, 20, 600), true)
        W.winAura.Set((Config.ESP_WindowAura == true or Config.ESP_WindowChams == true), true); W.winAura.SetColor(Config.Color_WindowAura)
        W.winName.Set((Config.ESP_WindowNames == true or (Config.ESP_WindowNames == nil and Config.ESP_Windows == true)), true); W.winName.SetColor(Config.Color_WindowNames)
        W.winDist.Set(Config.ESP_WindowDistance == true, true); W.winDist.SetColor(Config.Color_WindowNames)
        W.winMax.Set(math.clamp(Config.WindowMaxDist or 250, 20, 600), true)
        W.btChams.Set((Config.ESP_BearTrapChams == true or (Config.ESP_BearTrapChams == nil and Config.ESP_BearTraps == true)), true); W.btChams.SetColor(Config.Color_BearTraps)
        W.btName.Set((Config.ESP_BearTrapNames == true or (Config.ESP_BearTrapNames == nil and Config.ESP_BearTraps == true)), true); W.btName.SetColor(Config.Color_BearTraps)
        W.btDist.Set(Config.ESP_BearTrapDistance == true, true); W.btDist.SetColor(Config.Color_BearTraps)
        W.btMax.Set(Config.BearTrapMaxDist or 1000, true)
        W.zmChams.Set((Config.ESP_ZombieChams == true or (Config.ESP_ZombieChams == nil and Config.ESP_Zombies == true)), true); W.zmChams.SetColor(Config.Color_Zombies)
        W.zmName.Set((Config.ESP_ZombieNames == true or (Config.ESP_ZombieNames == nil and Config.ESP_Zombies == true)), true); W.zmName.SetColor(Config.Color_Zombies)
        W.zmDist.Set(Config.ESP_ZombieDistance == true, true); W.zmDist.SetColor(Config.Color_Zombies)
        W.zmMax.Set(Config.ZombieMaxDist or 1000, true)
    end)

    end

    do
    local MiscTab = WindowObj:CreateAccordionTab("Miscellaneous", "rbxassetid://7743872758", { "General", "Custom Camera", "Players", "Killer", "Lightings", "World Custom", "Cosmetics" })
    local W = {}

    local PlayerCam = WindowObj:CreateModule("Miscellaneous_General", "Left", "Camera", "")
    W.fov = PlayerCam:AddCheckboxWithSlider("Field of View", Config.CustomFOVEnabled or Config.CustomFOV, 70, 120, math.floor(Config.FOVValue or Config.FOV or 90), "°", "Amount",
        function(v)
            Config.CustomFOV = v
            Config.CustomFOVEnabled = v
            if not v then
                pcall(function() workspace.CurrentCamera.FieldOfView = 70 end)
            else
                pcall(function() workspace.CurrentCamera.FieldOfView = Config.FOVValue or Config.FOV or 90 end)
            end
        end,
        function(v)
            Config.FOVValue = v
            Config.FOV = v
            if Config.CustomFOV or Config.CustomFOVEnabled then
                pcall(function() workspace.CurrentCamera.FieldOfView = v end)
            end
        end
    )
    W.stretched = PlayerCam:AddCheckboxWithSlider("Stretched Screen", Config.StretchedEnabled, 100, 200, math.floor(Config.StretchedAmount or 133), "%", "Stretch",
        function(v)
            Config.StretchedEnabled = v
            if ctx and ctx.SyncCameraStretch then
                pcall(ctx.SyncCameraStretch)
            elseif not v and ctx and ctx.RestoreCameraStretch then
                pcall(ctx.RestoreCameraStretch)
            end
        end,
        function(v)
            Config.StretchedAmount = v
            if ctx and ctx.SyncCameraStretch then
                pcall(ctx.SyncCameraStretch)
            elseif Config.StretchedEnabled and ctx and ctx.ApplyCameraStretch then
                pcall(ctx.ApplyCameraStretch)
            end
        end
    )

    local LobbyMod = WindowObj:CreateModule("Miscellaneous_General", "Right", "Lobby", "")
    W.kReveal = LobbyMod:AddCheckbox("Killer Reveal Popup", Config.Alert_KillerReveal ~= false, nil, function(v)
        Config.Alert_KillerReveal = (v == true)
        if v and _G.Nexara_SyncKillerReveal then
            pcall(_G.Nexara_SyncKillerReveal, true)
        elseif not v and _G.Nexara_HideKillerReveal then
            pcall(_G.Nexara_HideKillerReveal)
        end
    end)

    local GeneralColMod = WindowObj:CreateModule("Miscellaneous_General", "Right", "Collision", "")
    W.noKCol = GeneralColMod:AddCheckbox("No Killer Collision", Config.NoKillerCollision == true, nil, function(v)
        Config.NoKillerCollision = (v == true)
        if _G.Nexara_SyncNoKillerCollision then
            pcall(_G.Nexara_SyncNoKillerCollision, not v)
        end
    end)


    do
        local CC_PRESETS = {
            ["DBD Movement"] = { dist = 10, x = 0,  y = 24, z = 0, lag = 78, lockDist = true, wallClip = true },
            ["DBD Classic"]  = { dist = 11, x = 14, y = 16, z = 0, lag = 60, lockDist = true, wallClip = true },
            ["DBD Wide"]     = { dist = 14, x = 0,  y = 26, z = 0, lag = 70, lockDist = true, wallClip = true },
            ["DBD Close"]    = { dist = 8,  x = 10, y = 18, z = 0, lag = 85, lockDist = true, wallClip = true },
        }
        local function syncCustomCamSliders()
            if W.ccDist then W.ccDist.Set(math.floor(Config.CustomCam_Distance or 10), true) end
            if W.ccLag then W.ccLag.Set(math.floor(Config.CustomCam_Lag or 78), true) end
            if W.ccX then W.ccX.Set(math.floor(Config.CustomCam_OffsetX or 0), true) end
            if W.ccY then W.ccY.Set(math.floor(Config.CustomCam_OffsetY or 24), true) end
            if W.ccZ then W.ccZ.Set(math.floor(Config.CustomCam_OffsetZ or 0), true) end
            if W.ccLockDist then W.ccLockDist.Set(Config.CustomCam_LockDist ~= false, true) end
            if W.ccWallClip then W.ccWallClip.Set(Config.CustomCam_WallClip ~= false, true) end
        end
        local function markCustomPreset()
            if Config.CustomCam_Preset ~= "Custom" then
                Config.CustomCam_Preset = "Custom"
                if W.ccPreset then W.ccPreset.Set("Custom", true) end
            end
        end
        local function applyCustomCamPreset(name, silentDrop)
            local p = CC_PRESETS[name]
            Config.CustomCam_Preset = name
            if p then
                Config.CustomCam_Distance = p.dist
                Config.CustomCam_Lag = p.lag
                Config.CustomCam_OffsetX = p.x
                Config.CustomCam_OffsetY = p.y
                Config.CustomCam_OffsetZ = p.z
                Config.CustomCam_LockDist = p.lockDist
                Config.CustomCam_WallClip = p.wallClip
                syncCustomCamSliders()
            end
            if not silentDrop and W.ccPreset then W.ccPreset.Set(name, true) end
        end

        local CCMainMod = WindowObj:CreateModule("Miscellaneous_Custom Camera", "Left", "Custom Camera", "")
        W.ccEn = CCMainMod:AddCheckbox("Enabled", Config.CustomCam_Enabled, nil, function(v)
            Config.CustomCam_Enabled = (v == true)
            if not v and ctx and ctx.ResetCustomCamera then pcall(ctx.ResetCustomCamera) end
        end)
        W.ccPreset = CCMainMod:AddDropdown("Camera Preset", { "DBD Movement", "DBD Classic", "DBD Wide", "DBD Close", "Custom" }, Config.CustomCam_Preset or "DBD Movement", function(opt)
            applyCustomCamPreset(opt, true)
        end)
        W.ccLockDist = CCMainMod:AddCheckbox("Lock Distance", Config.CustomCam_LockDist ~= false, nil, function(v)
            Config.CustomCam_LockDist = (v == true)
            if not v and ctx and ctx.RestoreCustomCameraZoom then pcall(ctx.RestoreCustomCameraZoom) end
            markCustomPreset()
        end)
        W.ccWallClip = CCMainMod:AddCheckbox("Wall Collision", Config.CustomCam_WallClip ~= false, nil, function(v)
            Config.CustomCam_WallClip = (v == true)
            markCustomPreset()
        end)
        CCMainMod:AddButton("Reset Custom Camera", function()
            applyCustomCamPreset("DBD Movement", false)
            if ConfigSys and ConfigSys.ScheduleAutoSave then ConfigSys.ScheduleAutoSave() end
        end)

        local CCPosMod = WindowObj:CreateModule("Miscellaneous_Custom Camera", "Right", "Position & Angle", "")
        W.ccDist = CCPosMod:AddSlider("Distance", 5, 25, math.floor(Config.CustomCam_Distance or 10), " studs", function(v)
            Config.CustomCam_Distance = v
            markCustomPreset()
        end)
        W.ccLag = CCPosMod:AddSlider("Movement Lag", 0, 100, math.floor(Config.CustomCam_Lag or 78), "%", function(v)
            Config.CustomCam_Lag = v
            markCustomPreset()
        end)
        W.ccX = CCPosMod:AddSlider("Shoulder Offset (X)", -40, 40, math.floor(Config.CustomCam_OffsetX or 0), "", function(v)
            Config.CustomCam_OffsetX = v
            markCustomPreset()
        end)
        W.ccY = CCPosMod:AddSlider("Height Offset (Y)", -10, 45, math.floor(Config.CustomCam_OffsetY or 24), "", function(v)
            Config.CustomCam_OffsetY = v
            markCustomPreset()
        end)
        W.ccZ = CCPosMod:AddSlider("Depth Offset (Z)", -40, 40, math.floor(Config.CustomCam_OffsetZ or 0), "", function(v)
            Config.CustomCam_OffsetZ = v
            markCustomPreset()
        end)
    end

    local FastVaultMod = WindowObj:CreateModule("Miscellaneous_Players", "Left", "Fast Vault", "")
    W.fv = FastVaultMod:AddCheckboxWithKeybind("Always Fast Vault", Config.AlwaysFastVault, Config.AlwaysFastVaultKeyCode, function(v)
        Config.AlwaysFastVault = (v == true)
        _G.__Nexara_AlwaysFastVault = (v == true)
        if ctx.UpdateKeybindsHUD then pcall(ctx.UpdateKeybindsHUD) end
    end, function(key)
        Config.AlwaysFastVaultKeyCode = key
        Config.AlwaysFastVaultKeyName = ConfigSys.FormatKey(key)
        Config.AlwaysFastVaultKeyType = key and ((key.EnumType == Enum.UserInputType) and "Mouse" or "Keyboard") or "None"
        if ctx.UpdateKeybindsHUD then pcall(ctx.UpdateKeybindsHUD) end
    end, { key = "FastVault_Mob", title = "Fast Vault", order = 5 })
    ConfigSys.KeyedWidgets.AlwaysFastVault = W.fv
    W.survVaultSpeed = FastVaultMod:AddCheckboxWithSlider("Vault Speed", Config.Surv_VaultSpeedEnabled, 100, 200, math.clamp(math.floor(tonumber(Config.Surv_VaultSpeed) or 130), 100, 200), "%", "Speed", function(v)
        Config.Surv_VaultSpeedEnabled = (v == true)
        if ctx and ctx.SyncSurvVaultSpeed then pcall(ctx.SyncSurvVaultSpeed) end
    end, function(s)
        Config.Surv_VaultSpeed = s
        if Config.Surv_VaultSpeedEnabled and ctx and ctx.SyncSurvVaultSpeed then pcall(ctx.SyncSurvVaultSpeed) end
    end)

    local FakePerkMod = WindowObj:CreateModule("Miscellaneous_Players", "Right", "Fake Perk", "")
    W.survQuickRecovery = FakePerkMod:AddCheckboxWithSlider("Quick Recovery", Config.Surv_QuickRecovery, 10, 80, math.clamp(math.floor(tonumber(Config.Surv_QuickRecoveryBoost) or 30), 10, 80), "%", "Boost", function(v)
        Config.Surv_QuickRecovery = (v == true)
        if not v and not Config.Surv_PerfectLanding and ctx and ctx.StopQuickRecovery then pcall(ctx.StopQuickRecovery) end
    end, function(s)
        Config.Surv_QuickRecoveryBoost = s
    end)
    W.survPerfectLanding = FakePerkMod:AddCheckboxWithSlider("Perfect Landing", Config.Surv_PerfectLanding, 10, 70, math.clamp(math.floor(tonumber(Config.Surv_PerfectLandingBoost) or 40), 10, 70), "%", "Boost", function(v)
        Config.Surv_PerfectLanding = (v == true)
        if ctx and ctx.SyncPerfectLanding then pcall(ctx.SyncPerfectLanding) end
        if not v and not Config.Surv_QuickRecovery and ctx and ctx.StopQuickRecovery then pcall(ctx.StopQuickRecovery) end
    end, function(s)
        Config.Surv_PerfectLandingBoost = s
    end)
    W.survFlowstate = FakePerkMod:AddCheckboxWithSlider("Flowstate", Config.Surv_Flowstate, 0, 60, math.clamp(math.floor(tonumber(Config.Surv_FlowstateCd) or 30), 0, 60), "s", "Cooldown", function(v)
        Config.Surv_Flowstate = (v == true)
        if ctx and ctx.SyncFlowstate then pcall(ctx.SyncFlowstate) end
    end, function(s)
        Config.Surv_FlowstateCd = s
        if Config.Surv_Flowstate and ctx and ctx.SyncFlowstate then pcall(ctx.SyncFlowstate) end
    end)

    local AutoDodgeMod = WindowObj:CreateModule("Miscellaneous_Players", "Left", "Auto Dodge", "")
    W.abyssCrouch = AutoDodgeMod:AddCheckbox("Auto Crouch (Abyss Slash)", Config.AutoCrouch_Abyss, nil, function(v)
        Config.AutoCrouch_Abyss = v
        if not v and _G.Nexara_StopAbyssAutoCrouch then
            pcall(_G.Nexara_StopAbyssAutoCrouch)
        end
    end)
    W.veilDodge = AutoDodgeMod:AddCheckbox("Auto Dodge (Veil Spear)", Config.AutoDodge_Veil, nil, function(v)
        Config.AutoDodge_Veil = v
        if not v and _G.Nexara_StopVeilAutoDodge then
            pcall(_G.Nexara_StopVeilAutoDodge)
        end
    end)

    local AvatarCopyMod = WindowObj:CreateModule("Miscellaneous_General", "Left", "Avatar Copier", "")
    local AVATAR_SAVE_DIR = "Nexara/ViolenceDistrict"
    local AVATAR_SAVE_PATH = AVATAR_SAVE_DIR .. "/SavedAvatars.json"
    local _avHttp = game:GetService("HttpService")

    local function CleanSavedAvatarList(rawList)
        local out, seen = {}, {}
        if type(rawList) == "table" then
            for _, entry in ipairs(rawList) do
                if type(entry) == "string" then
                    local trimmed = entry:gsub("^%s+", ""):gsub("%s+$", "")
                    local key = trimmed:lower()
                    if trimmed ~= "" and trimmed ~= "None" and not seen[key] then
                        seen[key] = true
                        table.insert(out, trimmed)
                    end
                end
            end
        end
        return out
    end

    local function LoadSavedAvatarNames()
        local merged = {}
        local seen = {}
        local function addList(lst)
            for _, item in ipairs(CleanSavedAvatarList(lst)) do
                local key = item:lower()
                if not seen[key] then
                    seen[key] = true
                    table.insert(merged, item)
                end
            end
        end
        pcall(function()
            if readfile and isfile and isfile(AVATAR_SAVE_PATH) then
                local okDec, dec = pcall(function() return _avHttp:JSONDecode(readfile(AVATAR_SAVE_PATH)) end)
                if okDec and type(dec) == "table" then
                    addList(dec)
                end
            end
        end)
        addList(Config.AvatarCopy_SavedNames)
        Config.AvatarCopy_SavedNames = merged
        return merged
    end

    local function SaveSavedAvatarNames(list)
        local clean = CleanSavedAvatarList(list)
        Config.AvatarCopy_SavedNames = clean
        pcall(function()
            if makefolder and isfolder then
                if not isfolder("Nexara") then makefolder("Nexara") end
                if not isfolder(AVATAR_SAVE_DIR) then makefolder(AVATAR_SAVE_DIR) end
            end
            if writefile then
                writefile(AVATAR_SAVE_PATH, _avHttp:JSONEncode(clean))
            end
        end)
        return clean
    end

    local function GetSavedAvatarOptions()
        local opts = { "None" }
        for _, name in ipairs(CleanSavedAvatarList(Config.AvatarCopy_SavedNames)) do
            table.insert(opts, name)
        end
        return opts
    end

    LoadSavedAvatarNames()

    local function refreshAvatarBlurControls()
        local blurOn = (Config.AvatarCopy_BlurName == true)
        if W.avInput and W.avInput.Box then
            local focused = false
            pcall(function() focused = W.avInput.Box:IsFocused() end)
            ApplyNexaraNameBlur(W.avInput.Box, blurOn and not focused)
        end
        if W.avSavedDrop then
            if W.avSavedDrop.ValLabel then
                ApplyNexaraNameBlur(W.avSavedDrop.ValLabel, blurOn)
            end
            if W.avSavedDrop.PopScroll then
                for _, ch in ipairs(W.avSavedDrop.PopScroll:GetChildren()) do
                    if ch:IsA("TextButton") then
                        ApplyNexaraNameBlur(ch, blurOn)
                    end
                end
            end
        end
    end

    local function triggerCopyAvatar(name)
        local target = tostring(name or ""):gsub("^%s+", ""):gsub("%s+$", "")
        if target == "" or target == "None" then return end
        if ctx.CopyAvatarByName then
            pcall(ctx.CopyAvatarByName, target)
        elseif _G.Nexara_AvatarManager and _G.Nexara_AvatarManager.CopyByName then
            pcall(_G.Nexara_AvatarManager.CopyByName, target)
        end
        if Theme._refreshPlayerList then pcall(Theme._refreshPlayerList) end
    end

    local function triggerResetAvatar()
        if ctx.ResetAvatar then
            pcall(ctx.ResetAvatar)
        elseif _G.Nexara_AvatarManager and _G.Nexara_AvatarManager.Reset then
            pcall(_G.Nexara_AvatarManager.Reset)
        end
        if Theme._refreshPlayerList then pcall(Theme._refreshPlayerList) end
    end

    W.avCopyEn = AvatarCopyMod:AddCheckbox("Enable Copy Avatar", Config.AvatarCopy_Enabled == true, nil, function(v)
        Config.AvatarCopy_Enabled = (v == true)
        if Config.AvatarCopy_Enabled then
            triggerCopyAvatar((W.avInput and W.avInput.Get()) or Config.AvatarCopy_Username)
        else
            triggerResetAvatar()
        end
    end)

    W.avBlurName = AvatarCopyMod:AddCheckbox("Blur Name", Config.AvatarCopy_BlurName == true, nil, function(v)
        Config.AvatarCopy_BlurName = (v == true)
        refreshAvatarBlurControls()
        if ctx.SetBlurName then
            pcall(ctx.SetBlurName, Config.AvatarCopy_BlurName)
        elseif _G.Nexara_SetBlurName then
            pcall(_G.Nexara_SetBlurName, Config.AvatarCopy_BlurName)
        end
        if Theme._refreshPlayerList then pcall(Theme._refreshPlayerList) end
    end)

    W.avInput = AvatarCopyMod:AddInput("Enter Username...", Config.AvatarCopy_Username or "", function(txt)
        local trimmed = tostring(txt or ""):gsub("^%s+", ""):gsub("%s+$", "")
        Config.AvatarCopy_Username = trimmed
        refreshAvatarBlurControls()
        ConfigSys.ScheduleAutoSave()
    end)
    if W.avInput and W.avInput.Box then
        W.avInput.Box.Focused:Connect(function()
            ApplyNexaraNameBlur(W.avInput.Box, false)
        end)
        W.avInput.Box.FocusLost:Connect(function()
            refreshAvatarBlurControls()
        end)
        W.avInput.Box:GetPropertyChangedSignal("Text"):Connect(function()
            local focused = false
            pcall(function() focused = W.avInput.Box:IsFocused() end)
            if not focused then
                refreshAvatarBlurControls()
            end
        end)
    end

    local initOpts = GetSavedAvatarOptions()
    local initDropVal = "None"
    local initUser = tostring(Config.AvatarCopy_Username or ""):gsub("^%s+", ""):gsub("%s+$", "")
    if initUser ~= "" then
        for _, opt in ipairs(initOpts) do
            if opt ~= "None" and opt:lower() == initUser:lower() then
                initDropVal = opt
                break
            end
        end
    end

    W.avSavedDrop = AvatarCopyMod:AddDropdown("Saved Usernames", initOpts, initDropVal, function(selected)
        if selected and selected ~= "None" then
            Config.AvatarCopy_Username = selected
            if W.avInput then W.avInput.Set(selected) end
            refreshAvatarBlurControls()
            if Config.AvatarCopy_Enabled then
                triggerCopyAvatar(selected)
            end
        else
            refreshAvatarBlurControls()
        end
    end)
    if W.avSavedDrop and W.avSavedDrop.SetOnRebuild then
        W.avSavedDrop.SetOnRebuild(refreshAvatarBlurControls)
    end
    refreshAvatarBlurControls()

    AvatarCopyMod:AddButtonRow(
        {
            Name = "Copy Avatar",
            Callback = function()
                local raw = (W.avInput and W.avInput.Get()) or Config.AvatarCopy_Username or ""
                local name = tostring(raw):gsub("^%s+", ""):gsub("%s+$", "")
                if name == "" or name == "None" then return end
                Config.AvatarCopy_Username = name
                Config.AvatarCopy_Enabled = true
                if W.avCopyEn then W.avCopyEn.Set(true, true) end
                ConfigSys.ScheduleAutoSave()
                triggerCopyAvatar(name)
            end,
        },
        {
            Name = "Reset Avatar",
            Callback = function()
                Config.AvatarCopy_Enabled = false
                if W.avCopyEn then W.avCopyEn.Set(false, true) end
                ConfigSys.ScheduleAutoSave()
                triggerResetAvatar()
            end,
        }
    )

    AvatarCopyMod:AddButtonRow(
        {
            Name = "Save Name",
            Callback = function()
                local raw = (W.avInput and W.avInput.Get()) or Config.AvatarCopy_Username or ""
                local name = tostring(raw):gsub("^%s+", ""):gsub("%s+$", "")
                if name == "" or name == "None" then return end
                Config.AvatarCopy_Username = name
                local list = LoadSavedAvatarNames()
                local found = false
                for _, item in ipairs(list) do
                    if item:lower() == name:lower() then
                        found = true
                        name = item
                        break
                    end
                end
                if not found then
                    table.insert(list, name)
                end
                SaveSavedAvatarNames(list)
                if W.avSavedDrop then W.avSavedDrop.Refresh(GetSavedAvatarOptions(), name) end
                refreshAvatarBlurControls()
                ConfigSys.ScheduleAutoSave()
            end,
        },
        {
            Name = "Delete Name",
            TextColor3 = Color3.fromRGB(240, 80, 80),
            Callback = function()
                local sel = W.avSavedDrop and W.avSavedDrop.Get()
                local raw = (sel and sel ~= "None") and sel or ((W.avInput and W.avInput.Get()) or Config.AvatarCopy_Username or "")
                local target = tostring(raw):gsub("^%s+", ""):gsub("%s+$", "")
                if target == "" or target == "None" then return end
                local list = LoadSavedAvatarNames()
                local nextList = {}
                for _, item in ipairs(list) do
                    if item:lower() ~= target:lower() then
                        table.insert(nextList, item)
                    end
                end
                SaveSavedAvatarNames(nextList)
                if W.avSavedDrop then W.avSavedDrop.Refresh(GetSavedAvatarOptions(), "None") end
                refreshAvatarBlurControls()
            end,
        }
    )

    local AutoSkillMod = WindowObj:CreateModule("Miscellaneous_General", "Right", "Auto Skill Check", "")
    W.scGen = AutoSkillMod:AddCheckboxWithDropdown("Generator Skill Check", Config.AutoSkillCheck, { "Random", "Perfect", "Normal" }, Config.AutoSkillCheckMode or "Perfect", function(v)
        Config.AutoSkillCheck = v
    end, function(mode)
        Config.AutoSkillCheckMode = mode
    end, "Mode")
    W.scTrap = AutoSkillMod:AddCheckbox("Bear Trap Skill Check", Config.AutoSkillCheck_Trap, nil, function(v)
        Config.AutoSkillCheck_Trap = v
    end)

    local FlashlightMod = WindowObj:CreateModule("Miscellaneous_General", "Right", "Flashlight", "")
    W.blind = FlashlightMod:AddCheckbox("Flashlight Blind Progress", Config.BlindProgressEnabled, nil, function(v)
        Config.BlindProgressEnabled = v
    end)
    W.flLock = FlashlightMod:AddCheckboxWithSlider("Flashlight Lock", Config.Surv_FlashlightLock, 5, 30, math.floor(Config.Surv_FlashlightLockSmooth or 18), "", "Smooth", function(v)
        Config.Surv_FlashlightLock = v
    end, function(v)
        Config.Surv_FlashlightLockSmooth = v
    end)

    local SurvMoveMod = WindowObj:CreateModule("Miscellaneous_Players", "Left", "Movement", "")
    W.survMoonwalk = SurvMoveMod:AddCheckboxWithKeybind("Moonwalk", Config.Surv_Moonwalk, Config.Surv_MoonwalkKeyCode, function(v)
        Config.Surv_Moonwalk = (v == true)
        if not v and AutoParry and AutoParry.StopSurvMoonwalk then
            pcall(AutoParry.StopSurvMoonwalk)
        end
        if _G.Nexara_VD_RefreshNamecall then pcall(_G.Nexara_VD_RefreshNamecall) end
        if ctx.UpdateKeybindsHUD then pcall(ctx.UpdateKeybindsHUD) end
    end, function(key)
        Config.Surv_MoonwalkKeyCode = key
        Config.Surv_MoonwalkKeyName = ConfigSys.FormatKey(key)
        Config.Surv_MoonwalkKeyType = key and ((key.EnumType == Enum.UserInputType) and "Mouse" or "Keyboard") or "None"
        if ctx.UpdateKeybindsHUD then pcall(ctx.UpdateKeybindsHUD) end
    end, { key = "Surv_MoonwalkMob", title = "Moonwalk", order = 4 })
    ConfigSys.KeyedWidgets.Surv_Moonwalk = W.survMoonwalk
    W.survAntiFallSlow = SurvMoveMod:AddCheckbox("Anti Fall Slow", Config.Surv_AntiFallSlow == true, nil, function(v)
        Config.Surv_AntiFallSlow = (v == true)
        if AutoParry and AutoParry.SyncAntiFallSlow then pcall(AutoParry.SyncAntiFallSlow) end
        if _G.Nexara_VD_RefreshNamecall then pcall(_G.Nexara_VD_RefreshNamecall) end
    end)
    W.survFakeLook = SurvMoveMod:AddCheckboxWithKeybind("Backwards Look", Config.Surv_FakeBackLook, Config.Surv_FakeBackLookKeyCode, function(v)
        Config.Surv_FakeBackLook = v
        if not v and AutoParry and AutoParry.StopSurvFakeLook then
            pcall(AutoParry.StopSurvFakeLook)
        end
        if ctx.UpdateKeybindsHUD then pcall(ctx.UpdateKeybindsHUD) end
    end, function(key)
        Config.Surv_FakeBackLookKeyCode = key
        Config.Surv_FakeBackLookKeyName = ConfigSys.FormatKey(key)
        Config.Surv_FakeBackLookKeyType = key and ((key.EnumType == Enum.UserInputType) and "Mouse" or "Keyboard") or "None"
        if ctx.UpdateKeybindsHUD then pcall(ctx.UpdateKeybindsHUD) end
    end)
    ConfigSys.KeyedWidgets.Surv_FakeBackLook = W.survFakeLook
    W.survConstSpeed = SurvMoveMod:AddCheckboxWithSlider("Speed Boost", Config.Surv_ConstSpeedEnabled == true, 1, 2, math.clamp(math.floor(tonumber(Config.Surv_ConstSpeedPct) or 2), 1, 2), "%", "Boost", function(v)
        Config.Surv_ConstSpeedEnabled = (v == true)
        if ctx and ctx.SyncConstSpeed then pcall(ctx.SyncConstSpeed) end
    end, function(s)
        Config.Surv_ConstSpeedPct = s
        if Config.Surv_ConstSpeedEnabled and ctx and ctx.SyncConstSpeed then pcall(ctx.SyncConstSpeed) end
    end)
    W.survNoTurnSlow = SurvMoveMod:AddCheckbox("No Turn Slow", Config.Surv_NoTurnSlow == true, nil, function(v)
        Config.Surv_NoTurnSlow = (v == true)
        if ctx and ctx.SyncNoTurnSlow then pcall(ctx.SyncNoTurnSlow) end
    end)

    local RiotShieldMod = WindowObj:CreateModule("Miscellaneous_General", "Right", "Riot Shield", "")
    W.riotRot = RiotShieldMod:AddCheckboxWithSlider("Rotation Changer", Config.RiotShield_RotEnabled == true, 1, 12, math.clamp(math.floor(tonumber(Config.RiotShield_RotSpeed) or 4), 1, 12), "x", "Speed",
        function(v) Config.RiotShield_RotEnabled = (v == true) end,
        function(v) Config.RiotShield_RotSpeed = v end
    )
    W.riotAim = RiotShieldMod:AddCheckbox("Riot Shield Aim", Config.RiotShield_AimEnabled == true, nil, function(v)
        Config.RiotShield_AimEnabled = (v == true)
    end)

    local AutoPalletMod = WindowObj:CreateModule("Miscellaneous_Players", "Right", "Auto Pallet", "")
    W.autoPallet = AutoPalletMod:AddCheckbox("Auto Pallet", Config.AutoPallet_Enabled == true, nil, function(v)
        Config.AutoPallet_Enabled = (v == true)
    end)
    W.autoPalletWarp = AutoPalletMod:AddCheckboxWithSlider("Warp to Pallet", Config.AutoPallet_Warp == true, 5, 16, math.floor(Config.AutoPallet_WarpRange or 10), " studs", "Range",
        function(v) Config.AutoPallet_Warp = (v == true) end,
        function(v) Config.AutoPallet_WarpRange = v end
    )
    W.autoPalletKillerDist = AutoPalletMod:AddSlider("Killer Distance", 2, 10, math.floor(Config.AutoPallet_KillerDist or 5), " studs", function(v)
        Config.AutoPallet_KillerDist = v
    end)

    local DeadHardMod = WindowObj:CreateModule("Miscellaneous_Players", "Right", "Dead Hard", "")
    W.deadHard = DeadHardMod:AddCheckboxWithKeybind("Dead Hard", Config.Surv_DeadHard, Config.Surv_DeadHardKeyCode, function(v)
        Config.Surv_DeadHard = (v == true)
        local ap = _G.Nexara_VD_AutoParry or AutoParry
        if not v and ap and ap.StopDeadHard then
            pcall(ap.StopDeadHard)
        end
        if ap and ap.UpdateDeadHardButton then pcall(ap.UpdateDeadHardButton, v == true) end
        if ctx.UpdateKeybindsHUD then pcall(ctx.UpdateKeybindsHUD) end
    end, function(key)
        Config.Surv_DeadHardKeyCode = key
        Config.Surv_DeadHardKeyName = ConfigSys.FormatKey(key)
        Config.Surv_DeadHardKeyType = key and ((key.EnumType == Enum.UserInputType) and "Mouse" or "Keyboard") or "None"
        if ctx.UpdateKeybindsHUD then pcall(ctx.UpdateKeybindsHUD) end
    end)
    ConfigSys.KeyedWidgets.Surv_DeadHard = W.deadHard
    W.deadHardBtn = DeadHardMod:AddCheckbox("Floating Button", Config.Surv_DeadHardBtn ~= false, nil, function(v)
        Config.Surv_DeadHardBtn = (v == true)
        local ap = _G.Nexara_VD_AutoParry or AutoParry
        if ap and ap.UpdateDeadHardButton then pcall(ap.UpdateDeadHardButton, v == true) end
    end)
    W.deadHardDist = DeadHardMod:AddSlider("Dash Distance", 3, 16, math.floor(Config.Surv_DeadHardDist or 9), " studs", function(v)
        Config.Surv_DeadHardDist = v
    end)
    W.deadHardCd = DeadHardMod:AddSlider("Dash Cooldown", 1, 40, math.floor(Config.Surv_DeadHardCd or 3), "s", function(v)
        Config.Surv_DeadHardCd = v
    end)

    local KillerButcherMod = WindowObj:CreateModule("Miscellaneous_Killer", "Left", "Butcher", "")
    W.butcherHookSilent = KillerButcherMod:AddCheckbox("Hook Butcher", Config.Butcher_HookSilentAim, nil, function(v)
        Config.Butcher_HookSilentAim = v
        if v and TofCombat and TofCombat.EnsureButcherHooks then
            pcall(TofCombat.EnsureButcherHooks)
        elseif not v and TofCombat and TofCombat.HideButcherDrawings then
            pcall(TofCombat.HideButcherDrawings)
        end
    end)

    local KillerHiddenMod = WindowObj:CreateModule("Miscellaneous_Killer", "Left", "Hidden", "")
    W.hiddenDashLock = KillerHiddenMod:AddCheckboxWithSlider("Dash Lock", Config.Hidden_DashLock, 10, 30, math.floor(Config.Hidden_LockSmooth or 22), "", "Smooth", function(v)
        Config.Hidden_DashLock = v
        if v and TofCombat and TofCombat.EnsureHiddenHooks then
            pcall(TofCombat.EnsureHiddenHooks)
        elseif not v and TofCombat and TofCombat.ClearHiddenLock then
            pcall(TofCombat.ClearHiddenLock)
        end
    end, function(s)
        Config.Hidden_LockSmooth = s
    end)

    local KillerCombatMod = WindowObj:CreateModule("Miscellaneous_Killer", "Right", "Combat", "")
    W.killerLungeLock = KillerCombatMod:AddCheckboxWithSlider("Lunge Lock", Config.Killer_LungeLock, 5, 30, math.floor(Config.Killer_LungeLockSmooth or 18), "", "Smooth", function(v)
        Config.Killer_LungeLock = v
        if v and TofCombat and TofCombat.EnsureKillerLungeHooks then
            pcall(TofCombat.EnsureKillerLungeHooks)
        elseif not v and TofCombat and TofCombat.ClearKillerLungeLock then
            pcall(TofCombat.ClearKillerLungeLock)
        end
    end, function(s)
        Config.Killer_LungeLockSmooth = s
    end)
    W.killerFastVault = KillerCombatMod:AddCheckboxWithSlider("Fast Vault", Config.Killer_FastVault, 100, 300, math.clamp(math.floor(tonumber(Config.Killer_FastVaultSpeed) or 150), 100, 300), "%", "Speed", function(v)
        Config.Killer_FastVault = (v == true)
        if ctx and ctx.SyncKillerFastVault then pcall(ctx.SyncKillerFastVault) end
    end, function(s)
        Config.Killer_FastVaultSpeed = s
        if Config.Killer_FastVault and ctx and ctx.SyncKillerFastVault then pcall(ctx.SyncKillerFastVault) end
    end)

    local LightingMod = WindowObj:CreateModule("Miscellaneous_Lightings", "Full", "Lighting", "")

    W.fb = LightingMod:AddCheckbox("Fullbright", Config.Fullbright, nil, function(v)
        Config.Fullbright = v
        if v then
            if ApplyFullbrightNow then pcall(ApplyFullbrightNow) end
        else
            if Config.SelectedWorldPreset and ctx.ApplyWorldPreset then
                pcall(ctx.ApplyWorldPreset, Config.SelectedWorldPreset)
            elseif RestoreOriginalLighting then
                pcall(RestoreOriginalLighting)
            end
        end
    end)

    W.nf = LightingMod:AddCheckbox("No Fog", Config.NoFog or Config.RemoveFog, nil, function(v)
        Config.NoFog = v
        Config.RemoveFog = v
        if v then
            if ctx.ApplyNoFogNow then
                pcall(ctx.ApplyNoFogNow)
            else
                pcall(function()
                    local Lighting = game:GetService("Lighting")
                    if Lighting.FogEnd < 100000 then Lighting.FogEnd = 100000 end
                    local atmo = Lighting:FindFirstChildWhichIsA("Atmosphere")
                    if atmo then
                        atmo.Density = 0; atmo.Haze = 0; atmo.Glare = 0
                    end
                end)
            end
        else
            if Config.SelectedWorldPreset and ctx.ApplyWorldPreset then
                pcall(ctx.ApplyWorldPreset, Config.SelectedWorldPreset)
            elseif RestoreOriginalLighting then
                pcall(RestoreOriginalLighting)
            end
            if Config.Fullbright and ApplyFullbrightNow then
                pcall(ApplyFullbrightNow)
            end
        end
    end)

    local WorldPresets = {
        {
            Id = "Blood_Moon",
            Name = "Blood Moon",
            Tag = "BLOOD • ASH",
            Image = "rbxassetid://108294493401822",
            Colors = { Top = Color3.fromRGB(22, 8, 16), Mid = Color3.fromRGB(108, 18, 34), Bottom = Color3.fromRGB(225, 56, 78), Orb = Color3.fromRGB(255, 115, 130) }
        },
        {
            Id = "Golden_Sunset",
            Name = "Golden Sunset",
            Tag = "DUSK • EMBERS",
            Image = "rbxassetid://101265983783115",
            Colors = { Top = Color3.fromRGB(48, 24, 72), Mid = Color3.fromRGB(182, 68, 52), Bottom = Color3.fromRGB(248, 174, 58), Orb = Color3.fromRGB(255, 224, 125) }
        },
        {
            Id = "Sakura_Dawn",
            Name = "Sakura Dawn",
            Tag = "DAWN • SAKURA",
            Image = "rbxassetid://97583154222868",
            Colors = { Top = Color3.fromRGB(74, 28, 72), Mid = Color3.fromRGB(214, 72, 136), Bottom = Color3.fromRGB(252, 196, 224), Orb = Color3.fromRGB(255, 230, 242) }
        },
        {
            Id = "Cyber_Violet",
            Name = "Cyber Violet",
            Tag = "NEON • RAIN",
            Image = "rbxassetid://96585988801206",
            Colors = { Top = Color3.fromRGB(20, 12, 46), Mid = Color3.fromRGB(96, 36, 178), Bottom = Color3.fromRGB(208, 108, 250), Orb = Color3.fromRGB(236, 176, 255) }
        },
        {
            Id = "Midnight_Aurora",
            Name = "Midnight Aurora",
            Tag = "NIGHT • FIREFLY",
            Image = "rbxassetid://80327350892229",
            Colors = { Top = Color3.fromRGB(10, 18, 44), Mid = Color3.fromRGB(18, 78, 96), Bottom = Color3.fromRGB(45, 198, 224), Orb = Color3.fromRGB(165, 243, 252) }
        },
        {
            Id = "Crystal_Frost",
            Name = "Crystal Frost",
            Tag = "ICE • SNOW",
            Image = "rbxassetid://140381743024362",
            Colors = { Top = Color3.fromRGB(28, 62, 138), Mid = Color3.fromRGB(90, 165, 245), Bottom = Color3.fromRGB(212, 240, 255), Orb = Color3.fromRGB(240, 250, 255) }
        },
    }

    local syncWorldCustomUI
    LightingMod:AddPresetGrid(WorldPresets, Config.SelectedWorldPreset, function(selected)
        if selected then
            Config.SelectedWorldPreset = selected.Id
            Config.WorldCustom_Lighting = false
            Config.WorldCustom_Fog = false
            Config.WorldCustom_Sky = false
            Config.WorldCustom_PostFX = false
        else
            Config.SelectedWorldPreset = nil
        end
        if ctx.ApplyWorldPresetEffects then
            pcall(ctx.ApplyWorldPresetEffects, Config.SelectedWorldPreset)
        end
        if syncWorldCustomUI then syncWorldCustomUI() end
        if ctx.RefreshWorldCustomLighting then
            pcall(ctx.RefreshWorldCustomLighting)
        elseif ctx.ApplyWorldPreset then
            pcall(ctx.ApplyWorldPreset, Config.SelectedWorldPreset)
        end
    end)

    syncWorldCustomUI = function()
        if W.wcLight then W.wcLight.Set(Config.WorldCustom_Lighting == true, true) end
        if W.wcClock then W.wcClock.Set(math.floor(Config.WorldCustom_ClockTime or 14), true) end
        if W.wcBright then W.wcBright.Set(math.floor(Config.WorldCustom_Brightness or 200), true) end
        if W.wcExp then W.wcExp.Set(math.floor(Config.WorldCustom_Exposure or 0), true) end
        if W.wcDiff then W.wcDiff.Set(math.floor(Config.WorldCustom_Diffuse or 100), true) end
        if W.wcSpec then W.wcSpec.Set(math.floor(Config.WorldCustom_Specular or 100), true) end
        if W.wcNoShad then W.wcNoShad.Set(Config.WorldCustom_NoShadows == true, true) end
        if W.wcAmb then W.wcAmb.Set(Config.WorldCustom_Ambient or Color3.fromRGB(90, 95, 115)) end
        if W.wcOutAmb then W.wcOutAmb.Set(Config.WorldCustom_OutdoorAmbient or Color3.fromRGB(130, 138, 160)) end

        if W.wcFog then W.wcFog.Set(Config.WorldCustom_Fog == true, true) end
        if W.wcFogDist then W.wcFogDist.Set(math.floor(Config.WorldCustom_FogDist or 1200), true) end
        if W.wcAtmoDens then W.wcAtmoDens.Set(math.floor(Config.WorldCustom_AtmoDensity or 25), true) end
        if W.wcAtmoHaze then W.wcAtmoHaze.Set(math.floor(Config.WorldCustom_AtmoHaze or 10), true) end
        if W.wcAtmoGlare then W.wcAtmoGlare.Set(math.floor(Config.WorldCustom_AtmoGlare or 0), true) end
        if W.wcFogCol then W.wcFogCol.Set(Config.WorldCustom_FogColor or Color3.fromRGB(145, 155, 180)) end
        if W.wcAtmoCol then W.wcAtmoCol.Set(Config.WorldCustom_AtmoColor or Color3.fromRGB(165, 175, 200)) end
        if W.wcAtmoDec then W.wcAtmoDec.Set(Config.WorldCustom_AtmoDecay or Color3.fromRGB(95, 105, 130)) end

        if W.wcSky then W.wcSky.Set(Config.WorldCustom_Sky == true, true) end
        if W.wcSkyPreset then W.wcSkyPreset.Set(Config.WorldCustom_SkyPreset or "Night Stars", true) end
        if W.wcSkyId then W.wcSkyId.Set(tostring(Config.WorldCustom_SkyCustomId or "")) end
        if W.wcStars then W.wcStars.Set(math.floor(Config.WorldCustom_Stars or 3000), true) end
        if W.wcCel then W.wcCel.Set(Config.WorldCustom_Celestials ~= false, true) end
        if W.wcClouds then W.wcClouds.Set(Config.WorldCustom_Clouds == true, true) end
        if W.wcCloudCov then W.wcCloudCov.Set(math.floor(Config.WorldCustom_CloudCover or 60), true) end
        if W.wcCloudDen then W.wcCloudDen.Set(math.floor(Config.WorldCustom_CloudDensity or 70), true) end
        if W.wcCloudCol then W.wcCloudCol.Set(Config.WorldCustom_CloudColor or Color3.fromRGB(230, 235, 245)) end

        if W.wcPost then W.wcPost.Set(Config.WorldCustom_PostFX == true, true) end
        if W.wcTintCol then W.wcTintCol.Set(Config.WorldCustom_TintColor or Color3.fromRGB(255, 255, 255)) end
        if W.wcContrast then W.wcContrast.Set(math.floor(Config.WorldCustom_Contrast or 0), true) end
        if W.wcSat then W.wcSat.Set(math.floor(Config.WorldCustom_Saturation or 0), true) end
        if W.wcTintBr then W.wcTintBr.Set(math.floor(Config.WorldCustom_TintBrightness or 0), true) end
        if W.wcNoBlur then W.wcNoBlur.Set(Config.WorldCustom_NoBlur == true, true) end
        if W.wcNoBloom then W.wcNoBloom.Set(Config.WorldCustom_NoBloom == true, true) end
        if W.wcNoSun then W.wcNoSun.Set(Config.WorldCustom_NoSunRays == true, true) end

        if W.wcSmooth then W.wcSmooth.Set(Config.WorldCustom_SmoothWorld == true, true) end
        if W.wcNoPart then W.wcNoPart.Set(Config.WorldCustom_NoParticles == true, true) end
        if W.wcWater then W.wcWater.Set(Config.WorldCustom_Water == true, true) end
        if W.wcWaterCol then W.wcWaterCol.Set(Config.WorldCustom_WaterColor or Color3.fromRGB(25, 145, 195)) end
        if W.wcWaterTr then W.wcWaterTr.Set(math.floor(Config.WorldCustom_WaterTrans or 30), true) end
        if W.wcWaveSize then W.wcWaveSize.Set(math.floor(Config.WorldCustom_WaterWaveSize or 15), true) end
        if W.wcWaveSpeed then W.wcWaveSpeed.Set(math.floor(Config.WorldCustom_WaterWaveSpeed or 10), true) end

        if W.wcWeather then W.wcWeather.Set(Config.WorldCustom_Weather or "None", true) end
        if W.wcWeatherInt then W.wcWeatherInt.Set(math.floor(Config.WorldCustom_WeatherInt or 100), true) end
        if W.wcLightning then W.wcLightning.Set(Config.WorldCustom_Lightning == true, true) end
        if W.wcVig then
            W.wcVig.Set(Config.WorldCustom_Vignette == true, true)
            W.wcVig.SetColor(Config.WorldCustom_VignetteColor or Color3.fromRGB(10, 10, 18))
        end
        if W.wcBloom then W.wcBloom.Set(Config.WorldCustom_Bloom == true, true) end
        if W.wcBloomInt then W.wcBloomInt.Set(math.floor(Config.WorldCustom_BloomInt or 120), true) end
        if W.wcSunRays then W.wcSunRays.Set(Config.WorldCustom_SunRays == true, true) end
        if W.wcSunRaysInt then W.wcSunRaysInt.Set(math.floor(Config.WorldCustom_SunRaysInt or 40), true) end
        if W.wcLantern then
            W.wcLantern.Set(Config.WorldCustom_Lantern == true, true)
            W.wcLantern.SetColor(Config.WorldCustom_LanternColor or Color3.fromRGB(255, 220, 165))
        end
        if W.wcLanternRng then W.wcLanternRng.Set(math.floor(Config.WorldCustom_LanternRange or 35), true) end
    end

    do
        local function applyWC()
            if ctx.ApplyWorldCustomNow then pcall(ctx.ApplyWorldCustomNow) end
        end
        local function refreshWC()
            if ctx.RefreshWorldCustomLighting then
                pcall(ctx.RefreshWorldCustomLighting)
            else
                applyWC()
            end
        end

        local WCLightMod = WindowObj:CreateModule("Miscellaneous_World Custom", "Left", "Time & Lighting", "")
        W.wcLight = WCLightMod:AddCheckbox("Enable Time & Lighting", Config.WorldCustom_Lighting, nil, function(v)
            Config.WorldCustom_Lighting = v
            if not v then refreshWC() else applyWC() end
        end)
        W.wcClock = WCLightMod:AddSlider("Clock Time", 0, 24, math.floor(Config.WorldCustom_ClockTime or 14), " h", function(v)
            Config.WorldCustom_ClockTime = v
            applyWC()
        end)
        W.wcBright = WCLightMod:AddSlider("Brightness", 0, 500, math.floor(Config.WorldCustom_Brightness or 200), "%", function(v)
            Config.WorldCustom_Brightness = v
            applyWC()
        end)
        W.wcExp = WCLightMod:AddSlider("Exposure", -300, 300, math.floor(Config.WorldCustom_Exposure or 0), "%", function(v)
            Config.WorldCustom_Exposure = v
            applyWC()
        end)
        W.wcDiff = WCLightMod:AddSlider("Diffuse Scale", 0, 100, math.floor(Config.WorldCustom_Diffuse or 100), "%", function(v)
            Config.WorldCustom_Diffuse = v
            applyWC()
        end)
        W.wcSpec = WCLightMod:AddSlider("Specular Scale", 0, 100, math.floor(Config.WorldCustom_Specular or 100), "%", function(v)
            Config.WorldCustom_Specular = v
            applyWC()
        end)
        W.wcNoShad = WCLightMod:AddCheckbox("Disable Shadows", Config.WorldCustom_NoShadows, nil, function(v)
            Config.WorldCustom_NoShadows = v
            if not v then refreshWC() else applyWC() end
        end)
        W.wcAmb = WCLightMod:AddColorRow("Ambient", Config.WorldCustom_Ambient or Color3.fromRGB(90, 95, 115), function(c)
            Config.WorldCustom_Ambient = c
            applyWC()
        end)
        W.wcOutAmb = WCLightMod:AddColorRow("Outdoor Ambient", Config.WorldCustom_OutdoorAmbient or Color3.fromRGB(130, 138, 160), function(c)
            Config.WorldCustom_OutdoorAmbient = c
            applyWC()
        end)

        local WCFogMod = WindowObj:CreateModule("Miscellaneous_World Custom", "Left", "Fog & Atmosphere", "")
        W.wcFog = WCFogMod:AddCheckbox("Enable Fog & Atmosphere", Config.WorldCustom_Fog, nil, function(v)
            Config.WorldCustom_Fog = v
            if not v then refreshWC() else applyWC() end
        end)
        W.wcFogDist = WCFogMod:AddSlider("Fog Distance", 50, 5000, math.floor(Config.WorldCustom_FogDist or 1200), " studs", function(v)
            Config.WorldCustom_FogDist = v
            applyWC()
        end)
        W.wcAtmoDens = WCFogMod:AddSlider("Fog Density", 0, 100, math.floor(Config.WorldCustom_AtmoDensity or 25), "%", function(v)
            Config.WorldCustom_AtmoDensity = v
            applyWC()
        end)
        W.wcAtmoHaze = WCFogMod:AddSlider("Atmo Haze", 0, 100, math.floor(Config.WorldCustom_AtmoHaze or 10), "%", function(v)
            Config.WorldCustom_AtmoHaze = v
            applyWC()
        end)
        W.wcAtmoGlare = WCFogMod:AddSlider("Atmo Glare", 0, 100, math.floor(Config.WorldCustom_AtmoGlare or 0), "%", function(v)
            Config.WorldCustom_AtmoGlare = v
            applyWC()
        end)
        W.wcFogCol = WCFogMod:AddColorRow("Fog Color", Config.WorldCustom_FogColor or Color3.fromRGB(145, 155, 180), function(c)
            Config.WorldCustom_FogColor = c
            applyWC()
        end)
        W.wcAtmoCol = WCFogMod:AddColorRow("Atmosphere Color", Config.WorldCustom_AtmoColor or Color3.fromRGB(165, 175, 200), function(c)
            Config.WorldCustom_AtmoColor = c
            applyWC()
        end)
        W.wcAtmoDec = WCFogMod:AddColorRow("Atmosphere Decay", Config.WorldCustom_AtmoDecay or Color3.fromRGB(95, 105, 130), function(c)
            Config.WorldCustom_AtmoDecay = c
            applyWC()
        end)

        local WCSkyMod = WindowObj:CreateModule("Miscellaneous_World Custom", "Right", "Sky & Clouds", "")
        W.wcSky = WCSkyMod:AddCheckbox("Enable Custom Skybox", Config.WorldCustom_Sky, nil, function(v)
            Config.WorldCustom_Sky = v
            applyWC()
        end)
        W.wcSkyPreset = WCSkyMod:AddDropdown("Skybox Preset", { "Game Default", "Night Stars", "Butcher", "Crimson", "Masked", "Stalker", "Cure", "Halloween", "Christmas", "Custom ID" }, Config.WorldCustom_SkyPreset or "Night Stars", function(opt)
            Config.WorldCustom_SkyPreset = opt
            applyWC()
        end)
        W.wcSkyId = WCSkyMod:AddInput("Custom Sky Asset ID (e.g. 123456)", Config.WorldCustom_SkyCustomId or "", function(txt)
            Config.WorldCustom_SkyCustomId = txt
            applyWC()
        end)
        W.wcStars = WCSkyMod:AddSlider("Star Count", 0, 5000, math.floor(Config.WorldCustom_Stars or 3000), "", function(v)
            Config.WorldCustom_Stars = v
            applyWC()
        end)
        W.wcCel = WCSkyMod:AddCheckbox("Show Sun & Moon", Config.WorldCustom_Celestials ~= false, nil, function(v)
            Config.WorldCustom_Celestials = v
            applyWC()
        end)
        W.wcClouds = WCSkyMod:AddCheckbox("Enable Clouds", Config.WorldCustom_Clouds, nil, function(v)
            Config.WorldCustom_Clouds = v
            applyWC()
        end)
        W.wcCloudCov = WCSkyMod:AddSlider("Cloud Cover", 0, 100, math.floor(Config.WorldCustom_CloudCover or 60), "%", function(v)
            Config.WorldCustom_CloudCover = v
            applyWC()
        end)
        W.wcCloudDen = WCSkyMod:AddSlider("Cloud Density", 0, 100, math.floor(Config.WorldCustom_CloudDensity or 70), "%", function(v)
            Config.WorldCustom_CloudDensity = v
            applyWC()
        end)
        W.wcCloudCol = WCSkyMod:AddColorRow("Cloud Color", Config.WorldCustom_CloudColor or Color3.fromRGB(230, 235, 245), function(c)
            Config.WorldCustom_CloudColor = c
            applyWC()
        end)

        local WCPostMod = WindowObj:CreateModule("Miscellaneous_World Custom", "Right", "Post-Processing", "")
        W.wcPost = WCPostMod:AddCheckbox("Enable Color Grading", Config.WorldCustom_PostFX, nil, function(v)
            Config.WorldCustom_PostFX = v
            applyWC()
        end)
        W.wcTintCol = WCPostMod:AddColorRow("Tint Color", Config.WorldCustom_TintColor or Color3.fromRGB(255, 255, 255), function(c)
            Config.WorldCustom_TintColor = c
            applyWC()
        end)
        W.wcContrast = WCPostMod:AddSlider("Contrast", -100, 100, math.floor(Config.WorldCustom_Contrast or 0), "%", function(v)
            Config.WorldCustom_Contrast = v
            applyWC()
        end)
        W.wcSat = WCPostMod:AddSlider("Saturation", -100, 100, math.floor(Config.WorldCustom_Saturation or 0), "%", function(v)
            Config.WorldCustom_Saturation = v
            applyWC()
        end)
        W.wcTintBr = WCPostMod:AddSlider("Tint Brightness", -50, 50, math.floor(Config.WorldCustom_TintBrightness or 0), "%", function(v)
            Config.WorldCustom_TintBrightness = v
            applyWC()
        end)
        W.wcNoBlur = WCPostMod:AddCheckbox("Disable Blur & DoF", Config.WorldCustom_NoBlur, nil, function(v)
            Config.WorldCustom_NoBlur = v
            applyWC()
        end)
        W.wcNoBloom = WCPostMod:AddCheckbox("Disable Bloom", Config.WorldCustom_NoBloom, nil, function(v)
            Config.WorldCustom_NoBloom = v
            applyWC()
        end)
        W.wcNoSun = WCPostMod:AddCheckbox("Disable SunRays", Config.WorldCustom_NoSunRays, nil, function(v)
            Config.WorldCustom_NoSunRays = v
            applyWC()
        end)

        local WCWorldMod = WindowObj:CreateModule("Miscellaneous_World Custom", "Right", "World Surfaces & Terrain", "")
        W.wcSmooth = WCWorldMod:AddCheckbox("Smooth World (FPS Boost)", Config.WorldCustom_SmoothWorld, nil, function(v)
            Config.WorldCustom_SmoothWorld = v
            applyWC()
        end)
        W.wcNoPart = WCWorldMod:AddCheckbox("Hide Scene Particles", Config.WorldCustom_NoParticles, nil, function(v)
            Config.WorldCustom_NoParticles = v
            applyWC()
        end)
        W.wcWater = WCWorldMod:AddCheckbox("Custom Water", Config.WorldCustom_Water, nil, function(v)
            Config.WorldCustom_Water = v
            applyWC()
        end)
        W.wcWaterCol = WCWorldMod:AddColorRow("Water Color", Config.WorldCustom_WaterColor or Color3.fromRGB(25, 145, 195), function(c)
            Config.WorldCustom_WaterColor = c
            applyWC()
        end)
        W.wcWaterTr = WCWorldMod:AddSlider("Water Transparency", 0, 100, math.floor(Config.WorldCustom_WaterTrans or 30), "%", function(v)
            Config.WorldCustom_WaterTrans = v
            applyWC()
        end)
        W.wcWaveSize = WCWorldMod:AddSlider("Water Wave Size", 0, 100, math.floor(Config.WorldCustom_WaterWaveSize or 15), "%", function(v)
            Config.WorldCustom_WaterWaveSize = v
            applyWC()
        end)
        W.wcWaveSpeed = WCWorldMod:AddSlider("Water Wave Speed", 0, 50, math.floor(Config.WorldCustom_WaterWaveSpeed or 10), "", function(v)
            Config.WorldCustom_WaterWaveSpeed = v
            applyWC()
        end)
        WCWorldMod:AddButton("Reset World Custom", function()
            if ctx.ResetWorldCustomNow then
                pcall(ctx.ResetWorldCustomNow, false)
            end
            syncWorldCustomUI()
        end, Color3.fromRGB(255, 110, 110))

        local WCMapFxMod = WindowObj:CreateModule("Miscellaneous_World Custom", "Left", "Map Effects", "")
        W.wcWeather = WCMapFxMod:AddDropdown("Weather Mode", { "None", "Rain", "Snow", "Sakura", "Embers", "Fireflies", "Ash" }, Config.WorldCustom_Weather or "None", function(v)
            Config.WorldCustom_Weather = v
            applyWC()
        end)
        W.wcWeatherInt = WCMapFxMod:AddSlider("Weather Intensity", 10, 200, math.floor(Config.WorldCustom_WeatherInt or 100), "%", function(v)
            Config.WorldCustom_WeatherInt = v
            applyWC()
        end)
        W.wcLightning = WCMapFxMod:AddCheckbox("Lightning Flash", Config.WorldCustom_Lightning, nil, function(v)
            Config.WorldCustom_Lightning = v
            applyWC()
        end)
        W.wcVig = WCMapFxMod:AddCheckbox("Screen Vignette", Config.WorldCustom_Vignette, Config.WorldCustom_VignetteColor or Color3.fromRGB(10, 10, 18), function(v)
            Config.WorldCustom_Vignette = v
            applyWC()
        end, function(c)
            Config.WorldCustom_VignetteColor = c
            applyWC()
        end)
        W.wcBloom = WCMapFxMod:AddCheckbox("Custom Bloom", Config.WorldCustom_Bloom, nil, function(v)
            Config.WorldCustom_Bloom = v
            applyWC()
        end)
        W.wcBloomInt = WCMapFxMod:AddSlider("Bloom Intensity", 0, 300, math.floor(Config.WorldCustom_BloomInt or 120), "%", function(v)
            Config.WorldCustom_BloomInt = v
            applyWC()
        end)
        W.wcSunRays = WCMapFxMod:AddCheckbox("SunRays Boost", Config.WorldCustom_SunRays, nil, function(v)
            Config.WorldCustom_SunRays = v
            applyWC()
        end)
        W.wcSunRaysInt = WCMapFxMod:AddSlider("SunRays Intensity", 0, 100, math.floor(Config.WorldCustom_SunRaysInt or 40), "%", function(v)
            Config.WorldCustom_SunRaysInt = v
            applyWC()
        end)
        W.wcLantern = WCMapFxMod:AddCheckbox("Personal Lantern", Config.WorldCustom_Lantern, Config.WorldCustom_LanternColor or Color3.fromRGB(255, 220, 165), function(v)
            Config.WorldCustom_Lantern = v
            applyWC()
        end, function(c)
            Config.WorldCustom_LanternColor = c
            applyWC()
        end)
        W.wcLanternRng = WCMapFxMod:AddSlider("Lantern Range", 10, 80, math.floor(Config.WorldCustom_LanternRange or 35), " studs", function(v)
            Config.WorldCustom_LanternRange = v
            applyWC()
        end)
    end

    local function syncCosmeticsUI()
        if W.cosChinaHat then
            W.cosChinaHat.Set(Config.Cosmetic_ChinaHat == true, true)
            W.cosChinaHat.SetColor(Config.Color_Cosmetic_ChinaHat or Color3.fromRGB(140, 110, 255))
        end
        if W.cosHalo then
            W.cosHalo.Set(Config.Cosmetic_Halo == true, true)
            W.cosHalo.SetColor(Config.Color_Cosmetic_Halo or Color3.fromRGB(255, 225, 100))
        end
        if W.cosHaloStyle then W.cosHaloStyle.Set(Config.Cosmetic_HaloStyle or "Angel Ring", true) end
        if W.cosWings then
            W.cosWings.Set(Config.Cosmetic_Wings == true, true)
            W.cosWings.SetColor(Config.Color_Cosmetic_Wings or Color3.fromRGB(155, 105, 255))
        end
        if W.cosWingStyle then W.cosWingStyle.Set(Config.Cosmetic_WingStyle or "Cyber Neon", true) end
        if W.cosWingScale then W.cosWingScale.Set(math.floor(Config.Cosmetic_WingScale or 100), true) end
        if W.cosCircle then
            W.cosCircle.Set(Config.Cosmetic_MagicCircle == true, true)
            W.cosCircle.SetColor(Config.Color_Cosmetic_MagicCircle or Color3.fromRGB(140, 95, 255))
        end
        if W.cosCircleStyle then W.cosCircleStyle.Set(Config.Cosmetic_CircleStyle or "Hexagram Sigil", true) end
        if W.cosCircleRad then W.cosCircleRad.Set(math.floor(Config.Cosmetic_CircleRadius or 45), true) end
        if W.cosCircleSpd then W.cosCircleSpd.Set(math.floor(Config.Cosmetic_CircleSpeed or 100), true) end
        if W.cosOrbs then
            W.cosOrbs.Set(Config.Cosmetic_OrbitOrbs == true, true)
            W.cosOrbs.SetColor(Config.Color_Cosmetic_OrbitOrbs or Color3.fromRGB(90, 230, 255))
        end
        if W.cosJumpWave then
            W.cosJumpWave.Set(Config.Cosmetic_JumpWave == true, true)
            W.cosJumpWave.SetColor(Config.Color_Cosmetic_JumpWave or Color3.fromRGB(130, 200, 255))
        end
        if W.cosRainbow then W.cosRainbow.Set(Config.Cosmetic_Rainbow == true, true) end
    end

    do
        local CosHeadMod = WindowObj:CreateModule("Miscellaneous_Cosmetics", "Left", "Headwear & Halo", "")
        W.cosChinaHat = CosHeadMod:AddCheckbox("China Hat", Config.Cosmetic_ChinaHat, Config.Color_Cosmetic_ChinaHat or Color3.fromRGB(140, 110, 255), function(v)
            Config.Cosmetic_ChinaHat = v
        end, function(c)
            Config.Color_Cosmetic_ChinaHat = c
        end)
        W.cosHalo = CosHeadMod:AddCheckbox("Floating Halo", Config.Cosmetic_Halo, Config.Color_Cosmetic_Halo or Color3.fromRGB(255, 225, 100), function(v)
            Config.Cosmetic_Halo = v
        end, function(c)
            Config.Color_Cosmetic_Halo = c
        end)
        W.cosHaloStyle = CosHeadMod:AddDropdown("Halo Style", { "Angel Ring", "Star Crown", "Double Orbit" }, Config.Cosmetic_HaloStyle or "Angel Ring", function(v)
            Config.Cosmetic_HaloStyle = v
        end)

        local CosWingMod = WindowObj:CreateModule("Miscellaneous_Cosmetics", "Left", "Wings", "")
        W.cosWings = CosWingMod:AddCheckbox("Enable Wings", Config.Cosmetic_Wings, Config.Color_Cosmetic_Wings or Color3.fromRGB(155, 105, 255), function(v)
            Config.Cosmetic_Wings = v
        end, function(c)
            Config.Color_Cosmetic_Wings = c
        end)
        W.cosWingStyle = CosWingMod:AddDropdown("Wing Style", { "Cyber Neon", "Angel Feather", "Demon Bat" }, Config.Cosmetic_WingStyle or "Cyber Neon", function(v)
            Config.Cosmetic_WingStyle = v
        end)
        W.cosWingScale = CosWingMod:AddSlider("Wing Size", 50, 180, math.floor(Config.Cosmetic_WingScale or 100), "%", function(v)
            Config.Cosmetic_WingScale = v
        end)

        local CosCircleMod = WindowObj:CreateModule("Miscellaneous_Cosmetics", "Right", "Magic Circle", "")
        W.cosCircle = CosCircleMod:AddCheckbox("Underfoot Sigil", Config.Cosmetic_MagicCircle, Config.Color_Cosmetic_MagicCircle or Color3.fromRGB(140, 95, 255), function(v)
            Config.Cosmetic_MagicCircle = v
        end, function(c)
            Config.Color_Cosmetic_MagicCircle = c
        end)
        W.cosCircleStyle = CosCircleMod:AddDropdown("Sigil Style", { "Hexagram Sigil", "Pentagram", "Arcane Clock" }, Config.Cosmetic_CircleStyle or "Hexagram Sigil", function(v)
            Config.Cosmetic_CircleStyle = v
        end)
        W.cosCircleRad = CosCircleMod:AddSlider("Circle Radius", 20, 90, math.floor(Config.Cosmetic_CircleRadius or 45), "%", function(v)
            Config.Cosmetic_CircleRadius = v
        end)
        W.cosCircleSpd = CosCircleMod:AddSlider("Rotate Speed", 20, 300, math.floor(Config.Cosmetic_CircleSpeed or 100), "%", function(v)
            Config.Cosmetic_CircleSpeed = v
        end)

        local CosFxMod = WindowObj:CreateModule("Miscellaneous_Cosmetics", "Right", "Body & Motion FX", "")
        W.cosOrbs = CosFxMod:AddCheckbox("Orbiting Orbs", Config.Cosmetic_OrbitOrbs, Config.Color_Cosmetic_OrbitOrbs or Color3.fromRGB(90, 230, 255), function(v)
            Config.Cosmetic_OrbitOrbs = v
        end, function(c)
            Config.Color_Cosmetic_OrbitOrbs = c
        end)
        W.cosJumpWave = CosFxMod:AddCheckbox("Jump Shockwave", Config.Cosmetic_JumpWave, Config.Color_Cosmetic_JumpWave or Color3.fromRGB(130, 200, 255), function(v)
            Config.Cosmetic_JumpWave = v
        end, function(c)
            Config.Color_Cosmetic_JumpWave = c
        end)
        W.cosRainbow = CosFxMod:AddCheckbox("Rainbow Chroma", Config.Cosmetic_Rainbow, nil, function(v)
            Config.Cosmetic_Rainbow = v
        end)
    end

    table.insert(ConfigSys.SyncHandlers, function()
        W.fov.Set((Config.CustomFOVEnabled == true or Config.CustomFOV == true), true)
        W.fov.SetSlider(Config.FOV or Config.FOVValue or 80, true)
        if W.kReveal then W.kReveal.Set(Config.Alert_KillerReveal ~= false, true) end
        if W.noKCol then W.noKCol.Set(Config.NoKillerCollision == true, true) end
        if W.ccEn then W.ccEn.Set(Config.CustomCam_Enabled == true, true) end
        if W.ccPreset then W.ccPreset.Set(Config.CustomCam_Preset or "DBD Movement", true) end
        if W.ccLockDist then W.ccLockDist.Set(Config.CustomCam_LockDist ~= false, true) end
        if W.ccWallClip then W.ccWallClip.Set(Config.CustomCam_WallClip ~= false, true) end
        if W.ccDist then W.ccDist.Set(math.floor(Config.CustomCam_Distance or 10), true) end
        if W.ccLag then W.ccLag.Set(math.floor(Config.CustomCam_Lag or 78), true) end
        if W.ccX then W.ccX.Set(math.floor(Config.CustomCam_OffsetX or 0), true) end
        if W.ccY then W.ccY.Set(math.floor(Config.CustomCam_OffsetY or 24), true) end
        if W.ccZ then W.ccZ.Set(math.floor(Config.CustomCam_OffsetZ or 0), true) end
        if W.stretched then
            W.stretched.Set(Config.StretchedEnabled == true, true)
            W.stretched.SetSlider(Config.StretchedAmount or 133, true)
        end
        W.fv.Set(Config.AlwaysFastVault == true, true)
        if W.fv.SetKey then W.fv.SetKey(Config.AlwaysFastVaultKeyCode, true) end
        if W.survVaultSpeed then
            W.survVaultSpeed.Set(Config.Surv_VaultSpeedEnabled == true, true)
            W.survVaultSpeed.SetSlider(math.clamp(math.floor(tonumber(Config.Surv_VaultSpeed) or 130), 100, 200), true)
            if ctx and ctx.SyncSurvVaultSpeed then pcall(ctx.SyncSurvVaultSpeed) end
        end
        if W.survQuickRecovery then
            W.survQuickRecovery.Set(Config.Surv_QuickRecovery == true, true)
            W.survQuickRecovery.SetSlider(math.clamp(math.floor(tonumber(Config.Surv_QuickRecoveryBoost) or 30), 10, 80), true)
        end
        if W.survPerfectLanding then
            W.survPerfectLanding.Set(Config.Surv_PerfectLanding == true, true)
            W.survPerfectLanding.SetSlider(math.clamp(math.floor(tonumber(Config.Surv_PerfectLandingBoost) or 40), 10, 70), true)
            if ctx and ctx.SyncPerfectLanding then pcall(ctx.SyncPerfectLanding) end
        end
        if not Config.Surv_QuickRecovery and not Config.Surv_PerfectLanding and ctx and ctx.StopQuickRecovery then
            pcall(ctx.StopQuickRecovery)
        end
        if W.survFlowstate then
            W.survFlowstate.Set(Config.Surv_Flowstate == true, true)
            W.survFlowstate.SetSlider(math.clamp(math.floor(tonumber(Config.Surv_FlowstateCd) or 30), 0, 60), true)
            if ctx and ctx.SyncFlowstate then pcall(ctx.SyncFlowstate) end
        end
        if W.abyssCrouch then W.abyssCrouch.Set(Config.AutoCrouch_Abyss == true, true) end
        if W.veilDodge then W.veilDodge.Set(Config.AutoDodge_Veil == true, true) end
        if W.avCopyEn then W.avCopyEn.Set(Config.AvatarCopy_Enabled == true, true) end
        if W.avBlurName then W.avBlurName.Set(Config.AvatarCopy_BlurName == true, true) end
        if W.avInput then W.avInput.Set(Config.AvatarCopy_Username or "") end
        if W.avSavedDrop then
            local opts = GetSavedAvatarOptions()
            local matchOpt = "None"
            local curU = tostring(Config.AvatarCopy_Username or ""):gsub("^%s+", ""):gsub("%s+$", "")
            for _, o in ipairs(opts) do
                if o ~= "None" and o:lower() == curU:lower() then matchOpt = o; break end
            end
            W.avSavedDrop.Refresh(opts, matchOpt)
        end
        refreshAvatarBlurControls()
        W.scGen.Set(Config.AutoSkillCheck == true, true); if W.scGen.SetOption then W.scGen.SetOption(Config.AutoSkillCheckMode or "Perfect", true) end
        W.scTrap.Set(Config.AutoSkillCheck_Trap == true, true)
        W.blind.Set(Config.BlindProgressEnabled == true, true)
        if W.flLock then
            W.flLock.Set(Config.Surv_FlashlightLock == true, true)
            W.flLock.SetSlider(math.floor(Config.Surv_FlashlightLockSmooth or 18), true)
        end
        if W.survFakeLook then
            W.survFakeLook.Set(Config.Surv_FakeBackLook == true, true)
            W.survFakeLook.SetKey(Config.Surv_FakeBackLookKeyCode, true)
        end
        if W.survMoonwalk then
            W.survMoonwalk.Set(Config.Surv_Moonwalk == true, true)
            W.survMoonwalk.SetKey(Config.Surv_MoonwalkKeyCode, true)
        end
        if W.survAntiFallSlow then
            W.survAntiFallSlow.Set(Config.Surv_AntiFallSlow == true, true)
        end
        if W.survConstSpeed then
            W.survConstSpeed.Set(Config.Surv_ConstSpeedEnabled == true, true)
            W.survConstSpeed.SetSlider(math.clamp(math.floor(tonumber(Config.Surv_ConstSpeedPct) or 2), 1, 2), true)
            if ctx and ctx.SyncConstSpeed then pcall(ctx.SyncConstSpeed) end
        end
        if W.survNoTurnSlow then
            W.survNoTurnSlow.Set(Config.Surv_NoTurnSlow == true, true)
            if ctx and ctx.SyncNoTurnSlow then pcall(ctx.SyncNoTurnSlow) end
        end
        if W.autoPallet then
            W.autoPallet.Set(Config.AutoPallet_Enabled == true, true)
        end
        if W.autoPalletWarp then
            W.autoPalletWarp.Set(Config.AutoPallet_Warp == true, true)
            W.autoPalletWarp.SetSlider(math.floor(Config.AutoPallet_WarpRange or 10), true)
        end
        if W.autoPalletKillerDist then
            W.autoPalletKillerDist.Set(math.floor(Config.AutoPallet_KillerDist or 5), true)
        end
        if W.deadHard then
            W.deadHard.Set(Config.Surv_DeadHard == true, true)
            W.deadHard.SetKey(Config.Surv_DeadHardKeyCode, true)
        end
        if W.deadHardBtn then W.deadHardBtn.Set(Config.Surv_DeadHardBtn ~= false, true) end
        if W.deadHardDist then W.deadHardDist.Set(math.floor(Config.Surv_DeadHardDist or 9), true) end
        if W.deadHardCd then W.deadHardCd.Set(math.floor(Config.Surv_DeadHardCd or 3), true) end
        if W.riotRot then
            W.riotRot.Set(Config.RiotShield_RotEnabled == true, true)
            W.riotRot.SetSlider(math.clamp(math.floor(tonumber(Config.RiotShield_RotSpeed) or 4), 1, 12), true)
        end
        if W.riotAim then W.riotAim.Set(Config.RiotShield_AimEnabled == true, true) end
        if W.butcherHookSilent then W.butcherHookSilent.Set(Config.Butcher_HookSilentAim == true, true) end
        if W.hiddenDashLock then
            W.hiddenDashLock.Set(Config.Hidden_DashLock == true, true)
            W.hiddenDashLock.SetSlider(math.floor(Config.Hidden_LockSmooth or 22), true)
        end
        if W.killerLungeLock then
            W.killerLungeLock.Set(Config.Killer_LungeLock == true, true)
            W.killerLungeLock.SetSlider(math.floor(Config.Killer_LungeLockSmooth or 18), true)
        end
        if W.killerFastVault then
            W.killerFastVault.Set(Config.Killer_FastVault == true, true)
            W.killerFastVault.SetSlider(math.clamp(math.floor(tonumber(Config.Killer_FastVaultSpeed) or 150), 100, 300), true)
            if ctx and ctx.SyncKillerFastVault then pcall(ctx.SyncKillerFastVault) end
        end
        W.fb.Set(Config.Fullbright == true, true)
        W.nf.Set((Config.NoFog == true or Config.RemoveFog == true), true)
        if ConfigSys.SyncWorldPresetVisual then ConfigSys.SyncWorldPresetVisual(Config.SelectedWorldPreset) end
        syncWorldCustomUI()
        syncCosmeticsUI()
    end)

    end

    do
    local LegitTab = WindowObj:CreateAccordionTab("Legit", "rbxassetid://7733765307", { "Twist of Fate", "Veil", "Parry" })
    local W = {}

    do
        local TwistCombat = WindowObj:CreateModule("Legit_Twist of Fate", "Left", "Combat", "")
        W.tofSilent = TwistCombat:AddCheckboxWithDropdown("Silent Aim", Config.Tof_SilentAim, { "Legit", "Semi-Legit", "Instant" }, Config.Tof_ShootMode or "Legit", function(v)
            Config.Tof_SilentAim = v
            if v and TofCombat and TofCombat.EnsureHooksActive then
                TofCombat.EnsureHooksActive()
            end
            if TofCombat and TofCombat.SyncFovWithAimbot then
                TofCombat.SyncFovWithAimbot("SilentAim")
            end
        end, function(mode)
            Config.Tof_ShootMode = mode
            if TofCombat and TofCombat.EnsureHooksActive then TofCombat.EnsureHooksActive() end
            if TofCombat and TofCombat.ApplyShootMode then TofCombat.ApplyShootMode() end
        end, "Mode")
        W.tofAim = TwistCombat:AddCheckboxWithKeybind("Aimbot", Config.Tof_Aimbot, Config.Tof_AimKeyCode, function(v)
            Config.Tof_Aimbot = v
            if v and TofCombat and TofCombat.EnsureHooksActive then
                TofCombat.EnsureHooksActive()
            end
            if TofCombat and TofCombat.SyncFovWithAimbot then
                TofCombat.SyncFovWithAimbot("Aimbot")
            end
            if ctx.UpdateKeybindsHUD then pcall(ctx.UpdateKeybindsHUD) end
        end, function(key)
            Config.Tof_AimKeyCode = key
            Config.Tof_AimKeyName = ConfigSys.FormatKey(key)
            Config.Tof_AimKeyType = key and ((key.EnumType == Enum.UserInputType) and "Mouse" or "Keyboard") or "None"
            if ctx.UpdateKeybindsHUD then pcall(ctx.UpdateKeybindsHUD) end
        end, { key = "Tof_AimMob", title = "Twist Aimbot", order = 1 })
        ConfigSys.KeyedWidgets.Tof_Aimbot = W.tofAim
        W.tofWallCheck = TwistCombat:AddCheckbox("Wall Check", Config.Tof_WallCheck ~= false, nil, function(v)
            Config.Tof_WallCheck = v
        end)

        local TwistSettings = WindowObj:CreateModule("Legit_Twist of Fate", "Right", "Settings", "")
        W.tofFovEn = TwistSettings:AddCheckbox("FOV Circle", Config.Tof_ShowFOV, Config.Color_Tof_FOV or Color3.fromRGB(80, 220, 255),
            function(v)
                Config.Tof_ShowFOV = v
                if TofCombat and TofCombat.FovCircle then TofCombat.FovCircle.Visible = v end
            end,
            function(c)
                Config.Color_Tof_FOV = c
                if TofCombat and TofCombat.FovCircle then TofCombat.FovCircle.Color = c end
            end
        )
        W.tofFovRad = TwistSettings:AddSlider("FOV Radius", 30, 800, math.floor(Config.Tof_FOV or 220), "", function(v)
            Config.Tof_FOV = v
            if TofCombat and TofCombat.FovCircle then TofCombat.FovCircle.Radius = v end
        end)
        W.tofSmooth = TwistSettings:AddSlider("Smoothness", 1, 25, math.floor(Config.Tof_AimbotSmooth or 10), "", function(v)
            Config.Tof_AimbotSmooth = v
        end)
        W.tofLaser = TwistSettings:AddCheckbox("Laser Tracer", Config.Tof_Laser, Config.Color_Tof_Laser or Color3.fromRGB(255, 60, 60),
            function(v) Config.Tof_Laser = v end,
            function(c) Config.Color_Tof_Laser = c end
        )
        W.tofLaserSize = TwistSettings:AddSlider("Laser Size", 3, 80, math.floor(Config.Tof_LaserSize or 11), "", function(v)
            Config.Tof_LaserSize = v
        end)
        W.tofLaserDur = TwistSettings:AddSlider("Laser Duration", 200, 2000, math.floor((Config.Tof_LaserDuration or 0.6) * 1000), " ms", function(v)
            Config.Tof_LaserDuration = v / 1000
        end)
        W.tofHm = TwistSettings:AddCheckbox("Hitmarker", Config.Hitmarker, Config.Color_Hitmarker or Color3.fromRGB(255, 255, 255),
            function(v) Config.Hitmarker = v end,
            function(c) Config.Color_Hitmarker = c end
        )
        W.tofHmMode = TwistSettings:AddDropdown("Hitmarker Position", { "On Killer", "Screen Center" }, Config.HitmarkerMode or "On Killer", function(v)
            Config.HitmarkerMode = v
        end)
        W.tofHmSound = TwistSettings:AddDropdown("Hitmarker Sound", { "CoD", "Neverlose", "Skeet", "Bell", "Rust", "Bonk", "Minecraft", "None" }, Config.HitmarkerSound or "CoD", function(v)
            local prevSound = Config.HitmarkerSound
            Config.HitmarkerSound = v
            if TofCombat and TofCombat.PlayHitSound and prevSound ~= v then
                TofCombat.PlayHitSound(v, Config.HitmarkerVolume or 1.0)
            end
        end)
        W.tofHmVol = TwistSettings:AddSlider("Hit Sound Volume", 10, 200, math.floor((Config.HitmarkerVolume or 1.0) * 100), "%", function(v)
            Config.HitmarkerVolume = v / 100
        end)
    end

    do
        local VeilCombat = WindowObj:CreateModule("Legit_Veil", "Left", "Combat", "")
        W.veilSilent = VeilCombat:AddCheckboxWithDropdown("Silent Aim", Config.Veil_SilentAim, { "Random", "Closest Part", "Torso", "Head", "Arms", "Legs" }, Config.Veil_Hitbox or "Random", function(v)
            Config.Veil_SilentAim = v
            if v and TofCombat and TofCombat.EnsureVeilHooks then TofCombat.EnsureVeilHooks() end
        end, function(mode)
            Config.Veil_Hitbox = mode
        end, "Hitbox")
        W.veilAim = VeilCombat:AddCheckboxWithKeybind("Aimbot", Config.Veil_Aimbot, Config.Veil_AimKeyCode, function(v)
            Config.Veil_Aimbot = v
            if v and TofCombat and TofCombat.EnsureVeilHooks then TofCombat.EnsureVeilHooks() end
            if ctx.UpdateKeybindsHUD then pcall(ctx.UpdateKeybindsHUD) end
        end, function(key)
            Config.Veil_AimKeyCode = key
            Config.Veil_AimKeyName = ConfigSys.FormatKey(key)
            Config.Veil_AimKeyType = key and ((key.EnumType == Enum.UserInputType) and "Mouse" or "Keyboard") or "None"
            if ctx.UpdateKeybindsHUD then pcall(ctx.UpdateKeybindsHUD) end
        end, { key = "Veil_AimMob", title = "Veil Aimbot", order = 2 })
        ConfigSys.KeyedWidgets.Veil_Aimbot = W.veilAim
        W.veilLineup = VeilCombat:AddCheckbox("Throw Lineup", Config.Veil_ThrowLineup, Config.Color_Veil_Lineup or Color3.fromRGB(80, 230, 255),
            function(v) Config.Veil_ThrowLineup = v end,
            function(c) Config.Color_Veil_Lineup = c end
        )
        W.veilLaser = VeilCombat:AddCheckbox("Laser Tracer", Config.Veil_Laser, Config.Color_Veil_Laser or Color3.fromRGB(255, 60, 60),
            function(v) Config.Veil_Laser = v end,
            function(c) Config.Color_Veil_Laser = c end
        )
        W.veilLaserSize = VeilCombat:AddSlider("Laser Size", 3, 80, math.floor(Config.Veil_LaserSize or 20), "", function(v)
            Config.Veil_LaserSize = v
        end)
        W.veilAuto = VeilCombat:AddCheckbox("Auto Target", Config.Veil_AutoOpenTarget ~= false, nil, function(v)
            Config.Veil_AutoOpenTarget = v
        end)
        W.veilWallCheck = VeilCombat:AddCheckbox("Wall Check", Config.Veil_WallCheck ~= false, nil, function(v)
            Config.Veil_WallCheck = v
        end)

        local VeilSettings = WindowObj:CreateModule("Legit_Veil", "Right", "Visuals", "")
        W.veilCh = VeilSettings:AddCheckbox("Crosshair", Config.Veil_Crosshair, Config.Color_Veil_Crosshair or Color3.fromRGB(235, 245, 255),
            function(v) Config.Veil_Crosshair = v end,
            function(c) Config.Color_Veil_Crosshair = c end
        )
        W.veilChSz = VeilSettings:AddSlider("Crosshair Size", 4, 25, math.floor(Config.Veil_CrosshairSize or 8), "", function(v)
            Config.Veil_CrosshairSize = v
        end)
        W.veilTarget = VeilSettings:AddCheckbox("Target Name", Config.Veil_ShowTargetName ~= false, nil, function(v)
            Config.Veil_ShowTargetName = v
        end)
        W.veilFovEn = VeilSettings:AddCheckbox("FOV Circle", Config.Veil_ShowFOV ~= false, Config.Color_Veil_FOV or Color3.fromRGB(235, 245, 255),
            function(v) Config.Veil_ShowFOV = v end,
            function(c) Config.Color_Veil_FOV = c end
        )
        W.veilFov = VeilSettings:AddSlider("FOV Radius", 50, 800, math.floor(Config.Veil_FOV or 350), "", function(v)
            Config.Veil_FOV = v
        end)
        W.veilSmooth = VeilSettings:AddSlider("Smoothness", 1, 25, math.floor(Config.Veil_AimbotSmooth or 10), "", function(v)
            Config.Veil_AimbotSmooth = v
        end)
        W.veilHm = VeilSettings:AddCheckbox("Hitmarker", Config.Veil_Hitmarker ~= false, Config.Color_Veil_Hitmarker or Color3.fromRGB(255, 255, 255),
            function(v) Config.Veil_Hitmarker = v end,
            function(c) Config.Color_Veil_Hitmarker = c end
        )
        W.veilHmSound = VeilSettings:AddDropdown("Hitmarker Sound", { "CoD", "Neverlose", "Skeet", "Bell", "Rust", "Bonk", "Minecraft", "None" }, Config.HitmarkerSound or "CoD", function(v)
            local prevSound = Config.HitmarkerSound
            Config.HitmarkerSound = v
            if TofCombat and TofCombat.PlayHitSound and prevSound ~= v then
                TofCombat.PlayHitSound(v, Config.HitmarkerVolume or 1.0)
            end
        end)
        W.veilHmVol = VeilSettings:AddSlider("Hit Sound Volume", 10, 200, math.floor((Config.HitmarkerVolume or 1.0) * 100), "%", function(v)
            Config.HitmarkerVolume = v / 100
        end)
    end

    do
        local ParryAuto = WindowObj:CreateModule("Legit_Parry", "Left", "Auto Parry", "")
        W.parry = ParryAuto:AddCheckboxWithKeybind("Auto Parry", Config.AutoParry_Enabled, Config.AutoParry_KeyCode, function(v)
            Config.AutoParry_Enabled = v
            local ap = AutoParry or _G.AutoParry or (getgenv and getgenv().AutoParry) or _G.Nexara_VD_AutoParry
            if ap and ap.UpdateCircle then ap.LastCircleUpdateClock = nil; ap.UpdateCircle() end
            if ctx.UpdateKeybindsHUD then pcall(ctx.UpdateKeybindsHUD) end
        end, function(key)
            Config.AutoParry_KeyCode = key
            Config.AutoParry_KeyName = ConfigSys.FormatKey(key)
            Config.AutoParry_KeyType = key and ((key.EnumType == Enum.UserInputType) and "Mouse" or "Keyboard") or "None"
            if ctx.UpdateKeybindsHUD then pcall(ctx.UpdateKeybindsHUD) end
        end, { key = "AutoParry_Mob", title = "Auto Parry", order = 3 })
        ConfigSys.KeyedWidgets.AutoParry_Enabled = W.parry
        W.pRad = ParryAuto:AddSlider("Parry Radius", 6, 20, math.floor(Config.AutoParry_Radius or 12), " studs", function(v)
            Config.AutoParry_Radius = v
            local ap = AutoParry or _G.AutoParry or (getgenv and getgenv().AutoParry) or _G.Nexara_VD_AutoParry
            if ap and ap.UpdateCircle then ap.LastCircleUpdateClock = nil; ap.UpdateCircle() end
        end)
        W.pShowRad = ParryAuto:AddCheckbox("Radius Circle", Config.AutoParry_ShowRadius ~= false, Config.Color_AutoParry_Radius or Color3.fromRGB(150, 85, 255),
            function(v)
                Config.AutoParry_ShowRadius = v
                local ap = AutoParry or _G.AutoParry or (getgenv and getgenv().AutoParry) or _G.Nexara_VD_AutoParry
                if ap and ap.UpdateCircle then ap.LastCircleUpdateClock = nil; ap.UpdateCircle() end
            end,
            function(c)
                Config.Color_AutoParry_Radius = c
                local ap = AutoParry or _G.AutoParry or (getgenv and getgenv().AutoParry) or _G.Nexara_VD_AutoParry
                if ap and ap.UpdateCircle then ap.LastCircleUpdateClock = nil; ap.UpdateCircle() end
            end
        )
        W.pLegit = ParryAuto:AddCheckbox("Legit Mode", Config.AutoParry_LegitMode == true, nil, function(v)
            Config.AutoParry_LegitMode = (v == true)
        end)
        W.pAntiFake = ParryAuto:AddCheckbox("Anti-Fake (Beta)", Config.AutoParry_AntiFake == true, nil, function(v)
            Config.AutoParry_AntiFake = (v == true)
        end)
        ConfigSys.KeyedWidgets.AutoParry_AntiFake = W.pAntiFake

        local ParrySkills = WindowObj:CreateModule("Legit_Parry", "Right", "Killer Skills", "")
        W.pFrenzy = ParrySkills:AddCheckbox("Frenzy Slash", Config.AutoParry_Skill_Frenzy, nil, function(v)
            Config.AutoParry_Skill_Frenzy = v
        end)
        W.pShadow = ParrySkills:AddCheckbox("Shadow Leap", Config.AutoParry_Skill_ShadowLeap, nil, function(v)
            Config.AutoParry_Skill_ShadowLeap = v
        end)
        W.pDark = ParrySkills:AddCheckbox("Dark Severance", Config.AutoParry_Skill_DarkSeverance, nil, function(v)
            Config.AutoParry_Skill_DarkSeverance = v
        end)
        W.pChain = ParrySkills:AddCheckbox("Chainsaw Dash", Config.AutoParry_Skill_ChainsawDash, nil, function(v)
            Config.AutoParry_Skill_ChainsawDash = v
        end)
    end

    table.insert(ConfigSys.SyncHandlers, function()
        W.tofSilent.Set(Config.Tof_SilentAim == true, true); W.tofSilent.SetOption(Config.Tof_ShootMode or "Legit", true)
        W.tofAim.Set(Config.Tof_Aimbot == true, true); W.tofAim.SetKey(Config.Tof_AimKeyCode, true)
        if W.tofWallCheck then W.tofWallCheck.Set(Config.Tof_WallCheck ~= false, true) end
        W.tofFovEn.Set(Config.Tof_ShowFOV == true, true); W.tofFovEn.SetColor(Config.Color_Tof_FOV)
        W.tofFovRad.Set(Config.Tof_FOV or 220, true)
        W.tofSmooth.Set(Config.Tof_AimbotSmooth or 10, true)
        W.tofLaser.Set(Config.Tof_Laser == true, true); W.tofLaser.SetColor(Config.Color_Tof_Laser)
        if W.tofLaserSize then W.tofLaserSize.Set(math.floor(Config.Tof_LaserSize or 11), true) end
        W.tofLaserDur.Set(math.floor((Config.Tof_LaserDuration or 0.6) * 1000), true)
        W.tofHm.Set(Config.Hitmarker == true, true); W.tofHm.SetColor(Config.Color_Hitmarker)
        W.tofHmMode.Set(Config.HitmarkerMode or "On Killer", true)
        W.tofHmSound.Set(Config.HitmarkerSound or "CoD", true)
        W.tofHmVol.Set(math.floor((Config.HitmarkerVolume or 1.0) * 100), true)
        W.veilSilent.Set(Config.Veil_SilentAim == true, true); W.veilSilent.SetOption(Config.Veil_Hitbox or "Random", true)
        W.veilAim.Set(Config.Veil_Aimbot == true, true); W.veilAim.SetKey(Config.Veil_AimKeyCode, true)
        W.veilLineup.Set(Config.Veil_ThrowLineup == true, true); W.veilLineup.SetColor(Config.Color_Veil_Lineup)
        W.veilLaser.Set(Config.Veil_Laser == true, true); W.veilLaser.SetColor(Config.Color_Veil_Laser)
        if W.veilLaserSize then W.veilLaserSize.Set(math.floor(Config.Veil_LaserSize or 20), true) end
        W.veilAuto.Set(Config.Veil_AutoOpenTarget ~= false, true)
        if W.veilWallCheck then W.veilWallCheck.Set(Config.Veil_WallCheck ~= false, true) end
        W.veilCh.Set(Config.Veil_Crosshair == true, true); W.veilCh.SetColor(Config.Color_Veil_Crosshair)
        W.veilChSz.Set(Config.Veil_CrosshairSize or 8, true)
        W.veilTarget.Set(Config.Veil_ShowTargetName ~= false, true)
        if W.veilFovEn then W.veilFovEn.Set(Config.Veil_ShowFOV ~= false, true); W.veilFovEn.SetColor(Config.Color_Veil_FOV) end
        W.veilFov.Set(Config.Veil_FOV or 350, true)
        W.veilSmooth.Set(Config.Veil_AimbotSmooth or 10, true)
        W.veilHm.Set(Config.Veil_Hitmarker ~= false, true); W.veilHm.SetColor(Config.Color_Veil_Hitmarker)
        W.veilHmSound.Set(Config.HitmarkerSound or "CoD", true)
        W.veilHmVol.Set(math.floor((Config.HitmarkerVolume or 1.0) * 100), true)
        W.parry.Set(Config.AutoParry_Enabled == true, true); W.parry.SetKey(Config.AutoParry_KeyCode, true)
        W.pRad.Set(Config.AutoParry_Radius or 12, true)
        W.pShowRad.Set(Config.AutoParry_ShowRadius ~= false, true); W.pShowRad.SetColor(Config.Color_AutoParry_Radius)
        if W.pLegit then W.pLegit.Set(Config.AutoParry_LegitMode == true, true) end
        if W.pAntiFake then W.pAntiFake.Set(Config.AutoParry_AntiFake == true, true) end
        W.pFrenzy.Set(Config.AutoParry_Skill_Frenzy == true, true)
        W.pShadow.Set(Config.AutoParry_Skill_ShadowLeap == true, true)
        W.pDark.Set(Config.AutoParry_Skill_DarkSeverance == true, true)
        W.pChain.Set(Config.AutoParry_Skill_ChainsawDash == true, true)
    end)
    end

    -- 4.5 AUTO FARM TAB
    do
    local AutoFarmTab = WindowObj:CreateAccordionTab("Auto Farm", "rbxassetid://10734966248")
    local W = {}

    local PumpkinFarmMod = WindowObj:CreateModule("Auto Farm", "Left", "Pumpkin Farm", "")
    W.afPumpkins = PumpkinFarmMod:AddCheckbox("Auto Farm Pumpkins", Config.AutoFarmPumpkins == true, nil, function(v)
        Config.AutoFarmPumpkins = v
    end)
    W.afCrush = PumpkinFarmMod:AddCheckbox("Auto Crush Near Pumpkin", Config.AutoCrushPumpkin == true, nil, function(v)
        Config.AutoCrushPumpkin = v
    end)
    W.afSmartChase = PumpkinFarmMod:AddCheckbox("Vault & Pallet Loop", Config.AutoFarm_SmartChase ~= false, nil, function(v)
        Config.AutoFarm_SmartChase = v
    end)
    W.afAvoid = PumpkinFarmMod:AddSlider("Avoid Killer Radius", 20, 90, math.floor(Config.AutoFarm_AvoidDist or 48), " studs", function(v)
        Config.AutoFarm_AvoidDist = v
    end)
    W.afStatus = PumpkinFarmMod:AddLabel("Status: Idle")

    local ServerHopMod = WindowObj:CreateModule("Auto Farm", "Right", "Server Hop", "")
    W.hopSameReg = ServerHopMod:AddCheckbox("Same Region First", Config.ServerHop_SameRegion ~= false, nil, function(v)
        Config.ServerHop_SameRegion = v
    end)
    W.hopStatus = ServerHopMod:AddLabel("Server: Ready")
    ServerHopMod:AddButton("Hop Server (Starting Soon)", function()
        if ctx.TriggerServerHop then
            task.spawn(function()
                pcall(ctx.TriggerServerHop)
            end)
        end
    end)

    table.insert(ConfigSys.SyncHandlers, function()
        W.afPumpkins.Set(Config.AutoFarmPumpkins == true, true)
        W.afCrush.Set(Config.AutoCrushPumpkin == true, true)
        W.afSmartChase.Set(Config.AutoFarm_SmartChase ~= false, true)
        W.afAvoid.Set(math.clamp(math.floor(tonumber(Config.AutoFarm_AvoidDist) or 48), 20, 90), true)
        W.hopSameReg.Set(Config.ServerHop_SameRegion ~= false, true)
    end)

    local lastUiStat = 0
    ConnectUI(RunService.Heartbeat, function()
        if not MainFrame.Visible or CurrentActivePage ~= Pages["Auto Farm"] then return end
        local now = os.clock()
        if now - lastUiStat < 0.35 then return end
        lastUiStat = now
        if ctx.GetAutoFarmStatus then
            local ok, s = pcall(ctx.GetAutoFarmStatus)
            if ok and type(s) == "string" and W.afStatus.Get() ~= s then
                W.afStatus.Set(s)
            end
        end
        if ctx.GetServerHopStatus then
            local ok, s = pcall(ctx.GetServerHopStatus)
            if ok and type(s) == "string" and W.hopStatus.Get() ~= s then
                W.hopStatus.Set(s)
            end
        end
    end)
    end

    -- 5. PLAYER LIST TAB
    do
    local PlayerlistTab = WindowObj:CreateAccordionTab("Player list", "rbxassetid://10734887784")
    local pageGroup = Pages["Player list"]
    local colFull = pageGroup and pageGroup:FindFirstChild("ColFull", true)

    if colFull then
        local RosterHeaderCard = Instance.new("Frame")
        RosterHeaderCard.Name = "RosterHeaderCard"
        RosterHeaderCard.Size = UDim2.new(1, 0, 0, 36)
        RosterHeaderCard.BackgroundColor3 = Theme.Card
        RosterHeaderCard.BorderSizePixel = 0
        RosterHeaderCard.Parent = colFull

        local RhCorner = Instance.new("UICorner")
        RhCorner.CornerRadius = UDim.new(0, 8)
        RhCorner.Parent = RosterHeaderCard

        local RhStroke = Instance.new("UIStroke")
        RhStroke.Color = Theme.CardStroke
        RhStroke.Thickness = 1
        RhStroke.Parent = RosterHeaderCard

        local RhAccent = Instance.new("Frame")
        RhAccent.Size = UDim2.new(0, 3.5, 0, 18)
        RhAccent.Position = UDim2.new(0, 0, 0.5, -9)
        RhAccent.BackgroundColor3 = Theme.Accent
        RhAccent.BorderSizePixel = 0
        RhAccent.Parent = RosterHeaderCard
        Theme.RegisterAccent(RhAccent, "BackgroundColor3")
        local RhaCorner = Instance.new("UICorner")
        RhaCorner.CornerRadius = UDim.new(0, 2)
        RhaCorner.Parent = RhAccent

        local RhIcon = Instance.new("ImageLabel")
        RhIcon.Size = UDim2.fromOffset(18, 18)
        RhIcon.Position = UDim2.fromOffset(10, 9)
        RhIcon.BackgroundTransparency = 1
        RhIcon.Image = "rbxassetid://10734887784"
        RhIcon.ImageColor3 = Theme.Accent
        RhIcon.Parent = RosterHeaderCard
        Theme.RegisterAccent(RhIcon, "ImageColor3")

        local RhTitle = Instance.new("TextLabel")
        RhTitle.Size = UDim2.new(0, 180, 0, 18)
        RhTitle.Position = UDim2.fromOffset(36, 9)
        RhTitle.BackgroundTransparency = 1
        RhTitle.Text = "Match Info Beta"
        RhTitle.TextColor3 = Theme.Text
        RhTitle.TextSize = 13
        RhTitle.TextXAlignment = Enum.TextXAlignment.Left
        RhTitle.Font = Enum.Font.GothamBold
        RhTitle.Parent = RosterHeaderCard

        local RhCount = Instance.new("TextLabel")
        RhCount.Size = UDim2.new(0, 120, 0, 18)
        RhCount.Position = UDim2.new(1, -130, 0.5, -9)
        RhCount.BackgroundTransparency = 1
        RhCount.Text = "Players: 0"
        RhCount.TextColor3 = Theme.TextMuted
        RhCount.TextSize = 11.5
        RhCount.TextXAlignment = Enum.TextXAlignment.Right
        RhCount.Font = Enum.Font.Gotham
        RhCount.Parent = RosterHeaderCard

        local RosterListContainer = Instance.new("Frame")
        RosterListContainer.Name = "RosterListContainer"
        RosterListContainer.Size = UDim2.new(1, 0, 0, 0)
        RosterListContainer.AutomaticSize = Enum.AutomaticSize.Y
        RosterListContainer.BackgroundTransparency = 1
        RosterListContainer.BorderSizePixel = 0
        RosterListContainer.Parent = colFull

        local RosterListLayout = Instance.new("UIListLayout")
        RosterListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        RosterListLayout.Padding = UDim.new(0, 8)
        RosterListLayout.Parent = RosterListContainer

        local cachedRosterRows = {}

        local function ResolveIsKiller(p)
            if not p then return false end
            if ctx.IsKiller then
                local ok, res = pcall(ctx.IsKiller, p)
                if ok and res ~= nil then return res end
            end
            if p:GetAttribute("Role") == "Killer" or p:GetAttribute("IsKiller") == true then return true end
            local char = p.Character
            if char then
                if char:GetAttribute("Role") == "Killer" or char:GetAttribute("IsKiller") == true then return true end
                local kFolder = workspace:FindFirstChild("Killers")
                if kFolder and char.Parent == kFolder then return true end
            end
            return false
        end

        local KillerPortraitAssets = {
            stalker = "rbxassetid://103152126428958",
            killer = "rbxassetid://109871953202785",
            hidden = "rbxassetid://78670711745259",
            abysswalker = "rbxassetid://130732938373805",
            veil = "rbxassetid://125641063412260",
            slasher = "rbxassetid://75973524824374",
            masked = "rbxassetid://114014915014265",
            cure = "rbxassetid://77234835930882",
            butcher = "rbxassetid://85041751089925",
        }

        local function ResolveKillerPortraitAsset(kType)
            local key = tostring(kType or ""):lower():gsub("^%s*the%s+", ""):gsub("[%s_%-]", "")
            return KillerPortraitAssets[key]
        end

        local function ResolveKillerType(p)
            if not p then return "Killer" end
            if ctx.ResolveKillerType then
                local ok, res = pcall(ctx.ResolveKillerType, p)
                if ok and res then return res end
            end
            local char = p.Character
            if char then
                local morph = tostring(char:GetAttribute("MorphedKiller") or ""):lower()
                if morph ~= "" and morph ~= "nil" and morph ~= "none" then return morph end
                local kAttr = char:GetAttribute("Killer") or char:GetAttribute("SelectedKiller") or p:GetAttribute("SelectedKiller")
                if kAttr and tostring(kAttr) ~= "" then return tostring(kAttr) end
                for _, modelName in ipairs({"Slasher", "Stalker", "Butcher", "Hidden", "Veil", "Cure", "Abysswalker", "Masked", "Killer"}) do
                    if char:FindFirstChild(modelName) or (workspace:FindFirstChild("Killers") and workspace.Killers:FindFirstChild(modelName)) then
                        return modelName
                    end
                end
            end
            return tostring(p:GetAttribute("SelectedKiller") or "Killer")
        end

        local function GetItemDisplay(plr, isK)
            if ctx.GetRosterItemDisplay then
                local ok, name, det, col = pcall(ctx.GetRosterItemDisplay, plr, isK)
                if ok and name then return name, det, col end
            end
            if isK then
                local kType = ResolveKillerType(plr)
                return kType .. " Power", "Ready", Color3.fromRGB(255, 100, 120)
            end
            local char = plr.Character
            local bp = plr:FindFirstChild("Backpack")
            local it = plr:GetAttribute("EquippedItem") or (char and char:GetAttribute("EquippedItem"))
            if not it and bp then
                for _, t in ipairs(bp:GetChildren()) do
                    if t:IsA("Tool") and not t.Name:lower():find("fist") then it = t.Name; break end
                end
            end
            if not it and char then
                for _, t in ipairs(char:GetChildren()) do
                    if t:IsA("Tool") and not t.Name:lower():find("fist") then it = t.Name; break end
                end
            end
            if it and it ~= "" then
                return it, "Ready", Color3.fromRGB(80, 255, 120)
            end
            return "No Item", "---", Theme.TextMuted
        end

        local function FindPerkIconInFolder(perksRoot, clean)
            if not perksRoot then return nil end
            for _, f in ipairs(perksRoot:GetChildren()) do
                if f.Name:lower():gsub("%s+", ""):gsub("[^%a]", "") == clean then
                    for _, t in ipairs({"3", "2", "1"}) do
                        local tObj = f:FindFirstChild(t)
                        if tObj and (tObj:IsA("ImageLabel") or tObj:IsA("ImageButton")) and tObj.Image ~= "" then
                            return tObj.Image
                        end
                    end
                end
            end
            return nil
        end

        local function GetPerkIconAsset(pName)
            if not pName or pName == "" or pName == "---" then return nil end
            if ctx.GetPerkIcon then
                local ok, res = pcall(ctx.GetPerkIcon, pName, 3)
                if ok and res then return res end
            end
            local clean = pName:lower():gsub("%s+", ""):gsub("[^%a]", "")
            local rs = game:GetService("ReplicatedStorage")
            local found = FindPerkIconInFolder(rs:FindFirstChild("Perks"), clean)
            if found then return found end
            local kRoot = rs:FindFirstChild("Killers")
            if kRoot then
                for _, kFolder in ipairs(kRoot:GetChildren()) do
                    found = FindPerkIconInFolder(kFolder:FindFirstChild("Perks"), clean)
                    if found then return found end
                end
            end
            return nil
        end

        local standaloneLocalPerkKey, standaloneLocalPerkClock, standaloneLocalPerks = nil, 0, nil
        local function ResolveStandalonePerks(plr, isK)
            local list = {}
            local rs = game:GetService("ReplicatedStorage")
            if plr == LocalPlayer then
                local kType = tostring(plr:GetAttribute("SelectedKiller") or "Veil")
                local roleKey = isK and ("K_" .. kType) or "S"
                local now = os.clock()
                if standaloneLocalPerkKey == roleKey and (now - standaloneLocalPerkClock) < 2.5 and standaloneLocalPerks then
                    return standaloneLocalPerks
                end
                local rem = rs:FindFirstChild("Remotes")
                local ok, res = false, nil
                if not _G.Nexara_SafeExecMode then
                    if isK then
                        local rf = rem and rem:FindFirstChild("ShopKillers") and rem.ShopKillers:FindFirstChild("GetEquippedKillerPerks")
                        if rf then ok, res = pcall(function() return rf:InvokeServer(kType) end) end
                    else
                        local rf = rem and rem:FindFirstChild("Shop") and rem.Shop:FindFirstChild("GetEquippedPerks")
                        if rf then ok, res = pcall(function() return rf:InvokeServer() end) end
                    end
                end
                if ok and type(res) == "table" then
                    for i = 1, 3 do
                        local e = res[i]
                        local n = type(e) == "table" and (e.name or e.Name) or (type(e) == "string" and e)
                        if type(n) == "string" and n ~= "" and not table.find(list, n) then table.insert(list, n) end
                    end
                    for _, slot in ipairs({"perk1", "perk2", "perk3", "Perk1", "Perk2", "Perk3"}) do
                        local e = res[slot]
                        local n = type(e) == "table" and (e.name or e.Name) or (type(e) == "string" and e)
                        if type(n) == "string" and n ~= "" and not table.find(list, n) and #list < 3 then table.insert(list, n) end
                    end
                end
                standaloneLocalPerkKey = roleKey
                standaloneLocalPerkClock = now
                standaloneLocalPerks = list
                return list
            end
            local mr = rs:FindFirstChild("MatchResults")
            local entry = mr and mr:FindFirstChild(tostring(plr.UserId))
            local raw = entry and entry:GetAttribute("Perks")
            if type(raw) == "string" and raw ~= "" then
                local ok, dec = pcall(function() return game:GetService("HttpService"):JSONDecode(raw) end)
                if ok and type(dec) == "table" then
                    for _, e in ipairs(dec) do
                        local n = type(e) == "table" and e.name
                        if type(n) == "string" and n ~= "" and not table.find(list, n) and #list < 3 then table.insert(list, n) end
                    end
                end
            end
            return list
        end

        local function GetItemIconAsset(iName)
            if not iName or iName == "" or iName == "No Item" then return nil end
            if ctx.GetItemIcon then
                local ok, res = pcall(ctx.GetItemIcon, iName)
                if ok and res then return res end
            end
            local rs = game:GetService("ReplicatedStorage")
            local itFolder = rs:FindFirstChild("Items")
            if itFolder then
                local itLower = iName:lower()
                for _, it in ipairs(itFolder:GetChildren()) do
                    if it.Name:lower() == itLower or itLower:find(it.Name:lower(), 1, true) then
                        if it:IsA("Decal") and it.Texture ~= "" then
                            return it.Texture
                        end
                        local defObj = it:FindFirstChild("Default", true)
                        if defObj and (defObj:IsA("ImageLabel") or defObj:IsA("ImageButton")) and defObj.Image ~= "" then
                            return defObj.Image
                        end
                    end
                end
            end
            return nil
        end

        local function CreatePlayerRow(plr)
            local card = Instance.new("Frame")
            card.Name = "PlayerCard_" .. plr.Name
            card.Size = UDim2.new(1, 0, 0, 102)
            card.BackgroundColor3 = Theme.Card
            card.BorderSizePixel = 0
            card.Parent = RosterListContainer

            local CardCorner = Instance.new("UICorner")
            CardCorner.CornerRadius = UDim.new(0, 8)
            CardCorner.Parent = card

            local CardStroke = Instance.new("UIStroke")
            CardStroke.Color = Theme.CardStroke
            CardStroke.Thickness = 1
            CardStroke.Parent = card

            -- Left vertical accent line
            local accentBar = Instance.new("Frame")
            accentBar.Size = UDim2.new(0, 3.5, 1, -16)
            accentBar.Position = UDim2.new(0, 0, 0.5, 0)
            accentBar.AnchorPoint = Vector2.new(0, 0.5)
            accentBar.BackgroundColor3 = Theme.Accent
            accentBar.BorderSizePixel = 0
            accentBar.Parent = card
            local AbCorner = Instance.new("UICorner")
            AbCorner.CornerRadius = UDim.new(0, 2)
            AbCorner.Parent = accentBar

            -- Avatar Headshot Frame
            local avatarBox = Instance.new("Frame")
            avatarBox.Size = UDim2.fromOffset(64, 64)
            avatarBox.Position = UDim2.new(0, 14, 0.5, 0)
            avatarBox.AnchorPoint = Vector2.new(0, 0.5)
            avatarBox.BackgroundColor3 = Theme.Input
            avatarBox.BorderSizePixel = 0
            avatarBox.ClipsDescendants = true
            avatarBox.Parent = card
            local AvCorner = Instance.new("UICorner")
            AvCorner.CornerRadius = UDim.new(0, 8)
            AvCorner.Parent = avatarBox
            local avatarStroke = Instance.new("UIStroke")
            avatarStroke.Color = Theme.Accent
            avatarStroke.Thickness = 1.3
            avatarStroke.Parent = avatarBox

            local avatarImg = Instance.new("ImageLabel")
            avatarImg.Size = UDim2.new(1, 0, 1, 0)
            avatarImg.BackgroundTransparency = 1
            avatarImg.ScaleType = Enum.ScaleType.Fit
            avatarImg.Image = "rbxthumb://type=AvatarHeadShot&id=" .. plr.UserId .. "&w=150&h=150"
            avatarImg.Parent = avatarBox
            local AiCorner = Instance.new("UICorner")
            AiCorner.CornerRadius = UDim.new(0, 8)
            AiCorner.Parent = avatarImg

            -- Level Badge (Top-left corner of avatar)
            local lvlBadge = Instance.new("Frame")
            lvlBadge.Size = UDim2.fromOffset(19, 16)
            lvlBadge.Position = UDim2.fromOffset(8, 7)
            lvlBadge.BackgroundColor3 = Color3.fromRGB(12, 14, 20)
            lvlBadge.BorderSizePixel = 0
            lvlBadge.ZIndex = 8
            lvlBadge.Parent = card
            local LbCorner = Instance.new("UICorner")
            LbCorner.CornerRadius = UDim.new(0, 4)
            LbCorner.Parent = lvlBadge
            local lvlStroke = Instance.new("UIStroke")
            lvlStroke.Color = Theme.Accent
            lvlStroke.Thickness = 1
            lvlStroke.Parent = lvlBadge

            local lvlText = Instance.new("TextLabel")
            lvlText.Size = UDim2.new(1, 0, 1, 0)
            lvlText.BackgroundTransparency = 1
            lvlText.Text = "1"
            lvlText.TextColor3 = Color3.fromRGB(240, 245, 255)
            lvlText.TextSize = 8.5
            lvlText.Font = Enum.Font.GothamBold
            lvlText.ZIndex = 9
            lvlText.Parent = lvlBadge

            -- Top Row: Left has Name & @Username, Right has Platform Icon, Role & Status
            local topRow = Instance.new("Frame")
            topRow.Size = UDim2.new(1, -104, 0, 18)
            topRow.Position = UDim2.fromOffset(90, 10)
            topRow.BackgroundTransparency = 1
            topRow.Parent = card

            -- Left container: Name & @Username
            local nameContainer = Instance.new("Frame")
            nameContainer.Size = UDim2.new(0.55, 0, 1, 0)
            nameContainer.BackgroundTransparency = 1
            nameContainer.Parent = topRow
            local nameLayout = Instance.new("UIListLayout")
            nameLayout.FillDirection = Enum.FillDirection.Horizontal
            nameLayout.VerticalAlignment = Enum.VerticalAlignment.Center
            nameLayout.SortOrder = Enum.SortOrder.LayoutOrder
            nameLayout.Padding = UDim.new(0, 6)
            nameLayout.Parent = nameContainer

            local nameLabel = Instance.new("TextLabel")
            nameLabel.AutomaticSize = Enum.AutomaticSize.X
            nameLabel.Size = UDim2.new(0, 0, 1, 0)
            nameLabel.BackgroundTransparency = 1
            nameLabel.Text = (plr == LocalPlayer and "★ " or "") .. plr.DisplayName
            nameLabel.TextColor3 = Theme.Text
            nameLabel.TextSize = 13
            nameLabel.TextXAlignment = Enum.TextXAlignment.Left
            nameLabel.TextTruncate = Enum.TextTruncate.AtEnd
            nameLabel.Font = Enum.Font.GothamBold
            nameLabel.LayoutOrder = 1
            nameLabel.Parent = nameContainer

            local userLabel = Instance.new("TextLabel")
            userLabel.AutomaticSize = Enum.AutomaticSize.X
            userLabel.Size = UDim2.new(0, 0, 1, 0)
            userLabel.BackgroundTransparency = 1
            userLabel.Text = "@" .. plr.Name
            userLabel.TextColor3 = Theme.TextMuted
            userLabel.TextSize = 10
            userLabel.TextXAlignment = Enum.TextXAlignment.Left
            userLabel.TextTruncate = Enum.TextTruncate.AtEnd
            userLabel.Font = Enum.Font.Gotham
            userLabel.LayoutOrder = 2
            userLabel.Parent = nameContainer

            -- Right container: Platform Icon + Role / Killer Name + Status
            local topRightContainer = Instance.new("Frame")
            topRightContainer.AnchorPoint = Vector2.new(1, 0)
            topRightContainer.Position = UDim2.new(1, 0, 0, 0)
            topRightContainer.Size = UDim2.new(0.45, 0, 1, 0)
            topRightContainer.BackgroundTransparency = 1
            topRightContainer.Parent = topRow
            local rightLayout = Instance.new("UIListLayout")
            rightLayout.FillDirection = Enum.FillDirection.Horizontal
            rightLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
            rightLayout.VerticalAlignment = Enum.VerticalAlignment.Center
            rightLayout.SortOrder = Enum.SortOrder.LayoutOrder
            rightLayout.Padding = UDim.new(0, 8)
            rightLayout.Parent = topRightContainer

            -- Platform Icon (PC / Mobile / Console)
            local platIcon = Instance.new("ImageLabel")
            platIcon.Name = "PlatformIcon"
            platIcon.Size = UDim2.fromOffset(16, 16)
            platIcon.BackgroundTransparency = 1
            platIcon.ScaleType = Enum.ScaleType.Fit
            platIcon.Image = "rbxassetid://10734896881" -- PC Monitor default
            platIcon.ImageColor3 = Color3.fromRGB(180, 205, 235)
            platIcon.LayoutOrder = 1
            platIcon.Parent = topRightContainer

            -- Role / Killer Name Text
            local roleText = Instance.new("TextLabel")
            roleText.Name = "RoleText"
            roleText.AutomaticSize = Enum.AutomaticSize.X
            roleText.Size = UDim2.new(0, 0, 1, 0)
            roleText.BackgroundTransparency = 1
            roleText.Text = "Survivor"
            roleText.TextColor3 = Color3.fromRGB(80, 210, 255)
            roleText.TextSize = 12
            roleText.Font = Enum.Font.GothamBold
            roleText.LayoutOrder = 2
            roleText.Parent = topRightContainer

            -- Bottom Row (Starts at Y = 30): Perks, Item and Rank
            local bottomRow = Instance.new("Frame")
            bottomRow.Size = UDim2.new(1, -104, 0, 64)
            bottomRow.Position = UDim2.fromOffset(90, 30)
            bottomRow.BackgroundTransparency = 1
            bottomRow.Parent = card
            local bLayout = Instance.new("UIListLayout")
            bLayout.FillDirection = Enum.FillDirection.Horizontal
            bLayout.VerticalAlignment = Enum.VerticalAlignment.Top
            bLayout.SortOrder = Enum.SortOrder.LayoutOrder
            bLayout.Padding = UDim.new(0, 14)
            bLayout.Parent = bottomRow

            -- 1. Perks Section
            local perksSection = Instance.new("Frame")
            perksSection.Name = "PerksSection"
            perksSection.Size = UDim2.new(0, 3 * 44 + 2 * 7, 0, 58)
            perksSection.BackgroundTransparency = 1
            perksSection.LayoutOrder = 1
            perksSection.Parent = bottomRow

            local perksHeader = Instance.new("TextLabel")
            perksHeader.Size = UDim2.new(1, 0, 0, 11)
            perksHeader.BackgroundTransparency = 1
            perksHeader.Text = "Perks"
            perksHeader.TextColor3 = Theme.TextMuted
            perksHeader.TextSize = 9.5
            perksHeader.TextXAlignment = Enum.TextXAlignment.Left
            perksHeader.Font = Enum.Font.GothamBold
            perksHeader.Parent = perksSection

            local perksRow = Instance.new("Frame")
            perksRow.Size = UDim2.new(1, 0, 0, 44)
            perksRow.Position = UDim2.fromOffset(0, 13)
            perksRow.BackgroundTransparency = 1
            perksRow.Parent = perksSection
            local prLayout = Instance.new("UIListLayout")
            prLayout.FillDirection = Enum.FillDirection.Horizontal
            prLayout.SortOrder = Enum.SortOrder.LayoutOrder
            prLayout.Padding = UDim.new(0, 7)
            prLayout.Parent = perksRow

            local perkBoxes = {}
            local perkImgs = {}
            local perkPlaceholders = {}
            for i = 1, 3 do
                local pb = Instance.new("Frame")
                pb.Name = "PerkSlot_" .. i
                pb.Size = UDim2.fromOffset(44, 44)
                pb.BackgroundColor3 = Theme.Input
                pb.BorderSizePixel = 0
                pb.ClipsDescendants = true
                pb.LayoutOrder = i
                pb.Parent = perksRow
                local PbCorner = Instance.new("UICorner")
                PbCorner.CornerRadius = UDim.new(0, 6)
                PbCorner.Parent = pb
                local pbStroke = Instance.new("UIStroke")
                pbStroke.Color = Theme.CardStroke
                pbStroke.Thickness = 1
                pbStroke.Parent = pb

                local pImg = Instance.new("ImageLabel")
                pImg.Size = UDim2.fromOffset(36, 36)
                pImg.AnchorPoint = Vector2.new(0.5, 0.5)
                pImg.Position = UDim2.new(0.5, 0, 0.5, 0)
                pImg.BackgroundTransparency = 1
                pImg.ScaleType = Enum.ScaleType.Fit
                pImg.Visible = false
                pImg.Parent = pb

                local pPlaceholder = Instance.new("TextLabel")
                pPlaceholder.Size = UDim2.new(1, 0, 1, 0)
                pPlaceholder.BackgroundTransparency = 1
                pPlaceholder.Text = "?"
                pPlaceholder.TextColor3 = Color3.fromRGB(55, 60, 80)
                pPlaceholder.TextSize = 12
                pPlaceholder.Font = Enum.Font.GothamBold
                pPlaceholder.Visible = true
                pPlaceholder.Parent = pb

                table.insert(perkBoxes, pb)
                table.insert(perkImgs, pImg)
                table.insert(perkPlaceholders, pPlaceholder)
            end

            -- 2. Item Section (SURVIVOR ONLY)
            local itemSection = Instance.new("Frame")
            itemSection.Name = "ItemSection"
            itemSection.Size = UDim2.new(0, 44, 0, 58)
            itemSection.BackgroundTransparency = 1
            itemSection.LayoutOrder = 2
            itemSection.Parent = bottomRow

            local itemHeader = Instance.new("TextLabel")
            itemHeader.Size = UDim2.new(1, 0, 0, 11)
            itemHeader.BackgroundTransparency = 1
            itemHeader.Text = "Item"
            itemHeader.TextColor3 = Theme.TextMuted
            itemHeader.TextSize = 9.5
            itemHeader.TextXAlignment = Enum.TextXAlignment.Left
            itemHeader.Font = Enum.Font.GothamBold
            itemHeader.Parent = itemSection

            local itemBox = Instance.new("Frame")
            itemBox.Name = "ItemSlot"
            itemBox.Size = UDim2.fromOffset(44, 44)
            itemBox.Position = UDim2.fromOffset(0, 13)
            itemBox.BackgroundColor3 = Theme.Input
            itemBox.BorderSizePixel = 0
            itemBox.ClipsDescendants = true
            itemBox.Parent = itemSection
            local IbCorner = Instance.new("UICorner")
            IbCorner.CornerRadius = UDim.new(0, 6)
            IbCorner.Parent = itemBox
            local itemStroke = Instance.new("UIStroke")
            itemStroke.Color = Theme.CardStroke
            itemStroke.Thickness = 1
            itemStroke.Parent = itemBox

            local itImg = Instance.new("ImageLabel")
            itImg.Size = UDim2.fromScale(1.02, 1.02)
            itImg.AnchorPoint = Vector2.new(0.5, 0.5)
            itImg.Position = UDim2.new(0.5, 0, 0.5, 0)
            itImg.BackgroundTransparency = 1
            itImg.ScaleType = Enum.ScaleType.Stretch
            itImg.Visible = false
            itImg.Parent = itemBox
            local ItCorner = Instance.new("UICorner")
            ItCorner.CornerRadius = UDim.new(0, 6)
            ItCorner.Parent = itImg

            local itPlaceholder = Instance.new("TextLabel")
            itPlaceholder.Size = UDim2.new(1, 0, 1, 0)
            itPlaceholder.BackgroundTransparency = 1
            itPlaceholder.Text = "?"
            itPlaceholder.TextColor3 = Color3.fromRGB(55, 60, 80)
            itPlaceholder.TextSize = 12
            itPlaceholder.Font = Enum.Font.GothamBold
            itPlaceholder.Visible = true
            itPlaceholder.Parent = itemBox

            local rankSection = Instance.new("Frame")
            rankSection.Name = "RankSection"
            rankSection.Size = UDim2.new(0, 268, 0, 64)
            rankSection.BackgroundTransparency = 1
            rankSection.LayoutOrder = 3
            rankSection.Parent = bottomRow

            local rankHeader = Instance.new("TextLabel")
            rankHeader.Size = UDim2.new(1, 0, 0, 11)
            rankHeader.BackgroundTransparency = 1
            rankHeader.Text = "Rank / Elo"
            rankHeader.TextColor3 = Theme.TextMuted
            rankHeader.TextSize = 9.5
            rankHeader.TextXAlignment = Enum.TextXAlignment.Left
            rankHeader.Font = Enum.Font.GothamBold
            rankHeader.Parent = rankSection

            local rankBox = Instance.new("Frame")
            rankBox.Name = "RankBox"
            rankBox.Size = UDim2.new(1, 0, 0, 50)
            rankBox.Position = UDim2.fromOffset(0, 13)
            rankBox.BackgroundColor3 = Theme.Input
            rankBox.BorderSizePixel = 0
            rankBox.ClipsDescendants = true
            rankBox.Parent = rankSection
            local rbCorner = Instance.new("UICorner")
            rbCorner.CornerRadius = UDim.new(0, 6)
            rbCorner.Parent = rankBox
            local rankStroke = Instance.new("UIStroke")
            rankStroke.Color = Theme.CardStroke
            rankStroke.Thickness = 1
            rankStroke.Parent = rankBox

            local crestFrame = Instance.new("Frame")
            crestFrame.Name = "CrestFrame"
            crestFrame.Size = UDim2.fromOffset(46, 46)
            crestFrame.Position = UDim2.fromOffset(5, 2)
            crestFrame.BackgroundTransparency = 1
            crestFrame.ClipsDescendants = true
            crestFrame.Parent = rankBox

            local rankCrest = Instance.new("ImageLabel")
            rankCrest.Name = "RankCrest"
            rankCrest.AnchorPoint = Vector2.new(0.5, 0.5)
            rankCrest.Position = UDim2.fromScale(0.5, 0.5)
            rankCrest.Size = UDim2.fromScale(1.28, 1.28)
            rankCrest.BackgroundTransparency = 1
            rankCrest.ScaleType = Enum.ScaleType.Stretch
            rankCrest.Visible = false
            rankCrest.Parent = crestFrame

            local rankTierLabel = Instance.new("TextLabel")
            rankTierLabel.Name = "RankTierLabel"
            rankTierLabel.Position = UDim2.fromOffset(56, 4)
            rankTierLabel.Size = UDim2.new(1, -64, 0, 16)
            rankTierLabel.BackgroundTransparency = 1
            rankTierLabel.Text = "NO RANK"
            rankTierLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
            rankTierLabel.TextSize = 13
            rankTierLabel.TextXAlignment = Enum.TextXAlignment.Left
            rankTierLabel.TextTruncate = Enum.TextTruncate.AtEnd
            rankTierLabel.Font = Enum.Font.GothamBold
            rankTierLabel.Parent = rankBox

            local rankEloLabel = Instance.new("TextLabel")
            rankEloLabel.Name = "RankEloLabel"
            rankEloLabel.Position = UDim2.fromOffset(56, 20)
            rankEloLabel.Size = UDim2.new(1, -64, 0, 14)
            rankEloLabel.BackgroundTransparency = 1
            rankEloLabel.Text = "---"
            rankEloLabel.TextColor3 = Theme.Text
            rankEloLabel.TextSize = 10.5
            rankEloLabel.TextXAlignment = Enum.TextXAlignment.Left
            rankEloLabel.TextTruncate = Enum.TextTruncate.AtEnd
            rankEloLabel.Font = Enum.Font.GothamBold
            rankEloLabel.Parent = rankBox

            local rankAltLabel = Instance.new("TextLabel")
            rankAltLabel.Name = "RankAltLabel"
            rankAltLabel.Position = UDim2.fromOffset(56, 34)
            rankAltLabel.Size = UDim2.new(1, -64, 0, 12)
            rankAltLabel.BackgroundTransparency = 1
            rankAltLabel.Text = ""
            rankAltLabel.TextColor3 = Theme.TextMuted
            rankAltLabel.TextSize = 9.5
            rankAltLabel.TextXAlignment = Enum.TextXAlignment.Left
            rankAltLabel.TextTruncate = Enum.TextTruncate.AtEnd
            rankAltLabel.Font = Enum.Font.Gotham
            rankAltLabel.Parent = rankBox

            local rowObj = {
                Card = card,
                AccentBar = accentBar,
                AvatarBox = avatarBox,
                AvatarImg = avatarImg,
                AvatarStroke = avatarStroke,
                LvlBadge = lvlBadge,
                LvlStroke = lvlStroke,
                LvlText = lvlText,
                NameLabel = nameLabel,
                UserLabel = userLabel,
                PlatIcon = platIcon,
                RoleText = roleText,
                PerksSection = perksSection,
                PerksHeader = perksHeader,
                PerkBoxes = perkBoxes,
                PerkImgs = perkImgs,
                PerkPlaceholders = perkPlaceholders,
                ItemSection = itemSection,
                ItemHeader = itemHeader,
                ItemBox = itemBox,
                ItemStroke = itemStroke,
                ItemImg = itImg,
                ItemPlaceholder = itPlaceholder,
                RankSection = rankSection,
                RankHeader = rankHeader,
                RankBox = rankBox,
                RankStroke = rankStroke,
                RankCrest = rankCrest,
                RankTierLabel = rankTierLabel,
                RankEloLabel = rankEloLabel,
                RankAltLabel = rankAltLabel,
            }
            cachedRosterRows[plr] = rowObj
            return rowObj
        end

        local RANK_TIERS = {
            { name = "Pebble",    elo = 0,    crest = "rbxassetid://85007191697175",  color = Color3.fromRGB(184, 171, 157) },
            { name = "Hollow",    elo = 300,  crest = "rbxassetid://127962422435341", color = Color3.fromRGB(112, 128, 182) },
            { name = "Mortal",    elo = 600,  crest = "rbxassetid://135108634235277", color = Color3.fromRGB(170, 170, 20) },
            { name = "Graven",    elo = 900,  crest = "rbxassetid://102394445781049", color = Color3.fromRGB(12, 208, 208) },
            { name = "Awakened",  elo = 1200, crest = "rbxassetid://128269362852644", color = Color3.fromRGB(206, 131, 10) },
            { name = "Unholy",    elo = 1500, crest = "rbxassetid://108078047560206", color = Color3.fromRGB(150, 112, 208) },
            { name = "Celestial", elo = 1800, crest = "rbxassetid://129726415843258", color = Color3.fromRGB(156, 191, 176) },
        }
        local RANK_ETERNAL = { name = "Eternal", crest = "rbxassetid://125760853919334", color = Color3.fromRGB(214, 44, 48) }
        local RANK_UNRANKED = { name = "Unranked", color = Color3.fromRGB(150, 150, 150) }
        local RANK_ROMAN = { "I", "II", "III" }
        local _HttpSvc = game:GetService("HttpService")

        local function ResolveTierFromStats(elo, games, boardPos, placementReq)
            if type(elo) ~= "number" or elo ~= elo then
                return nil, nil
            end
            if type(games) == "number" and games < (placementReq or 5) then
                return RANK_UNRANKED, nil
            end
            if elo >= 2100 and type(boardPos) == "number" and boardPos > 0 and boardPos <= 100 then
                return RANK_ETERNAL, nil
            end
            local chosen = RANK_TIERS[1]
            for _, t in ipairs(RANK_TIERS) do
                if t.elo <= elo then
                    chosen = t
                end
            end
            local div = math.clamp(math.floor((elo - chosen.elo) / 100) + 1, 1, 3)
            return chosen, RANK_ROMAN[div]
        end

        local function DecodeKillerEloMap(plr)
            local raw = plr and plr:GetAttribute("KillerElo")
            if type(raw) ~= "string" or raw == "" or raw == "[]" then
                return {}
            end
            local ok, dec = pcall(function() return _HttpSvc:JSONDecode(raw) end)
            return (ok and type(dec) == "table") and dec or {}
        end

        local function LookupKillerMapElo(kMap, name)
            if type(kMap) ~= "table" or not name or name == "" then return nil end
            local direct = tonumber(kMap[name])
            if direct then return direct end
            local targetLower = name:lower():gsub("^the%s+", "")
            for k, v in pairs(kMap) do
                if type(k) == "string" and k:lower():gsub("^the%s+", "") == targetLower then
                    local num = tonumber(v)
                    if num then return num end
                end
            end
            return nil
        end

        local function ResolvePlayerRankInfo(plr, isK, cleanK, isLobby)
            local placementReq = tonumber(plr:GetAttribute("RankedPlacementMatches")) or 5
            local lobbyRole = tostring(plr:GetAttribute("LobbyRole") or "")

            local sElo = tonumber(plr:GetAttribute("SurvivorElo"))
            local sGames = tonumber(plr:GetAttribute("SurvivorGames"))
            local sPos = tonumber(plr:GetAttribute("SurvivorBoardPosition"))

            local rawSelK = plr:GetAttribute("SelectedKiller")
            local selK = (type(rawSelK) == "string" and rawSelK ~= "") and rawSelK:gsub("^The%s+", "") or nil
            local targetK = (isK and cleanK and cleanK ~= "") and cleanK or selK
            local kMap = DecodeKillerEloMap(plr)

            local kElo, kGames, kPos = nil, nil, nil
            if targetK and selK and targetK:lower() == selK:lower() then
                kElo = tonumber(plr:GetAttribute("SelectedKillerElo"))
                kGames = tonumber(plr:GetAttribute("SelectedKillerGames"))
                kPos = tonumber(plr:GetAttribute("SelectedKillerBoardPosition"))
            elseif not targetK then
                kElo = tonumber(plr:GetAttribute("SelectedKillerElo"))
                kGames = tonumber(plr:GetAttribute("SelectedKillerGames"))
                kPos = tonumber(plr:GetAttribute("SelectedKillerBoardPosition"))
            end
            local mappedElo = LookupKillerMapElo(kMap, targetK)
            if kElo == nil and mappedElo ~= nil then
                kElo = mappedElo
            end

            local bestMapK, bestMapElo = nil, nil
            for k, v in pairs(kMap) do
                local num = tonumber(v)
                if type(k) == "string" and num and (not bestMapElo or num > bestMapElo) then
                    bestMapK, bestMapElo = k:gsub("^The%s+", ""), num
                end
            end

            local useKiller = false
            if isK then
                useKiller = true
            elseif isLobby then
                if lobbyRole == "Killer" then
                    useKiller = true
                elseif lobbyRole == "Survivor" then
                    useKiller = false
                else
                    local sRanked = (type(sGames) == "number" and sGames >= placementReq)
                    local kRanked = (type(kGames) == "number" and kGames >= placementReq)
                    if sRanked ~= kRanked then
                        useKiller = kRanked
                    elseif sElo == nil and (kElo ~= nil or bestMapElo ~= nil) then
                        useKiller = true
                    end
                end
            end

            local pElo = useKiller and (kElo or bestMapElo) or sElo
            local pGames = useKiller and kGames or sGames
            local pPos = useKiller and kPos or sPos
            local pRoleTag = useKiller and (targetK or bestMapK or "Killer") or "Surv"
            local rankedUnplaced = false

            -- Ranked Match subplace stores rank as JSON in plr:GetAttribute("RankedRank") or MatchResults[UserId]:GetAttribute("Rank").
            if pElo == nil then
                local rawRR = plr:GetAttribute("RankedRank")
                if type(rawRR) ~= "string" or rawRR == "" then
                    local rsR = game:GetService("ReplicatedStorage")
                    local mrR = rsR and rsR:FindFirstChild("MatchResults")
                    local mrE = mrR and mrR:FindFirstChild(tostring(plr.UserId))
                    rawRR = mrE and mrE:GetAttribute("Rank") or nil
                end
                if type(rawRR) == "string" and rawRR ~= "" then
                    local okRR, decRR = pcall(function() return _HttpSvc:JSONDecode(rawRR) end)
                    if okRR and type(decRR) == "table" and tonumber(decRR.elo) ~= nil then
                        pElo = tonumber(decRR.elo)
                        pPos = tonumber(decRR.boardPosition or decRR.pos or decRR.rank)
                        if decRR.placed == false then
                            pGames = 0
                            rankedUnplaced = true
                        else
                            pGames = placementReq
                        end
                    end
                end
            end

            local pTier, pDiv = ResolveTierFromStats(pElo, pGames, pPos, placementReq)
            local crest = pTier and pTier.crest or nil
            local tierColor = (pTier and pTier.color) or Color3.fromRGB(150, 150, 150)
            local tierText = "NO RANK"
            if pTier then
                tierText = pTier.name:upper() .. (pDiv and (" " .. pDiv) or "")
                if pTier ~= RANK_UNRANKED and type(pPos) == "number" and pPos > 0 and pPos <= 1000 then
                    tierText = tierText .. " #" .. tostring(pPos)
                end
            end

            local eloText = "---"
            if type(pElo) == "number" then
                local rElo = math.floor(pElo + 0.5)
                if pTier == RANK_UNRANKED and rankedUnplaced then
                    eloText = tostring(rElo) .. " ELO (Unplaced)"
                elseif pTier == RANK_UNRANKED and type(pGames) == "number" then
                    eloText = tostring(rElo) .. " ELO (" .. tostring(pGames) .. "/" .. tostring(placementReq) .. ")"
                else
                    eloText = tostring(rElo) .. " ELO • " .. pRoleTag
                end
            end

            local altText = ""
            if useKiller then
                if type(sElo) == "number" then
                    local sTier, sDiv = ResolveTierFromStats(sElo, sGames, sPos, placementReq)
                    local sDesc = (sTier and sTier ~= RANK_UNRANKED) and (sTier.name .. (sDiv and (" " .. sDiv) or "")) or ((type(sGames) == "number" and sGames < placementReq) and (tostring(sGames) .. "/" .. tostring(placementReq)) or "")
                    altText = "Surv: " .. tostring(math.floor(sElo + 0.5)) .. (sDesc ~= "" and (" • " .. sDesc) or "")
                end
            else
                local altKName = (kElo ~= nil and (type(kGames) ~= "number" or kGames >= placementReq)) and (targetK or "Killer") or (bestMapK or targetK)
                local altKElo = (kElo ~= nil and (type(kGames) ~= "number" or kGames >= placementReq)) and kElo or (bestMapElo or kElo)
                local altKGames = (altKName and selK and altKName:lower() == selK:lower()) and kGames or nil
                local altKPos = (altKName and selK and altKName:lower() == selK:lower()) and kPos or nil
                if type(altKElo) == "number" then
                    local kTier, kDiv = ResolveTierFromStats(altKElo, altKGames, altKPos, placementReq)
                    local kDesc = (kTier and kTier ~= RANK_UNRANKED) and (kTier.name .. (kDiv and (" " .. kDiv) or "")) or ((type(altKGames) == "number" and altKGames < placementReq) and (tostring(altKGames) .. "/" .. tostring(placementReq)) or "")
                    altText = (altKName or "Killer") .. ": " .. tostring(math.floor(altKElo + 0.5)) .. (kDesc ~= "" and (" • " .. kDesc) or "")
                end
            end

            return {
                TierText = tierText,
                TierColor = tierColor,
                Crest = crest,
                EloText = eloText,
                AltText = altText,
                LobbyRole = lobbyRole,
                SelectedKiller = selK,
            }
        end

        local function UpdateRoster(force)
            local allPlayers = Players:GetPlayers()
            RhCount.Text = "Players: " .. tostring(#allPlayers)

            for p, row in pairs(cachedRosterRows) do
                if not table.find(allPlayers, p) then
                    pcall(function() row.Card:Destroy() end)
                    cachedRosterRows[p] = nil
                end
            end

            local killerPlr = nil
            local survivors = {}
            for _, p in ipairs(allPlayers) do
                if not killerPlr and ResolveIsKiller(p) then
                    killerPlr = p
                else
                    table.insert(survivors, p)
                end
            end

            local ordered = {}
            if killerPlr then table.insert(ordered, killerPlr) end
            if table.find(survivors, LocalPlayer) then table.insert(ordered, LocalPlayer) end
            table.sort(survivors, function(a, b) return a.DisplayName:lower() < b.DisplayName:lower() end)
            for _, s in ipairs(survivors) do
                if s ~= LocalPlayer and not table.find(ordered, s) then
                    table.insert(ordered, s)
                end
            end

            for rank, plr in ipairs(ordered) do
                pcall(function()
                    local row = cachedRosterRows[plr] or CreatePlayerRow(plr)
                    row.Card.LayoutOrder = rank
                    local isK = (plr == killerPlr)

                    local plrLevel = tonumber(plr:GetAttribute("Level")) or 1
                    local rawPlat = tostring(plr:GetAttribute("platform") or "PC")
                    local platUpper = rawPlat:upper()

                    -- Platform icon lookup (PC / Mobile / Console)
                    if platUpper == "MOBILE" then
                        row.PlatIcon.Image = "rbxassetid://10734963940"
                    elseif platUpper == "CONSOLE" then
                        row.PlatIcon.Image = "rbxassetid://10723395215"
                    else
                        row.PlatIcon.Image = "rbxassetid://10734896881" -- PC Monitor
                    end

                    if plr == LocalPlayer then
                        if Config.AvatarCopy_BlurName == true then
                            row.NameLabel.Text = "★ " .. plr.DisplayName
                            row.UserLabel.Text = "@" .. plr.Name
                            ApplyNexaraNameBlur(row.NameLabel, true)
                            ApplyNexaraNameBlur(row.UserLabel, true)
                        else
                            ApplyNexaraNameBlur(row.NameLabel, false)
                            ApplyNexaraNameBlur(row.UserLabel, false)
                            if Config.StreamerMode then
                                row.NameLabel.Text = "★ NexaraScript"
                                row.UserLabel.Text = "@NexaraScript"
                            else
                                row.NameLabel.Text = "★ " .. plr.DisplayName
                                row.UserLabel.Text = "@" .. plr.Name
                            end
                        end
                    else
                        ApplyNexaraNameBlur(row.NameLabel, false)
                        ApplyNexaraNameBlur(row.UserLabel, false)
                        row.NameLabel.Text = plr.DisplayName
                        row.UserLabel.Text = "@" .. plr.Name
                    end

                    local avatarUid = plr.UserId
                    if plr == LocalPlayer and Config.AvatarCopy_Enabled and _G.Nexara_AvatarManager and _G.Nexara_AvatarManager.ActiveUserId then
                        avatarUid = _G.Nexara_AvatarManager.ActiveUserId
                    end
                    local targetAvatar = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(avatarUid) .. "&w=150&h=150"
                    local isLobby = (ctx.IsInLobby and ctx.IsInLobby()) or (ctx.IsPlayerInLobby and ctx.IsPlayerInLobby(plr)) or (not ctx.IsInLobby and plr.Team ~= nil and (plr.Team.Name == "Spectator" or plr.Team.Name == "Lobby"))
                    local cleanK = nil
                    if isK then
                        local kCol = Color3.fromRGB(245, 65, 85)
                        row.AccentBar.BackgroundColor3 = kCol
                        row.AvatarStroke.Color = kCol
                        row.AvatarBox.BackgroundColor3 = Color3.fromRGB(38, 14, 18)

                        local kType = ResolveKillerType(plr)
                        cleanK = tostring(kType or "Killer"):gsub("^The%s+", "")
                        local kLevel = tonumber(plr:GetAttribute("KillerLevel") or plr:GetAttribute("Level")) or plrLevel
                        local kPortrait = ResolveKillerPortraitAsset(cleanK)
                        if kPortrait then
                            targetAvatar = kPortrait
                        end

                        row.LvlBadge.BackgroundColor3 = Color3.fromRGB(36, 10, 15)
                        row.LvlStroke.Color = kCol
                        row.LvlText.Text = tostring(kLevel)
                        row.LvlText.TextColor3 = Color3.fromRGB(255, 215, 220)

                        row.RoleText.Text = cleanK:upper()
                        row.RoleText.TextColor3 = kCol

                        row.PerksHeader.Text = "Perks"
                        -- KILLER HAS NO ITEM!
                        row.ItemSection.Visible = false
                    else
                        local accentCol = Color3.fromRGB(0, 195, 255)
                        row.AccentBar.BackgroundColor3 = accentCol
                        row.AvatarStroke.Color = accentCol
                        row.AvatarBox.BackgroundColor3 = Theme.Input

                        row.LvlBadge.BackgroundColor3 = Color3.fromRGB(12, 18, 28)
                        row.LvlStroke.Color = accentCol
                        row.LvlText.Text = tostring(plrLevel)
                        row.LvlText.TextColor3 = Color3.fromRGB(240, 248, 255)

                        local lobbyRoleAttr = tostring(plr:GetAttribute("LobbyRole") or "")
                        if isLobby and lobbyRoleAttr == "Killer" then
                            local selKName = tostring(plr:GetAttribute("SelectedKiller") or "Killer"):gsub("^The%s+", "")
                            row.RoleText.Text = "Lobby • " .. selKName
                            row.RoleText.TextColor3 = Color3.fromRGB(255, 130, 145)
                        elseif isLobby and lobbyRoleAttr == "Survivor" then
                            row.RoleText.Text = "Lobby • Surv"
                            row.RoleText.TextColor3 = Color3.fromRGB(80, 210, 255)
                        else
                            row.RoleText.Text = isLobby and "Lobby" or "Survivor"
                            row.RoleText.TextColor3 = Color3.fromRGB(80, 210, 255)
                        end

                        row.PerksHeader.Text = "Perks"
                        -- SURVIVOR HAS ITEM!
                        row.ItemSection.Visible = true
                        row.ItemStroke.Color = Color3.fromRGB(220, 160, 40)
                    end

                    local rInfo = ResolvePlayerRankInfo(plr, isK, cleanK, isLobby)
                    row.RankHeader.Text = (plr:GetAttribute("RankedSeasonNumber") and ("Rank • S" .. tostring(plr:GetAttribute("RankedSeasonNumber")))) or "Rank / Elo"
                    row.RankTierLabel.Text = rInfo.TierText
                    row.RankTierLabel.TextColor3 = rInfo.TierColor
                    row.RankEloLabel.Text = rInfo.EloText
                    row.RankAltLabel.Text = rInfo.AltText
                    row.RankAltLabel.Visible = rInfo.AltText ~= ""
                    row.RankStroke.Color = (rInfo.TierText ~= "NO RANK") and rInfo.TierColor or Theme.CardStroke
                    if rInfo.Crest then
                        row.RankCrest.Image = rInfo.Crest
                        row.RankCrest.Visible = true
                        row.RankTierLabel.Position = UDim2.fromOffset(56, rInfo.AltText ~= "" and 4 or 7)
                        row.RankTierLabel.Size = UDim2.new(1, -64, 0, 16)
                        row.RankEloLabel.Position = UDim2.fromOffset(56, rInfo.AltText ~= "" and 20 or 25)
                        row.RankEloLabel.Size = UDim2.new(1, -64, 0, 14)
                        row.RankAltLabel.Position = UDim2.fromOffset(56, 34)
                        row.RankAltLabel.Size = UDim2.new(1, -64, 0, 12)
                    else
                        row.RankCrest.Visible = false
                        row.RankTierLabel.Position = UDim2.fromOffset(10, rInfo.AltText ~= "" and 4 or 7)
                        row.RankTierLabel.Size = UDim2.new(1, -18, 0, 16)
                        row.RankEloLabel.Position = UDim2.fromOffset(10, rInfo.AltText ~= "" and 20 or 25)
                        row.RankEloLabel.Size = UDim2.new(1, -18, 0, 14)
                        row.RankAltLabel.Position = UDim2.fromOffset(10, 34)
                        row.RankAltLabel.Size = UDim2.new(1, -18, 0, 12)
                    end
                    if row.AvatarImg.Image ~= targetAvatar then
                        row.AvatarImg.Image = targetAvatar
                    end

                    -- Perks populate
                    local perks = {}
                    if ctx.GetPlayerPerks then
                        pcall(function() perks = ctx.GetPlayerPerks(plr) or {} end)
                    else
                        pcall(function() perks = ResolveStandalonePerks(plr, isK) or {} end)
                    end
                    for i = 1, 3 do
                        local pb = row.PerkBoxes[i]
                        local pImg = row.PerkImgs[i]
                        local pPlace = row.PerkPlaceholders[i]
                        local pName = perks[i]
                        if pName and pName ~= "" and pName ~= "---" then
                            local icon = GetPerkIconAsset(pName)
                            if icon then
                                pImg.Image = icon
                                pImg.Visible = true
                                pPlace.Visible = false
                            else
                                pImg.Visible = false
                                pPlace.Text = string.sub(pName, 1, 2):upper()
                                pPlace.TextColor3 = Color3.fromRGB(200, 210, 230)
                                pPlace.Visible = true
                            end
                        else
                            pImg.Visible = false
                            pPlace.Text = "?"
                            pPlace.TextColor3 = Color3.fromRGB(55, 60, 80)
                            pPlace.Visible = true
                        end
                    end

                    -- Item populate (Survivor only)
                    if not isK then
                        local itemName, itemDet, itemCol = GetItemDisplay(plr, isK)
                        local itIcon = GetItemIconAsset(itemName)
                        if itIcon and itemName ~= "No Item" then
                            row.ItemImg.Image = itIcon
                            row.ItemImg.Visible = true
                            row.ItemPlaceholder.Visible = false
                            row.ItemStroke.Color = Theme.CardStroke
                        elseif itemName and itemName ~= "No Item" and itemName ~= "" then
                            row.ItemImg.Visible = false
                            row.ItemPlaceholder.Text = string.sub(itemName, 1, 2):upper()
                            row.ItemPlaceholder.TextColor3 = Color3.fromRGB(220, 180, 80)
                            row.ItemPlaceholder.Visible = true
                            row.ItemStroke.Color = Color3.fromRGB(220, 160, 40)
                        else
                            row.ItemImg.Visible = false
                            row.ItemPlaceholder.Text = "?"
                            row.ItemPlaceholder.TextColor3 = Color3.fromRGB(55, 60, 80)
                            row.ItemPlaceholder.Visible = true
                            row.ItemStroke.Color = Theme.CardStroke
                        end
                    end
                end)
            end
        end

        Theme._refreshPlayerList = UpdateRoster
        _G.Nexara_RefreshPlayerList = UpdateRoster
        ConnectUI(PlayerlistTab.Btn.MouseButton1Click, function()
            task.spawn(function()
                task.wait(0.04)
                UpdateRoster(true)
            end)
        end)

        task.spawn(function()
            while ScreenGui and ScreenGui.Parent do
                task.wait(1.5)
                if not (ScreenGui and ScreenGui.Parent) then break end
                if CurrentActivePage == Pages["Player list"] and MainFrame.Visible then
                    pcall(function() UpdateRoster() end)
                end
            end
        end)
    end
    end

    do
    local SettingsTab = WindowObj:CreateAccordionTab("Settings", "rbxassetid://10734950309")
    local W = {}

    local MenuMod = WindowObj:CreateModule("Settings", "Left", "Menu", "")

    W.menuKey = MenuMod:AddKeybind("Menu Keybind", Config.MenuToggleKey or Enum.KeyCode.RightControl, function(newKey)
        local resolved = newKey or Enum.KeyCode.RightControl
        Config.MenuToggleKey = resolved
        WindowObj.ToggleKey = resolved
        if ctx.UpdateKeybindsHUD then pcall(ctx.UpdateKeybindsHUD) end
        print("[Nexara] Menu Keybind updated to:", ConfigSys.FormatKey(resolved))
    end)

    W.antiAfk = MenuMod:AddCheckbox("Anti-AFK", Config.AntiAFK, nil, function(v)
        Config.AntiAFK = v
        if ctx.ApplyAntiAfkState then
            pcall(ctx.ApplyAntiAfkState, v)
        end
        if v then
            pcall(function()
                if not _G.__Nexara_AntiAFK_Hooked then
                    _G.__Nexara_AntiAFK_Hooked = true
                    LocalPlayer.Idled:Connect(function()
                        if Config.AntiAFK then
                            local vu = game:GetService("VirtualUser")
                            if vu then
                                vu:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                                task.wait(0.1)
                                vu:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                            end
                        end
                    end)
                end
            end)
        end
    end)

    W.minStart = MenuMod:AddCheckbox("Minimize UI on Start", Config.MinimizeUIOnStart, nil, function(v)
        Config.MinimizeUIOnStart = v
    end)
    W.lockGui = MenuMod:AddCheckbox("Lock GUI", Config.LockGUI, nil, function(v)
        Config.LockGUI = v
    end)
    ConfigSys.KeyedWidgets.LockGUI = W.lockGui

    W.uiAccent = MenuMod:AddColorRow("UI Accent Color", Config.UI_AccentColor or Theme.Accent, function(c)
        Config.UI_AccentColor = c
        if Theme.ApplyAccent then Theme.ApplyAccent(c) end
    end)

    W.uiFont = MenuMod:AddDropdown("UI Font", Theme._fontOptions or { "Gotham" }, Config.UI_Font or "Gotham", function(fontName)
        Config.UI_Font = fontName
        if Theme.ApplyFont then Theme.ApplyFont(fontName) end
    end)

    MenuMod:AddButton("Unload", function()
        pcall(function()
            if _G.Nexara_CustomUI_Cleanup then _G.Nexara_CustomUI_Cleanup() end
            if ctx.UnloadScript then ctx.UnloadScript() end
        end)
    end, Color3.fromRGB(240, 80, 80))

    local curPlatformIdx = (Config.PlatformMode == "Mobile" or UIState.Touch) and 2 or 1
    if curPlatformIdx == 2 and Config.PlatformMode ~= "Mobile" then
        Config.PlatformMode = "Mobile"
    end
    UpdateResponsiveScale()
    W.platform = MenuMod:AddSegmented("Platform Mode", { "PC", "Mobile" }, curPlatformIdx, function(mode)
        UIState.UserSetPlatform = true
        Config.PlatformMode = mode
        if mode == "Mobile" then
            MobileToggleBtn.Visible = true
        else
            MobileToggleBtn.Visible = false
        end
        UpdateResponsiveScale()
        if Theme._closeAllFlyouts then pcall(Theme._closeAllFlyouts) end
        if Theme._syncMobileButtons then Theme._syncMobileButtons() end
        local kbVis = (Config.ShowKeybindsList ~= false) and (mode ~= "Mobile")
        if ctx.SetKeybindsVisible then pcall(ctx.SetKeybindsVisible, kbVis) end
    end)
    UIState.SyncPlatformBtn = function(mode)
        if W and W.platform then
            W.platform.Set(mode, true)
        end
    end

    W.showKb = MenuMod:AddCheckbox("Show Keybinds List", Config.ShowKeybindsList ~= false, nil, function(v)
        Config.ShowKeybindsList = v
        if _G.Nexara_KeybindsContainer then
            _G.Nexara_KeybindsContainer.Visible = v
        end
        if ctx.SetKeybindsVisible then
            pcall(ctx.SetKeybindsVisible, v and Config.PlatformMode ~= "Mobile")
        elseif _G.Nexara_VD_KeybindsHUD then
            _G.Nexara_VD_KeybindsHUD.Visible = v and Config.PlatformMode ~= "Mobile"
        end
    end)

    W.streamer = MenuMod:AddCheckbox("Streamer Mode", Config.StreamerMode, nil, function(v)
        Config.StreamerMode = v
        _G.__Nexara_StreamerMode = v
        if ctx.SetStreamerMode then
            pcall(ctx.SetStreamerMode, v)
        elseif _G.Nexara_SetStreamerMode then
            pcall(_G.Nexara_SetStreamerMode, v)
        end
    end)

    W.specList = MenuMod:AddCheckbox("Spectator List", Config.ShowSpectatorList == true, nil, function(v)
        Config.ShowSpectatorList = (v == true)
        if ctx.SetSpectatorListVisible then
            pcall(ctx.SetSpectatorListVisible, v == true)
        elseif _G.Nexara_SetSpectatorListVisible then
            pcall(_G.Nexara_SetSpectatorListVisible, v == true)
        end
    end)

    local CombatLogsMod = WindowObj:CreateModule("Settings", "Right", "Hit Logs", "")
    W.hitLog = CombatLogsMod:AddCheckbox("Hit Log", Config.HitLog, nil, function(v)
        Config.HitLog = v
        if _G.Nexara_VD_HitLogContainer then
            _G.Nexara_VD_HitLogContainer.Visible = v
        end
    end)

    ConfigSys.UpdateStatusLabel = function()
        if Theme and Theme.RefreshTopConfigUI then pcall(Theme.RefreshTopConfigUI) end
    end
    ConfigSys.OnProfilesChanged = function()
        ConfigSys.UpdateStatusLabel()
    end

    table.insert(ConfigSys.SyncHandlers, function()
        W.menuKey.Set(Config.MenuToggleKey or Enum.KeyCode.RightControl, true)
        W.antiAfk.Set(Config.AntiAFK == true, true)
        W.minStart.Set(Config.MinimizeUIOnStart == true, true)
        if W.lockGui then W.lockGui.Set(Config.LockGUI == true, true) end
        W.uiAccent.Set(Config.UI_AccentColor or Theme.Accent)
        if typeof(Config.UI_AccentColor) == "Color3" and Theme.ApplyAccent then
            Theme.ApplyAccent(Config.UI_AccentColor)
        end
        if W.uiFont then
            W.uiFont.Set(Config.UI_Font or "Gotham", true)
        end
        if type(Config.UI_Font) == "string" and Theme.ApplyFont then
            Theme.ApplyFont(Config.UI_Font)
        end
        if UIState.Touch and not UIState.UserSetPlatform and Config.PlatformMode ~= "Mobile" then
            Config.PlatformMode = "Mobile"
        end
        W.platform.Set((Config.PlatformMode == "Mobile") and "Mobile" or "PC", true)
        UpdateResponsiveScale()
        W.showKb.Set(Config.ShowKeybindsList ~= false, true)
        W.streamer.Set(Config.StreamerMode == true, true)
        if W.specList then W.specList.Set(Config.ShowSpectatorList == true, true) end
        W.hitLog.Set(Config.HitLog == true, true)
        if Theme and Theme.RefreshTopConfigUI then pcall(Theme.RefreshTopConfigUI) end
        if Theme.ApplyLanguage then Theme.ApplyLanguage("EN") end
    end)

    end

    task.defer(function()
        Config.UI_Language = "EN"
        local espTab = AccordionTabs["Player ESP"]
        if espTab then
            espTab.Indicator.Visible = true
            espTab.Title.TextColor3 = Theme.Text
            espTab.Icon.ImageColor3 = Theme.Accent
            espTab.ToggleAccordion(true)
            if espTab.SubButtons["Survivor"] then
                local sBtn = espTab.SubButtons["Survivor"]
                sBtn.TextColor3 = Theme.Text
                if Theme.SetTextWeight then Theme.SetTextWeight(sBtn, "Bold") else sBtn.Font = Enum.Font.GothamBold end
                sBtn.BackgroundTransparency = 0.88
                sBtn.BackgroundColor3 = Theme.Input
            end
            SwitchToPage("Player ESP_Survivor", "Player ESP", "Survivor")
        end
    end)

    WindowObjRef = WindowObj
    WindowObj.Gui = ScreenGui
    WindowObj.MainFrame = MainFrame
    WindowObj.Theme = Theme
    WindowObj.Visible = UIState.Visible
    WindowObj.ToggleKey = Config.MenuToggleKey or Enum.KeyCode.RightControl
    WindowObj.UnlockMouse = true
    WindowObj.ToggleUI = ToggleUI
    WindowObj.SetVisible = function(self, vis)
        ToggleUI(vis)
    end
    WindowObj.RegisterAccent = function(self, obj, prop)
        if Theme and Theme.RegisterAccent then
            Theme.RegisterAccent(obj, prop)
        end
    end
    WindowObj.SetAccent = function(self, col)
        if Theme and Theme.ApplyAccent then
            Theme.ApplyAccent(col)
        end
    end
    WindowObj.SetFont = function(self, fontName)
        if Theme and Theme.ApplyFont then
            Theme.ApplyFont(fontName)
        end
    end
    WindowObj.SyncWidget = function(self, key, val, silent)
        local w = ConfigSys.KeyedWidgets[key]
        if w and w.Set then
            pcall(w.Set, val, silent ~= false)
        end
    end
    ConfigSys.ApplySideEffects = function()
        if typeof(Config.UI_AccentColor) == "Color3" and Theme.ApplyAccent then
            Theme.ApplyAccent(Config.UI_AccentColor)
        end
        if type(Config.UI_Font) == "string" and Theme.ApplyFont then
            Theme.ApplyFont(Config.UI_Font)
        end
        WindowObj.ToggleKey = Config.MenuToggleKey or Enum.KeyCode.RightControl
        if Config.SelectedWorldPreset and ctx.ApplyWorldPreset then
            pcall(ctx.ApplyWorldPreset, Config.SelectedWorldPreset)
        elseif RestoreOriginalLighting then
            pcall(RestoreOriginalLighting)
        end
        if Config.Fullbright and ApplyFullbrightNow then
            pcall(ApplyFullbrightNow)
        end
        if (Config.NoFog or Config.RemoveFog) and ctx.ApplyNoFogNow then
            pcall(ctx.ApplyNoFogNow)
        end
        if ApplyCustomRedStainNow then
            pcall(ApplyCustomRedStainNow)
        end
        if ctx.RefreshWorldCustomLighting then
            pcall(ctx.RefreshWorldCustomLighting)
        elseif ctx.ApplyWorldCustomNow then
            pcall(ctx.ApplyWorldCustomNow)
        end
        _G.__Nexara_AlwaysFastVault = (Config.AlwaysFastVault == true)
        if ctx and ctx.SyncKillerFastVault then pcall(ctx.SyncKillerFastVault) end
        if ctx and ctx.SyncSurvVaultSpeed then pcall(ctx.SyncSurvVaultSpeed) end
        if ctx and ctx.SyncPerfectLanding then pcall(ctx.SyncPerfectLanding) end
        if ctx and ctx.SyncFlowstate then pcall(ctx.SyncFlowstate) end
        if ctx and ctx.SyncConstSpeed then pcall(ctx.SyncConstSpeed) end
        if ctx and ctx.SyncNoTurnSlow then pcall(ctx.SyncNoTurnSlow) end
        if not Config.Surv_QuickRecovery and not Config.Surv_PerfectLanding and ctx and ctx.StopQuickRecovery then
            pcall(ctx.StopQuickRecovery)
        end
        if Config.CustomFOVEnabled then
            pcall(function() workspace.CurrentCamera.FieldOfView = Config.FOV or 80 end)
        end
        if ctx and ctx.SyncCameraStretch then
            pcall(ctx.SyncCameraStretch)
        elseif not Config.StretchedEnabled and ctx and ctx.RestoreCameraStretch then
            pcall(ctx.RestoreCameraStretch)
        elseif Config.StretchedEnabled and ctx and ctx.ApplyCameraStretch then
            pcall(ctx.ApplyCameraStretch)
        end
        if UIState.Touch and not UIState.UserSetPlatform and Config.PlatformMode ~= "Mobile" then
            Config.PlatformMode = "Mobile"
        end
        if UIState.SyncPlatformBtn then
            UIState.SyncPlatformBtn((Config.PlatformMode == "Mobile") and "Mobile" or "PC")
        end
        if Config.PlatformMode == "Mobile" then
            MobileToggleBtn.Visible = true
        else
            MobileToggleBtn.Visible = false
        end
        UpdateResponsiveScale()
        if Theme._syncMobileButtons then pcall(Theme._syncMobileButtons) end
        local kbVis = (Config.ShowKeybindsList ~= false) and (Config.PlatformMode ~= "Mobile")
        if ctx.SetKeybindsVisible then pcall(ctx.SetKeybindsVisible, kbVis) end
        if ctx.SetStreamerMode then pcall(ctx.SetStreamerMode, Config.StreamerMode == true) end
        if ctx.SetSpectatorListVisible then pcall(ctx.SetSpectatorListVisible, Config.ShowSpectatorList == true) end
        if ctx.SetBlurName then pcall(ctx.SetBlurName, Config.AvatarCopy_BlurName == true) end
        if Config.AvatarCopy_Enabled and Config.AvatarCopy_Username and Config.AvatarCopy_Username ~= "" and ctx.CopyAvatarByName then
            pcall(ctx.CopyAvatarByName, Config.AvatarCopy_Username)
        elseif not Config.AvatarCopy_Enabled and _G.Nexara_AvatarManager and _G.Nexara_AvatarManager.ActiveUserId and ctx.ResetAvatar then
            pcall(ctx.ResetAvatar)
        end
        if Theme._refreshPlayerList then pcall(Theme._refreshPlayerList) end
        if ctx.ApplyAntiAfkState then pcall(ctx.ApplyAntiAfkState, Config.AntiAFK == true) end
        if _G.Nexara_VD_HitLogContainer then _G.Nexara_VD_HitLogContainer.Visible = (Config.HitLog == true) end
        if (Config.Tof_Aimbot or Config.Tof_SilentAim) and TofCombat and TofCombat.EnsureHooksActive then
            pcall(TofCombat.EnsureHooksActive)
        end
        if TofCombat and TofCombat.ApplyShootMode then pcall(TofCombat.ApplyShootMode) end
        if TofCombat and TofCombat.SyncFovWithAimbot then pcall(TofCombat.SyncFovWithAimbot, "Init") end
        if (Config.Veil_Aimbot or Config.Veil_SilentAim) and TofCombat and TofCombat.EnsureVeilHooks then
            pcall(TofCombat.EnsureVeilHooks)
        end
        if Config.Butcher_HookSilentAim and TofCombat and TofCombat.EnsureButcherHooks then
            pcall(TofCombat.EnsureButcherHooks)
        elseif TofCombat and TofCombat.HideButcherDrawings then
            pcall(TofCombat.HideButcherDrawings)
        end
        local ap = AutoParry or _G.AutoParry or (getgenv and getgenv().AutoParry) or _G.Nexara_VD_AutoParry
        if ap and ap.UpdateCircle then ap.LastCircleUpdateClock = nil; pcall(ap.UpdateCircle) end
        if PumpkinAuras and Config.Color_PumpkinAura then
            for _, hl in pairs(PumpkinAuras) do
                pcall(function() hl.FillColor = Config.Color_PumpkinAura; hl.OutlineColor = Config.Color_PumpkinAura end)
            end
        end
        if ctx.UpdateKeybindsHUD then pcall(ctx.UpdateKeybindsHUD) end
    end
    task.defer(ConfigSys.ApplySideEffects)
    WindowObj.Unload = function(self)
        if _G.Nexara_CustomUI_Cleanup then
            pcall(_G.Nexara_CustomUI_Cleanup)
        end
    end

    do
        local origApplySideEffects = ConfigSys.ApplySideEffects
        ConfigSys.ApplySideEffects = function(...)
            if origApplySideEffects then origApplySideEffects(...) end
            if Theme._syncMobileButtons then Theme._syncMobileButtons() end
        end
        task.defer(function()
            if Theme._syncMobileButtons then Theme._syncMobileButtons() end
        end)
    end

    if Config.MinimizeUIOnStart then
        MainFrame.Visible = false
        UIState.Visible = false
        WindowObj.Visible = false
        if UIState.Touch or Config.PlatformMode == "Mobile" then
            MobileToggleBtn.Visible = true
        end
    else
        UpdateResponsiveScale()
        task.defer(function()
            UpdateResponsiveScale()
            local openTargetPos = Theme._clampMainPos(UIState.SavedPos or UDim2.new(0.5, 0, 0.5, 0), UIState.BaseScale or 1.0)
            UIState.SavedPos = openTargetPos
            local openStartPos = UDim2.new(openTargetPos.X.Scale, openTargetPos.X.Offset, openTargetPos.Y.Scale, openTargetPos.Y.Offset + 18)
            MainFrame.Position = openStartPos
            MainScale.Scale = (UIState.BaseScale or 1.0) * 0.90
            if Theme._mainIsCanvas then MainFrame.GroupTransparency = 1 end
            MainFrame.Visible = true

            local initProps = Theme._mainIsCanvas and { Position = openTargetPos, GroupTransparency = 0 } or { Position = openTargetPos }
            TweenService:Create(MainFrame, TweenInfo.new(0.26, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), initProps):Play()
            TweenService:Create(MainScale, TweenInfo.new(0.26, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Scale = UIState.BaseScale or 1.0
            }):Play()
            task.delay(0.28, function()
                if UIState.Visible and not UIState.Animating then
                    MainScale.Scale = UIState.BaseScale or 1.0
                    Theme._refreshScaledLayouts()
                end
            end)
        end)
    end

    _G.Nexara_CustomUI_Cleanup = function()
        if ConfigSys and ConfigSys.FlushAutoSave then pcall(ConfigSys.FlushAutoSave) end
        if ctx.Bit.Destroy then pcall(ctx.Bit.Destroy) end
        _G.Nexara_IsCapturingKeybind = false
        for _, conn in ipairs(UI_Connections) do
            pcall(function() conn:Disconnect() end)
        end
        table.clear(UI_Connections)
        if _G._Nexara_UI_InputConns then
            for _, conn in ipairs(_G._Nexara_UI_InputConns) do
                pcall(function() conn:Disconnect() end)
            end
            table.clear(_G._Nexara_UI_InputConns)
        end
        pcall(function() ScreenGui:Destroy() end)
    end
    task.defer(function()
        if ctx.Bit.SetVisible then pcall(ctx.Bit.SetVisible, UIState.Visible) end
    end)
    _G.Nexara_CurrentWindow = WindowObj
    ctx.Window = WindowObj

    return WindowObj
end

local varargs = ...
if type(varargs) == "table" and (varargs.Config or varargs.Window) then
    return CreateNexaraCustomUI(varargs)
end

return CreateNexaraCustomUI({ Config = _G.Nexara_Config or (getgenv and getgenv().Config) or {} })
