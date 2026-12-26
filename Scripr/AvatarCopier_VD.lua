local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")

local activeToken = 0
local baselineSnapshot = nil
local snapshotCharacter = nil
local activeUserId = nil
local activeUserName = ""
local activeDescription = nil
local respawnLoadBusy = false

local systemState = { guiDestroyed = false }
local isBypassActive = false

-- ==========================================
-- RE-EXECUTION GUARD
-- รันสคริปต์ซ้ำ: ยกเลิกอินสแตนซ์เก่าก่อน (connections + hook state)
-- ไม่งั้นอินสแตนซ์เก่ายัง apply ชุดซ้อนตอนรีสปอว์น และ hook เก่าจะบล็อก Scale ค้างตลอด
-- ==========================================
local genv = (getgenv and getgenv()) or _G
local connections = {}
local function track(conn)
    connections[#connections + 1] = conn
    return conn
end

if genv.__AvatarCopierCleanup then pcall(genv.__AvatarCopierCleanup) end
genv.__AvatarCopierCleanup = function()
    systemState.guiDestroyed = true
    isBypassActive = false
    activeToken += 1
    for _, conn in ipairs(connections) do pcall(function() conn:Disconnect() end) end
    table.clear(connections)
end
-- hook ตัวเดียวถามสถานะจากอินสแตนซ์ล่าสุดผ่านฟังก์ชันนี้
genv.__AvatarCopierBypassCheck = function() return isBypassActive end

-- ==========================================
-- BYPASS HOOK (Anti-Reset Scale) - ติดตั้งครั้งเดียวต่อเซสชัน
-- ==========================================
local SCALE_KEYS = {
    HeightScale = true, WidthScale = true, DepthScale = true, HeadScale = true,
    BodyTypeScale = true, ProportionScale = true, BodyProportionScale = true,
}
pcall(function()
    if genv.__AvatarCopierHookInstalled then return end
    if not (hookmetamethod and checkcaller) then return end
    local oldNewIndex
    oldNewIndex = hookmetamethod(game, "__newindex", function(self, key, value)
        -- เช็ก key ก่อน เพื่อไม่ให้ทุกการเขียน property ในเกมต้องผ่าน IsA/checkcaller
        if SCALE_KEYS[key] then
            local isActive = genv.__AvatarCopierBypassCheck
            if isActive and isActive() and not checkcaller() and typeof(self) == "Instance" and self:IsA("Humanoid") then
                return
            end
        end
        return oldNewIndex(self, key, value)
    end)
    genv.__AvatarCopierHookInstalled = true
end)

-- ==========================================
-- SAVE / LOAD PERSISTENCE
-- ==========================================
local ROOT_FOLDER = "AvatarCopier"
local SAVE_FOLDER = ROOT_FOLDER .. "/AvatarCopier (VD)"
-- เก็บ path เดิมไว้สำหรับอ่านข้อมูลเก่าที่บันทึกก่อนย้ายเข้าโฟลเดอร์หลัก
local OLD_SAVE_FOLDER = "AvatarCopier (VD)"
local LEGACY_FILE = SAVE_FOLDER .. "/saved_avatar.txt"
local OLD_LEGACY_FILE = OLD_SAVE_FOLDER .. "/saved_avatar.txt"
local SLOT_COUNT = 10
local SETTINGS_FILE = SAVE_FOLDER .. "/autoload_settings.json"
local OLD_SETTINGS_FILE = OLD_SAVE_FOLDER .. "/autoload_settings.json"
local autoLoadEnabled = false
local autoLoadSlot = 1
local ensureSaveFolder

local function loadAutoLoadSettings()
    -- สร้างโฟลเดอร์แม่และโฟลเดอร์ของสคริปต์เอง แม้รันไฟล์นี้โดยไม่ผ่าน Loader
    ensureSaveFolder()
    if not readfile or not isfile then return end
    local settingsPath = SETTINGS_FILE
    local okExists, exists = pcall(isfile, settingsPath)
    if not (okExists and exists) then
        settingsPath = OLD_SETTINGS_FILE
        okExists, exists = pcall(isfile, settingsPath)
    end
    if not okExists or not exists then return end
    local okRead, content = pcall(readfile, settingsPath)
    if not okRead or type(content) ~= "string" then return end
    local okDecode, data = pcall(function() return HttpService:JSONDecode(content) end)
    if okDecode and type(data) == "table" then
        autoLoadEnabled = data.enabled == true
        local slot = tonumber(data.slot)
        if slot and slot >= 1 and slot <= SLOT_COUNT then autoLoadSlot = math.floor(slot) end
    end
end

local function saveAutoLoadSettings()
    if not writefile then return false end
    ensureSaveFolder()
    local okEncode, content = pcall(function()
        return HttpService:JSONEncode({ version = 1, enabled = autoLoadEnabled, slot = autoLoadSlot })
    end)
    if not okEncode then return false end
    return pcall(writefile, SETTINGS_FILE, content)
end

local function slotFile(slot) return SAVE_FOLDER .. "/slot_" .. tostring(slot or 1) .. ".txt" end
-- path to read for a slot (the old single-save file still counts as slot 1)
local function slotReadPath(slot)
    slot = slot or 1
    if isfile then
        local currentPath = slotFile(slot)
        local okMain, has = pcall(isfile, currentPath)
        if okMain and has then return currentPath end

        -- อ่าน Slot จากตำแหน่งเดิมได้ด้วย เพื่อไม่ให้ข้อมูลเก่าหายหลังย้ายโฟลเดอร์
        local oldSlotPath = OLD_SAVE_FOLDER .. "/slot_" .. tostring(slot) .. ".txt"
        local okOldSlot, hasOldSlot = pcall(isfile, oldSlotPath)
        if okOldSlot and hasOldSlot then return oldSlotPath end

        if slot == 1 then
            local okLegacy, hasLegacy = pcall(isfile, LEGACY_FILE)
            if okLegacy and hasLegacy then return LEGACY_FILE end
            local okOldLegacy, hasOldLegacy = pcall(isfile, OLD_LEGACY_FILE)
            if okOldLegacy and hasOldLegacy then return OLD_LEGACY_FILE end
        end
    end
    return nil
end
local function slotHasData(slot) return slotReadPath(slot) ~= nil end

ensureSaveFolder = function()
    if type(makefolder) ~= "function" then return false end

    local function ensureFolder(path)
        if type(isfolder) == "function" then
            local okExists, exists = pcall(isfolder, path)
            if okExists and exists then return true end
        end

        local okMake = pcall(makefolder, path)
        if okMake then return true end

        -- บาง Executor แจ้ง error เมื่อโฟลเดอร์มีอยู่แล้ว จึงตรวจซ้ำก่อนถือว่าล้มเหลว
        if type(isfolder) == "function" then
            local okCheck, exists = pcall(isfolder, path)
            if okCheck and exists then return true end
        end
        return false
    end

    if not ensureFolder(ROOT_FOLDER) then return false end
    return ensureFolder(SAVE_FOLDER)
end

loadAutoLoadSettings()

-- HumanoidDescription fields ที่เป็น ID/ค่ารูปลักษณ์
-- บันทึกเป็นข้อมูลของชุด ณ เวลาที่กด SAVE เพื่อไม่ให้โหลด Avatar ใหม่ภายหลัง
local DESCRIPTION_FIELDS = {
    "BackAccessory", "BodyTypeScale", "DepthScale", "Face", "FaceAccessory",
    "FrontAccessory", "GraphicTShirt", "HairAccessory", "HatAccessory",
    "EyebrowAccessory", "EyelashAccessory", "Head", "HeadColor",
    "TorsoColor", "LeftArmColor", "RightArmColor", "LeftLegColor", "RightLegColor",
    "HeadScale", "HeightScale", "BodyProportionScale", "LeftArm", "LeftLeg", "NeckAccessory",
    "Pants", "ProportionScale", "RightArm", "RightLeg", "Shirt", "ShouldersAccessory",
    "Torso", "WaistAccessory", "WidthScale", "ClimbAnimation", "FallAnimation",
    "IdleAnimation", "JumpAnimation", "RunAnimation", "SwimAnimation", "WalkAnimation"
}

local COLOR_FIELDS = { HeadColor = true, TorsoColor = true, LeftArmColor = true,
    RightArmColor = true, LeftLegColor = true, RightLegColor = true }

local function serializeDescription(desc)
    if not desc then return nil end
    local data = {}
    for _, prop in ipairs(DESCRIPTION_FIELDS) do
        local ok, value = pcall(function() return desc[prop] end)
        if ok and value ~= nil then
            if COLOR_FIELDS[prop] and typeof(value) == "Color3" then
                data[prop] = { r = value.R, g = value.G, b = value.B }
            elseif typeof(value) == "string" or typeof(value) == "number" then
                data[prop] = value
            end
        end
    end
    -- Layered / modern hair is not stored in HairAccessory/HatAccessory; it only exists in the accessory list.
    -- Without saving it, hair disappears after LOAD.
    local okAcc, accList = pcall(function() return desc:GetAccessories(true) end)
    if okAcc and type(accList) == "table" then
        local out = {}
        for _, a in ipairs(accList) do
            local rec = {
                AssetId = tostring(a.AssetId or ""),
                AccessoryType = (typeof(a.AccessoryType) == "EnumItem") and a.AccessoryType.Name or tostring(a.AccessoryType),
                IsLayered = a.IsLayered == true,
            }
            if type(a.Order) == "number" then rec.Order = a.Order end
            if type(a.Puffiness) == "number" then rec.Puffiness = a.Puffiness end
            for _, key in ipairs({ "Position", "Rotation", "Scale" }) do
                local v = a[key]
                if typeof(v) == "Vector3" then rec[key] = { v.X, v.Y, v.Z } end
            end
            table.insert(out, rec)
        end
        if #out > 0 then data.__accessories = out end
    end
    return data
end

local function deserializeDescription(data)
    if type(data) ~= "table" then return nil end
    local desc = Instance.new("HumanoidDescription")
    local appliedCount = 0
    for _, prop in ipairs(DESCRIPTION_FIELDS) do
        local value = data[prop]
        if value ~= nil then
            local ok = pcall(function()
                if COLOR_FIELDS[prop] and type(value) == "table" then
                    desc[prop] = Color3.new(tonumber(value.r) or 0, tonumber(value.g) or 0, tonumber(value.b) or 0)
                else
                    desc[prop] = value
                end
            end)
            if ok then appliedCount += 1 end
        end
    end
    if type(data.__accessories) == "table" then
        local list = {}
        for _, rec in ipairs(data.__accessories) do
            local assetId = tonumber(rec.AssetId)
            local okType, accType = pcall(function() return Enum.AccessoryType[rec.AccessoryType] end)
            if assetId and assetId > 0 and okType and accType then
                local item = { AssetId = assetId, AccessoryType = accType, IsLayered = rec.IsLayered == true }
                if tonumber(rec.Order) then item.Order = tonumber(rec.Order) end
                if tonumber(rec.Puffiness) then item.Puffiness = tonumber(rec.Puffiness) end
                for _, key in ipairs({ "Position", "Rotation", "Scale" }) do
                    local v = rec[key]
                    if type(v) == "table" and tonumber(v[1]) and tonumber(v[2]) and tonumber(v[3]) then
                        item[key] = Vector3.new(tonumber(v[1]), tonumber(v[2]), tonumber(v[3]))
                    end
                end
                table.insert(list, item)
            end
        end
        if #list > 0 then
            local okSet = pcall(function() desc:SetAccessories(list, true) end)
            if okSet then appliedCount += 1 end
        end
    end
    if appliedCount == 0 then
        desc:Destroy()
        return nil
    end
    return desc
end

local function saveAvatarData(userId, name, desc, slot, label)
    if not writefile then return false, "Executor ไม่รองรับการบันทึก" end
    ensureSaveFolder()
    local serialized = serializeDescription(desc)
    if type(serialized) ~= "table" or next(serialized) == nil then
        return false, "ไม่พบข้อมูล Item ID ที่จะบันทึก"
    end
    local payload = {
        version = 2,
        userId = userId,
        name = tostring(name or ""):gsub("\n", " "),
        label = (tostring(label or ""):gsub("[\r\n]", " ")):sub(1, 40),
        savedAt = os.time(),
        description = serialized
    }
    local encodedOk, content = pcall(function() return HttpService:JSONEncode(payload) end)
    if not encodedOk then return false, "แปลงข้อมูล Avatar ไม่สำเร็จ" end
    local ok, err = pcall(writefile, slotFile(slot or 1), content)
    if ok then return true end
    return false, tostring(err)
end

local function loadAvatarData(slot)
    if not readfile or not isfile then return nil end
    local path = slotReadPath(slot)
    if not path then return nil end
    local ok, content = pcall(readfile, path)
    if not ok or not content then return nil end

    -- รูปแบบใหม่: JSON ที่มี Item ID ของชุดที่บันทึกไว้
    if content:sub(1, 1) == "{" then
        local decodedOk, payload = pcall(function() return HttpService:JSONDecode(content) end)
        if decodedOk and type(payload) == "table" and tonumber(payload.userId) and tonumber(payload.userId) > 0 then
            payload.userId = tonumber(payload.userId)
            if tonumber(payload.version) == 2 and type(payload.description) ~= "table" then
                return nil
            end
            return payload
        end
    end

    -- รองรับไฟล์รูปแบบเก่าที่เก็บแค่ userId/name
    local userId = tonumber(content:match("userId=(%d+)"))
    if not userId then return nil end
    local name = content:match("name=([^\n]*)") or ""
    return { userId = userId, name = name }
end

-- ==========================================
-- DESCRIPTION CACHE
-- ==========================================
local descriptionCache = {}
local nameCache = {}   -- userId -> ชื่อ (กันเรียกเครือข่ายซ้ำ)

local function getCachedDescription(userId)
    if not userId then return nil end
    local cached = descriptionCache[userId]
    if cached then
        local ok = pcall(function() return cached.HeadColor end)
        if ok then return cached end
        descriptionCache[userId] = nil
    end
    local ok, desc = pcall(function() return Players:GetHumanoidDescriptionFromUserId(userId) end)
    if ok and desc then
        descriptionCache[userId] = desc
        return desc
    end
    return nil
end

local function preloadDescription(userId)
    if not userId or descriptionCache[userId] then return end
    task.spawn(function() getCachedDescription(userId) end)
end

-- ==========================================
-- HELPERS
-- ==========================================
local function trimName(s)
    local trimmed = tostring(s or ""):gsub("^%s+", ""):gsub("%s+$", "")
    return trimmed
end

local function extractWeldMeta(acc)
    local handle = acc and acc:FindFirstChild("Handle")
    if not handle then return nil end
    local weld = handle:FindFirstChildOfClass("Weld")
    if weld and weld.Part0 and weld.Part1 then
        return { part0Name = weld.Part0.Name, part1Name = weld.Part1.Name, c0 = weld.C0, c1 = weld.C1 }
    end
    return nil
end

local function cloneSanitizedAccessory(source)
    local clone = source:Clone()
    if not clone then return nil end   -- Archivable=false
    for _, obj in ipairs(clone:GetDescendants()) do
        if obj:IsA("LuaSourceContainer") then pcall(function() obj:Destroy() end)
        elseif obj:IsA("BasePart") then
            obj.CanCollide = false; obj.Massless = true; obj.Anchored = false; obj.CanTouch = false; obj.CanQuery = false
        end
    end
    return clone
end

local function attachAccessory(acc, meta, char)
    if not acc then return end
    local handle = acc:FindFirstChild("Handle")
    if handle then
        for _, obj in ipairs(handle:GetChildren()) do
            if obj:IsA("Weld") or obj:IsA("Motor6D") then obj:Destroy() end
        end
    end
    acc.Parent = char
    if not handle or not handle:IsA("BasePart") then return end
    local attached = false
    if meta then
        local targetName = (meta.part0Name == "Handle" and meta.part1Name) or (meta.part1Name == "Handle" and meta.part0Name) or nil
        local target = targetName and char:FindFirstChild(targetName)
        if target and target:IsA("BasePart") then
            local weld = Instance.new("Weld")
            weld.Name = "AccessoryWeld"
            if meta.part0Name == "Handle" then
                handle.CFrame = target.CFrame * meta.c1 * meta.c0:Inverse()
                weld.Part0 = handle; weld.Part1 = target
            else
                handle.CFrame = target.CFrame * meta.c0 * meta.c1:Inverse()
                weld.Part0 = target; weld.Part1 = handle
            end
            weld.C0 = meta.c0; weld.C1 = meta.c1; weld.Parent = handle; attached = true
        end
    end
    if not attached then
        for _, attachment in ipairs(handle:GetChildren()) do
            if attachment:IsA("Attachment") then
                for _, target in ipairs(char:GetDescendants()) do
                    if target:IsA("Attachment") and target.Name == attachment.Name and target.Parent and target.Parent:IsA("BasePart") and not target:IsDescendantOf(acc) then
                        handle.CFrame = target.Parent.CFrame * target.CFrame * attachment.CFrame:Inverse()
                        local weld = Instance.new("Weld")
                        weld.Name = "AccessoryWeld"; weld.Part0 = handle; weld.Part1 = target.Parent
                        weld.C0 = attachment.CFrame; weld.C1 = target.CFrame; weld.Parent = handle
                        return
                    end
                end
            end
        end
    end
end

local function captureSnapshot(char)
    local snap = { bodyColors = nil, shirts = {}, pants = {}, shirtGraphics = {}, partColors = {}, characterMeshes = {}, headItems = {}, accessories = {}, humanoidScales = {}, meshes = {}, attachments = {} }
    
    local r15Parts = {"Head", "UpperTorso", "LowerTorso", "LeftUpperArm", "LeftLowerArm", "LeftHand", "RightUpperArm", "RightLowerArm", "RightHand", "LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot"}
    for _, partName in ipairs(r15Parts) do
        local part = char:FindFirstChild(partName)
        if part and part:IsA("MeshPart") then
            snap.meshes[partName] = { MeshId = part.MeshId, TextureID = part.TextureID, Size = part.Size }
            snap.attachments[partName] = {}
            for _, att in ipairs(part:GetChildren()) do
                if att:IsA("Attachment") then
                    snap.attachments[partName][att.Name] = att.CFrame
                end
            end
        end
    end

    for _, obj in ipairs(char:GetChildren()) do
        if obj:IsA("BodyColors") then snap.bodyColors = obj:Clone()
        elseif obj:IsA("Shirt") then table.insert(snap.shirts, obj:Clone())
        elseif obj:IsA("Pants") then table.insert(snap.pants, obj:Clone())
        elseif obj:IsA("ShirtGraphic") then table.insert(snap.shirtGraphics, obj:Clone())
        elseif obj:IsA("CharacterMesh") then table.insert(snap.characterMeshes, obj:Clone())
        elseif obj:IsA("Accessory") then table.insert(snap.accessories, { object = cloneSanitizedAccessory(obj), weld = extractWeldMeta(obj) }) end
    end
    for _, part in ipairs(char:GetChildren()) do
        if part:IsA("BasePart") then snap.partColors[part.Name] = part.Color end
    end
    local head = char:FindFirstChild("Head")
    if head then
        for _, obj in ipairs(head:GetChildren()) do
            if obj:IsA("Decal") or obj:IsA("SpecialMesh") or obj:IsA("BlockMesh") or obj:IsA("CylinderMesh") then table.insert(snap.headItems, obj:Clone()) end
        end
    end
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if humanoid then
        local scaleProps = { "HeightScale", "WidthScale", "DepthScale", "HeadScale", "BodyTypeScale", "ProportionScale", "BodyProportionScale" }
        for _, prop in ipairs(scaleProps) do
            local ok, val = pcall(function() return humanoid[prop] end)
            if ok and val ~= nil then snap.humanoidScales[prop] = val end
        end
    end
    return snap
end

local function clearAppearanceFromChar(char)
    for _, obj in ipairs(char:GetChildren()) do
        if obj:IsA("Accessory") or obj:IsA("CharacterMesh") or obj:IsA("Shirt") or obj:IsA("Pants") or obj:IsA("ShirtGraphic") or obj:IsA("BodyColors") then obj:Destroy() end
    end
    local head = char:FindFirstChild("Head")
    if head then
        for _, obj in ipairs(head:GetChildren()) do
            if obj:IsA("Decal") or obj:IsA("SpecialMesh") or obj:IsA("BlockMesh") or obj:IsA("CylinderMesh") then obj:Destroy() end
        end
    end
end

local function applyBodyColorsToParts(bodyColors, char)
    if not bodyColors then return end
    local colorMap = {
        Head = bodyColors.HeadColor3, Torso = bodyColors.TorsoColor3,
        ["Left Arm"] = bodyColors.LeftArmColor3, ["Right Arm"] = bodyColors.RightArmColor3,
        ["Left Leg"] = bodyColors.LeftLegColor3, ["Right Leg"] = bodyColors.RightLegColor3,
        UpperTorso = bodyColors.TorsoColor3, LowerTorso = bodyColors.TorsoColor3,
        LeftUpperArm = bodyColors.LeftArmColor3, LeftLowerArm = bodyColors.LeftArmColor3, LeftHand = bodyColors.LeftArmColor3,
        RightUpperArm = bodyColors.RightArmColor3, RightLowerArm = bodyColors.RightArmColor3, RightHand = bodyColors.RightArmColor3,
        LeftUpperLeg = bodyColors.LeftLegColor3, LeftLowerLeg = bodyColors.LeftLegColor3, LeftFoot = bodyColors.LeftLegColor3,
        RightUpperLeg = bodyColors.RightLegColor3, RightLowerLeg = bodyColors.RightLegColor3, RightFoot = bodyColors.RightLegColor3
    }
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") and colorMap[part.Name] then part.Color = colorMap[part.Name] end
    end
end

local function applySnapshotToChar(snap, char)
    if not snap or not char then return end
    isBypassActive = false
    task.wait(0.05)
    clearAppearanceFromChar(char)
    
    for partName, data in pairs(snap.meshes or {}) do
        local part = char:FindFirstChild(partName)
        if part and part:IsA("MeshPart") then
            pcall(function()
                part.MeshId = data.MeshId
                part.TextureID = data.TextureID
                part.Size = data.Size
                for attName, attCFrame in pairs(snap.attachments[partName] or {}) do
                    local att = part:FindFirstChild(attName)
                    if att then att.CFrame = attCFrame end
                end
            end)
        end
    end

    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if humanoid and snap.humanoidScales then
        for prop, val in pairs(snap.humanoidScales) do pcall(function() humanoid[prop] = val end) end
    end
    if snap.bodyColors then
        local bodyColors = snap.bodyColors:Clone()
        bodyColors.Parent = char
        applyBodyColorsToParts(bodyColors, char)
    end
    for name, color in pairs(snap.partColors) do
        local part = char:FindFirstChild(name)
        if part and part:IsA("BasePart") then part.Color = color end
    end
    for _, obj in ipairs(snap.shirts) do obj:Clone().Parent = char end
    for _, obj in ipairs(snap.pants) do obj:Clone().Parent = char end
    for _, obj in ipairs(snap.shirtGraphics) do obj:Clone().Parent = char end
    for _, obj in ipairs(snap.characterMeshes) do obj:Clone().Parent = char end
    local head = char:FindFirstChild("Head")
    if head then for _, obj in ipairs(snap.headItems) do obj:Clone().Parent = head end end
    for _, item in ipairs(snap.accessories) do
        if item.object then attachAccessory(item.object:Clone(), item.weld, char) end
    end
end

-- ==========================================
-- 🔥 APPLY MODEL (Copy MeshId + Attachments)
-- ==========================================
local function applyModelAppearanceToChar(sourceModel, char)
    if not sourceModel or not char then return false end
    clearAppearanceFromChar(char)

    local r15Parts = {"Head", "UpperTorso", "LowerTorso", "LeftUpperArm", "LeftLowerArm", "LeftHand", "RightUpperArm", "RightLowerArm", "RightHand", "LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot"}
    for _, partName in ipairs(r15Parts) do
        local srcPart = sourceModel:FindFirstChild(partName)
        local destPart = char:FindFirstChild(partName)
        if srcPart and destPart and srcPart:IsA("BasePart") and destPart:IsA("BasePart") then
            if srcPart:IsA("MeshPart") and destPart:IsA("MeshPart") then
                pcall(function()
                    destPart.MeshId = srcPart.MeshId
                    destPart.TextureID = srcPart.TextureID
                    destPart.Size = srcPart.Size
                    -- 🔧 ก๊อปปี้ Attachment เพื่อไม่ให้กระดูกหลุด (แก้บั๊กตัวล่องหน)
                    for _, srcAtt in ipairs(srcPart:GetChildren()) do
                        if srcAtt:IsA("Attachment") then
                            local destAtt = destPart:FindFirstChild(srcAtt.Name)
                            if destAtt then
                                destAtt.CFrame = srcAtt.CFrame
                            else
                                srcAtt:Clone().Parent = destPart
                            end
                        end
                    end
                end)
            end
        end
    end

    local sourceBodyColors = sourceModel:FindFirstChildOfClass("BodyColors")
    if sourceBodyColors then
        local bodyColors = sourceBodyColors:Clone()
        bodyColors.Parent = char
        applyBodyColorsToParts(bodyColors, char)
    end
    for _, obj in ipairs(sourceModel:GetChildren()) do
        if obj:IsA("Shirt") or obj:IsA("Pants") or obj:IsA("ShirtGraphic") or obj:IsA("CharacterMesh") then obj:Clone().Parent = char end
    end
    local sourceHead = sourceModel:FindFirstChild("Head")
    local targetHead = char:FindFirstChild("Head")
    if sourceHead and targetHead then
        for _, obj in ipairs(sourceHead:GetChildren()) do
            if obj:IsA("Decal") or obj:IsA("SpecialMesh") or obj:IsA("BlockMesh") or obj:IsA("CylinderMesh") then obj:Clone().Parent = targetHead end
        end
    end
    for _, obj in ipairs(sourceModel:GetChildren()) do
        if obj:IsA("Accessory") then
            local weldMeta = extractWeldMeta(obj)
            local accessory = cloneSanitizedAccessory(obj)
            attachAccessory(accessory, weldMeta, char)
        end
    end
    return true
end

-- นับ accessory ตามชนิด (Hair/Hat/Face/...) ที่ Description ต้องการ เทียบกับที่ตัวละครมีอยู่จริง
-- ใช้ตัดสินใจว่าต้องรอ/ซ่อมต่อหรือไม่ (ถูกกว่าการสร้างโมเดลจาก Description ซ้ำมาก)
local function isMissingAccessories(desc, char)
    if not desc or not char then return false end
    local okList, list = pcall(function() return desc:GetAccessories(true) end)
    if not okList or type(list) ~= "table" or #list == 0 then return false end
    local want = {}
    for _, a in ipairs(list) do
        local t = (typeof(a.AccessoryType) == "EnumItem") and a.AccessoryType.Name or tostring(a.AccessoryType)
        want[t] = (want[t] or 0) + 1
    end
    local have = {}
    for _, obj in ipairs(char:GetChildren()) do
        if obj:IsA("Accessory") then
            local okT, t = pcall(function() return obj.AccessoryType.Name end)
            t = okT and t or "Unknown"
            have[t] = (have[t] or 0) + 1
        end
    end
    for t, n in pairs(want) do
        if (have[t] or 0) < n then return true end
    end
    return false
end

local appliedCheckTrusted = true   -- ตัวเช็ก GetAppliedDescription ใช้ได้ในเกมนี้หรือไม่ (บางเกมคืนชุดเดิมเสมอ)
local BODY_PART_FIELDS = { "Head", "Torso", "LeftArm", "RightArm", "LeftLeg", "RightLeg", "Face" }

local function colorsClose(a, b)
    return typeof(a) == "Color3" and typeof(b) == "Color3"
        and (math.abs(a.R - b.R) + math.abs(a.G - b.G) + math.abs(a.B - b.B)) < 0.03
end

local function templateMatches(instance, prop, id)
    if not id or id == 0 then return true end
    if not instance then return false end
    local okT, tpl = pcall(function() return instance[prop] end)
    return okT and type(tpl) == "string" and tpl:find(tostring(id), 1, true) ~= nil
end

-- ตรวจว่าร่างกาย/เสื้อผ้าของตัวละครตรงกับชุดที่ COPY ไว้จริงหรือไม่
-- (เกมมักเขียนทับร่างกายด้วยชุดเดิมของผู้เล่นหลังเกิดใหม่ ทั้งที่ accessory ยังอยู่ครบ)
-- คืนค่า: ตรงกัน?, เหตุผลที่ไม่ตรง
local function appearanceMatches(desc, char, checkApplied)
    if not desc or not char or not char.Parent then return true end
    local okColor = pcall(function() return desc.HeadColor end)
    if not okColor then return true end
    local bc = char:FindFirstChildOfClass("BodyColors")
    if bc then
        if not colorsClose(bc.HeadColor3, desc.HeadColor) then return false, "HeadColor" end
        if not colorsClose(bc.TorsoColor3, desc.TorsoColor) then return false, "TorsoColor" end
        if not colorsClose(bc.LeftArmColor3, desc.LeftArmColor) then return false, "LeftArmColor" end
        if not colorsClose(bc.RightArmColor3, desc.RightArmColor) then return false, "RightArmColor" end
        if not colorsClose(bc.LeftLegColor3, desc.LeftLegColor) then return false, "LeftLegColor" end
        if not colorsClose(bc.RightLegColor3, desc.RightLegColor) then return false, "RightLegColor" end
    end
    if not templateMatches(char:FindFirstChildOfClass("Shirt"), "ShirtTemplate", desc.Shirt) then return false, "Shirt" end
    if not templateMatches(char:FindFirstChildOfClass("Pants"), "PantsTemplate", desc.Pants) then return false, "Pants" end
    if checkApplied and appliedCheckTrusted then
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if humanoid then
            local okA, applied = pcall(function() return humanoid:GetAppliedDescription() end)
            if okA and applied then
                local bad = false
                pcall(function()
                    for _, field in ipairs(BODY_PART_FIELDS) do
                        local want = desc[field]
                        if type(want) == "number" and want ~= 0 and applied[field] ~= want then bad = true end
                    end
                end)
                pcall(function() applied:Destroy() end)
                if bad then return false, "applied" end
            end
        end
    end
    return true
end

local function restoreMissingAccessoriesFromDescription(desc, char, force)
    if not desc or not char then return 0 end
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if not humanoid then return 0 end
    -- ครบอยู่แล้ว = ไม่ต้องสร้างโมเดลชั่วคราว (ขั้นตอนนี้ช้าที่สุดของการโหลด)
    if not force and not isMissingAccessories(desc, char) then return 0 end

    -- ApplyDescription บางเกมคืนค่า success แต่ไม่สร้าง Hair/Hat จริง
    -- สร้างโมเดลชั่วคราวจาก Description แล้วให้ Humanoid:AddAccessory
    -- จัด Attachment เอง แทนการคำนวณ Weld ด้วยมือ
    local ok, sourceModel = pcall(function()
        return Players:CreateHumanoidModelFromDescription(desc, humanoid.RigType)
    end)
    if not ok or not sourceModel then return 0 end

    local existing = {}
    for _, obj in ipairs(char:GetChildren()) do
        if obj:IsA("Accessory") then existing[obj.Name] = true end
    end
    local addedCount = 0
    for _, obj in ipairs(sourceModel:GetChildren()) do
        if obj:IsA("Accessory") and not existing[obj.Name] then
            local accessory = cloneSanitizedAccessory(obj)
            if accessory then
                local added = pcall(function() humanoid:AddAccessory(accessory) end)
                if added then addedCount += 1 end
                if not added and accessory.Parent then accessory:Destroy() end
            end
        end
    end
    sourceModel:Destroy()
    return addedCount
end

local function resolveUserId(nameOrId)
    local value = trimName(nameOrId)
    if value == "" then return nil, "กรุณาใส่ชื่อหรือ UserId" end
    local numericId = tonumber(value)
    if numericId then return numericId end
    for _, player in ipairs(Players:GetPlayers()) do
        if player.Name:lower() == value:lower() or player.DisplayName:lower() == value:lower() then return player.UserId end
    end
    local success, result = pcall(function() return Players:GetUserIdFromNameAsync(value) end)
    if success and result then return result end
    return nil, "ไม่พบผู้เล่นนี้"
end

-- ==========================================
-- 🔥 BYPASS APPLY CORE
-- ==========================================
local function applyAvatarBypass(userId, char, savedDescription, operationToken, forceReset)
    if not userId or not char then return false, "ค่าไม่ถูกต้อง" end
    local token = operationToken or activeToken
    local function stillCurrent()
        return token == activeToken and char == LocalPlayer.Character and char.Parent ~= nil
    end
    if not stillCurrent() then return false, "ยกเลิกการทำงานเก่า" end
    isBypassActive = false
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if not humanoid then return false, "ไม่พบ Humanoid" end

    -- ถ้ามี Description ที่เซฟไว้ ให้ใช้ ID ชุดนั้นโดยตรง
    -- จะไม่เรียกข้อมูล Avatar ปัจจุบันของ userId มาทับ
    local desc = savedDescription or getCachedDescription(userId)
    if not desc then return false, "โหลดข้อมูล Avatar ไม่สำเร็จ" end

    -- 🚀 TECHNIQUE 1: เรียกผ่าน Humanoid โดยตรง
    -- getrenv().Humanoid ไม่ใช่ Roblox Humanoid instance จึงทำให้ R15
    -- หลุดไป fallback บ่อย และ accessories/attachments ถูกสร้างไม่ครบ
    local descClone = desc:Clone()
    local applySuccess = false
    -- ปิด hook ชั่วคราว เพราะ ApplyDescription จะเขียนค่า scale และ
    -- สร้าง Attachment จากฝั่ง engine ถ้าบล็อกระหว่างนี้ R15 จะลอย/เพี้ยน
    isBypassActive = false
    -- ApplyDescription แบบไม่ Reset จะไม่ทับชิ้นส่วนร่างกายเดิมเมื่อชุดที่คัดลอกใช้ชิ้นส่วนมาตรฐาน (ID = 0)
    -- ทำให้ร่างกายของผู้เล่นเองค้างอยู่ ดังนั้นกรณีนี้ (และตอนโหลดซ้ำเพราะร่างไม่ตรง) ต้อง Reset บน R15
    local bodyAllDefault = true
    pcall(function()
        for _, field in ipairs(BODY_PART_FIELDS) do
            if field ~= "Face" then
                local v = desc[field]
                if type(v) == "number" and v ~= 0 then bodyAllDefault = false end
            end
        end
    end)
    local useReset = (forceReset == true)
        or (savedDescription ~= nil and bodyAllDefault and humanoid.RigType == Enum.HumanoidRigType.R15)
    pcall(function()
        if savedDescription and not useReset then
            -- ชุดที่โหลดจากไฟล์มี ID ของ Hair/Hat อยู่แล้ว
            -- ใช้ ApplyDescription แบบไม่ Reset เพื่อไม่ให้เกมล้าง Hair Accessory
            humanoid:ApplyDescription(descClone)
        elseif humanoid.RigType == Enum.HumanoidRigType.R15 then
            -- ApplyDescriptionReset บังคับให้ Roblox สร้างชิ้นส่วน R15
            -- และ attachment มาตรฐานใหม่ แทนการค้างของ R6/R15 เดิม
            local resetApply = humanoid.ApplyDescriptionReset
            if typeof(resetApply) == "function" then
                humanoid:ApplyDescriptionReset(descClone)
            else
                humanoid:ApplyDescription(descClone)
            end
        else
            humanoid:ApplyDescription(descClone)
        end
        applySuccess = true
    end)

    if not stillCurrent() then
        pcall(function() descClone:Destroy() end)
        isBypassActive = false
        return false, "ยกเลิกการทำงานเก่า"
    end

    -- 🚀 TECHNIQUE 2: Fallback (ถ้า ApplyDescription ใช้งานไม่ได้)
    if not applySuccess then
        print("[Nexara] ApplyDescription failed. Using Fallback with Attachment Fix...")
        local modelSuccess, sourceModel = pcall(function()
            return Players:CreateHumanoidModelFromDescription(desc, humanoid.RigType)
        end)
        if modelSuccess and sourceModel then
            local copiedOk = pcall(function()
                applyModelAppearanceToChar(sourceModel, char)
            end)
            sourceModel:Destroy()
            applySuccess = copiedOk
        end
    else
        print("[Nexara] ApplyDescription SUCCESS! (R15-safe)")
    end
    pcall(function() descClone:Destroy() end)

    -- รอให้ Roblox ใส่ accessories/layered clothing และจัด attachment เสร็จ
    if applySuccess and stillCurrent() then
        -- รอแบบ adaptive: ไปต่อทันทีที่ accessory ครบ (เดิมรอคงที่รวมกว่า 1 วินาที และสร้างโมเดลซ่อมซ้ำ 3 รอบ)
        local tWait = os.clock()
        while stillCurrent() and isMissingAccessories(desc, char) and os.clock() - tWait < 0.25 do
            task.wait(0.03)
        end
        if savedDescription and stillCurrent() then
            for attempt = 1, 3 do
                if not isMissingAccessories(desc, char) then break end
                restoreMissingAccessoriesFromDescription(desc, char, true)
                if attempt < 3 then task.wait(0.15) end
            end
        end
    elseif not applySuccess then
        isBypassActive = false
        return false, "นำ Avatar ไปใช้ไม่สำเร็จ"
    end
    if not stillCurrent() then
        isBypassActive = false
        return false, "ยกเลิกการทำงานเก่า"
    end
    isBypassActive = true

    -- 3. บังคับ Scale
    local function forceScales()
        if not humanoid or not humanoid.Parent then return end
        local scaleProps = {"HeightScale", "WidthScale", "DepthScale", "HeadScale", "BodyTypeScale", "ProportionScale", "BodyProportionScale"}
        if not stillCurrent() then return end
        for _, prop in ipairs(scaleProps) do
            local ok, val = pcall(function() return desc[prop] end)
            if ok and val ~= nil then pcall(function() humanoid[prop] = val end) end
        end
    end
    forceScales()
    task.delay(0.2, forceScales)
    task.delay(0.5, forceScales)
    task.delay(1.0, forceScales)

    return applySuccess
end

-- ==========================================
-- COPY / RESET
-- ==========================================
local function copyAvatar(nameOrId, statusCallback)
    activeToken += 1
    local myToken = activeToken
    local function status(message) if statusCallback then statusCallback(message) end end

    status("กำลังค้นหาผู้เล่น...")
    local userId, err = resolveUserId(nameOrId)
    if not userId then status(err or "ค้นหาผู้เล่นไม่สำเร็จ"); return end
    if myToken ~= activeToken then return end

    local char = LocalPlayer.Character
    if not char then status("ไม่พบตัวละครของคุณ"); return end
    if not char:FindFirstChildOfClass("Humanoid") then status("ไม่พบ Humanoid"); return end

    if not baselineSnapshot then
        baselineSnapshot = captureSnapshot(char)
    end
    snapshotCharacter = char

    status("กำลังโหลดรูปลักษณ์...")
    -- ดึงชื่อผู้เล่นขนานกับการโหลด Avatar (เดิมรอทีหลังต่อท้าย ทำให้ช้าขึ้นอีกรอบเครือข่าย)
    local nameDone, nameValue = false, nameCache and nameCache[userId] or nil
    if nameValue then nameDone = true end
    if not nameDone then
        task.spawn(function()
            local okN, resolved = pcall(function() return Players:GetNameFromUserIdAsync(userId) end)
            if okN and resolved then nameValue = resolved; if nameCache then nameCache[userId] = resolved end end
            nameDone = true
        end)
    end
    -- COPY ต้องอ่าน Avatar ปัจจุบันใหม่เสมอ ส่วน LOAD จะใช้ไฟล์เซฟโดยตรง
    if descriptionCache[userId] then
        pcall(function() descriptionCache[userId]:Destroy() end)
        descriptionCache[userId] = nil
    end
    local ok, applyErr = applyAvatarBypass(userId, char, nil, myToken)
    if myToken ~= activeToken then return end
    if not ok then status(applyErr or "คัดลอกไม่สำเร็จ"); return end

    activeUserId = userId
    activeUserName = ""
    pcall(function() if activeDescription then activeDescription:Destroy() end end)
    local copiedDescription = descriptionCache[userId]
    if copiedDescription then
        activeDescription = copiedDescription:Clone()
    end
    if nameValue then
        activeUserName = nameValue
    else
        -- ยังไม่ได้ชื่อ: รายงานสำเร็จก่อน แล้วค่อยเติมชื่อตามหลัง
        task.spawn(function()
            local t0 = os.clock()
            while not nameDone and os.clock() - t0 < 6 do task.wait(0.1) end
            if nameValue and activeUserId == userId then activeUserName = nameValue end
        end)
    end

    preloadDescription(userId)
    status("คัดลอก Avatar สำเร็จ")
end

local function resetAvatar(statusCallback)
    activeToken += 1
    isBypassActive = false

    local char = LocalPlayer.Character
    if not char then if statusCallback then statusCallback("ไม่พบตัวละคร") end return end
    if not baselineSnapshot then if statusCallback then statusCallback("ไม่มีข้อมูลชุดเดิม") end return end

    local success, err = pcall(function() applySnapshotToChar(baselineSnapshot, char) end)
    if success then
        activeUserId = nil
        activeUserName = ""
        pcall(function() if activeDescription then activeDescription:Destroy() end end)
        activeDescription = nil
        if statusCallback then statusCallback("คืนค่ารูปลักษณ์เดิมแล้ว") end
    else
        if statusCallback then statusCallback("Reset ไม่สำเร็จ: " .. tostring(err)) end
    end
end

-- ==========================================
-- CAPTURE WORN OUTFIT (จับชุดที่ตัวละครเราใส่อยู่ ณ ตอนนี้)
-- ใช้หลังแต่งตัวในแมพเสร็จ: ชุดจะถูกเก็บเป็น activeDescription
-- ทำให้ (1) รีสปอว์นแล้วระบบใส่กลับให้ (2) กด SAVE เก็บลงสล็อตได้
-- ไม่ได้ ApplyDescription ซ้ำ เพราะชุดนี้ใส่อยู่แล้ว
-- ==========================================
local function captureWornOutfit(statusCallback)
    local function status(message) if statusCallback then statusCallback(message) end end
    local char = LocalPlayer.Character
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
    if not humanoid then status("ไม่พบตัวละครหรือ Humanoid"); return false end

    local okDesc, desc = pcall(function() return humanoid:GetAppliedDescription() end)
    if not okDesc or not desc then
        status("เกมนี้ไม่ยอมให้อ่านชุดที่ใส่อยู่ (GetAppliedDescription ล้มเหลว)")
        return false
    end

    -- ตัวเช็กความน่าเชื่อถือ: บางเกมคืน Description เดิมของเจ้าของตัวละครแทนชุดที่ใส่จริง
    -- ถ้าสีร่างกาย/เสื้อ/กางเกงไม่ตรงกับที่ตัวละครใส่อยู่จริง = ข้อมูลนี้ใช้ไม่ได้ ไม่เซฟทับ
    -- เช็กเฉพาะสีร่างกาย: เสื้อ/กางเกงเทียบ ID ตรง ๆ ไม่ได้ เพราะ ID ไอเท็มใน Catalog
    -- ไม่จำเป็นต้องเท่ากับ ID รูป Template ที่อยู่ใน Shirt/Pants ของตัวละคร
    local bc = char:FindFirstChildOfClass("BodyColors")
    if bc then
        local colorChecks = {
            { "HeadColor", bc.HeadColor3 }, { "TorsoColor", bc.TorsoColor3 },
            { "LeftArmColor", bc.LeftArmColor3 }, { "RightArmColor", bc.RightArmColor3 },
            { "LeftLegColor", bc.LeftLegColor3 }, { "RightLegColor", bc.RightLegColor3 },
        }
        for _, c in ipairs(colorChecks) do
            local okC, want = pcall(function() return desc[c[1]] end)
            if okC and not colorsClose(c[2], want) then
                pcall(function() desc:Destroy() end)
                status("ไม่ตรงกับชุดที่ใส่จริง (" .. c[1] .. ") — เกมคืน Description คนละชุด จึงไม่จับให้")
                return false
            end
        end
    end
    -- เสื้อ/กางเกงที่ตัวละครใส่อยู่แต่ Description ไม่มี ID = จะไม่ถูกบันทึก (แจ้งเตือนเฉยๆ)
    local clothingNote = ""
    local worn_shirt = char:FindFirstChildOfClass("Shirt")
    local worn_pants = char:FindFirstChildOfClass("Pants")
    local okS, dShirt = pcall(function() return desc.Shirt end)
    local okP, dPants = pcall(function() return desc.Pants end)
    if (worn_shirt and worn_shirt.ShirtTemplate ~= "" and okS and dShirt == 0)
        or (worn_pants and worn_pants.PantsTemplate ~= "" and okP and dPants == 0) then
        clothingNote = " | เสื้อ/กางเกงบางชิ้นไม่อยู่ใน Description"
    end

    -- นับ accessory ที่ใส่จริง เทียบกับที่อยู่ใน Description
    -- ของที่เป็นไอเท็มเฉพาะเกม (ไม่ใช่ของ Catalog) จะไม่อยู่ใน Description และจะไม่ถูกจับ
    local worn = 0
    for _, obj in ipairs(char:GetChildren()) do
        if obj:IsA("Accessory") then worn += 1 end
    end
    local inDesc = 0
    local okAcc, accList = pcall(function() return desc:GetAccessories(true) end)
    if okAcc and type(accList) == "table" then inDesc = #accList end
    local missing = math.max(0, worn - inDesc)

    activeToken += 1   -- ยกเลิกงาน apply/watchdog เก่าที่ยังค้างอยู่
    local userId = LocalPlayer.UserId
    pcall(function() if activeDescription then activeDescription:Destroy() end end)
    activeDescription = desc:Clone()
    pcall(function() desc:Destroy() end)
    activeUserId = userId
    activeUserName = LocalPlayer.Name .. " (ชุดที่ใส่)"
    isBypassActive = true   -- กันเกมรีเซ็ต Scale เหมือนทางอื่นที่ใช้ชุดคัดลอก

    if missing > 0 then
        status(string.format("จับชุดที่ใส่อยู่แล้ว (accessory %d ชิ้น) แต่อีก %d ชิ้นเป็นไอเท็มเฉพาะเกม ไม่ถูกบันทึก — รีสปอว์น/โหลดซ้ำแล้วชิ้นพวกนั้นจะหาย%s", inDesc, missing, clothingNote))
    else
        status(string.format("จับชุดที่ใส่อยู่แล้ว (accessory %d ชิ้น) — รีสปอว์นแล้วจะใส่กลับให้ / กด SAVE เพื่อเก็บลงสล็อต%s", inDesc, clothingNote))
    end
    return true
end

-- ==========================================
-- HIDE OBSTRUCTING ITEMS (VD edition)
-- ซ่อน accessory ของตัวเราเฉพาะฝั่งเครื่องเรา (LocalTransparencyModifier)
-- คนอื่นยังเห็นชุดเราตามปกติ ไม่มีการลบหรือแก้ตัวละครจริง
-- โหมด: ปิด / เฉพาะที่ใกล้กล้อง / ซ่อนทั้งหมด
-- ==========================================
local RunService = game:GetService("RunService")
local HIDE_NEAR_DISTANCE = 4          -- studs: ชิ้นที่ขอบอยู่ใกล้กล้องกว่านี้จะถูกซ่อน (โหมดเฉพาะที่ใกล้กล้อง)
local HIDE_MODE_OFF, HIDE_MODE_NEAR, HIDE_MODE_ALL, HIDE_MODE_AUTO = 0, 1, 2, 3
local HIDE_RENDER_NAME = "AvatarCopierHideItems"
local AUTO_KILLER_HIDE_MODE = HIDE_MODE_NEAR   -- โหมดที่ใช้ตอนเป็นฆาตกรในโหมดอัตโนมัติ (NEAR หรือ ALL)
local HIDE_NEXT = {
    [HIDE_MODE_OFF] = HIDE_MODE_AUTO, [HIDE_MODE_AUTO] = HIDE_MODE_NEAR,
    [HIDE_MODE_NEAR] = HIDE_MODE_ALL, [HIDE_MODE_ALL] = HIDE_MODE_OFF,
}
local hideMode = HIDE_MODE_AUTO

-- ตรวจบทบาทของเราใน VD: ใช้ชื่อทีม "Killer" เป็นหลัก
-- ถ้าไม่มีทีม ค่อยดูว่าตัวละครมีสคริปต์ Lookscriptkiller (ตามที่ Nova_VD.lua ใช้ใน IsKiller)
local function isLocalKiller()
    local team = LocalPlayer.Team
    if team then return team.Name == "Killer" end
    local char = LocalPlayer.Character
    return char ~= nil and char:FindFirstChild("Lookscriptkiller") ~= nil
end
local hiddenParts = setmetatable({}, { __mode = "k" })   -- part ที่เราเคยแตะค่า

local function restoreHiddenItems()
    for part in pairs(hiddenParts) do
        pcall(function() part.LocalTransparencyModifier = 0 end)
    end
    table.clear(hiddenParts)
end

local function updateHiddenItems()
    local char = LocalPlayer.Character
    local cam = workspace.CurrentCamera
    local mode = hideMode
    if mode == HIDE_MODE_AUTO then
        mode = isLocalKiller() and AUTO_KILLER_HIDE_MODE or HIDE_MODE_OFF
    end
    if mode == HIDE_MODE_OFF or not char or not cam then
        if next(hiddenParts) then restoreHiddenItems() end
        return
    end
    local camPos = cam.CFrame.Position
    for _, acc in ipairs(char:GetChildren()) do
        if acc:IsA("Accessory") then
            local handle = acc:FindFirstChild("Handle")
            if handle and handle:IsA("BasePart") then
                local hide = mode == HIDE_MODE_ALL
                if not hide then
                    local size = handle.Size
                    local radius = math.max(size.X, size.Y, size.Z) * 0.5
                    hide = (handle.Position - camPos).Magnitude - radius < HIDE_NEAR_DISTANCE
                end
                if hide then
                    handle.LocalTransparencyModifier = 1
                    hiddenParts[handle] = true
                elseif hiddenParts[handle] then
                    handle.LocalTransparencyModifier = 0
                    hiddenParts[handle] = nil
                end
            end
        end
    end
end

-- ต้องรันหลังสคริปต์กล้องของเกม/Roblox ไม่งั้นโดนเขียนทับทุกเฟรม
pcall(function() RunService:UnbindFromRenderStep(HIDE_RENDER_NAME) end)
RunService:BindToRenderStep(HIDE_RENDER_NAME, Enum.RenderPriority.Camera.Value + 1, updateHiddenItems)

-- รันสคริปต์ซ้ำ/ยกเลิกอินสแตนซ์: เลิก bind และคืนค่าความโปร่งใส
do
    local previousCleanup = genv.__AvatarCopierCleanup
    genv.__AvatarCopierCleanup = function()
        hideMode = HIDE_MODE_OFF
        pcall(function() RunService:UnbindFromRenderStep(HIDE_RENDER_NAME) end)
        restoreHiddenItems()
        if previousCleanup then pcall(previousCleanup) end
    end
end

-- ==========================================
-- GUI (เหมือนเดิม)
-- ==========================================
local CoreGui = game:GetService("CoreGui")
local oldGui = CoreGui:FindFirstChild("AvatarCopier")
if oldGui then oldGui:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "AvatarCopier"
gui.ResetOnSpawn = false
pcall(function() gui.Parent = CoreGui end)
if not gui.Parent then gui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, 280, 0, 422)
main.Position = UDim2.new(0.5, -140, 0.5, -195)
main.BackgroundColor3 = Color3.fromRGB(25, 25, 32)
main.BorderSizePixel = 0
main.Parent = gui
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -20, 0, 30)
title.Position = UDim2.new(0, 10, 0, 5)
title.BackgroundTransparency = 1
title.Text = "Avatar Copier v6 · VD"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 17
title.Font = Enum.Font.GothamBold
title.Parent = main

