local WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"))()

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local discordLink = "https://discord.gg/95MJ2aWNG"
local tiktokLink  = "https://www.tiktok.com/@valerioeditz"

local cryingId = 0
local moazamId = 0
pcall(function() cryingId = Players:GetUserIdFromNameAsync("cryingforgrace") end)
pcall(function() moazamId = Players:GetUserIdFromNameAsync("moazamsw") end)

local Window = WindUI:CreateWindow({
    Title = "RuzHub",
    Icon = "zap",
    Author = "by cryingforgrace",
    Folder = "RuzHub",
    Size = UDim2.fromOffset(620, 520),
    Transparent = true,
    Theme = "Midnight",
    Resizable = true,
    SideBarWidth = 160,
    NewElements = true,
    User = { Enabled = true, Anonymous = false },
    OpenButton = {
        Title = "RuzHub",
        CornerRadius = UDim.new(1, 0),
        StrokeThickness = 3,
        Enabled = true,
        Draggable = true,
        OnlyMobile = false,
        Color = ColorSequence.new(
            Color3.fromHex("#5B4FCF"),
            Color3.fromHex("#3B2FA0")
        ),
    },
})

local HomeTab     = Window:Tab({ Title = "Home",      Icon = "house",      Border = true })
local AvatarTab   = Window:Tab({ Title = "Avatar",    Icon = "shirt",      Border = true })
local MoveTab     = Window:Tab({ Title = "Move",      Icon = "footprints", Border = true })
local CombatTab   = Window:Tab({ Title = "Combat",    Icon = "swords",     Border = true })
local TargetTab   = Window:Tab({ Title = "Target",    Icon = "crosshair",  Border = true })
local UtilTab     = Window:Tab({ Title = "Utility",   Icon = "wrench",     Border = true })
local VisualTab   = Window:Tab({ Title = "Visual",    Icon = "eye",        Border = true })
local SkyTab      = Window:Tab({ Title = "Skybox",    Icon = "cloud-sun",  Border = true })
local CrossTab    = Window:Tab({ Title = "Crosshair", Icon = "target",     Border = true })
local ConfigTab   = Window:Tab({ Title = "Config",    Icon = "settings",   Border = true })
local SettingsTab = Window:Tab({ Title = "Settings",  Icon = "sliders",    Border = true })

Window:Tag({ Title = "v2.1", Icon = "tag", Color = Color3.fromHex("#30ff6a"), Radius = 4 })

-- =====================
--       HOME TAB
-- =====================
task.spawn(function()
    local accountAge = LocalPlayer.AccountAge
    local years  = math.floor(accountAge / 365)
    local months = math.floor((accountAge % 365) / 30)
    local days   = accountAge % 30
    local ageStr = ""
    if years  > 0 then ageStr = years  .. " year(s) " end
    if months > 0 then ageStr = ageStr .. months .. " month(s) " end
    ageStr = ageStr .. days .. " day(s)"

    local HomeProfileSection = HomeTab:Section({ Title = "Profile", Box = true, BoxBorder = true, Opened = true })
    HomeProfileSection:Paragraph({
        Title = "Hello, " .. LocalPlayer.DisplayName .. "!",
        Desc  = "Account Age: " .. ageStr .. "\nUser ID: " .. tostring(LocalPlayer.UserId),
        Image = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. tostring(LocalPlayer.UserId) .. "&width=150&height=150&format=png",
        ImageSize = 48,
    })
    HomeTab:Space()

    local HomeCommunitySection = HomeTab:Section({ Title = "Our Community", Box = true, BoxBorder = true, Opened = true })
    HomeCommunitySection:Paragraph({
        Title = "Our Community!",
        Desc  = "Join our Discord for support, updates, and more.",
        Image = "users",
        ImageSize = 36,
        Buttons = {
            {
                Title = "Copy Discord Invite", Icon = "copy",
                Callback = function()
                    setclipboard(discordLink)
                    WindUI:Notify({ Title = "Discord", Content = "Invite link copied!", Icon = "check", Duration = 3 })
                end,
            },
            {
                Title = "Copy TikTok Link", Icon = "video",
                Callback = function()
                    setclipboard(tiktokLink)
                    WindUI:Notify({ Title = "TikTok", Content = "TikTok link copied!", Icon = "check", Duration = 3 })
                end,
            },
        },
    })
    HomeTab:Space()

    local HomeDevSection = HomeTab:Section({ Title = "Development Team", Box = true, BoxBorder = true, Opened = true })
    local DevGroup = HomeDevSection:Group({})
    DevGroup:Paragraph({
        Title = "cryingforgrace", Desc = "Founder & Developer",
        Image = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. tostring(cryingId) .. "&width=150&height=150&format=png",
        ImageSize = 48,
    })
    DevGroup:Space()
    DevGroup:Paragraph({
        Title = "57x", Desc = "Content Creator & Tester",
        Image = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. tostring(moazamId) .. "&width=150&height=150&format=png",
        ImageSize = 48,
    })
end)

