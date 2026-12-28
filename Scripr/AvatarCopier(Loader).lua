--[[ สร้างโดย Kaia]]

repeat task.wait() until game:IsLoaded()

if getgenv().__VoidLoading and (os.clock() - (getgenv().__VoidLoadingTime or 0)) < 6 then
    return
end
getgenv().__VoidLoading = true
getgenv().__VoidLoadingTime = os.clock()

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- สร้างโฟลเดอร์หลักใน Workspace ของ Executor (ไม่ใช่ game.Workspace)
local AVATAR_COPIER_ROOT = "AvatarCopier"
local function ensureAvatarCopierRoot()
    if type(makefolder) ~= "function" then return false end

    if type(isfolder) == "function" then
        local okExists, exists = pcall(isfolder, AVATAR_COPIER_ROOT)
        if okExists and exists then return true end
    end

    local okMake = pcall(makefolder, AVATAR_COPIER_ROOT)
    if okMake then return true end

    if type(isfolder) == "function" then
        local okCheck, exists = pcall(isfolder, AVATAR_COPIER_ROOT)
        return okCheck and exists == true
    end
    return false
end

if not ensureAvatarCopierRoot() then
    warn("AvatarCopier: Executor ไม่สามารถสร้างโฟลเดอร์ Workspace ได้")
end

local CONFIG = {
    CHARACTER_TIMEOUT = 9, -- วินาทีที่รอตัวละคร + Humanoid ก่อนถือว่าไม่พบ

    -- URL สำรองสำหรับแมพที่ไม่มีรายการเฉพาะใน GAME_MAP
    RIG_URLS = {
        R6 = "https://nova-8mbf.onrender.com/raw/Universal_R6_.lua",
        R15 = "https://nova-8mbf.onrender.com/raw/Universal_R15_Fix.lua",
    },
}

-- กำหนด URL แยกตาม Rig ของแต่ละแมพได้
-- ถ้าไม่มี URL ของ Rig นั้น จะใช้ URL สำรองจาก CONFIG.RIG_URLS
local GAME_MAP = {
    [6945584306] = {
        R6 = "https://raw.githubusercontent.com/Kaia-Zero/VOID/refs/heads/main/Scripr/Azl--AvatarCopier.lua",
        R15 = "",
    },

    [6739698191] = {
        R6 = "https://raw.githubusercontent.com/Kaia-Zero/VOID/refs/heads/main/Scripr/AvatarCopier_VD.lua",
        R15 = "",
    },

    [10547850515] = {
        R6 = "https://raw.githubusercontent.com/Kaia-Zero/VOID/refs/heads/main/Scripr/Azl--AvatarCopier.lua",
        R15 = "",
    },
}

-- ตรวจ RigType ของตัวละครที่กำลังใช้งาน
local function getRigName()
    local deadline = os.clock() + CONFIG.CHARACTER_TIMEOUT
    local char = LocalPlayer.Character

    while not char and os.clock() < deadline do
        task.wait(0.1)
        char = LocalPlayer.Character
    end
    if not char then
        return nil, "ไม่พบตัวละคร"
    end

    local humanoid = char:FindFirstChildOfClass("Humanoid")
    while not humanoid and os.clock() < deadline do
        task.wait(0.1)
        humanoid = char:FindFirstChildOfClass("Humanoid")
    end
    if not humanoid then
        return nil, "ไม่พบ Humanoid"
    end

    local rigType = humanoid.RigType
    if rigType == Enum.HumanoidRigType.R6 then
        return "R6"
    elseif rigType == Enum.HumanoidRigType.R15 then
        return "R15"
    end

    return nil, "ไม่รองรับ RigType: " .. tostring(rigType)
end

local rigName, rigReason = getRigName()
if not rigName then
    getgenv().__VoidLoading = nil
    return warn("ไม่รันสคริปต์: " .. tostring(rigReason))
end

local mapConfig = GAME_MAP[game.GameId] or GAME_MAP[game.PlaceId]
local targetUrl

local function validUrl(url)
    return type(url) == "string" and url ~= ""
end

if type(mapConfig) == "table" then
    -- ใช้ URL ของแมพและ Rig ก่อน ถ้าไม่มีจึง fallback ไปยัง URL กลาง
    if validUrl(mapConfig[rigName]) then
        targetUrl = mapConfig[rigName]
    else
        targetUrl = CONFIG.RIG_URLS[rigName]
    end
elseif validUrl(mapConfig) then
    -- รองรับรูปแบบรายการเก่า โดยใช้ URL เดิมกับทุก Rig
    targetUrl = mapConfig
else
    targetUrl = CONFIG.RIG_URLS[rigName]
end

if not targetUrl or targetUrl == "" then
    getgenv().__VoidLoading = nil
    return warn("ไม่พบ URL สำหรับ " .. rigName)
end

-- ป้องกันแคชของปลายทาง
local function bypassCache(url)
    local separator = url:find("?") and "&" or "?"
    return url .. separator .. "t=" .. os.time() .. math.random(100, 999)
end

task.wait(math.random(200, 800) / 1000)

local ok, src = pcall(function()
    return game:HttpGet(bypassCache(targetUrl), true)
end)

if not ok or not src or #src == 0 or src:sub(1, 1) == "<" then
    task.wait(math.random(100, 300) / 1000)
    ok, src = pcall(function()
        return game:HttpGet(bypassCache(targetUrl))
    end)
end

if not ok or not src or #src == 0 or src:sub(1, 1) == "<" then
    task.wait(math.random(100, 300) / 1000)
    ok, src = pcall(function()
        return game:HttpGet(targetUrl)
    end)
end

getgenv().__VoidLoading = nil

if ok and src and #src > 0 and src:sub(1, 1) ~= "<" then
    task.wait(math.random(100, 400) / 1000)
    local fn, err = loadstring(src)
    if fn then
        task.spawn(function()
            local runOk, runErr = pcall(fn)
            if not runOk then
                warn("สคริปต์หลัก Error: " .. tostring(runErr))
            end
        end)
    else
        warn("แปลงโค้ดล้มเหลว: ", err)
    end
else
    warn("ดาวน์โหลดล้มเหลว หรือลิงก์ผิด!")
end