local input = Instance.new("TextBox")
input.Size = UDim2.new(1, -30, 0, 32)
input.Position = UDim2.new(0, 15, 0, 42)
input.BackgroundColor3 = Color3.fromRGB(42, 42, 52)
input.TextColor3 = Color3.new(1, 1, 1)
input.PlaceholderText = "ชื่อผู้เล่น หรือ UserId"
input.PlaceholderColor3 = Color3.fromRGB(160, 160, 170)
input.Text = ""
input.TextSize = 14
input.Font = Enum.Font.Gotham
input.ClearTextOnFocus = false
input.Parent = main
local inputCorner = Instance.new("UICorner")
inputCorner.CornerRadius = UDim.new(0, 7)
inputCorner.Parent = input

local function makeButton(text, color, xPos, widthScale)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(widthScale or 0.46, 0, 0, 32)
    btn.Position = xPos
    btn.BackgroundColor3 = color
    btn.Text = text
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.TextSize = 13
    btn.Font = Enum.Font.GothamBold
    btn.Parent = main
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 7)
    c.Parent = btn
    return btn
end

local copyButton   = makeButton("COPY",  Color3.fromRGB(65, 115, 220),  UDim2.new(0.03, 0, 0, 82), 0.29)
local outfitButton = makeButton("ชุดที่ใส่", Color3.fromRGB(150, 90, 200), UDim2.new(0.355, 0, 0, 82), 0.29)
local resetButton  = makeButton("RESET", Color3.fromRGB(190, 65, 65),   UDim2.new(0.68, 0, 0, 82), 0.29)
outfitButton.TextSize = 12
local saveButton  = makeButton("SAVE",  Color3.fromRGB(60, 170, 110),  UDim2.new(0.03, 0, 0, 192))
local loadButton  = makeButton("LOAD",  Color3.fromRGB(220, 160, 60),  UDim2.new(0.51, 0, 0, 192))