-- =====================
--      AVATAR TAB
-- =====================
task.spawn(function()

    -- ── Headless ──────────────────────────────────────────────
    local headlessState = false
    local function setHeadless(state)
        headlessState = state
        local char = LocalPlayer.Character
        if not char or not char:FindFirstChild("Head") then return end
        char.Head.Transparency = state and 1 or 0
        for _, v in pairs(char.Head:GetChildren()) do
            if v:IsA("Decal") then v.Transparency = state and 1 or 0 end
        end
    end

    -- ── Korblox ───────────────────────────────────────────────
    local korbloxState = false
    local function setKorblox(state)
        korbloxState = state
        local char = LocalPlayer.Character
        if not char then return end
        if not state then return end
        pcall(function()
            if char:FindFirstChild("RightLowerLeg") then
                char.RightLowerLeg.MeshId = "902942093"
                char.RightLowerLeg.Transparency = 1
            end
            if char:FindFirstChild("RightUpperLeg") then
                char.RightUpperLeg.MeshId = "http://www.roblox.com/asset/?id=902942096"
                char.RightUpperLeg.TextureID = "http://roblox.com/asset/?id=902843398"
            end
            if char:FindFirstChild("RightFoot") then
                char.RightFoot.MeshId = "902942089"
                char.RightFoot.Transparency = 1
            end
        end)
    end

    local AvatarCosmeticsSection = AvatarTab:Section({ Title = "Cosmetics", Box = true, BoxBorder = true, Opened = true })
    AvatarCosmeticsSection:Toggle({ Title = "Free Headless", Icon = "eye-off", Value = false, Callback = setHeadless })
    AvatarCosmeticsSection:Space()
    AvatarCosmeticsSection:Toggle({ Title = "Free Korblox", Icon = "bone", Value = false, Callback = setKorblox })

    AvatarTab:Space()

    -- ── Avatar Changer ────────────────────────────────────────
    --
    -- ✅ YENİ YÖNTEM: ApplyDescription KULLANILMIYOR
    -- Sadece Shirt / Pants / BodyColors / Accessory değiştiriliyor.
    -- Humanoid'e hiç dokunulmadığı için:
    --   • Motor6D / Weld kopmaz  → tool'lar havada uçmaz
    --   • Server'a sinyal gitmez → tool inventory'den silinmez
    --
    local AvatarCharSection = AvatarTab:Section({ Title = "Avatar Changer", Box = true, BoxBorder = true, Opened = true })

    local BoyAvatars = {
        { Name = "BxssedVoid",  ID = 1961346830 },
        { Name = "57x",         ID = 986953246  },
        { Name = "9beu",        ID = 1239144514 },
        { Name = "uhzacc",      ID = 581634575  },
        { Name = "FearWS10",    ID = 192649900  },
    }
    local GirlAvatars = {
        { Name = "Emily_168944", ID = 8421659451 },
        { Name = "gb2013q8",     ID = 2409295145 },
        { Name = "d9rings",      ID = 3298898550 },
    }
    local dropdownItems = {
        "--- BOYS ---",
        "BxssedVoid","57x","9beu","uhzacc","FearWS10",
        "--- GIRLS ---",
        "Emily_168944","gb2013q8","d9rings",
    }

    local currentAvatarId = ""
    local isApplying      = false
    local lastAppliedId   = nil

    -- Orijinal görünümü sakla (reset için)
    local originalDesc = nil
    task.spawn(function()
        local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
        local hum  = char:WaitForChild("Humanoid", 5)
        if hum then
            pcall(function()
                originalDesc = Players:GetHumanoidDescriptionFromHumanoid(hum)
            end)
        end
    end)

    -- ── Görsel uygulama (Humanoid'e DOKUNMADAN) ───────────────
    local function applyVisualManual(desc)
        local char = LocalPlayer.Character
        if not char then return false end

        -- 1) Eski giysileri / renkleri / aksesuar'ları temizle
        --    Tool, Motor6D, Script, Humanoid vs. ASLA silinmez
        for _, child in ipairs(char:GetChildren()) do
            if child:IsA("Shirt")
            or child:IsA("Pants")
            or child:IsA("ShirtGraphic")
            or child:IsA("CharacterMesh")
            or child:IsA("Accessory")
            or child:IsA("Hat") then
                child:Destroy()
            end
        end

        -- 2) Shirt
        if desc.Shirt and desc.Shirt ~= 0 then
            pcall(function()
                local s = Instance.new("Shirt")
                s.ShirtTemplate = "rbxassetid://" .. tostring(desc.Shirt)
                s.Parent = char
            end)
        end

        -- 3) Pants
        if desc.Pants and desc.Pants ~= 0 then
            pcall(function()
                local p = Instance.new("Pants")
                p.PantsTemplate = "rbxassetid://" .. tostring(desc.Pants)
                p.Parent = char
            end)
        end

        -- 4) BodyColors (sadece renkler — joint yok)
        local bc = char:FindFirstChildOfClass("BodyColors")
        if not bc then
            bc = Instance.new("BodyColors")
            bc.Parent = char
        end
        pcall(function()
            bc.HeadColor3     = desc.HeadColor
            bc.TorsoColor3    = desc.TorsoColor
            bc.LeftArmColor3  = desc.LeftArmColor
            bc.RightArmColor3 = desc.RightArmColor
            bc.LeftLegColor3  = desc.LeftLegColor
            bc.RightLegColor3 = desc.RightLegColor
        end)

        -- 5) Accessories (şapka, saç, yüz vs.)
        --    Her aksesuar için yeni bir Accessory instance'ı oluştur
        local accessoryFields = {
            "Hat", "HairAccessory", "FaceAccessory",
            "NeckAccessory", "ShouldersAccessory",
            "FrontAccessory", "BackAccessory", "WaistAccessory",
        }
        for _, field in ipairs(accessoryFields) do
            local val = desc[field]
            if val and val ~= "" then
                -- Virgülle ayrılmış birden fazla ID olabilir
                for idStr in tostring(val):gmatch("[^,]+") do
                    local id = tonumber(idStr:match("%d+"))
                    if id then
                        pcall(function()
                            local acc = Instance.new("Accessory")
                            local handle = Instance.new("Part")
                            handle.Name = "Handle"
                            handle.Size = Vector3.new(1,1,1)
                            handle.Parent = acc
                            local sm = Instance.new("SpecialMesh")
                            sm.MeshType = Enum.MeshType.FileMesh
                            sm.MeshId   = "rbxassetid://" .. tostring(id)
                            sm.Parent   = handle
                            acc.Parent  = char
                        end)
                    end
                end
            end
        end

        -- 6) Face texture
        local head = char:FindFirstChild("Head")
        if head then
            local face = head:FindFirstChild("face") or head:FindFirstChildOfClass("Decal")
            if face and desc.Face and desc.Face ~= 0 then
                pcall(function()
                    face.Texture = "rbxassetid://" .. tostring(desc.Face)
                end)
            end
        end

        return true
    end

    -- ── Ana apply fonksiyonu ──────────────────────────────────
    local function applyAvatarById(userId)
        local numId = tonumber(userId)
        if not numId then return false end

        local ok, desc = pcall(Players.GetHumanoidDescriptionFromUserId, Players, numId)
        if not ok or not desc then return false end

        return applyVisualManual(desc)
    end

    -- ── Reset fonksiyonu ──────────────────────────────────────
    local function resetAvatar()
        if originalDesc then
            -- Orijinal description'ı manuel uygula (aynı güvenli yöntem)
            applyVisualManual(originalDesc)
        else
            -- Fallback: description yoksa respawn
            pcall(function() LocalPlayer:LoadCharacter() end)
        end
    end

    -- ── CharacterAdded: otomatik uygula + cosmetics ───────────
    LocalPlayer.CharacterAdded:Connect(function(char)
        -- Yeni karakterin orijinal desc'ini kaydet
        task.spawn(function()
            local hum = char:WaitForChild("Humanoid", 5)
            if hum and not originalDesc then
                pcall(function()
                    originalDesc = Players:GetHumanoidDescriptionFromHumanoid(hum)
                end)
            end
        end)

        task.wait(1)

        if lastAppliedId then
            task.spawn(function()
                applyAvatarById(lastAppliedId)
            end)
        end
        if headlessState then setHeadless(true) end
        if korbloxState  then setKorblox(true)  end
    end)

    -- ── UI Elemanları ─────────────────────────────────────────
    local playerIdInput = AvatarCharSection:Input({
        Title = "Player ID",
        Desc = "Enter a Roblox user ID",
        Icon = "id-card",
        Placeholder = "Enter ID (e.g., 1961346830)",
        Callback = function(text) currentAvatarId = text end
    })

    AvatarCharSection:Space()

    AvatarCharSection:Dropdown({
        Title = "Ready Avatars",
        Desc = "Select a preset avatar",
        Icon = "users",
        Values = dropdownItems,
        Value = "--- BOYS ---",
        Callback = function(selected)
            for _, av in ipairs(BoyAvatars) do
                if av.Name == selected then
                    playerIdInput:Set(tostring(av.ID))
                    currentAvatarId = tostring(av.ID)
                    return
                end
            end
            for _, av in ipairs(GirlAvatars) do
                if av.Name == selected then
                    playerIdInput:Set(tostring(av.ID))
                    currentAvatarId = tostring(av.ID)
                    return
                end
            end
        end
    })

    AvatarCharSection:Space()

    AvatarCharSection:Button({
        Title = "Apply Avatar",
        Desc = "Görünüm değişir — tool'lar yerinde kalır!",
        Icon = "check",
        Justify = "Center",
        Callback = function()
            if isApplying then
                WindUI:Notify({ Title = "Busy", Content = "Already applying!", Icon = "loader", Duration = 2 })
                return
            end
            if currentAvatarId == "" then
                WindUI:Notify({ Title = "Error", Content = "ID gir veya hazır avatar seç!", Icon = "alert-triangle", Duration = 3 })
                return
            end
            isApplying = true
            WindUI:Notify({ Title = "Loading", Content = "Avatar yükleniyor...", Icon = "loader", Duration = 2 })
            task.spawn(function()
                local numId = tonumber(currentAvatarId)
                local ok = applyAvatarById(currentAvatarId)
                if ok then
                    lastAppliedId = numId
                    WindUI:Notify({ Title = "Başarılı!", Content = "Avatar uygulandı! Tool'lar yerinde 👍", Icon = "check", Duration = 3 })
                else
                    WindUI:Notify({ Title = "Hata", Content = "Avatar yüklenemedi: " .. tostring(currentAvatarId), Icon = "alert-triangle", Duration = 3 })
                end
                isApplying = false
            end)
        end
    })

    AvatarCharSection:Space()

    AvatarCharSection:Button({
        Title = "Reset My Avatar",
        Desc = "Kendi orijinal görünümüne dön",
        Icon = "rotate-ccw",
        Justify = "Center",
        Callback = function()
            resetAvatar()
            lastAppliedId = nil
            WindUI:Notify({ Title = "Reset", Content = "Kendi avatarına döndün!", Icon = "check", Duration = 3 })
        end
    })

