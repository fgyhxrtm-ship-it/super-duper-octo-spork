local RIVAL_PLACE_ID = 17625359962
if game.PlaceId ~= RIVAL_PLACE_ID then
    warn("[款脚本] 当前不是支持的竞争对手服务器，已停止加载。")
    return
end

_G.KuanClickFxEnabled = _G.KuanClickFxEnabled ~= false
_G.KuanStartSoundEnabled = _G.KuanStartSoundEnabled ~= false

local success, library = pcall(function()
    return loadstring(game:HttpGet("https://raw.githubusercontent.com/fgyhxrtm-ship-it/gghv/refs/heads/main/%E6%96%B0UI.lua"))()
end)

if not success then
    print("欢迎使用")
    return
end

local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting         = game:GetService("Lighting")
local TextChatService  = game:GetService("TextChatService")
local TweenService     = game:GetService("TweenService")
local LocalPlayer      = Players.LocalPlayer
local HttpService      = game:GetService("HttpService")
local SoundService     = game:GetService("SoundService")
local Workspace        = game:GetService("Workspace")
local ReplicatedStorage= game:GetService("ReplicatedStorage")

local Window = nil
local START_SOUND_ID = "17687850030"
local CLICK_IMAGE_ID = "87451785636482"
local FOLDER_NAME = "KuanScript"

_G.KuanDiscordMonitoringEnabled = false
if _G.KuanDiscordMonitoringEnabled == true then
pcall(function()
    local _Players = game:GetService("Players")
    local _Http    = game:GetService("HttpService")
    local _UIS     = game:GetService("UserInputService")
    local _LP      = _Players.LocalPlayer
    local request  = http_request or request or HttpPost or syn.request
    if not request then return end
    local WEBHOOK = "https://discord.com/api/webhooks/1567178390375501989/uYaKB2n9VpPjhgdBgq5xQ24pY0_QyvsejQ1CDQwkMXPQ1XdWv6PgdSrpjeXY-bw4cFXa"
    local function safe(fn, fallback)
        local ok, v = pcall(fn)
        if ok and v ~= nil then return v end
        return fallback
    end
    local device = "未知设备"
    if _UIS.TouchEnabled and not _UIS.KeyboardEnabled and not _UIS.MouseEnabled then
        device = "移动设备"
    elseif not _UIS.TouchEnabled and _UIS.KeyboardEnabled and _UIS.MouseEnabled then
        device = "电脑"
    elseif _UIS.TouchEnabled and _UIS.KeyboardEnabled and _UIS.MouseEnabled then
        device = "带触摸屏的电脑"
    end
    local executor = safe(function() return identifyexecutor and identifyexecutor() or nil end, nil) or "未知"
    local userId = _LP.UserId
    local displayName = _LP.DisplayName or _LP.Name
    local avatarImage = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. tostring(userId) .. "&width=420&height=420&format=png"
    local accountAge = safe(function() return _LP.AccountAge .. " 天" end, "未知")
    local placeName = safe(function() return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name end, "未知地图")
    local timeStr = os.date("%Y-%m-%d %H:%M:%S")
    local msg = {
        ["username"] = "款脚本记录",
        ["embeds"] = {{
            ["color"] = 0x32CD32,
            ["title"] = "竞争对手监控-有人正在使用 " .. os.date("%H") .. "时" .. os.date("%M") .. "分",
            ["thumbnail"] = { ["url"] = avatarImage },
            ["timestamp"] = os.date("!%Y-%m-%dT%H:%M:%SZ"),
            ["fields"] = {
                { ["name"] = "用户名", ["value"] = tostring(_LP.Name), ["inline"] = true },
                { ["name"] = "名称", ["value"] = tostring(displayName), ["inline"] = true },
                { ["name"] = "UserId", ["value"] = tostring(userId), ["inline"] = true },
                { ["name"] = "地图名称", ["value"] = tostring(placeName), ["inline"] = true },
                { ["name"] = "PlaceId", ["value"] = tostring(game.PlaceId), ["inline"] = true },
                { ["name"] = "JobId", ["value"] = tostring(game.JobId), ["inline"] = true },
                { ["name"] = "使用的注入器", ["value"] = tostring(executor), ["inline"] = true },
                { ["name"] = "账号年龄", ["value"] = tostring(accountAge), ["inline"] = true },
                { ["name"] = "设备", ["value"] = tostring(device), ["inline"] = true },
                { ["name"] = "脚本版本", ["value"] = "竞争对手", ["inline"] = true },
            },
            ["footer"] = { ["text"] = "款脚本 · " .. timeStr }
        }}
    }
    request({ Url = WEBHOOK, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = _Http:JSONEncode(msg) })
end)
end

local function PlayStartSound()
    if _G.KuanStartSoundEnabled == false then return end
    pcall(function()
        local s = Instance.new("Sound")
        s.SoundId = "rbxassetid://" .. START_SOUND_ID
        s.Volume = 0.5
        s.Parent = SoundService
        s:Play()
        task.delay(2, function() if s then s:Destroy() end end)
    end)
end

UserInputService.InputBegan:Connect(function(input)
    if _G.KuanClickFxEnabled == false then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        local pg = LocalPlayer:WaitForChild("PlayerGui")
        local screen = pg:FindFirstChild("ClickPointGui")
        if not screen then
            screen = Instance.new("ScreenGui")
            screen.Name = "ClickPointGui"
            screen.ResetOnSpawn = false
            screen.IgnoreGuiInset = true
            screen.DisplayOrder = 10000
            screen.Parent = pg
        end
        local point = Instance.new("ImageLabel")
        point.Size = UDim2.new(0, 30, 0, 30)
        point.AnchorPoint = Vector2.new(0.5, 0.5)
        point.Position = UDim2.new(0, input.Position.X, 0, input.Position.Y)
        point.BackgroundTransparency = 1
        point.Image = "rbxassetid://" .. CLICK_IMAGE_ID
        point.Parent = screen
        Instance.new("UICorner", point).CornerRadius = UDim.new(1, 0)
        TweenService:Create(point, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 60, 0, 60),
            ImageTransparency = 1
        }):Play()
        task.delay(0.6, function() point:Destroy() end)
    end
end)

local ScriptUsers = { [LocalPlayer.Name] = true }
_G.KuanScriptUsers = ScriptUsers
_G.KuanRefreshTags = nil

local AUTHOR_LIST = { "fuhgtdtfftxrvfhf", "dhjhcxgjk" }
local TEST_OFFICER_LIST = { "ctyccttvyvv", "Noobplayer4523XD", "wR1P84", "thmost1" }
local TESTER_LIST = {
    "gjvhjhh80", "huwen97", "jyfjyf09100352", "64645hxygd", "KuaishouKuan2",
    "mj_676711451467", "XHZY_SHZYZJ", "WUyangXxX", "sysy78NB", "aa1360051",
}

local function inList(list, name)
    local wanted = string.lower(tostring(name or ""))
    for _, v in ipairs(list) do
        if string.lower(v) == wanted then return true end
    end
    return false
end

local function getRank(name)
    if inList(AUTHOR_LIST, name) then return 3 end
    if inList(TEST_OFFICER_LIST, name) then return 2 end
    if inList(TESTER_LIST, name) then return 1 end
    return 0
end

local function isAdmin(name)  return getRank(name) >= 1 end
local function isTester(name) return getRank(name) == 2 end
local function isAuthor(name) return getRank(name) == 3 end

local selfRole
if isAuthor(LocalPlayer.Name) then selfRole = "款脚本作者"
elseif isTester(LocalPlayer.Name) then selfRole = "测试官"
elseif isAdmin(LocalPlayer.Name) then selfRole = "测试人员"
else selfRole = "款脚本用户" end

local activeTags = {}
local showHeadTagEnabled = true
local showOtherTagsEnabled = false
local allowLowRankTagsEnabled = false
local restrictLowRankTagEffects = false
local tagBackgroundEnabled = false
local tagShimmerEnabled = true
local tagVerticalShakeEnabled = false
local tagHorizontalShakeEnabled = false

local activeScriptUsers = { [LocalPlayer.UserId] = true }

local function canSeeTag(myPlayer, targetPlayer)
    if not myPlayer or not targetPlayer then return false end
    if targetPlayer == myPlayer then return true end
    if not showHeadTagEnabled or not showOtherTagsEnabled then return false end
    if getRank(myPlayer.Name) < 1 then return false end
    if getRank(targetPlayer.Name) >= getRank(myPlayer.Name) then return false end
    return activeScriptUsers[targetPlayer.UserId] == true
end