local autoLoadButton = Instance.new("TextButton")
autoLoadButton.Name = "AutoLoad"
autoLoadButton.Size = UDim2.new(0.94, 0, 0, 26)
autoLoadButton.Position = UDim2.new(0.03, 0, 0, 232)
autoLoadButton.TextColor3 = Color3.new(1, 1, 1)
autoLoadButton.TextSize = 12
autoLoadButton.Font = Enum.Font.GothamBold
autoLoadButton.Parent = main
local autoLoadCorner = Instance.new("UICorner")
autoLoadCorner.CornerRadius = UDim.new(0, 7)
autoLoadCorner.Parent = autoLoadButton

local hideButton = Instance.new("TextButton")
hideButton.Name = "HideItems"
hideButton.Size = UDim2.new(0.94, 0, 0, 26)
hideButton.Position = UDim2.new(0.03, 0, 0, 264)
hideButton.TextColor3 = Color3.new(1, 1, 1)
hideButton.TextSize = 12
hideButton.Font = Enum.Font.GothamBold
hideButton.Parent = main
local hideCorner = Instance.new("UICorner")
hideCorner.CornerRadius = UDim.new(0, 7)
hideCorner.Parent = hideButton

local function refreshHideButton()
    if hideMode == HIDE_MODE_AUTO then
        hideButton.Text = "ไอเท็มบังจอ: อัตโนมัติเมื่อเป็นฆาตกร"
        hideButton.BackgroundColor3 = Color3.fromRGB(65, 115, 220)
    elseif hideMode == HIDE_MODE_NEAR then
        hideButton.Text = "ไอเท็มบังจอ: ซ่อนเฉพาะที่ใกล้กล้อง"
        hideButton.BackgroundColor3 = Color3.fromRGB(52, 140, 88)
    elseif hideMode == HIDE_MODE_ALL then
        hideButton.Text = "ไอเท็มบังจอ: ซ่อนทั้งหมด"
        hideButton.BackgroundColor3 = Color3.fromRGB(190, 120, 50)
    else
        hideButton.Text = "ไอเท็มบังจอ: ปิด"
        hideButton.BackgroundColor3 = Color3.fromRGB(70, 70, 82)
    end