end)

-- =====================
--     MOVE TAB
-- =====================
task.spawn(function()
    local s = MoveTab:Section({ Title = "Movement Settings", Box = true, BoxBorder = true, Opened = true })
    s:Label({ Title = "Coming Soon...", Icon = "clock" })
end)

-- =====================
--    COMBAT TAB
-- =====================
task.spawn(function()
    local s = CombatTab:Section({ Title = "Combat Settings", Box = true, BoxBorder = true, Opened = true })
    s:Label({ Title = "Coming Soon...", Icon = "clock" })
end)

-- =====================
--    TARGET TAB
-- =====================
task.spawn(function()
    local s = TargetTab:Section({ Title = "Target Settings", Box = true, BoxBorder = true, Opened = true })
    s:Label({ Title = "Coming Soon...", Icon = "clock" })
end)

-- =====================
--    UTILITY TAB
-- =====================
task.spawn(function()
    local s = UtilTab:Section({ Title = "Utility Settings", Box = true, BoxBorder = true, Opened = true })
    s:Label({ Title = "Coming Soon...", Icon = "clock" })
end)

-- =====================
--    VISUAL TAB
-- =====================
task.spawn(function()
    local s = VisualTab:Section({ Title = "Visual Settings", Box = true, BoxBorder = true, Opened = true })
    s:Label({ Title = "Coming Soon...", Icon = "clock" })
end)