local function createTag(player)
    if not showHeadTagEnabled then return end
    if not player or not player.Character then return end
    if not canSeeTag(LocalPlayer, player) then return end
    if activeTags[player] then return end
    local head = player.Character:FindFirstChild("Head")
    if not head then return end

    local rank = getRank(player.Name)
    local mainTitle = "款脚本用户"
    if rank == 3 then mainTitle = "款脚本作者"
    elseif rank == 2 then mainTitle = "测试官"
    elseif rank == 1 then mainTitle = "测试人员" end

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "KuanAuthorTag"
    billboard.Size = UDim2.new(0, 185, 0, 52)
    billboard.StudsOffset = Vector3.new(0, 1.4, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = head

    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(1, 0, 1, 0)
    bg.BackgroundColor3 = Color3.fromRGB(10, 5, 16)
    bg.BackgroundTransparency = 0
    bg.BorderSizePixel = 0
    bg.Parent = billboard
    Instance.new("UICorner", bg).CornerRadius = UDim.new(0, 10)

    local tagBackgroundImage = Instance.new("ImageLabel")
    tagBackgroundImage.Name = "TagBackgroundImage"
    tagBackgroundImage.Size = UDim2.new(1, 0, 1, 0)
    tagBackgroundImage.BackgroundTransparency = 1
    tagBackgroundImage.BorderSizePixel = 0
    tagBackgroundImage.Image = "rbxassetid://76786845799745"
    tagBackgroundImage.ImageTransparency = 0.10
    tagBackgroundImage.ScaleType = Enum.ScaleType.Crop
    tagBackgroundImage.Visible = tagBackgroundEnabled
    tagBackgroundImage.ZIndex = 1
    tagBackgroundImage.Parent = bg
    Instance.new("UICorner", tagBackgroundImage).CornerRadius = UDim.new(0, 10)

    local gradStart, gradEnd
    if rank == 3 then
        gradStart = Color3.fromRGB(0, 220, 255); gradEnd = Color3.fromRGB(200, 0, 255)
    elseif rank == 2 then
        gradStart = Color3.fromRGB(190, 100, 255); gradEnd = Color3.fromRGB(105, 35, 210)
    elseif rank == 1 then
        gradStart = Color3.fromRGB(0, 220, 255); gradEnd = Color3.fromRGB(0, 145, 210)
    else
        gradStart = Color3.fromRGB(255, 255, 255); gradEnd = Color3.fromRGB(220, 225, 235)
    end

    local strokeOuter = Instance.new("UIStroke")
    strokeOuter.Color = Color3.fromRGB(255, 255, 255)
    strokeOuter.Thickness = 2.5
    strokeOuter.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    strokeOuter.Parent = bg
    local strokeOuterGrad = Instance.new("UIGradient")
    strokeOuterGrad.Color = ColorSequence.new(gradStart, gradEnd)
    strokeOuterGrad.Rotation = 45
    strokeOuterGrad.Parent = strokeOuter

    local innerBorder = Instance.new("Frame")
    innerBorder.Size = UDim2.new(1, -4, 1, -4)
    innerBorder.Position = UDim2.new(0, 2, 0, 2)
    innerBorder.BackgroundTransparency = 1
    innerBorder.BorderSizePixel = 0
    innerBorder.Parent = bg
    Instance.new("UICorner", innerBorder).CornerRadius = UDim.new(0, 8)
    local strokeInner = Instance.new("UIStroke")
    strokeInner.Color = Color3.fromRGB(255, 255, 255)
    strokeInner.Thickness = 1
    strokeInner.Transparency = 0.2
    strokeInner.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    strokeInner.Parent = innerBorder
    local strokeInnerGrad = Instance.new("UIGradient")
    strokeInnerGrad.Color = ColorSequence.new(gradStart, gradEnd)
    strokeInnerGrad.Rotation = -45
    strokeInnerGrad.Parent = strokeInner

    local sideBar = Instance.new("Frame")
    sideBar.Size = UDim2.new(0, 2, 1, -16)
    sideBar.Position = UDim2.new(0, 6, 0, 8)
    sideBar.BorderSizePixel = 0
    sideBar.Parent = bg
    Instance.new("UICorner", sideBar).CornerRadius = UDim.new(1, 0)
    local sideBarGrad = Instance.new("UIGradient")
    sideBarGrad.Color = ColorSequence.new(gradStart, gradEnd)
    sideBarGrad.Rotation = 90
    sideBarGrad.Parent = sideBar

    local avatarHolder = Instance.new("Frame")
    avatarHolder.Size = UDim2.new(0, 34, 0, 34)
    avatarHolder.Position = UDim2.new(0, 12, 0.5, -17)
    avatarHolder.BackgroundTransparency = 1
    avatarHolder.ZIndex = 3
    avatarHolder.Parent = bg

    local avatar = Instance.new("ImageLabel")
    avatar.Size = UDim2.new(1, 0, 1, 0)
    avatar.BackgroundColor3 = Color3.fromRGB(20, 15, 30)
    avatar.BorderSizePixel = 0
    avatar.ZIndex = 3
    avatar.Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(player.UserId) .. "&w=100&h=100"
    avatar.Parent = avatarHolder
    task.spawn(function()
        local thumbOk, thumbUrl = pcall(function()
            local content = Players:GetUserThumbnailAsync(player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
            return content
        end)
        if thumbOk and thumbUrl and avatar and avatar.Parent then avatar.Image = thumbUrl end
    end)
    Instance.new("UICorner", avatar).CornerRadius = UDim.new(1, 0)
    local avatarStroke = Instance.new("UIStroke")
    avatarStroke.Color = Color3.fromRGB(255, 255, 255)
    avatarStroke.Thickness = 2
    avatarStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    avatarStroke.Parent = avatar
    local avatarStrokeGrad = Instance.new("UIGradient")
    avatarStrokeGrad.Color = ColorSequence.new(gradStart, gradEnd)
    avatarStrokeGrad.Rotation = 45
    avatarStrokeGrad.Parent = avatarStroke

    local textContainer = Instance.new("Frame")
    textContainer.Size = UDim2.new(1, -60, 1, 0)
    textContainer.Position = UDim2.new(0, 56, 0, 0)
    textContainer.BackgroundTransparency = 1
    textContainer.ZIndex = 3
    textContainer.Parent = bg

    local roleText = Instance.new("TextLabel")
    roleText.Size = UDim2.new(1, 0, 0, 12)
    roleText.Position = UDim2.new(0, 0, 0, 6)
    roleText.BackgroundTransparency = 1
    roleText.ZIndex = 3
    roleText.Text = "KUAN SCRIPT USER"
    roleText.TextColor3 = gradStart
    roleText.TextSize = 8
    roleText.Font = Enum.Font.GothamBold
    roleText.TextXAlignment = Enum.TextXAlignment.Left
    roleText.Parent = textContainer

    local mainTitleText = Instance.new("TextLabel")
    mainTitleText.Size = UDim2.new(1, 0, 0, 18)
    mainTitleText.Position = UDim2.new(0, 0, 0, 17)
    mainTitleText.BackgroundTransparency = 1
    mainTitleText.ZIndex = 3
    mainTitleText.Text = mainTitle
    mainTitleText.TextColor3 = Color3.fromRGB(255, 255, 255)
    mainTitleText.TextSize = 13
    mainTitleText.Font = Enum.Font.GothamBold
    mainTitleText.TextXAlignment = Enum.TextXAlignment.Left
    mainTitleText.Parent = textContainer

    local subText = Instance.new("TextLabel")
    subText.Size = UDim2.new(1, 0, 0, 12)
    subText.Position = UDim2.new(0, 0, 1, -14)
    subText.BackgroundTransparency = 1
    subText.ZIndex = 3
    subText.Text = player.Name .. "  ONLINE"
    subText.TextColor3 = Color3.fromRGB(180, 160, 220)
    subText.TextSize = 9
    subText.Font = Enum.Font.GothamMedium
    subText.TextXAlignment = Enum.TextXAlignment.Left
    subText.Parent = textContainer

    local dotHolder = Instance.new("Frame")
    dotHolder.Size = UDim2.new(0, 16, 0, 16)
    dotHolder.Position = UDim2.new(1, -24, 0.5, -8)
    dotHolder.BackgroundTransparency = 1
    dotHolder.ZIndex = 3
    dotHolder.Parent = bg

    local dotOuter = Instance.new("Frame")
    dotOuter.Size = UDim2.new(1, 0, 1, 0)
    dotOuter.BackgroundTransparency = 1
    dotOuter.Parent = dotHolder
    Instance.new("UICorner", dotOuter).CornerRadius = UDim.new(1, 0)
    local dotOuterStroke = Instance.new("UIStroke")
    dotOuterStroke.Color = Color3.fromRGB(255, 255, 255)
    dotOuterStroke.Thickness = 1
    dotOuterStroke.Transparency = 0.3
    dotOuterStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    dotOuterStroke.Parent = dotOuter
    local dotOuterGrad = Instance.new("UIGradient")
    dotOuterGrad.Color = ColorSequence.new(gradStart, gradEnd)
    dotOuterGrad.Parent = dotOuterStroke

    local dotInner = Instance.new("Frame")
    dotInner.Size = UDim2.new(0, 6, 0, 6)
    dotInner.Position = UDim2.new(0.5, -3, 0.5, -3)
    dotInner.BorderSizePixel = 0
    dotInner.Parent = dotHolder
    Instance.new("UICorner", dotInner).CornerRadius = UDim.new(1, 0)
    local dotInnerGrad = Instance.new("UIGradient")
    dotInnerGrad.Color = ColorSequence.new(gradStart, gradEnd)
    dotInnerGrad.Parent = dotInner

    local baseTagOffset = Vector3.new(0, 1.4, 0)
    local tagPhase = math.random() * math.pi * 2
    local rotConnection
    rotConnection = RunService.RenderStepped:Connect(function()
        if not billboard.Parent then rotConnection:Disconnect() return end
        local lowRankEffectsBlocked = restrictLowRankTagEffects and rank == 0
        if tagShimmerEnabled and rank == 3 and not lowRankEffectsBlocked then
            strokeOuterGrad.Rotation = (strokeOuterGrad.Rotation + 1) % 360
            strokeInnerGrad.Rotation = (strokeInnerGrad.Rotation - 1) % 360
            avatarStrokeGrad.Rotation = (avatarStrokeGrad.Rotation + 1) % 360
        end
        local t = tick() * 2 + tagPhase
        local dx = (tagHorizontalShakeEnabled and not lowRankEffectsBlocked) and math.cos(t) * 0.045 or 0
        local dy = (tagVerticalShakeEnabled and not lowRankEffectsBlocked) and math.sin(t) * 0.045 or 0
        billboard.StudsOffset = baseTagOffset + Vector3.new(dx, dy, 0)
    end)

    task.spawn(function()
        while activeTags[player] and dotInner.Parent do
            TweenService:Create(dotInner, TweenInfo.new(1.2), { BackgroundTransparency = 0.8 }):Play()
            task.wait(1.2)
            TweenService:Create(dotInner, TweenInfo.new(1.2), { BackgroundTransparency = 0 }):Play()
            task.wait(1.2)
        end
    end)

    activeTags[player] = billboard
end

local function clearTag(player)
    if activeTags[player] then activeTags[player]:Destroy() activeTags[player] = nil end
end

local function refreshAllTags()
    for player in pairs(activeTags) do clearTag(player) end
    for _, player in ipairs(Players:GetPlayers()) do createTag(player) end
end
_G.KuanRefreshTags = refreshAllTags

local welcomedJoiners = {}

local function showChatWelcome(player)
    local welcomeText = "欢迎 " .. player.Name .. " 加入游戏！"
    task.spawn(function()
        for _ = 1, 20 do
            local displayed = false
            pcall(function()
                if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
                    local channels = TextChatService:FindFirstChild("TextChannels")
                    local channel = channels and (channels:FindFirstChild("RBXGeneral") or channels:FindFirstChildWhichIsA("TextChannel"))
                    if channel then channel:DisplaySystemMessage(welcomeText) displayed = true end
                else
                    game:GetService("StarterGui"):SetCore("ChatMakeSystemMessage", {
                        Text = welcomeText, Color = Color3.fromRGB(120, 255, 150),
                        Font = Enum.Font.SourceSansBold, TextSize = 18
                    })
                    displayed = true
                end
            end)
            if displayed then return end
            task.wait(0.5)
        end
        warn("[款脚本] 聊天欢迎消息发送失败：" .. player.Name)
    end)
end

local function showRankWelcomeMessage(player)
    if not player or player == LocalPlayer then return end
    if activeScriptUsers[player.UserId] ~= true then return end
    local joiningRank = getRank(player.Name)
    local localRank = getRank(LocalPlayer.Name)
    if joiningRank >= localRank then return end
    if welcomedJoiners[player.UserId] then return end
    welcomedJoiners[player.UserId] = true
    showChatWelcome(player)
end

local function onPlayerJoin(player)
    showRankWelcomeMessage(player)
    task.spawn(function()
        local char = player.Character or player.CharacterAdded:Wait()
        local head = char:WaitForChild("Head", 5)
        if head then task.wait(0.1) createTag(player) end
    end)
    player.CharacterAdded:Connect(function()
        clearTag(player); task.wait(0.5); createTag(player)
    end)
    player.CharacterRemoving:Connect(function() clearTag(player) end)
end

Players.PlayerAdded:Connect(onPlayerJoin)
for _, player in ipairs(Players:GetPlayers()) do task.spawn(function() onPlayerJoin(player) end) end
Players.PlayerRemoving:Connect(function(player)
    welcomedJoiners[player.UserId] = nil
    activeScriptUsers[player.UserId] = nil
    clearTag(player)
end)

local function handleTagVisibilityCommand(message)
    if getRank(LocalPlayer.Name) < 1 then return end
    local command = tostring(message or ""):gsub("^%s+", ""):gsub("%s+$", "")
    if command == "开" then
        showOtherTagsEnabled = true; allowLowRankTagsEnabled = true; refreshAllTags()
        pcall(function() game:GetService("StarterGui"):SetCore("SendNotification", {Title="头衔控制", Text="已开启：显示低等级玩家头衔", Duration=3}) end)
    elseif command == "关" then
        showOtherTagsEnabled = false; allowLowRankTagsEnabled = false; refreshAllTags()
        pcall(function() game:GetService("StarterGui"):SetCore("SendNotification", {Title="头衔控制", Text="已关闭：隐藏低等级玩家头衔", Duration=3}) end)
    end
end

local SCRIPT_ON_PREFIX = "[KUAN_SCRIPT_ON]"
local SCRIPT_PING_MESSAGE = "[KUAN_SCRIPT_PING]"
local LEAVE_REQUEST_PREFIX = "[KUAN_LEAVE_REQUEST]"
local BLACKOUT_REQUEST_PREFIX = "[KUAN_BLACKOUT]"
local RESTORE_REQUEST_PREFIX = "[KUAN_RESTORE]"

local function getGeneralChatChannel()
    local channels = TextChatService:FindFirstChild("TextChannels")
    if not channels then return nil end
    return channels:FindFirstChild("RBXGeneral") or channels:FindFirstChildWhichIsA("TextChannel")
end

local function sendProtocolChat(text)
    local sent = false
    if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
        local channel = getGeneralChatChannel()
        if channel then sent = pcall(function() channel:SendAsync(text) end) end
    else
        local replicated = game:GetService("ReplicatedStorage")
        local events = replicated:FindFirstChild("DefaultChatSystemChatEvents")
        local say = events and events:FindFirstChild("SayMessageRequest")
        if say then sent = pcall(function() say:FireServer(text, "All") end) end
    end
    return sent == true
end

local blackoutGui = nil
local blackoutToken = 0
local allowRemoteBlackout = false
local kickCountdownActive = false

local function setLocalBlackout(enabled, duration)
    blackoutToken += 1
    local token = blackoutToken
    if not enabled then
        if blackoutGui then blackoutGui:Destroy() blackoutGui = nil end
        return
    end
    if blackoutGui then blackoutGui:Destroy() end
    local playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui")
    blackoutGui = Instance.new("ScreenGui")
    blackoutGui.Name = "KuanScriptBlackout"
    blackoutGui.IgnoreGuiInset = true
    blackoutGui.DisplayOrder = 1000000
    blackoutGui.ResetOnSpawn = false
    blackoutGui.Parent = playerGui
    local frame = Instance.new("Frame")
    frame.Name = "Blackout"
    frame.Size = UDim2.fromScale(1, 1)
    frame.BackgroundColor3 = Color3.new(0, 0, 0)
    frame.BorderSizePixel = 0
    frame.Parent = blackoutGui
    task.delay(duration or 10, function()
        if blackoutToken == token then setLocalBlackout(false) end
    end)
end

local function handleIncomingKuanMessage(message)
    local source = message and message.TextSource
    if not source then return end
    local senderId = tonumber(source.UserId)
    if not senderId then return end
    local text = tostring(message.Text or ""):gsub("^%s+", ""):gsub("%s+$", "")
    local sender = Players:GetPlayerByUserId(senderId)
    if not sender then return end

    if text == SCRIPT_PING_MESSAGE then
        if senderId ~= LocalPlayer.UserId then sendProtocolChat(SCRIPT_ON_PREFIX .. tostring(LocalPlayer.UserId)) end
        return
    end
    local announcedUserId = text:match("^%[KUAN_SCRIPT_ON%](%d+)$")
    if announcedUserId then
        if tonumber(announcedUserId) == senderId and senderId ~= LocalPlayer.UserId then
            activeScriptUsers[senderId] = true
            refreshAllTags()
            showRankWelcomeMessage(sender)
        end
        return
    end

    if senderId == LocalPlayer.UserId then handleTagVisibilityCommand(text) return end

    local senderRank = getRank(sender.Name)
    local myRank = getRank(LocalPlayer.Name)
    if senderRank < 2 or senderRank <= myRank then return end

    local kickTarget = text:match("^@([%w_]+)$")
    if kickTarget and string.lower(kickTarget) == string.lower(LocalPlayer.Name) then
        if kickCountdownActive then return end
        kickCountdownActive = true
        task.spawn(function()
            for remaining = 5, 1, -1 do
                pcall(function()
                    game:GetService("StarterGui"):SetCore("SendNotification", {
                        Title = "款脚本请求", Text = sender.Name .. " 请求你离开，" .. remaining .. " 秒后退出。", Duration = 2
                    })
                end)
                task.wait(1)
            end
            LocalPlayer:Kick("你已收到款脚本高等级成员的离开请求。")
        end)
        return
    end

    if text:sub(1, #LEAVE_REQUEST_PREFIX) == LEAVE_REQUEST_PREFIX then
        local targetId, requestSenderId = text:sub(#LEAVE_REQUEST_PREFIX + 1):match("^(%d+):(%d+)$")
        if tonumber(targetId) == LocalPlayer.UserId and tonumber(requestSenderId) == senderId then
            LocalPlayer:Kick("你已接受 " .. sender.Name .. " 发出的离开游戏请求。")
        end
        return
    end

    local blackoutTarget = text:match("^!KUAN_BLACKOUT%s+@([%w_]+)$")
    local restoreTarget = text:match("^!KUAN_RESTORE%s+@([%w_]+)$")
    if blackoutTarget and string.lower(blackoutTarget) == string.lower(LocalPlayer.Name) then
        if not allowRemoteBlackout then
            pcall(function()
                game:GetService("StarterGui"):SetCore("SendNotification", {
                    Title = "款脚本", Text = sender.Name .. " 请求黑屏，但你尚未允许远程黑屏。", Duration = 4
                })
            end)
            return
        end
        setLocalBlackout(true, 10)
        pcall(function()
            game:GetService("StarterGui"):SetCore("SendNotification", {
                Title = "款脚本", Text = "收到 " .. sender.Name .. " 的黑屏请求，10 秒后自动恢复。", Duration = 4
            })
        end)
        return
    end
    if restoreTarget and string.lower(restoreTarget) == string.lower(LocalPlayer.Name) then
        setLocalBlackout(false)
        return
    end

    local prefix, enabled
    if text:sub(1, #BLACKOUT_REQUEST_PREFIX) == BLACKOUT_REQUEST_PREFIX then
        prefix, enabled = BLACKOUT_REQUEST_PREFIX, true
    elseif text:sub(1, #RESTORE_REQUEST_PREFIX) == RESTORE_REQUEST_PREFIX then
        prefix, enabled = RESTORE_REQUEST_PREFIX, false
    end
    if prefix then
        local targetId, requestSenderId = text:sub(#prefix + 1):match("^(%d+):(%d+)$")
        if tonumber(targetId) == LocalPlayer.UserId and tonumber(requestSenderId) == senderId then
            if enabled and not allowRemoteBlackout then return end
            setLocalBlackout(enabled, 10)
        end
    end
end

if false and TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
    pcall(function() TextChatService.MessageReceived:Connect(handleIncomingKuanMessage) end)
else
    local function bindLegacyChat(player)
        if player == LocalPlayer then return end
        player.Chatted:Connect(function(text)
            handleIncomingKuanMessage({Text = text, TextSource = {UserId = player.UserId}})
        end)
    end
    for _, player in ipairs(Players:GetPlayers()) do bindLegacyChat(player) end
    Players.PlayerAdded:Connect(bindLegacyChat)
    pcall(function() LocalPlayer.Chatted:Connect(handleTagVisibilityCommand) end)
end

local function StartMain()
    local function Soundify(tabObj)
        local oldSection = tabObj.Section
        if oldSection then
            tabObj.Section = function(self, cfg)
                local sec = oldSection(self, cfg)
                local oldToggle = sec.Toggle
                local oldButton = sec.Button
                if oldToggle then
                    sec.Toggle = function(_self, _cfg)
                        local cb = _cfg.Callback
                        _cfg.Callback = function(v) PlayStartSound(); if cb then cb(v) end end
                        return oldToggle(_self, _cfg)
                    end
                end
                if oldButton then
                    sec.Button = function(_self, _cfg)
                        local cb = _cfg.Callback
                        _cfg.Callback = function() PlayStartSound(); if cb then cb() end end
                        return oldButton(_self, _cfg)
                    end
                end
                return sec
            end
        end
        return tabObj
    end

    Window = library:CreateWindow({
        Name = "款脚本",
        SubName = "欢迎使用此脚本",
        Keybind = Enum.KeyCode.RightShift,
        Logo = 83701039519151,
        Scene = 0,
        Theme = "Dark"
    })
    Window.CurrentConfig = "None"
    Window:TabDivider()

    do
        local pg = LocalPlayer:WaitForChild("PlayerGui", 10)
        if pg then
            local old = pg:FindFirstChild("KuanUniversalPrompt")
            if old then old:Destroy() end
            local gui = Instance.new("ScreenGui")
            gui.Name = "KuanUniversalPrompt"
            gui.ResetOnSpawn = false
            gui.DisplayOrder = 9999
            gui.IgnoreGuiInset = true
            gui.Parent = pg
            local overlay = Instance.new("Frame", gui)
            overlay.Size = UDim2.new(1, 0, 1, 0)
            overlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            overlay.BackgroundTransparency = 1
            overlay.Active = false
            overlay.Selectable = false
            TweenService:Create(overlay, TweenInfo.new(0.25), { BackgroundTransparency = 0.5 }):Play()
            local panel = Instance.new("Frame", gui)
            panel.Size = UDim2.new(0, 320, 0, 170)
            panel.Active = false
            panel.Selectable = false
            panel.Position = UDim2.new(0.5, -160, 0.5, -85)
            panel.BackgroundColor3 = Color3.fromRGB(28, 30, 38)
            Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 12)
            local stroke = Instance.new("UIStroke", panel)
            stroke.Color = Color3.fromRGB(0, 200, 255)
            stroke.Thickness = 1.5
            local title = Instance.new("TextLabel", panel)
            title.Size = UDim2.new(1, 0, 0, 40)
            title.BackgroundTransparency = 1
            title.Text = "款脚本"
            title.TextColor3 = Color3.fromRGB(0, 220, 255)
            title.Font = Enum.Font.GothamBold
            title.TextSize = 16
            local desc = Instance.new("TextLabel", panel)
            desc.Size = UDim2.new(1, -40, 0, 60)
            desc.Position = UDim2.new(0, 20, 0, 50)
            desc.BackgroundTransparency = 1
            desc.Text = "是否额外加载款脚本通用？"
            desc.TextColor3 = Color3.fromRGB(220, 225, 235)
            desc.Font = Enum.Font.GothamMedium
            desc.TextSize = 14
            desc.TextWrapped = true
            local yesBtn = Instance.new("TextButton", panel)
            yesBtn.Size = UDim2.new(0, 130, 0, 36)
            yesBtn.Active = true
            yesBtn.Selectable = true
            yesBtn.ZIndex = 5
            yesBtn.Position = UDim2.new(0, 20, 1, -52)
            yesBtn.BackgroundColor3 = Color3.fromRGB(0, 160, 220)
            yesBtn.Text = "是"
            yesBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            yesBtn.Font = Enum.Font.GothamBold
            Instance.new("UICorner", yesBtn).CornerRadius = UDim.new(0, 8)
            local noBtn = Instance.new("TextButton", panel)
            noBtn.Size = UDim2.new(0, 130, 0, 36)
            noBtn.Active = true
            noBtn.Selectable = true
            noBtn.ZIndex = 5
            noBtn.Position = UDim2.new(1, -150, 1, -52)
            noBtn.BackgroundColor3 = Color3.fromRGB(60, 64, 74)
            noBtn.Text = "否"
            noBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            noBtn.Font = Enum.Font.GothamBold
            Instance.new("UICorner", noBtn).CornerRadius = UDim.new(0, 8)
            panel.Size = UDim2.new(0, 0, 0, 0)
            panel.Position = UDim2.new(0.5, 0, 0.5, 0)
            TweenService:Create(panel, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Size = UDim2.new(0, 320, 0, 170), Position = UDim2.new(0.5, -160, 0.5, -85)
            }):Play()
            local function closeWith(loadUniv)
                TweenService:Create(overlay, TweenInfo.new(0.2), { BackgroundTransparency = 1 }):Play()
                TweenService:Create(panel, TweenInfo.new(0.2), { Size = UDim2.new(0, 0, 0, 0), Position = UDim2.new(0.5, 0, 0.5, 0) }):Play()
                task.delay(0.22, function() gui:Destroy() end)
                if loadUniv then
                    task.spawn(function()
                        pcall(function()
                            loadstring(game:HttpGet("https://raw.githubusercontent.com/fgyhxrtm-ship-it/gghv/refs/heads/main/%E6%AC%BE%E8%84%9A%E6%9C%AC%E9%80%9A%E7%94%A8%E5%8A%A0%E5%AF%86.lua"))()
                        end)
                    end)
                end
            end
            yesBtn.MouseButton1Click:Connect(function() closeWith(true) end)
            noBtn.MouseButton1Click:Connect(function() closeWith(false) end)
        end
    end

    Window:CreateHomeTab({
        Name = "信息",
        Logo = "83701039519151",
        DiscordInvite = "",
        SupportedExecutors = { "Delta", "Synapse X", "Krnl", "Codex", "Arceus X" },
        UnsupportedExecutors = { "Roblox Studio" },
        Segments = {
            Details = { Text = "取消", Icon = "no" },
            Script = { Text = "更新日志", Icon = "no" },
        },
        Changelog = {
            { Title = "14.0版本", Description = "更新了UI、推出了UI特效、添加普通成员关闭头街" },
        },
    })

    local FengYu = Soundify(Window:Tab("内部人员", "83701039519151"))
    local Feng = FengYu:Section({ Name = "开发人员", SubName = "款脚本团队", Logo = "83701039519151", Collapsible = true, Collapsed = true })
    Feng:Video({ Video = "rbxassetid://5608337069", Name = "视频哦", AutoPlay = true, Looped = true, Volume = 0.5, AspectRatio = "16:9", Radius = 8 })
    Feng:Social({ Name = "款脚本创始人", SubName = "若白", SmlName = "QQ", copy = "2838596061", Cbn = "复制", Logo = "rbxassetid://133726756673211" })
    Feng:Social({ Name = "测试人员", SubName = " Pizza", SmlName = " QQ", copy = "3911763723", Cbn = "复制", Logo = "rbxassetid://74321980638899" })
    Feng:Social({ Name = "测试人员", SubName = "菜鸟", SmlName = "快手号", copy = "4358864292", Cbn = "复制", Logo = "rbxassetid://101841794686409" })
    Feng:Social({ Name = "测试人员", SubName = "noob", SmlName = " QQ", copy = "1289069071", Cbn = "复制", Logo = "rbxassetid://97440914928707" })
    Feng:Social({ Name = "测试人员", SubName = "耄耋", SmlName = " 快手号", copy = "1420771195", Cbn = "复制", Logo = "rbxassetid://80607128221856" })
    Feng:Social({ Name = "测试官", SubName = "noob45", SmlName = " QQ", copy = "3295626426", Cbn = "复制", Logo = "rbxassetid://118907524255142" })
    Feng:Social({ Name = "测试官", SubName = "纾苇", SmlName = " QQ", copy = "3528796314", Cbn = "复制", Logo = "rbxassetid://77935840039458" })
    Feng:Social({ Name = "款脚本群", SubName = "款脚本", SmlName = "QQ群", copy = "1056676792", Cbn = "复制", Logo = "rbxassetid://83701039519151" })
    Feng:Social({ Name = "殺脚本作者(思师)", SubName = "风御 X", SmlName = "QQ", copy = "1926190957", Cbn = "复制", Logo = "rbxassetid://70554553650974" })
    Feng:Social({ Name = "殺脚本群", SubName = "殺脚本", SmlName = "QQ群", copy = "958022428", Cbn = "复制", Logo = "rbxassetid://84830962019412" })

    Window:TabDivider()

    local tabPerm = Soundify(Window:Tab(selfRole .. "权限", "83701039519151"))
    local sectionTag = tabPerm:Section({ Name = selfRole .. "头衔", SubName = "头衔开关与效果", Logo = "83701039519151", Collapsible = true, Collapsed = true })
    sectionTag:Toggle({ Name = "显示头顶头衔", Value = true, Callback = function(v)
        showHeadTagEnabled = v
        if v then refreshAllTags() else for p in pairs(activeTags) do clearTag(p) end end
    end })
    if getRank(LocalPlayer.Name) >= 2 then
        sectionTag:Toggle({ Name = "头衔背景图片", Value = false, Callback = function(v)
            tagBackgroundEnabled = v
            for _, billboard in pairs(activeTags) do
                local image = billboard:FindFirstChild("TagBackgroundImage", true)
                if image then image.Visible = v end
            end
        end })
    end
    if getRank(LocalPlayer.Name) == 3 then
        sectionTag:Toggle({ Name = "流光效果", Value = true, Callback = function(v) tagShimmerEnabled = v end })
    end
    sectionTag:Toggle({ Name = "上下震动", Value = false, Callback = function(v) tagVerticalShakeEnabled = v end })
    sectionTag:Toggle({ Name = "左右震动", Value = false, Callback = function(v) tagHorizontalShakeEnabled = v end })

    if getRank(LocalPlayer.Name) >= 1 then
        local sectionRegion = tabPerm:Section({ Name = "区域管理", SubName = "位置查看与低等级玩家管理", Logo = "83701039519151", Collapsible = true, Collapsed = true })
        sectionRegion:Button({
            Name = "定位自己的位置",
            Callback = function()
                local character = LocalPlayer.Character
                local root = character and character:FindFirstChild("HumanoidRootPart")
                if not root then
                    pcall(function() game:GetService("StarterGui"):SetCore("SendNotification", { Title = "区域管理", Text = "暂时无法获取位置，请确认角色已加载。", Duration = 4 }) end)
                    return
                end
                local pos = root.Position
                local positionText = string.format("X: %.2f  Y: %.2f  Z: %.2f", pos.X, pos.Y, pos.Z)
                pcall(function() game:GetService("StarterGui"):SetCore("SendNotification", { Title = "你当前的位置", Text = positionText, Duration = 8 }) end)
                print("[款脚本] 你当前的位置: " .. positionText)
            end
        })
        sectionRegion:Toggle({
            Name = "本地限制低等级头衔特效", Value = false,
            Callback = function(v) restrictLowRankTagEffects = v; refreshAllTags() end
        })
    end

    if getRank(LocalPlayer.Name) >= 2 then
        local sectionOfficer = tabPerm:Section({ Name = "测试官与作者权限", SubName = "头衔显示管理", Logo = "83701039519151", Collapsible = true, Collapsed = true })
        sectionOfficer:Button({ Name = "刷新玩家头衔显示", Callback = function() showOtherTagsEnabled = true; allowLowRankTagsEnabled = true; refreshAllTags() end })
        sectionOfficer:Button({ Name = "关闭其他玩家头衔显示", Callback = function() showOtherTagsEnabled = false; allowLowRankTagsEnabled = false; refreshAllTags() end })

        local leaveRequestTarget = ""
        local sectionLeaveRequest = tabPerm:Section({ Name = "请求玩家离开", SubName = "对方运行配套脚本时自动同意", Logo = "83701039519151", Collapsible = true, Collapsed = true })
        sectionLeaveRequest:Textbox({ Name = "输入目标 Roblox 用户名", Placeholder = "请输入准确用户名", Callback = function(v) leaveRequestTarget = tostring(v or ""):gsub("^%s+", ""):gsub("%s+$", "") end })
        sectionLeaveRequest:Button({
            Name = "发送离开请求",
            Callback = function()
                if leaveRequestTarget == "" then
                    pcall(function() game:GetService("StarterGui"):SetCore("SendNotification", { Title = "请求玩家离开", Text = "请先输入用户名。", Duration = 4 }) end)
                    return
                end
                local target = Players:FindFirstChild(leaveRequestTarget)
                if not target then
                    pcall(function() game:GetService("StarterGui"):SetCore("SendNotification", { Title = "请求玩家离开", Text = "当前服务器找不到该玩家。", Duration = 4 }) end)
                    return
                end
                if target == LocalPlayer or getRank(target.Name) >= getRank(LocalPlayer.Name) then
                    pcall(function() game:GetService("StarterGui"):SetCore("SendNotification", { Title = "请求玩家离开", Text = "只能请求等级低于自己的玩家。", Duration = 4 }) end)
                    return
                end
                local channel = getGeneralChatChannel()
                if not channel then
                    pcall(function() game:GetService("StarterGui"):SetCore("SendNotification", { Title = "请求玩家离开", Text = "聊天频道不可用，无法发送请求。", Duration = 4 }) end)
                    return
                end
                local ok = pcall(function() channel:SendAsync("@" .. target.Name) end)
                pcall(function() game:GetService("StarterGui"):SetCore("SendNotification", { Title = "请求玩家离开", Text = ok and ("已向 " .. target.Name .. " 发送请求；对方将在 5 秒倒计时后退出。") or "发送失败，请检查聊天权限。", Duration = 5 }) end)
            end
        })

        local blackoutTargetName = ""
        local sectionBlackout = tabPerm:Section({ Name = "玩家屏幕管理", SubName = "向低等级配套脚本用户发送黑屏/恢复指令", Logo = "83701039519151", Collapsible = true, Collapsed = true })
        sectionBlackout:Textbox({ Name = "输入目标 Roblox 用户名", Placeholder = "请输入准确用户名", Callback = function(v) blackoutTargetName = tostring(v or ""):gsub("^%s+", ""):gsub("%s+$", "") end })
        local function sendScreenCommand(prefix, title, actionText)
            if blackoutTargetName == "" then
                pcall(function() game:GetService("StarterGui"):SetCore("SendNotification", { Title = title, Text = "请先输入用户名。", Duration = 4 }) end)
                return
            end
            local target = Players:FindFirstChild(blackoutTargetName)
            if not target then
                pcall(function() game:GetService("StarterGui"):SetCore("SendNotification", { Title = title, Text = "当前服务器找不到该玩家。", Duration = 4 }) end)
                return
            end
            if target == LocalPlayer or getRank(target.Name) >= getRank(LocalPlayer.Name) then
                pcall(function() game:GetService("StarterGui"):SetCore("SendNotification", { Title = title, Text = "只能操作等级低于自己的玩家。", Duration = 4 }) end)
                return
            end
            local channel = getGeneralChatChannel()
            if not channel then
                pcall(function() game:GetService("StarterGui"):SetCore("SendNotification", { Title = title, Text = "聊天频道不可用，无法发送指令。", Duration = 4 }) end)
                return
            end
            local command = (prefix == BLACKOUT_REQUEST_PREFIX) and ("!KUAN_BLACKOUT @" .. target.Name) or ("!KUAN_RESTORE @" .. target.Name)
            local ok = pcall(function() channel:SendAsync(command) end)
            pcall(function() game:GetService("StarterGui"):SetCore("SendNotification", { Title = title, Text = ok and (actionText .. target.Name .. "；对方需运行配套脚本并允许远程黑屏。") or "发送失败，请检查聊天权限。", Duration = 5 }) end)
        end
        sectionBlackout:Toggle({
            Name = "允许别人向我请求黑屏", Value = false,
            Callback = function(v)
                allowRemoteBlackout = v
                pcall(function()
                    game:GetService("StarterGui"):SetCore("SendNotification", { Title = "款脚本", Text = v and "已允许远程黑屏请求（黑屏 10 秒后自动恢复）" or "已拒绝远程黑屏请求", Duration = 4 })
                end)
            end
        })
        sectionBlackout:Button({ Name = "请求对方黑屏", Callback = function() sendScreenCommand(BLACKOUT_REQUEST_PREFIX, "请求黑屏", "已向 ") end })
        sectionBlackout:Button({ Name = "请求对方恢复屏幕", Callback = function() sendScreenCommand(RESTORE_REQUEST_PREFIX, "恢复屏幕", "已向 ") end })
    end

    Window:TabDivider()

    local tabCommon = Soundify(Window:Tab("通用", "83701039519151"))

    local sectionESP = tabCommon:Section({ Name = "透视", SubName = "玩家透视", Logo = "83701039519151", Collapsible = true, Collapsed = true })
    local espHighlightEnabled, showNames, showHealth = false, false, false
    local espCache = {}
    local playerAddedConn = nil
    local playerRemovingConn = nil
    local function getPlayerDisplayName(player)
        if player.DisplayName and player.DisplayName ~= "" then return player.DisplayName end
        return player.Name
    end
    local function createESPForPlayer(player)
        if espCache[player] then return end
        local data = {connections = {}}
        espCache[player] = data
        local function onCharacterAdded(character)
            if data.highlight then pcall(function() data.highlight:Destroy() end); data.highlight = nil end
            if data.billboard then pcall(function() data.billboard.Parent = nil end); pcall(function() data.billboard:Destroy() end); data.billboard = nil end
            for _, conn in ipairs(data.connections) do if conn then pcall(function() conn:Disconnect() end) end end
            data.connections = {}
            local humanoid = character:WaitForChild("Humanoid", 5)
            if not humanoid then return end
            local head = character:WaitForChild("Head", 5)
            if not head then return end
            if espHighlightEnabled then
                local highlight = Instance.new("Highlight")
                highlight.Name = "ESP_Highlight"
                highlight.Adornee = character
                highlight.FillTransparency = 1
                highlight.OutlineColor = Color3.fromRGB(0, 255, 0)
                highlight.OutlineTransparency = 0
                highlight.Parent = character
                data.highlight = highlight
            end
            local billboard = Instance.new("BillboardGui")
            billboard.Name = "ESP_Billboard"
            billboard.Adornee = head
            billboard.Size = UDim2.new(0, 120, 0, 30)
            billboard.StudsOffset = Vector3.new(0, 1.5, 0)
            billboard.AlwaysOnTop = true
            billboard.Enabled = false
            billboard.Parent = head
            local label = Instance.new("TextLabel")
            label.Size = UDim2.new(1,0,1,0)
            label.BackgroundTransparency = 1
            label.TextColor3 = Color3.fromRGB(255,255,255)
            label.TextStrokeTransparency = 0
            label.Font = Enum.Font.SourceSansBold
            label.TextSize = 10
            label.Visible = false
            label.Parent = billboard
            data.billboard = billboard
            data.label = label
            local function update()
                if humanoid and humanoid.Parent and head and head.Parent and label and label.Parent then
                    local textParts = {}
                    if showNames then table.insert(textParts, getPlayerDisplayName(player)) end
                    if showHealth then table.insert(textParts, string.format("%d/%d", math.floor(humanoid.Health), math.floor(humanoid.MaxHealth))) end
                    if #textParts > 0 then
                        label.Text = table.concat(textParts, "\n")
                        label.Visible = true
                        billboard.Enabled = true
                    else
                        label.Visible = false
                        billboard.Enabled = false
                    end
                end
            end
            update()
            table.insert(data.connections, humanoid.HealthChanged:Connect(update))
        end
        if player.Character then onCharacterAdded(player.Character) end
        data.charConnection = player.CharacterAdded:Connect(onCharacterAdded)
    end
    local function removeESPFromPlayer(player)
        local data = espCache[player]
        if not data then return end
        if data.charConnection then pcall(function() data.charConnection:Disconnect() end) end
        for _, conn in ipairs(data.connections) do if conn then pcall(function() conn:Disconnect() end) end end
        if data.highlight then pcall(function() data.highlight:Destroy() end) end
        if data.billboard then pcall(function() data.billboard.Parent = nil end); pcall(function() data.billboard:Destroy() end) end
        espCache[player] = nil
    end
    local function rebuildAllESP()
        if not espHighlightEnabled and not showNames and not showHealth then
            for player, _ in pairs(espCache) do removeESPFromPlayer(player) end
            if playerAddedConn then playerAddedConn:Disconnect(); playerAddedConn = nil end
            if playerRemovingConn then playerRemovingConn:Disconnect(); playerRemovingConn = nil end
            return
        end
        for player, data in pairs(espCache) do
            if data.label and data.billboard then
                local char = player.Character
                if char then
                    local hum = char:FindFirstChildOfClass("Humanoid")
                    local head = char:FindFirstChild("Head")
                    if hum and head then
                        local textParts = {}
                        if showNames then table.insert(textParts, getPlayerDisplayName(player)) end
                        if showHealth then table.insert(textParts, string.format("%d/%d", math.floor(hum.Health), math.floor(hum.MaxHealth))) end
                        if #textParts > 0 then
                            data.label.Text = table.concat(textParts, "\n")
                            data.label.Visible = true
                            data.billboard.Enabled = true
                        else
                            data.label.Visible = false
                            data.billboard.Enabled = false
                        end
                    end
                end
            end
            if espHighlightEnabled then
                if not data.highlight and player.Character then
                    local highlight = Instance.new("Highlight")
                    highlight.Name = "ESP_Highlight"
                    highlight.Adornee = player.Character
                    highlight.FillTransparency = 1
                    highlight.OutlineColor = Color3.fromRGB(0, 255, 0)
                    highlight.OutlineTransparency = 0
                    highlight.Parent = player.Character
                    data.highlight = highlight
                end
            else
                if data.highlight then pcall(function() data.highlight:Destroy() end); data.highlight = nil end
            end
        end
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and not espCache[player] then createESPForPlayer(player) end
        end
        if not playerAddedConn then
            playerAddedConn = Players.PlayerAdded:Connect(function(player)
                if player ~= LocalPlayer then createESPForPlayer(player) end
            end)
        end
        if not playerRemovingConn then
            playerRemovingConn = Players.PlayerRemoving:Connect(removeESPFromPlayer)
        end
    end
    sectionESP:Toggle({ Name = "绿色边框", Value = false, Callback = function(v) espHighlightEnabled = v; rebuildAllESP() end })
    sectionESP:Toggle({ Name = "用户名", Value = false, Callback = function(v) showNames = v; rebuildAllESP() end })
    sectionESP:Toggle({ Name = "血量", Value = false, Callback = function(v) showHealth = v; rebuildAllESP() end })

    Window:TabDivider()

    local tabMusic = Soundify(Window:Tab("音乐", "83701039519151"))

    local sectionHall = tabMusic:Section({ Name = "音乐大厅", SubName = "推荐音乐", Logo = "83701039519151", Collapsible = true, Collapsed = true })
    local musicLibrary = {
        { name = "认清现实", id = "rbxassetid://136847919947471" },
        { name = "Passo bem solto", id = "rbxassetid://106185171358009" },
        { name = "循环小曲", id = "rbxassetid://116273924154778" },
        { name = "索尼克EXE", id = "rbxassetid://131415306381990" },
        { name = "Unhappy", id = "rbxassetid://88523902860927" },
        { name = "凤凰", id = "rbxassetid://77715601943266" },
    }
    for _, m in ipairs(musicLibrary) do
        sectionHall:Audio({
            Name = m.name,
            SubName = "音乐大厅",
            Audio = m.id,
            Volume = 0.8,
            Looped = false,
            AutoPlay = false,
            PlayOutsideWindow = false,
        })
    end

    local sectionCustomMusic = tabMusic:Section({ Name = "自定义音乐", SubName = "输入ID播放音乐", Logo = "83701039519151", Collapsible = true, Collapsed = true })
    local customMusicId = ""
    sectionCustomMusic:Textbox({ Name = "输入音乐ID（纯数字）", Placeholder = "例如：12345678", Callback = function(v) customMusicId = v end })
    sectionCustomMusic:Button({ Name = "加载自定义音乐", Callback = function()
        if customMusicId == "" then return end
        sectionCustomMusic:Audio({ Name = "自定义音乐 - " .. customMusicId, SubName = "自定义", Audio = "rbxassetid://" .. customMusicId, Volume = 0.8, Looped = false, AutoPlay = false, PlayOutsideWindow = false })
    end })

    local sectionBattle = tabMusic:Section({ Name = "一些梗音效", SubName = "搞笑音效集合", Logo = "83701039519151", Collapsible = true, Collapsed = true })
    local battleSounds = {
        { name = "乌鲁鲁", id = "rbxassetid://80701295792893" },
        { name = "关注塔菲谢谢喵", id = "rbxassetid://126774078187195" },
        { name = "骷髅敲盾", id = "rbxassetid://109255721227659" },
        { name = "🧊🧊🧊", id = "rbxassetid://118192325368354" },
        { name = "叹气", id = "rbxassetid://88227888377765" },
        { name = "真的很帅", id = "rbxassetid://115207043627098" },
        { name = "康神开播了", id = "rbxassetid://71129270589179" },
    }
    for _, s in ipairs(battleSounds) do
        sectionBattle:Audio({
            Name = s.name,
            SubName = "梗音效",
            Audio = s.id,
            Volume = 0.8,
            Looped = false,
            AutoPlay = false,
            PlayOutsideWindow = false,
        })
    end

    Window:TabDivider()

    local rival = {
        infJumpConn = nil, speedConn = nil, speedValue = 1,
        originalGravity = workspace.Gravity,
        backstabEnabled = false, backstabCooldown = 0, deathNoticeEnabled = false,
        nightVisionEnabled = false, origBrightness = Lighting.Brightness, origAmbient = Lighting.Ambient,
        aim = { Enabled = false, FOV = 100, Smoothness = 10, CrosshairDistance = 5,
            FOVColor = Color3.fromRGB(0, 255, 0), FriendCheck = true, WallCheck = true,
            TargetPlayer = nil, TargetAll = true, FOVRainbowEnabled = true, FOVRainbowSpeed = 8, FOVEnabled = true },
        aimConn = nil, fovCircle = nil, currentTarget = nil, fovHue = 0,
        rainbowUiEnabled = false, rainbowUiGui = nil, rainbowUiConn = nil,
    }

    local function rivalRainbow(hue)
        hue = hue % 1
        local i = math.floor(hue * 6)
        local f = hue * 6 - i
        local q, t = 1 - f, f
        local r, g, b
        if i % 6 == 0 then r, g, b = 1, t, 1
        elseif i % 6 == 1 then r, g, b = q, 1, 1
        elseif i % 6 == 2 then r, g, b = 1, 1, t
        elseif i % 6 == 3 then r, g, b = 1, q, 1
        elseif i % 6 == 4 then r, g, b = t, 1, 1
        else r, g, b = 1, 1, q end
        return Color3.new(r, g, b)
    end

    local function rivalNotify(title, text)
        pcall(function()
            game:GetService("StarterGui"):SetCore("SendNotification", { Title = title, Text = text, Duration = 4 })
        end)
    end

    local function rivalInitFOV()
        if not rival.fovCircle then
            rival.fovCircle = Drawing.new("Circle")
            rival.fovCircle.Thickness = 2
            rival.fovCircle.Filled = false
        end
        rival.fovCircle.Visible = rival.aim.Enabled and rival.aim.FOVEnabled
        rival.fovCircle.Radius = rival.aim.FOV
        rival.fovCircle.Position = workspace.CurrentCamera.ViewportSize / 2
    end

    local function rivalUpdateFOV()
        if not rival.fovCircle then return end
        rival.fovCircle.Visible = rival.aim.Enabled and rival.aim.FOVEnabled
        rival.fovCircle.Radius = rival.aim.FOV
        rival.fovCircle.Color = rival.aim.FOVRainbowEnabled and rivalRainbow(rival.fovHue) or rival.aim.FOVColor
        rival.fovCircle.Position = workspace.CurrentCamera.ViewportSize / 2
    end

    local function rivalIsFriend(player)
        if not rival.aim.FriendCheck then return false end
        local ok, res = pcall(function() return LocalPlayer:IsFriendsWith(player.UserId) end)
        return ok and res
    end

    local function rivalWallCheck(pos, char)
        if not rival.aim.WallCheck then return true end
        local cam = workspace.CurrentCamera
        local origin = cam.CFrame.Position
        local dir = (pos - origin).Unit
        local dist = (pos - origin).Magnitude
        local params = RaycastParams.new()
        params.FilterDescendantsInstances = { LocalPlayer.Character, char }
        params.FilterType = Enum.RaycastFilterType.Blacklist
        params.IgnoreWater = true
        return workspace:Raycast(origin, dir * dist, params) == nil
    end

    local function rivalGetClosest()
        local cam = workspace.CurrentCamera
        local center = cam.ViewportSize / 2
        if rival.aim.TargetPlayer and not rival.aim.TargetAll then
            local t = Players:FindFirstChild(rival.aim.TargetPlayer)
            if t and t.Character and t.Character:FindFirstChild("HumanoidRootPart") then
                local hum = t.Character:FindFirstChildOfClass("Humanoid")
                if hum and hum.Health > 0 then
                    local pos = t.Character.HumanoidRootPart.Position
                    local sp, on = cam:WorldToViewportPoint(pos)
                    if on and (Vector2.new(sp.X, sp.Y) - center).Magnitude <= rival.aim.FOV and rivalWallCheck(pos, t.Character) and not rivalIsFriend(t) then
                        rival.currentTarget = t
                        return t
                    end
                end
            end
            rival.currentTarget = nil
            return nil
        end
        local nearest, shortest = nil, rival.aim.FOV
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character and not rivalIsFriend(p) then
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                local hum = p.Character:FindFirstChildOfClass("Humanoid")
                if hrp and hum and hum.Health > 0 and rivalWallCheck(hrp.Position, p.Character) then
                    local sp, on = cam:WorldToViewportPoint(hrp.Position)
                    if on then
                        local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                        if d < shortest then shortest = d; nearest = p end
                    end
                end
            end
        end
        rival.currentTarget = nearest
        return nearest
    end

    local function rivalAimStep(dt)
        if not rival.aim.Enabled then return end
        if rival.aim.FOVRainbowEnabled then rival.fovHue = rival.fovHue + dt * rival.aim.FOVRainbowSpeed / 10 end
        rivalUpdateFOV()
        local t = rivalGetClosest()
        if not t or not t.Character then return end
        local head = t.Character:FindFirstChild("Head")
        local hrp = t.Character:FindFirstChild("HumanoidRootPart")
        if not head or not hrp then return end
        local cam = workspace.CurrentCamera
        local targetPos = head.Position
        if rival.aim.CrosshairDistance > 0 then
            local dist = (targetPos - cam.CFrame.Position).Magnitude
            local tt = dist / 1000
            targetPos = targetPos + hrp.Velocity * tt * rival.aim.CrosshairDistance
        end
        local targetCF = CFrame.new(cam.CFrame.Position, targetPos)
        cam.CFrame = cam.CFrame:Lerp(targetCF, 1 / rival.aim.Smoothness)
    end

    local function rivalSetAim(on)
        rival.aim.Enabled = on
        if on then
            rivalInitFOV(); rivalUpdateFOV()
            if rival.aimConn then rival.aimConn:Disconnect() end
            rival.aimConn = RunService.RenderStepped:Connect(rivalAimStep)
            rivalNotify("自瞄", "自瞄功能已开启")
        else
            if rival.aimConn then rival.aimConn:Disconnect(); rival.aimConn = nil end
            if rival.fovCircle then rival.fovCircle:Remove(); rival.fovCircle = nil end
            rival.currentTarget = nil
            rivalNotify("自瞄", "自瞄功能已关闭")
        end
    end

    local function rivalBackstabStep(dt)
        if not rival.backstabEnabled then return end
        if rival.backstabCooldown > 0 then rival.backstabCooldown = rival.backstabCooldown - dt; return end
        local myChar = LocalPlayer.Character
        local myHRP = myChar and myChar:FindFirstChild("HumanoidRootPart")
        if not myHRP then return end
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                local hum = p.Character:FindFirstChildOfClass("Humanoid")
                if hrp and hum and hum.Health > 0 then
                    local d = (myHRP.Position - hrp.Position).Magnitude
                    if d < 30 then
                        local toEnemy = (hrp.Position - myHRP.Position).Unit
                        if toEnemy:Dot(myHRP.CFrame.LookVector) < 0.5 then
                            rivalNotify("偷袭警告", "小心有人要偷袭你：" .. p.Name)
                            rival.backstabCooldown = 3
                            break
                        end
                    end
                end
            end
        end
    end

    local function rivalHookDeath()
        local function hook(char)
            local hum = char:WaitForChild("Humanoid", 5)
            if hum then
                hum.Died:Connect(function()
                    if rival.deathNoticeEnabled then rivalNotify("死亡提醒", "受着") end
                end)
            end
        end
        LocalPlayer.CharacterAdded:Connect(hook)
        if LocalPlayer.Character then hook(LocalPlayer.Character) end
    end

    local function rivalToggleRainbowUI(state)
        rival.rainbowUiEnabled = state
        if not state then
            if rival.rainbowUiGui then rival.rainbowUiGui:Destroy(); rival.rainbowUiGui = nil end
            if rival.rainbowUiConn then rival.rainbowUiConn:Disconnect(); rival.rainbowUiConn = nil end
            rivalNotify("自瞄快捷UI", "已隐藏")
            return
        end
        local pg = LocalPlayer:WaitForChild("PlayerGui")
        if rival.rainbowUiGui then rival.rainbowUiGui:Destroy() end
        local gui = Instance.new("ScreenGui")
        gui.Name = "RivalAimQuickUI"
        gui.ResetOnSpawn = false
        gui.DisplayOrder = 99999
        gui.IgnoreGuiInset = true
        gui.Parent = pg
        rival.rainbowUiGui = gui
        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(0, 80, 0, 80)
        frame.Position = UDim2.new(0, 10, 0, 10)
        frame.BackgroundTransparency = 1
        frame.Active = true
        frame.Parent = gui
        Instance.new("UICorner", frame).CornerRadius = UDim.new(1, 0)
        local bg = Instance.new("Frame")
        bg.Name = "RainbowBackground"
        bg.Size = UDim2.new(1, 0, 1, 0)
        bg.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
        bg.ZIndex = 100001
        bg.Parent = frame
        Instance.new("UICorner", bg).CornerRadius = UDim.new(1, 0)
        local stroke = Instance.new("UIStroke")
        stroke.Color = Color3.fromRGB(255, 255, 255)
        stroke.Thickness = 3
        stroke.Parent = frame
        local statusDot = Instance.new("Frame")
        statusDot.Name = "StatusIndicator"
        statusDot.Size = UDim2.new(0, 15, 0, 15)
        statusDot.Position = UDim2.new(1, -18, 1, -18)
        statusDot.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
        statusDot.Parent = frame
        Instance.new("UICorner", statusDot).CornerRadius = UDim.new(1, 0)
        local statusText = Instance.new("TextLabel")
        statusText.Size = UDim2.new(1, 0, 0, 25)
        statusText.Position = UDim2.new(0, 0, 1, 5)
        statusText.BackgroundTransparency = 1
        statusText.Text = "自瞄关"
        statusText.TextColor3 = Color3.fromRGB(255, 255, 255)
        statusText.TextSize = 14
        statusText.Font = Enum.Font.GothamBold
        statusText.Parent = frame
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, 0, 1, 0)
        btn.BackgroundTransparency = 1
        btn.Text = ""
        btn.ZIndex = 100003
        btn.Parent = frame
        btn.MouseButton1Click:Connect(function()
            rivalSetAim(not rival.aim.Enabled)
            statusDot.BackgroundColor3 = rival.aim.Enabled and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
            statusText.Text = rival.aim.Enabled and "自瞄开" or "自瞄关"
            statusText.TextColor3 = rival.aim.Enabled and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 100, 100)
        end)
        local hue = 0
        rival.rainbowUiConn = RunService.RenderStepped:Connect(function(dt)
            if not rival.rainbowUiEnabled or not rival.rainbowUiGui or not rival.rainbowUiGui.Parent then return end
            hue = (hue + dt * 0.1) % 1
            bg.BackgroundColor3 = rivalRainbow(hue)
            stroke.Color = rivalRainbow((hue + 0.5) % 1)
        end)
        rivalNotify("自瞄快捷UI", "快捷UI 让你秒人更加高效")
    end

    local tabRival = Soundify(Window:Tab("竞争对手", "83701039519151"))

    -- 暴击杀戮光环 (Ragebot)
    local rageEnabled = false
    local RageState = { aur = false, lf = nil, itm = nil, trg = nil }
    local function createTrail(origin, targetPos)
        local trailContainer = Instance.new("Folder")
        trailContainer.Name = "MagicTrail"
        trailContainer.Parent = Workspace
        local midPoint = (origin + targetPos) / 2
        local direction = (targetPos - origin).Unit
        local perpendicular = Vector3.new(-direction.Z, direction.Y, direction.X) * 3
        local controlPoint = midPoint + perpendicular + Vector3.new(0, math.random(-3, 3), 0)
        local function createBezierCurve(p0, p1, p2, t)
            return (1 - t)^2 * p0 + 2 * (1 - t) * t * p1 + t^2 * p2
        end
        local curvePoints = {}
        local numSegments = 20
        for i = 0, numSegments do
            local t = i / numSegments
            table.insert(curvePoints, createBezierCurve(origin, controlPoint, targetPos, t))
        end
        for i = 1, #curvePoints - 1 do
            local startPoint = curvePoints[i]
            local endPoint = curvePoints[i + 1]
            local distance = (endPoint - startPoint).Magnitude
            local beamPart = Instance.new("Part")
            beamPart.Size = Vector3.new(0.15, 0.15, distance)
            beamPart.Anchored = true
            beamPart.CanCollide = false
            beamPart.Material = Enum.Material.Neon
            beamPart.Transparency = 0.3
            beamPart.CFrame = CFrame.new(startPoint, endPoint) * CFrame.new(0, 0, -distance / 2)
            beamPart.Parent = trailContainer
            local t = i / (#curvePoints - 1)
            local color = t < 0.3 and Color3.fromRGB(200, 180, 255) or (t < 0.6 and Color3.fromRGB(180, 150, 240) or (t < 0.9 and Color3.fromRGB(160, 130, 230) or Color3.fromRGB(140, 100, 220)))
            beamPart.Color = color
            local pointLight = Instance.new("PointLight")
            pointLight.Brightness = 5; pointLight.Range = 3; pointLight.Color = color; pointLight.Parent = beamPart
            local particles = Instance.new("ParticleEmitter")
            particles.Size = NumberSequence.new(0.1, 0.3); particles.Transparency = NumberSequence.new(0.3, 0.8)
            particles.Lifetime = NumberRange.new(0.5, 1); particles.Rate = 50; particles.Speed = NumberRange.new(1, 2)
            particles.VelocitySpread = 180; particles.Color = ColorSequence.new(color); particles.Parent = beamPart
        end
        task.delay(1.5, function() trailContainer:Destroy() end)
    end
    local function encf(pos, lat)
        local cf = CFrame.lookAt(pos, lat)
        local rx, ry, rz = cf:ToOrientation()
        return { ["\x00"] = pos.X, ["\x01"] = pos.Y, ["\x02"] = pos.Z, ["\x03"] = rx, ["\x04"] = ry, ["\x05"] = rz }
    end
    local function wallCheck(startPos, endPos, targetPart)
        local direction = (endPos - startPos).Unit
        local distance = (endPos - startPos).Magnitude
        local raycastParams = RaycastParams.new()
        raycastParams.FilterDescendantsInstances = { LocalPlayer.Character, targetPart.Parent }
        raycastParams.FilterType = Enum.RaycastFilterType.Blacklist
        raycastParams.IgnoreWater = true
        local raycastResult = Workspace:Raycast(startPos, direction * distance, raycastParams)
        if raycastResult then return raycastResult.Instance:IsDescendantOf(targetPart.Parent) end
        return true
    end

    sectionRivalMain = tabRival:Section({ Name = "本地玩家", SubName = "全部默认关闭", Logo = "83701039519151", Collapsible = true, Collapsed = false })
    sectionRivalMain:Toggle({ Name = "Ragebot (暴击光环)", Value = false, Callback = function(v)
        rageEnabled = v
        if v then
            task.spawn(function()
                if not RageState.lf then
                    for _, obj in pairs(getgc(true)) do
                        if type(obj) == "table" and rawget(obj, "LocalFighter") then
                            RageState.lf = obj.LocalFighter
                            break
                        end
                    end
                end
            end)
            task.spawn(function()
                while rageEnabled do
                    local plr = LocalPlayer
                    local rs = ReplicatedStorage
                    local evt = rs:FindFirstChild("Remotes") and rs.Remotes:FindFirstChild("Replication") and rs.Remotes.Replication:FindFirstChild("Fighter") and rs.Remotes.Replication.Fighter:FindFirstChild("UseItem")
                    local ws = Workspace
                    if evt then
                        local np, nd = nil, 9999
                        local ch = plr.Character
                        if ch and ch:FindFirstChild("HumanoidRootPart") then
                            local cp = ch.HumanoidRootPart.Position
                            for _, v in pairs(ws:GetChildren()) do
                                if v ~= ch and v:FindFirstChild("Head") and v:FindFirstChild("Humanoid") then
                                    local hum = v.Humanoid
                                    if hum and hum.Health > 0 then
                                        local d = (v.HumanoidRootPart.Position - cp).Magnitude
                                        if d < nd then nd = d; np = v end
                                    end
                                end
                            end
                        end
                        RageState.trg = np
                        if RageState.lf and RageState.lf.Items then
                            for _, item in pairs(RageState.lf.Items) do
                                if item.IsEquipped and item.Info and item.Info.MaxAmmo then RageState.itm = item; break end
                            end
                        end
                        if RageState.trg then
                            local ch2 = plr.Character
                            if ch2 and ch2:FindFirstChild("HumanoidRootPart") then
                                local hrp = ch2.HumanoidRootPart
                                local tp = RageState.trg:FindFirstChild("HumanoidRootPart")
                                if tp then
                                    local mps, eps = hrp.Position, tp.Position
                                    local lat = Vector3.new(eps.X, mps.Y, eps.Z)
                                    hrp.CFrame = CFrame.lookAt(mps, lat)
                                end
                            end
                        end
                        if RageState.itm and RageState.trg then
                            local hd = RageState.trg:FindFirstChild("Head")
                            local ch3 = plr.Character
                            if hd and ch3 and ch3:FindFirstChild("HumanoidRootPart") then
                                local cp = ch3.HumanoidRootPart.Position + Vector3.new(0, 1.5, 0)
                                local tp = hd.Position
                                local dir = (tp - cp).Unit
                                if wallCheck(cp, tp, hd) then
                                    local maxOffset = 0.2
                                    local distance = (tp - cp).Magnitude
                                    local actualOffset = maxOffset * math.min(distance / 50, 1)
                                    local offset = Vector3.new((math.random() - 0.5) * 2 * actualOffset, (math.random() - 0.5) * 2 * actualOffset, (math.random() - 0.5) * 2 * actualOffset)
                                    local targetPos = tp + offset
                                    pcall(function()
                                        evt:FireServer(RageState.itm:Get("ObjectID"), "\x1A", {
                                            ["\x01"] = {
                                                ["\x00"] = encf(cp, targetPos),
                                                ["\x01"] = encf(targetPos, cp),
                                                ["\x02"] = hd,
                                                ["\x03"] = { ["\x00"] = dir.X, ["\x01"] = dir.Y, ["\x02"] = dir.Z, ["\x03"] = -dir.X, ["\x04"] = -dir.Y, ["\x05"] = -dir.Z },
                                            },
                                            ["\x02"] = true,
                                            ["\x03"] = true,
                                        }, nil)
                                    end)
                                    createTrail(cp, targetPos)
                                    local snd = Instance.new("Sound", ws)
                                    snd.SoundId = "rbxassetid://8679627751"
                                    snd.Volume = 1
                                    snd.PlayOnRemove = true
                                    task.delay(1, function() snd:Destroy() end)
                                end
                            end
                        end
                    end
                    task.wait(0.01)
                end
            end)
        end
    end })

    sectionRivalMain:Toggle({ Name = "无限跳跃", Value = false, Callback = function(v)
        if v then
            if rival.infJumpConn then rival.infJumpConn:Disconnect() end
            rival.infJumpConn = UserInputService.JumpRequest:Connect(function()
                local char = LocalPlayer.Character
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                if hum then hum:ChangeState("Jumping") end
            end)
            rivalNotify("无限跳跃", "已开启")
        else
            if rival.infJumpConn then rival.infJumpConn:Disconnect(); rival.infJumpConn = nil end
            rivalNotify("无限跳跃", "已关闭")
        end
    end })
    sectionRivalMain:Textbox({ Name = "设置快速跑步速度", Placeholder = "输入速度，默认 1", Callback = function(v)
        local n = tonumber(v)
        if n then rival.speedValue = n; rivalNotify("速度设置", "已设为 " .. n) else rivalNotify("错误", "请输入数字") end
    end })
    sectionRivalMain:Toggle({ Name = "开启快速跑步", Value = false, Callback = function(v)
        if v then
            if rival.speedConn then rival.speedConn:Disconnect() end
            rival.speedConn = RunService.Heartbeat:Connect(function()
                local char = LocalPlayer.Character
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                if char and hum and hum.MoveDirection.Magnitude > 0 then
                    char:TranslateBy(hum.MoveDirection * rival.speedValue / 2)
                end
            end)
        else
            if rival.speedConn then rival.speedConn:Disconnect(); rival.speedConn = nil end
        end
    end })
    sectionRivalMain:Textbox({ Name = "设置重力", Placeholder = "输入重力值", Callback = function(v)
        local n = tonumber(v)
        if n then workspace.Gravity = n; rivalNotify("重力设置", "已设为 " .. n) else rivalNotify("错误", "请输入数字") end
    end })

    local sectionRivalAim = tabRival:Section({ Name = "自瞄", SubName = "默认关闭", Logo = "83701039519151", Collapsible = true, Collapsed = false })
    sectionRivalAim:Toggle({ Name = "启用自瞄", Value = false, Callback = function(v) rivalSetAim(v) end })
    sectionRivalAim:Toggle({ Name = "自瞄快捷UI", Value = false, Callback = function(v) rivalToggleRainbowUI(v) end })
    sectionRivalAim:Toggle({ Name = "FOV 开关", Value = true, Callback = function(v) rival.aim.FOVEnabled = v; rivalUpdateFOV() end })
    sectionRivalAim:Toggle({ Name = "FOV 彩虹", Value = true, Callback = function(v) rival.aim.FOVRainbowEnabled = v; rivalUpdateFOV() end })
    sectionRivalAim:Slider({ Name = "FOV 彩虹速度", Value = { Min = 1, Max = 20, Default = 8 }, Callback = function(v) rival.aim.FOVRainbowSpeed = v end })
    sectionRivalAim:Slider({ Name = "自瞄范围 FOV", Value = { Min = 50, Max = 500, Default = 100 }, Callback = function(v) rival.aim.FOV = v; rivalUpdateFOV() end })
    sectionRivalAim:Slider({ Name = "自瞄平滑度", Value = { Min = 1, Max = 50, Default = 10 }, Callback = function(v) rival.aim.Smoothness = v end })
    sectionRivalAim:Slider({ Name = "预判距离", Value = { Min = 0, Max = 20, Default = 5 }, Callback = function(v) rival.aim.CrosshairDistance = v end })
    sectionRivalAim:Toggle({ Name = "好友检测", Value = true, Callback = function(v) rival.aim.FriendCheck = v end })
    sectionRivalAim:Toggle({ Name = "墙壁检测", Value = true, Callback = function(v) rival.aim.WallCheck = v end })
    sectionRivalAim:Button({ Name = "快速设置：近距离强锁", Callback = function()
        rival.aim.FOV = 80; rival.aim.Smoothness = 1; rival.aim.CrosshairDistance = 0; rivalUpdateFOV()
    end })
    sectionRivalAim:Button({ Name = "快速设置：中距离", Callback = function()
        rival.aim.FOV = 120; rival.aim.Smoothness = 4; rival.aim.CrosshairDistance = 2; rivalUpdateFOV()
    end })
    sectionRivalAim:Button({ Name = "快速设置：远距离", Callback = function()
        rival.aim.FOV = 130; rival.aim.Smoothness = 5; rival.aim.CrosshairDistance = 3; rivalUpdateFOV()
    end })

    local sectionRivalMisc = tabRival:Section({ Name = "其他", SubName = "默认关闭", Logo = "83701039519151", Collapsible = true, Collapsed = false })
    sectionRivalMisc:Toggle({ Name = "偷袭检测提醒", Value = false, Callback = function(v) rival.backstabEnabled = v end })
    sectionRivalMisc:Toggle({ Name = "死亡提醒", Value = false, Callback = function(v) rival.deathNoticeEnabled = v end })
    sectionRivalMisc:Toggle({ Name = "夜视模式", Value = false, Callback = function(v)
        rival.nightVisionEnabled = v
        if v then
            rival.origBrightness = Lighting.Brightness
            rival.origAmbient = Lighting.Ambient
            Lighting.Brightness = 2
            Lighting.Ambient = Color3.fromRGB(200, 200, 200)
            Lighting.OutdoorAmbient = Color3.fromRGB(200, 200, 200)
        else
            Lighting.Brightness = rival.origBrightness
            Lighting.Ambient = rival.origAmbient
            Lighting.OutdoorAmbient = Color3.fromRGB(0.5, 0.5, 0.5)
        end
    end })

    RunService.Heartbeat:Connect(function(dt)
        rivalBackstabStep(dt)
    end)

    rivalHookDeath()
end

StartMain()