end
refreshHideButton()

local destroyButton = Instance.new("TextButton")
destroyButton.Size = UDim2.new(0.94, 0, 0, 26)
destroyButton.Position = UDim2.new(0.03, 0, 0, 296)
destroyButton.BackgroundColor3 = Color3.fromRGB(120, 40, 40)
destroyButton.Text = "🗑 DESTROY GUI"
destroyButton.TextColor3 = Color3.new(1, 1, 1)
destroyButton.TextSize = 12
destroyButton.Font = Enum.Font.GothamBold
destroyButton.Parent = main
local destroyCorner = Instance.new("UICorner")
destroyCorner.CornerRadius = UDim.new(0, 7)
destroyCorner.Parent = destroyButton

local savedInfoLabel = Instance.new("TextLabel")
savedInfoLabel.Size = UDim2.new(1, -20, 0, 16)
savedInfoLabel.Position = UDim2.new(0, 10, 0, 328)
savedInfoLabel.BackgroundTransparency = 1
savedInfoLabel.Text = "💾 กำลังโหลดข้อมูล..."
savedInfoLabel.TextColor3 = Color3.fromRGB(150, 190, 160)
savedInfoLabel.TextSize = 11
savedInfoLabel.Font = Enum.Font.Gotham
savedInfoLabel.TextTruncate = Enum.TextTruncate.AtEnd
savedInfoLabel.Parent = main

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -20, 0, 68)
statusLabel.Position = UDim2.new(0, 10, 0, 348)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "พร้อมใช้งาน"
statusLabel.TextColor3 = Color3.fromRGB(180, 180, 190)
statusLabel.TextSize = 12
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextWrapped = true
statusLabel.TextYAlignment = Enum.TextYAlignment.Top
statusLabel.Parent = main