-- =====================
--    SKYBOX TAB
-- =====================
task.spawn(function()
    local s = SkyTab:Section({ Title = "Skybox Settings", Box = true, BoxBorder = true, Opened = true })
    s:Label({ Title = "Coming Soon...", Icon = "clock" })
end)

-- =====================
--   CROSSHAIR TAB
-- =====================
task.spawn(function()
    local s = CrossTab:Section({ Title = "Crosshair Settings", Box = true, BoxBorder = true, Opened = true })
    s:Label({ Title = "Coming Soon...", Icon = "clock" })
end)

-- =====================
--    CONFIG TAB
-- =====================
task.spawn(function()
    local s = ConfigTab:Section({ Title = "Configuration", Box = true, BoxBorder = true, Opened = true })
    s:Label({ Title = "Coming Soon...", Icon = "clock" })
end)

-- =====================
--   SETTINGS TAB
-- =====================
task.spawn(function()
    local s = SettingsTab:Section({ Title = "Settings", Box = true, BoxBorder = true, Opened = true })
    s:Label({ Title = "Coming Soon...", Icon = "clock" })
end)

HomeTab:Select()

WindUI:Notify({
    Title   = "RuzHub v2.1",
    Content = "Hoş geldin, " .. LocalPlayer.DisplayName .. "! Avatar Changer hazır 🔥",
    Icon    = "zap",
    Duration = 4,
})
