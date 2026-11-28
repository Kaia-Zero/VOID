-- ตัวอย่างการใช้งานไลบรารี (มีแท็บ Dashboard + ป้าย LIVE และไอคอนครบทุกแท็บ)
local BitUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Kaia-Zero/VOID/refs/heads/main/Library/VOIDGUI_Library.lua"))()
-- หรือโหลดจากไฟล์ในเครื่อง:
-- local BitUI = loadstring(readfile("128bitUI_Library.lua"))()

local Window = BitUI:CreateWindow({
    Title = "My Hub",
    SubTitle = "Powered by 128bit UI",
    Size = UDim2.new(0, 720, 0, 485),
    ToggleKey = Enum.KeyCode.RightControl
})

Window:AddNavHeader("MODULES", 1)

-- แท็บ Dashboard พร้อมป้าย LIVE (ไอคอนกราฟชีพจร)
local DashTab = Window:CreateTab({
    Title = "Dashboard",
    IconId = BitUI.Icons.Dashboard,
    BadgeText = "LIVE",
    LayoutOrder = 2
})
Window:CreateDualColumnDashboard(DashTab)

-- แท็บตัวอย่าง (ไอคอนเป้า)
local MainTab = Window:CreateTab({ Title = "Components", IconId = BitUI.Icons.Combat, LayoutOrder = 3 })
local Left = MainTab:CreateGroupBox("Left", "CONTROLS", "UI", BitUI.Icons.Settings)
Left:AddToggle("Toggle", "คำอธิบาย", true, function(v) print("Toggle:", v) end)
Left:AddSlider("Slider", 0, 100, 50, "%", function(v) print("Slider:", v) end)
Left:AddDropdown("Dropdown", {"A", "B", "C"}, "A", function(v) print("Dropdown:", v) end)
Left:AddInput("Input", "พิมพ์ที่นี่...", "", function(v) print("Input:", v) end)

local Right = MainTab:CreateGroupBox("Right", "ACTIONS", "BTN", BitUI.Icons.Bell)
Right:AddActionRow("แจ้งเตือน", "ทดสอบ", BitUI.Icons.Bell, function()
    BitUI:Notify({ Title = "HELLO", Content = "ข้อความแจ้งเตือน", Duration = 3 })
end)
Right:AddColorPickerRow("สี", Color3.fromRGB(235, 55, 75), function(c) print(c) end)
Right:AddModeSelector("โหมด", {"A", "B"}, "A", function(m) print(m) end)

-- แท็บเพิ่มเติม (ไอคอนตา และ ไอคอนโลก)
local ViewTab = Window:CreateTab({ Title = "Display", IconId = BitUI.Icons.Visuals, LayoutOrder = 4 })
local WorldTab = Window:CreateTab({ Title = "World", IconId = BitUI.Icons.Teleport, LayoutOrder = 5 })

Window:AddNavHeader("PREFERENCES", 6)
local Settings = Window:CreateTab({ Title = "System & Theme", IconId = BitUI.Icons.Settings, LayoutOrder = 7 })
Window:CreateDualColumnSettings(Settings)