-- Confirm Modal
local confirmOverlay = Instance.new("TextButton")
confirmOverlay.Size = UDim2.new(1, 0, 1, 0)
confirmOverlay.BackgroundColor3 = Color3.new(0, 0, 0)
confirmOverlay.BackgroundTransparency = 0.5
confirmOverlay.Text = ""
confirmOverlay.AutoButtonColor = false
confirmOverlay.Visible = false
confirmOverlay.ZIndex = 100
confirmOverlay.Parent = gui

local confirmBox = Instance.new("Frame")
confirmBox.Size = UDim2.new(0, 300, 0, 210)
confirmBox.Position = UDim2.new(0.5, -150, 0.5, -105)
confirmBox.BackgroundColor3 = Color3.fromRGB(35, 25, 30)
confirmBox.BorderSizePixel = 0
confirmBox.Visible = false
confirmBox.ZIndex = 101
confirmBox.Parent = gui

local cbc = Instance.new("UICorner")
cbc.CornerRadius = UDim.new(0, 10)
cbc.Parent = confirmBox

local cbStroke = Instance.new("UIStroke")
cbStroke.Color = Color3.fromRGB(200, 60, 60)
cbStroke.Thickness = 2
cbStroke.Parent = confirmBox

local cbTitle = Instance.new("TextLabel")
cbTitle.Size = UDim2.new(1, -20, 0, 30)
cbTitle.Position = UDim2.new(0, 10, 0, 8)
cbTitle.BackgroundTransparency = 1
cbTitle.Text = "⚠ คำเตือน"
cbTitle.TextColor3 = Color3.fromRGB(255, 90, 90)
cbTitle.TextSize = 16
cbTitle.Font = Enum.Font.GothamBold
cbTitle.ZIndex = 102
cbTitle.Parent = confirmBox

local cbText = Instance.new("TextLabel")
cbText.Size = UDim2.new(1, -20, 0, 110)
cbText.Position = UDim2.new(0, 10, 0, 42)
cbText.BackgroundTransparency = 1
    cbText.Text = "หลังทำลาย GUI แล้ว:\n• ไม่สามารถเปลี่ยนตัวละครได้\n• ไม่สามารถคืนค่าชุดเดิมได้\n• ระบบจะยังคงทำงานอยู่ (รีสปอว์นแล้ว Avatar ยังอยู่)\n\nต้องรันสคริปต์ใหม่เพื่อควบคุมอีกครั้ง"
cbText.TextColor3 = Color3.fromRGB(220, 220, 230)
cbText.TextSize = 12
cbText.Font = Enum.Font.Gotham
cbText.TextWrapped = true
cbText.TextXAlignment = Enum.TextXAlignment.Left
cbText.TextYAlignment = Enum.TextYAlignment.Top
cbText.ZIndex = 102
cbText.Parent = confirmBox

local cancelConfirm = Instance.new("TextButton")
cancelConfirm.Size = UDim2.new(0.45, 0, 0, 32)
cancelConfirm.Position = UDim2.new(0.03, 0, 0, 166)
cancelConfirm.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
cancelConfirm.Text = "ยกเลิก"
cancelConfirm.TextColor3 = Color3.new(1, 1, 1)
cancelConfirm.TextSize = 13
cancelConfirm.Font = Enum.Font.GothamBold
cancelConfirm.ZIndex = 102
cancelConfirm.Parent = confirmBox
local cc = Instance.new("UICorner")
cc.CornerRadius = UDim.new(0, 7)
cc.Parent = cancelConfirm

local confirmDestroy = Instance.new("TextButton")
confirmDestroy.Size = UDim2.new(0.45, 0, 0, 32)
confirmDestroy.Position = UDim2.new(0.52, 0, 0, 166)
confirmDestroy.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
confirmDestroy.Text = "ยืนยัน"
confirmDestroy.TextColor3 = Color3.new(1, 1, 1)
confirmDestroy.TextSize = 13
confirmDestroy.Font = Enum.Font.GothamBold
confirmDestroy.ZIndex = 102
confirmDestroy.Parent = confirmBox
local cdc = Instance.new("UICorner")
cdc.CornerRadius = UDim.new(0, 7)
cdc.Parent = confirmDestroy

-- Drag
local dragging = false
local dragStart, startPosition
title.InputBegan:Connect(function(event)
    if systemState.guiDestroyed then return end
    if event.UserInputType == Enum.UserInputType.MouseButton1 or event.UserInputType == Enum.UserInputType.Touch then
        dragging = true; dragStart = event.Position; startPosition = main.Position
    end
end)
track(UserInputService.InputChanged:Connect(function(event)
    if systemState.guiDestroyed then return end
    if dragging and (event.UserInputType == Enum.UserInputType.MouseMovement or event.UserInputType == Enum.UserInputType.Touch) then
        local delta = event.Position - dragStart
        if main and main.Parent then
            main.Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X, startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
        end
    end
end))
track(UserInputService.InputEnded:Connect(function(event)
    if event.UserInputType == Enum.UserInputType.MouseButton1 or event.UserInputType == Enum.UserInputType.Touch then dragging = false end
end))

-- ===== save slots (choose which slot to SAVE into / LOAD from) =====
local selectedSlot = 1
local slotButtons = {}
local nameBox = Instance.new("TextBox")
nameBox.Name = "SaveName"
nameBox.Size = UDim2.new(1, -30, 0, 30)
nameBox.Position = UDim2.new(0, 15, 0, 154)
nameBox.BackgroundColor3 = Color3.fromRGB(42, 42, 52)
nameBox.TextColor3 = Color3.new(1, 1, 1)
nameBox.PlaceholderText = "ตั้งชื่อเซฟ (ไม่ใส่ = ใช้ชื่อผู้เล่น)"
nameBox.PlaceholderColor3 = Color3.fromRGB(160, 160, 170)
nameBox.Text = ""
nameBox.TextSize = 13
nameBox.Font = Enum.Font.Gotham
nameBox.ClearTextOnFocus = false
nameBox.TextTruncate = Enum.TextTruncate.AtEnd
nameBox.Parent = main
local nameBoxCorner = Instance.new("UICorner")
nameBoxCorner.CornerRadius = UDim.new(0, 7)
nameBoxCorner.Parent = nameBox
-- แถวสล็อตเลื่อนไปทางซ้าย/ขวาได้ (ปัดนิ้ว) เพราะ 10 ช่องไม่พอดีความกว้างของ GUI
local slotRow = Instance.new("ScrollingFrame")
slotRow.Name = "SlotRow"
slotRow.Size = UDim2.new(1, -30, 0, 28)
slotRow.Position = UDim2.new(0, 15, 0, 120)
slotRow.BackgroundTransparency = 1
slotRow.BorderSizePixel = 0
slotRow.ScrollBarThickness = 0
slotRow.ScrollingDirection = Enum.ScrollingDirection.X
slotRow.CanvasSize = UDim2.new(0, 0, 0, 0)
slotRow.AutomaticCanvasSize = Enum.AutomaticSize.X
slotRow.Parent = main
local slotLayout = Instance.new("UIListLayout")
slotLayout.FillDirection = Enum.FillDirection.Horizontal
slotLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
slotLayout.Padding = UDim.new(0, 6)
slotLayout.Parent = slotRow

local function refreshSlotButtons()
    for i, btn in ipairs(slotButtons) do
        local has = slotHasData(i)
        btn.Text = tostring(i) .. (has and " ●" or "")
        if i == selectedSlot then
            btn.BackgroundColor3 = Color3.fromRGB(65, 115, 220)
        elseif has then
            btn.BackgroundColor3 = Color3.fromRGB(52, 95, 72)
        else
            btn.BackgroundColor3 = Color3.fromRGB(50, 50, 62)
        end
    end
end

local function updateSavedInfoLabel(label)
    refreshSlotButtons()
    local data = loadAvatarData(selectedSlot)
    if data then
        local slotAtCall = selectedSlot
        local custom = (type(data.label) == "string" and data.label ~= "") and data.label or nil
        local function render(name)
            if custom then
                label.Text = "💾 [" .. slotAtCall .. "] " .. custom .. (name and name ~= "" and (" · " .. name) or "") .. " (" .. data.userId .. ")"
            elseif name and name ~= "" then label.Text = "💾 [" .. slotAtCall .. "] " .. name .. " (" .. data.userId .. ")"
            else label.Text = "💾 [" .. slotAtCall .. "] UserId: " .. data.userId end
        end
        local name = data.name
        if name == "" or not name then name = nameCache[data.userId] end
        render(name)   -- แสดงทันที ไม่รอเครือข่าย
        if not name or name == "" then
            -- ไม่มีชื่อในไฟล์: ไปดึงเบื้องหลังแล้วค่อยอัปเดตป้าย (เดิมบล็อกตอนเปิดสคริปต์)
            task.spawn(function()
                local ok, n = pcall(function() return Players:GetNameFromUserIdAsync(data.userId) end)
                if ok and n then
                    nameCache[data.userId] = n
                    if selectedSlot == slotAtCall and label and label.Parent then render(n) end
                end
            end)
        end
    else label.Text = "💾 [" .. selectedSlot .. "] ว่าง - ยังไม่มีข้อมูลที่บันทึก" end
end

local function refreshAutoLoadButton()
    if autoLoadEnabled then
        autoLoadButton.Text = "AUTO LOAD: ON  |  สล็อต " .. tostring(autoLoadSlot)
        autoLoadButton.BackgroundColor3 = Color3.fromRGB(52, 140, 88)
    else
        autoLoadButton.Text = "AUTO LOAD: OFF  |  เปิดเพื่อโหลดสล็อตที่เลือกตอนรัน"
        autoLoadButton.BackgroundColor3 = Color3.fromRGB(70, 70, 82)
    end
end

for i = 1, SLOT_COUNT do
    local btn = Instance.new("TextButton")
    btn.Name = "Slot" .. i
    btn.Size = UDim2.new(0, 44, 1, 0)
    btn.BackgroundColor3 = Color3.fromRGB(50, 50, 62)
    btn.Text = tostring(i)
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.TextSize = 13
    btn.Font = Enum.Font.GothamBold
    btn.AutoButtonColor = true
    btn.LayoutOrder = i
    btn.Parent = slotRow
    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(0, 7)
    bc.Parent = btn
    slotButtons[i] = btn
    btn.MouseButton1Click:Connect(function()
        selectedSlot = i
        autoLoadSlot = i
        saveAutoLoadSettings()
        refreshAutoLoadButton()
        updateSavedInfoLabel(savedInfoLabel)
        local picked = loadAvatarData(i)
        nameBox.Text = (picked and type(picked.label) == "string") and picked.label or ""
        if statusLabel and statusLabel.Parent then
            statusLabel.Text = "เลือกสล็อต " .. i .. (slotHasData(i) and "" or " (ว่าง)")
        end
    end)
end
selectedSlot = autoLoadSlot
refreshAutoLoadButton()
updateSavedInfoLabel(savedInfoLabel)

autoLoadButton.MouseButton1Click:Connect(function()
    autoLoadEnabled = not autoLoadEnabled
    autoLoadSlot = selectedSlot
    saveAutoLoadSettings()
    refreshAutoLoadButton()
    if autoLoadEnabled then
        statusLabel.Text = "เปิด Auto Load แล้ว: จะโหลดสล็อต " .. tostring(autoLoadSlot) .. " ในการรันครั้งถัดไป"
    else
        statusLabel.Text = "ปิด Auto Load แล้ว"
    end
end)

copyButton.MouseButton1Click:Connect(function()
    local value = trimName(input.Text)
    if value == "" then statusLabel.Text = "กรุณาใส่ชื่อหรือ UserId"; return end
    copyButton.Text = "LOADING..."
    task.spawn(function()
        local okCopy, errCopy = pcall(copyAvatar, value, function(message) if statusLabel and statusLabel.Parent then statusLabel.Text = message end end)
        if not okCopy and statusLabel and statusLabel.Parent then statusLabel.Text = "คัดลอกไม่สำเร็จ: " .. tostring(errCopy) end
        if activeUserId then preloadDescription(activeUserId) end
        if copyButton and copyButton.Parent then copyButton.Text = "COPY" end
    end)
end)

outfitButton.MouseButton1Click:Connect(function()
    local okCap, errCap = pcall(captureWornOutfit, function(message)
        if statusLabel and statusLabel.Parent then statusLabel.Text = message end
    end)
    if not okCap and statusLabel and statusLabel.Parent then
        statusLabel.Text = "จับชุดไม่สำเร็จ: " .. tostring(errCap)
    end
end)

hideButton.MouseButton1Click:Connect(function()
    hideMode = HIDE_NEXT[hideMode] or HIDE_MODE_OFF
    refreshHideButton()
    if statusLabel and statusLabel.Parent then
        if hideMode == HIDE_MODE_OFF then statusLabel.Text = "ปิดการซ่อนไอเท็ม (คืนค่าแล้ว)"
        elseif hideMode == HIDE_MODE_AUTO then statusLabel.Text = "อัตโนมัติ: ซ่อนไอเท็มที่ใกล้กล้องเฉพาะตอนทีมเราเป็น Killer"
        elseif hideMode == HIDE_MODE_NEAR then statusLabel.Text = "ซ่อนเฉพาะไอเท็มที่ใกล้กล้อง (เห็นเฉพาะเครื่องเรา)"
        else statusLabel.Text = "ซ่อนไอเท็มทั้งหมดบนตัว (เห็นเฉพาะเครื่องเรา)" end
    end
end)

resetButton.MouseButton1Click:Connect(function()
    resetAvatar(function(message) if statusLabel and statusLabel.Parent then statusLabel.Text = message end end)
end)

saveButton.MouseButton1Click:Connect(function()
    if not activeUserId then statusLabel.Text = "ไม่มี Avatar ที่จะบันทึก (กรุณา COPY ก่อน)"; return end
    -- ห้ามใช้ GetAppliedDescription() จากตัวละครเรา เพราะบางเกมจะคืน
    -- Description เดิมของเจ้าของตัวละคร ทำให้ SAVE รอบถัดไปกลายเป็นชุดตัวเอง
    local savedDescription = activeDescription or descriptionCache[activeUserId]
    if not savedDescription then
        statusLabel.Text = "บันทึกไม่สำเร็จ: ไม่พบข้อมูล Description ของ Avatar ที่คัดลอก"
        return
    end
    local saveLabel = (trimName(nameBox.Text))
    local ok, err = saveAvatarData(activeUserId, activeUserName, savedDescription, selectedSlot, saveLabel)
    if ok then
        statusLabel.Text = "บันทึกลงสล็อต " .. selectedSlot .. " แล้ว: " .. (saveLabel ~= "" and saveLabel or (activeUserName ~= "" and activeUserName or activeUserId))
        updateSavedInfoLabel(savedInfoLabel)
    else statusLabel.Text = "บันทึกไม่สำเร็จ: " .. tostring(err) end
end)

local function loadSlotNow(requestedSlot, isAutomatic)
    activeToken += 1
    local myToken = activeToken
    local loadSlot = tonumber(requestedSlot) or selectedSlot
    local data = loadAvatarData(loadSlot)
    if not data then statusLabel.Text = "สล็อต " .. loadSlot .. " ว่าง ยังไม่มีข้อมูลที่บันทึกไว้"; return end
    local char = LocalPlayer.Character
    if not char then statusLabel.Text = "ไม่พบตัวละคร"; return end
    if not baselineSnapshot then
        baselineSnapshot = captureSnapshot(char)
    end
    snapshotCharacter = char
    statusLabel.Text = isAutomatic and ("กำลัง Auto Load สล็อต " .. tostring(loadSlot) .. "...") or "กำลังโหลด..."
    local savedDescription = deserializeDescription(data.description)
    if savedDescription then
        statusLabel.Text = "กำลังโหลด Item ID ที่บันทึกไว้..."
    else
        if tonumber(data.version) == 2 then
            statusLabel.Text = "โหลดไม่สำเร็จ: ไฟล์ Item ID เสียหรือไม่มีข้อมูล"
            return
        end
        -- ไฟล์เก่าที่ยังไม่มี Description จะโหลดจาก UserId ได้ตามปกติ
        preloadDescription(data.userId)
    end
    local ok, err = applyAvatarBypass(data.userId, char, savedDescription, myToken)
    if savedDescription then pcall(function() savedDescription:Destroy() end) end
    if ok then
        if myToken ~= activeToken then return end
        local committedDescription = descriptionCache[data.userId]
        if savedDescription then
            -- savedDescription ถูกทำลายหลัง Apply; ใช้ข้อมูลจากไฟล์สร้างสำเนาใหม่
            committedDescription = deserializeDescription(data.description)
        end
        if not committedDescription then
            statusLabel.Text = "โหลดสำเร็จแต่ไม่พบ Description สำหรับบันทึก"
            return
        end
        pcall(function() if activeDescription then activeDescription:Destroy() end end)
        activeDescription = committedDescription:Clone()
        pcall(function() descriptionCache[data.userId] = committedDescription:Clone() end)
        pcall(function() committedDescription:Destroy() end)
        activeUserId = data.userId; activeUserName = data.name or ""
        statusLabel.Text = "โหลดสล็อต " .. loadSlot .. " และนำไปใช้แล้ว: " .. ((type(data.label) == "string" and data.label ~= "") and data.label or (activeUserName ~= "" and activeUserName or data.userId))
    else statusLabel.Text = "โหลดไม่สำเร็จ: " .. tostring(err) end
end

loadButton.MouseButton1Click:Connect(function()
    loadSlotNow(selectedSlot, false)
end)

local function showDestroyConfirm() confirmOverlay.Visible = true; confirmBox.Visible = true end
local function hideDestroyConfirm() confirmOverlay.Visible = false; confirmBox.Visible = false end
destroyButton.MouseButton1Click:Connect(showDestroyConfirm)
cancelConfirm.MouseButton1Click:Connect(hideDestroyConfirm)
confirmOverlay.MouseButton1Click:Connect(hideDestroyConfirm)
confirmDestroy.MouseButton1Click:Connect(function()
    systemState.guiDestroyed = true; dragging = false; hideDestroyConfirm()
    task.wait(0.05)
    pcall(function() gui:Destroy() end)
    print("[Nexara Avatar Copier] GUI destroyed - system still running")
end)

-- Respawn
local function waitForAppearanceSettled(char, maxWait, minWait)
    maxWait = maxWait or 1.5; minWait = minWait or 0.15
    local t0 = os.clock(); local lastCount = -1; local stable = 0
    while os.clock() - t0 < maxWait do
        local count = 0
        for _, obj in ipairs(char:GetChildren()) do
            if obj:IsA("Accessory") or obj:IsA("Shirt") or obj:IsA("Pants") or obj:IsA("BodyColors") or obj:IsA("ShirtGraphic") then count += 1 end
        end
        if count == lastCount then
            stable += 1
            if stable >= 2 and (count > 0 or os.clock() - t0 >= minWait) then return true end
        else stable = 0; lastCount = count end
        task.wait(0.04)
    end
    return false
end

local function handleCharacterReady(char)
    -- CharacterAdded ต้องทำงานกับโมเดลของ LocalPlayer เท่านั้น
    -- และให้การเกิดใหม่หนึ่งครั้งมีการ APPLY เพียงรอบเดียว
    if not char or char ~= LocalPlayer.Character then return end
    if snapshotCharacter == char then return end
    activeToken += 1
    local myToken = activeToken
    task.spawn(function()
        local humanoid = char:WaitForChild("Humanoid", 10)
        if not humanoid then return end
        char:WaitForChild("HumanoidRootPart", 5)
        if myToken ~= activeToken then return end
        waitForAppearanceSettled(char, 1.5, 0.15)
        if myToken ~= activeToken then return end
        if not char.Parent then return end
        if char ~= LocalPlayer.Character or snapshotCharacter == char then return end
        if not baselineSnapshot then pcall(function() baselineSnapshot = captureSnapshot(char) end) end
        snapshotCharacter = char
        if activeUserId then
            if myToken ~= activeToken then return end
            if respawnLoadBusy then return end
            respawnLoadBusy = true
            -- หลังตายให้ใช้ Description ที่ COPY/LOAD เก็บไว้เท่านั้น
            -- ห้ามดึง Avatar ปัจจุบันของ userId มาทับชุดเดิม
            if not activeDescription and not descriptionCache[activeUserId] then
                preloadDescription(activeUserId)
            end
            local t0 = os.clock()
            local savedRespawnDescription = activeDescription or descriptionCache[activeUserId]
            local ok, applyErr = false, nil
            -- หลังเกิดใหม่เกมอาจใส่ชุดของผู้เล่นเองทับทีหลัง (ร่างกาย/สี/เสื้อผ้า) แม้ accessory จะครบ
            -- จึงตรวจทั้ง accessory + ร่างกาย + เสื้อผ้า แล้วโหลดซ้ำจนกว่าจะนิ่ง (สูงสุด 3 รอบ)
            local passes = 0
            while passes < 3 do
                if myToken ~= activeToken or char ~= LocalPlayer.Character or not char.Parent then
                    applyErr = "ตัวละครเปลี่ยนระหว่างโหลด"
                    break
                end
                passes += 1
                local okCall, r1, r2 = pcall(applyAvatarBypass, activeUserId, char, savedRespawnDescription, myToken, passes >= 2)
                if okCall then ok, applyErr = r1, r2 else ok, applyErr = false, r1 end
                if not ok then break end
                if not savedRespawnDescription then break end
                -- ถ้าตัวเช็ก GetAppliedDescription ฟ้องว่าไม่ตรงทันทีหลังเราใส่เอง = เกมนี้ใช้ตัวเช็กนี้ไม่ได้ ปิดไว้
                if appliedCheckTrusted then
                    local _, why = appearanceMatches(savedRespawnDescription, char, true)
                    if why == "applied" then appliedCheckTrusted = false end
                end
                local needAgain = false
                local tWatch = os.clock()
                local goodSince = nil
                while os.clock() - tWatch < 1.2 do
                    if myToken ~= activeToken or char ~= LocalPlayer.Character or not char.Parent then break end
                    local bad = isMissingAccessories(savedRespawnDescription, char)
                        or not (appearanceMatches(savedRespawnDescription, char, true))
                    if bad then
                        -- ไม่ตรงทันทีหลังเพิ่งใส่ (รอบ 2 ขึ้นไป) = เกมบังคับค่านี้เอง โหลดซ้ำไม่ช่วย
                        if not (passes >= 2 and os.clock() - tWatch < 0.12) then needAgain = true end
                        break
                    end
                    goodSince = goodSince or os.clock()
                    if os.clock() - goodSince >= 0.6 then break end
                    task.wait(0.05)
                end
                if not needAgain then break end
            end
            local elapsed = os.clock() - t0
            respawnLoadBusy = false
            print(string.format("[Nexara] Reapply after respawn: %s (%d passes, %.2fs)", ok and "OK" or "FAIL", passes, elapsed))
            if myToken ~= activeToken then return end
            if not systemState.guiDestroyed and statusLabel and statusLabel.Parent then
                if ok then statusLabel.Text = string.format("🔄 รีสปอว์น - โหลดชุดเดิมแล้ว (%d รอบ, %.2fs)", passes, elapsed)
                else statusLabel.Text = "🔄 รีสปอว์น - นำ Avatar กลับมาไม่สำเร็จ: " .. tostring(applyErr or "ไม่ทราบสาเหตุ") end
            end
            if ok and savedRespawnDescription then
                -- เฝ้าต่ออีก ~3.5 วินาที: ถ้าเกมเขียนทับทีหลัง ให้โหลดกลับ 1 ครั้ง
                task.spawn(function()
                    local tEnd = os.clock() + 3.5
                    while os.clock() < tEnd do
                        task.wait(0.25)
                        if myToken ~= activeToken or char ~= LocalPlayer.Character or not char.Parent then return end
                        if respawnLoadBusy then return end
                        local bad = isMissingAccessories(savedRespawnDescription, char)
                            or not (appearanceMatches(savedRespawnDescription, char, true))
                        if bad then
                            respawnLoadBusy = true
                            local ok2 = applyAvatarBypass(activeUserId, char, savedRespawnDescription, myToken)
                            respawnLoadBusy = false
                            print("[Nexara] Watchdog re-applied after late overwrite:", ok2 and "OK" or "FAIL")
                            return
                        end
                    end
                end)
            end
        end
    end)
end

if LocalPlayer.Character then
    local char = LocalPlayer.Character
    if char:FindFirstChildOfClass("Humanoid") then
        if not baselineSnapshot then pcall(function() baselineSnapshot = captureSnapshot(char) end) end
        snapshotCharacter = char
    end
end

track(LocalPlayer.CharacterAdded:Connect(handleCharacterReady))

task.spawn(function()
    if not autoLoadEnabled then return end
    local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    local humanoid = char and char:WaitForChild("Humanoid", 10)
    if not humanoid then return end
    -- เดิมหน่วงคงที่ 1.25s: ตอนนี้รอแค่ให้ชุดของเกมนิ่ง (ปกติเสร็จใน ~0.2s)
    waitForAppearanceSettled(char, 1.0, 0.15)
    if systemState.guiDestroyed or not autoLoadEnabled then return end
    if selectedSlot ~= autoLoadSlot then selectedSlot = autoLoadSlot; refreshSlotButtons() end
    loadSlotNow(autoLoadSlot, true)
end)
