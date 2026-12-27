local RIVAL_PLACE_ID = 17625359962
if game.PlaceId ~= RIVAL_PLACE_ID then
    warn("[款脚本] 当前不是支持的竞争对手服务器，已停止加载。")
    return
end

_G.KuanClickFxEnabled = _G.KuanClickFxEnabled ~= false
_G.KuanStartSoundEnabled = _G.KuanStartSoundEnabled ~= false

local success, library = pcall(function()
    return loadstring(game:HttpGet("https://raw.githubusercontent.com/fgyhxrtm-ship-it/gghv/refs/heads/main/UI.lua"))()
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

local activeScriptUsers = { [LocalPlayer.UserId] = true }
local SCRIPT_ON_PREFIX = "[KUAN_SCRIPT_ON]"
local SCRIPT_PING_MESSAGE = "[KUAN_SCRIPT_PING]"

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

local function showScriptWelcomeMessage(player)
    if not player or player == LocalPlayer then return end
    if activeScriptUsers[player.UserId] ~= true then return end
    if welcomedJoiners[player.UserId] then return end
    welcomedJoiners[player.UserId] = true
    showChatWelcome(player)
end

local function onPlayerJoin(player)
    showScriptWelcomeMessage(player)
end

Players.PlayerAdded:Connect(onPlayerJoin)
for _, player in ipairs(Players:GetPlayers()) do
    if player ~= LocalPlayer then task.spawn(function() onPlayerJoin(player) end) end
end
Players.PlayerRemoving:Connect(function(player)
    welcomedJoiners[player.UserId] = nil
    activeScriptUsers[player.UserId] = nil
end)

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

local function handleIncomingKuanMessage(message)
    local source = message and message.TextSource
    if not source then return end
    local senderId = tonumber(source.UserId)
    if not senderId or senderId == LocalPlayer.UserId then return end
    local text = tostring(message.Text or ""):gsub("^%s+", ""):gsub("%s+$", "")
    local sender = Players:GetPlayerByUserId(senderId)
    if not sender then return end

    if text == SCRIPT_PING_MESSAGE then
        sendProtocolChat(SCRIPT_ON_PREFIX .. tostring(LocalPlayer.UserId))
        return
    end
    local announcedUserId = text:match("^%[KUAN_SCRIPT_ON%](%d+)$")
    if announcedUserId and tonumber(announcedUserId) == senderId then
        activeScriptUsers[senderId] = true
        showScriptWelcomeMessage(sender)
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
Feng:Social({ Name = "款脚本创始人", SubName = "若白", SmlName = "QQ", copy = "2838596061", Cbn = "复制", Logo = "rbxassetid://109499250004424" })
Feng:Social({ Name = "款脚本群", SubName = "款脚本", SmlName = "QQ群", copy = "1056676792", Cbn = "复制", Logo = "rbxassetid://83701039519151" })

Window:TabDivider()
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
local sectionNetease
xpcall(function()
    local MusicService = {}
    local RequestFn = request or http_request or (http and http.request)
    local GetAsset = getcustomasset or getsynasset
    local MUSIC_DIR = "KuanScript/music"
    pcall(function()
        if isfolder and makefolder then
            if not isfolder("KuanScript") then makefolder("KuanScript") end
            if not isfolder(MUSIC_DIR) then makefolder(MUSIC_DIR) end
        end
    end)

    local function apiGet(path, params)
        if not RequestFn then return nil end
        local qs = {}
        for k, v in pairs(params or {}) do qs[#qs + 1] = k .. "=" .. HttpService:UrlEncode(tostring(v)) end
        local url = "https://music.163.com" .. path
        if #qs > 0 then url = url .. "?" .. table.concat(qs, "&") end
        local ok, resp = pcall(function()
            return RequestFn({
                Url = url, Method = "GET",
                Headers = {
                    ["User-Agent"] = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/120.0 Safari/537.36",
                    ["Referer"] = "https://music.163.com/",
                    ["Cookie"] = "NMTID=1; os=pc; appver=2.0.2",
                },
            })
        end)
        if not ok or type(resp) ~= "table" then return nil end
        local body = resp.Body or resp.body
        if type(body) ~= "string" or body == "" then return nil end
        local ok2, decoded = pcall(function() return HttpService:JSONDecode(body) end)
        if not ok2 then return nil end
        return decoded
    end

    function MusicService.Search(keyword, limit)
        limit = limit or 10
        local data = apiGet("/api/search/get", { s = keyword, type = 1, limit = limit, offset = 0 })
        if not data or not data.result or not data.result.songs then return {} end
        local out = {}
        for _, s in ipairs(data.result.songs) do
            local artist = ""
            if s.artists and s.artists[1] then artist = s.artists[1].name or "" end
            table.insert(out, { id = tostring(s.id), name = s.name or "", artist = artist, album = (s.album and s.album.name) or "", duration = (tonumber(s.duration) or 0) / 1000 })
        end
        return out
    end

    function MusicService.GetUrl(songId)
        local data = apiGet("/api/song/enhance/player/url", { id = songId, ids = "[" .. tostring(songId) .. "]", br = 128000 })
        local url = data and data.data and data.data[1] and data.data[1].url
        if not url or url == "" then
            data = apiGet("/api/song/enhance/player/url/v1", { id = songId, ids = "[" .. tostring(songId) .. "]", level = "standard", encodeType = "mp3" })
            url = data and data.data and data.data[1] and data.data[1].url
        end
        return url
    end

    function MusicService.Download(songId, url)
        if not RequestFn or not GetAsset or type(writefile) ~= "function" then return nil end
        local path = MUSIC_DIR .. "/" .. tostring(songId) .. ".mp3"
        if isfile and isfile(path) then
            local ok, asset = pcall(function() return GetAsset(path) end)
            if ok and type(asset) == "string" and asset ~= "" then return asset end
        end
        local ok, resp = pcall(function()
            return RequestFn({ Url = url, Method = "GET", Headers = { ["User-Agent"] = "Mozilla/5.0", ["Referer"] = "https://music.163.com/" } })
        end)
        if not ok or type(resp) ~= "table" then return nil end
        local body = resp.Body or resp.body
        if type(body) ~= "string" or #body < 500 then return nil end
        local wok = pcall(function() writefile(path, body) end)
        if not wok then return nil end
        local aok, asset = pcall(function() return GetAsset(path) end)
        if aok and type(asset) == "string" and asset ~= "" then return asset end
        return nil
    end

    MusicService.CurrentSound = nil
    function MusicService.Stop()
        if MusicService.CurrentSound then
            pcall(function() MusicService.CurrentSound:Stop() end)
            pcall(function() MusicService.CurrentSound:Destroy() end)
            MusicService.CurrentSound = nil
        end
    end

    function MusicService.PlayAsync(songId, volume, onDone)
        task.spawn(function()
            MusicService.Stop()
            local url = MusicService.GetUrl(songId)
            if not url or url == "" then if onDone then onDone(false, "无可用播放地址") end return end
            local asset = MusicService.Download(songId, url)
            if not asset then if onDone then onDone(false, "下载失败") end return end
            local s = Instance.new("Sound")
            s.SoundId = asset
            s.Volume = volume or 0.8
            s.Parent = SoundService
            s:Play()
            MusicService.CurrentSound = s
            if onDone then onDone(true) end
        end)
    end

    local MusicLyricState = {
        Enabled3D = true, Enabled2D = true,
        Mode = "固定跟随", Distance = 10, Scale = 100,
        Karaoke = true, ShowTranslation = true,
        Lyrics = {}, CurrentIndex = 0, CurrentSongId = nil,
        Generation = 0, FixedCFrame = nil, Loaded = false,
        Source = "NONE", LastLineChange = 0, CurrentTitle = "",
        NextFlashTime = 0,
        OffsetX = 0, OffsetY = 0, OffsetZ = 0,
    }
    local MusicLyricsCache = {}

    local function EscapeRich(text) return tostring(text or ""):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;") end

    local function ParseLRC(content)
        local lyrics = {}
        content = tostring(content or ""):gsub("\r\n", "\n"):gsub("\r", "\n")
        for rawLine in (content .. "\n"):gmatch("(.-)\n") do
            local text = rawLine:gsub("%b[]", ""):match("^%s*(.-)%s*$") or ""
            local found = false
            for m, s, frac in rawLine:gmatch("%[(%d+):(%d+)[%.:](%d+)%]") do
                found = true
                local fracN = tonumber(frac) or 0
                if #frac == 1 then fracN = fracN / 10 elseif #frac == 2 then fracN = fracN / 100 else fracN = fracN / (10 ^ #frac) end
                local t = (tonumber(m) or 0) * 60 + (tonumber(s) or 0) + fracN
                if text ~= "" then table.insert(lyrics, { start = t, text = text, words = nil }) end
            end
            if not found then
                for m, s in rawLine:gmatch("%[(%d+):(%d+)%]") do
                    local t = (tonumber(m) or 0) * 60 + (tonumber(s) or 0)
                    if text ~= "" then table.insert(lyrics, { start = t, text = text, words = nil }) end
                end
            end
        end
        table.sort(lyrics, function(a, b) return a.start < b.start end)
        for i, line in ipairs(lyrics) do
            local nxt = lyrics[i + 1]
            line.finish = nxt and nxt.start or (line.start + 8)
            line.duration = math.max(0.2, line.finish - line.start)
        end
        return lyrics
    end

    local function ParseYRC(content)
        local lyrics = {}
        content = tostring(content or ""):gsub("\r\n", "\n"):gsub("\r", "\n")
        for rawLine in (content .. "\n"):gmatch("(.-)\n") do
            if rawLine:sub(1, 1) ~= "{" then
                local lineStart, lineDuration, body = rawLine:match("^%[(%d+),(%d+)%](.+)$")
                if lineStart and lineDuration and body then
                    local words, full = {}, ""
                    for ws, wd, wt in body:gmatch("%((%d+),(%d+),[^%)]*%)([^%(]*)") do
                        wt = tostring(wt or "")
                        if wt ~= "" then
                            full = full .. wt
                            table.insert(words, { start = (tonumber(ws) or 0) / 1000, duration = math.max(0.01, (tonumber(wd) or 0) / 1000), text = wt })
                        end
                    end
                    if full ~= "" then
                        local st = (tonumber(lineStart) or 0) / 1000
                        local du = (tonumber(lineDuration) or 0) / 1000
                        table.insert(lyrics, { start = st, finish = st + math.max(du, 0.2), duration = math.max(du, 0.2), text = full, words = words })
                    end
                end
            end
        end
        table.sort(lyrics, function(a, b) return a.start < b.start end)
        return lyrics
    end

    local function AttachTranslation(lyrics, translation)
        if type(lyrics) ~= "table" or type(translation) ~= "table" then return end
        for _, line in ipairs(lyrics) do
            local best, bestDist = nil, 999
            for _, tr in ipairs(translation) do
                local d = math.abs((tr.start or 0) - (line.start or 0))
                if d < bestDist then bestDist = d; best = tr.text end
                if tr.start > line.start + 0.5 then break end
            end
            if bestDist <= 0.45 then line.translation = best end
        end
    end

    local function FetchLyrics(songId)
        songId = tostring(songId or "")
        if songId == "" then return nil end
        if MusicLyricsCache[songId] then return MusicLyricsCache[songId] end
        local data = apiGet("/api/song/lyric/v1", { id = songId, cp = "false", tv = 0, lv = 0, rv = 0, kv = 0, yv = 0, ytv = 0, yrv = 0 })
        if type(data) ~= "table" then data = apiGet("/api/song/lyric", { id = songId, lv = -1, kv = -1, tv = -1 }) end
        if type(data) ~= "table" then return nil end
        local lyrics, source = {}, "LRC"
        local yrc = data.yrc and data.yrc.lyric
        if type(yrc) == "string" and yrc ~= "" then
            local p = ParseYRC(yrc)
            if #p > 0 then lyrics = p; source = "YRC" end
        end
        if #lyrics == 0 then
            local lrc = data.lrc and data.lrc.lyric
            if type(lrc) == "string" then lyrics = ParseLRC(lrc) end
        end
        local trText = (data.tlyric and data.tlyric.lyric) or (data.ytlrc and data.ytlrc.lyric)
        if type(trText) == "string" and trText ~= "" then AttachTranslation(lyrics, ParseLRC(trText)) end
        local res = { lyrics = lyrics, source = source }
        MusicLyricsCache[songId] = res
        return res
    end

    local function FindActiveLine(lyrics, pos)
        if type(lyrics) ~= "table" or #lyrics == 0 then return 0 end
        local low, high, result = 1, #lyrics, 0
        while low <= high do
            local mid = math.floor((low + high) / 2)
            if lyrics[mid].start <= pos then result = mid; low = mid + 1 else high = mid - 1 end
        end
        return result
    end

    local function BuildKaraoke(line, pos)
        if not MusicLyricState.Karaoke or type(line.words) ~= "table" or #line.words == 0 then return EscapeRich(line.text) end
        local out = {}
        for _, w in ipairs(line.words) do
            local txt = EscapeRich(w.text)
            local st = w.start or 0
            local fi = st + (w.duration or 0)
            if pos >= fi then table.insert(out, '<font color="#F5F5F8">' .. txt .. "</font>")
            elseif pos >= st then table.insert(out, '<font color="#E01A3F">' .. txt .. "</font>")
            else table.insert(out, '<font color="#777780">' .. txt .. "</font>") end
        end
        return table.concat(out)
    end

    local function LoadLyrics(songId)
        songId = tostring(songId or "")
        if songId == "" then return end
        MusicLyricState.Generation = MusicLyricState.Generation + 1
        local gen = MusicLyricState.Generation
        MusicLyricState.CurrentSongId = songId
        MusicLyricState.Lyrics = {}
        MusicLyricState.CurrentIndex = 0
        MusicLyricState.Loaded = false
        MusicLyricState.FixedCFrame = nil
        MusicLyricState.NextFlashTime = 0
        MusicLyricState.OffsetX = 0
        MusicLyricState.OffsetY = 0
        MusicLyricState.OffsetZ = 0
        task.spawn(function()
            local ok, res = pcall(FetchLyrics, songId)
            if gen ~= MusicLyricState.Generation then return end
            if ok and type(res) == "table" then
                MusicLyricState.Lyrics = res.lyrics or {}
                MusicLyricState.Source = res.source or "LRC"
            else
                MusicLyricState.Lyrics = {}
            end
            MusicLyricState.Loaded = true
            MusicLyricState.CurrentIndex = 0
        end)
    end

    local function ClearLyrics()
        MusicLyricState.Lyrics = {}
        MusicLyricState.CurrentIndex = 0
        MusicLyricState.CurrentSongId = nil
        MusicLyricState.Loaded = false
        MusicLyricState.FixedCFrame = nil
        MusicLyricState.NextFlashTime = 0
        MusicLyricState.OffsetX = 0
        MusicLyricState.OffsetY = 0
        MusicLyricState.OffsetZ = 0
    end

    local Lyric2DGui = Instance.new("ScreenGui")
    Lyric2DGui.Name = "CART3R_2D_LYRICS"
    Lyric2DGui.ResetOnSpawn = false
    Lyric2DGui.IgnoreGuiInset = true
    Lyric2DGui.DisplayOrder = 999999
    Lyric2DGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

    local Lyric2DRoot = Instance.new("Frame")
    Lyric2DRoot.AnchorPoint = Vector2.new(0.5, 1)
    Lyric2DRoot.Position = UDim2.new(0.5, 0, 1, -82)
    Lyric2DRoot.Size = UDim2.new(0.94, 0, 0, 118)
    Lyric2DRoot.BackgroundTransparency = 1
    Lyric2DRoot.Visible = false
    Lyric2DRoot.Parent = Lyric2DGui

    local Lyric2DGlow = Instance.new("TextLabel")
    Lyric2DGlow.BackgroundTransparency = 1
    Lyric2DGlow.Position = UDim2.fromOffset(0, 15)
    Lyric2DGlow.Size = UDim2.new(1, 0, 0, 46)
    Lyric2DGlow.Font = Enum.Font.GothamBold
    Lyric2DGlow.TextSize = 22
    Lyric2DGlow.TextWrapped = true
    Lyric2DGlow.TextXAlignment = Enum.TextXAlignment.Center
    Lyric2DGlow.TextYAlignment = Enum.TextYAlignment.Center
    Lyric2DGlow.TextColor3 = Color3.fromRGB(255, 20, 50)
    Lyric2DGlow.TextTransparency = 0.68
    Lyric2DGlow.Parent = Lyric2DRoot

    local Lyric2DCurrent = Instance.new("TextLabel")
    Lyric2DCurrent.BackgroundTransparency = 1
    Lyric2DCurrent.Position = UDim2.fromOffset(0, 15)
    Lyric2DCurrent.Size = UDim2.new(1, 0, 0, 46)
    Lyric2DCurrent.Font = Enum.Font.GothamBold
    Lyric2DCurrent.TextSize = 22
    Lyric2DCurrent.TextWrapped = true
    Lyric2DCurrent.RichText = true
    Lyric2DCurrent.TextXAlignment = Enum.TextXAlignment.Center
    Lyric2DCurrent.TextYAlignment = Enum.TextYAlignment.Center
    Lyric2DCurrent.TextColor3 = Color3.fromRGB(245, 245, 248)
    Lyric2DCurrent.TextStrokeColor3 = Color3.fromRGB(125, 5, 22)
    Lyric2DCurrent.TextStrokeTransparency = 0.42
    Lyric2DCurrent.ZIndex = 3
    Lyric2DCurrent.Parent = Lyric2DRoot

    local Lyric2DTranslation = Instance.new("TextLabel")
    Lyric2DTranslation.BackgroundTransparency = 1
    Lyric2DTranslation.Position = UDim2.fromOffset(0, 59)
    Lyric2DTranslation.Size = UDim2.new(1, 0, 0, 23)
    Lyric2DTranslation.Font = Enum.Font.GothamMedium
    Lyric2DTranslation.TextSize = 13
    Lyric2DTranslation.TextWrapped = true
    Lyric2DTranslation.TextXAlignment = Enum.TextXAlignment.Center
    Lyric2DTranslation.TextColor3 = Color3.fromRGB(190, 190, 198)
    Lyric2DTranslation.TextStrokeTransparency = 0.65
    Lyric2DTranslation.ZIndex = 3
    Lyric2DTranslation.Parent = Lyric2DRoot

    local Lyric2DNext = Instance.new("TextLabel")
    Lyric2DNext.BackgroundTransparency = 1
    Lyric2DNext.Position = UDim2.fromOffset(0, 83)
    Lyric2DNext.Size = UDim2.new(1, 0, 0, 25)
    Lyric2DNext.Font = Enum.Font.GothamMedium
    Lyric2DNext.TextSize = 13
    Lyric2DNext.TextWrapped = true
    Lyric2DNext.TextXAlignment = Enum.TextXAlignment.Center
    Lyric2DNext.TextColor3 = Color3.fromRGB(125, 125, 135)
    Lyric2DNext.TextStrokeTransparency = 0.75
    Lyric2DNext.ZIndex = 2
    Lyric2DNext.Parent = Lyric2DRoot

    local anchor = Instance.new("Part")
    anchor.Name = "CART3R_3D_LYRIC_ANCHOR"
    anchor.Size = Vector3.new(8, 3, 0.05)
    anchor.Transparency = 1
    anchor.Anchored = true
    anchor.CanCollide = false
    anchor.CanTouch = false
    anchor.CanQuery = false
    anchor.CastShadow = false
    anchor.CFrame = CFrame.new(0, -500, 0)
    anchor.Parent = workspace

    local Lyric3D = {}
    local function buildSurface(face)
        local sg = Instance.new("SurfaceGui")
        sg.Name = "CART3R_IMMERSIVE_LYRICS"
        sg.Adornee = anchor
        sg.Face = face
        sg.AlwaysOnTop = false
        sg.LightInfluence = 0
        sg.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
        sg.CanvasSize = Vector2.new(900, 320)
        sg.Enabled = false
        sg.Parent = anchor

        local root = Instance.new("Frame")
        root.BackgroundTransparency = 1
        root.Size = UDim2.fromScale(1, 1)
        root.Parent = sg
        local scale = Instance.new("UIScale")
        scale.Scale = 1
        scale.Parent = root

        local current = Instance.new("TextLabel")
        current.BackgroundTransparency = 1
        current.AnchorPoint = Vector2.new(0.5, 0.5)
        current.Position = UDim2.fromScale(0.5, 0.45)
        current.Size = UDim2.fromScale(0.96, 0.38)
        current.Font = Enum.Font.GothamBold
        current.Text = ""
        current.TextColor3 = Color3.fromRGB(245, 245, 248)
        current.TextStrokeColor3 = Color3.fromRGB(12, 12, 16)
        current.TextStrokeTransparency = 0.20
        current.TextScaled = true
        current.RichText = true
        current.ZIndex = 3
        current.Parent = root

        local trans = Instance.new("TextLabel")
        trans.BackgroundTransparency = 1
        trans.AnchorPoint = Vector2.new(0.5, 0.5)
        trans.Position = UDim2.fromScale(0.5, 0.69)
        trans.Size = UDim2.fromScale(0.82, 0.15)
        trans.Font = Enum.Font.GothamMedium
        trans.Text = ""
        trans.TextColor3 = Color3.fromRGB(205, 205, 212)
        trans.TextStrokeColor3 = Color3.fromRGB(10, 10, 12)
        trans.TextStrokeTransparency = 0.38
        trans.TextScaled = true
        trans.ZIndex = 3
        trans.Parent = root

        local nxt = Instance.new("TextLabel")
        nxt.BackgroundTransparency = 1
        nxt.AnchorPoint = Vector2.new(0.5, 0.5)
        nxt.Position = UDim2.fromScale(0.5, 0.86)
        nxt.Size = UDim2.fromScale(0.78, 0.11)
        nxt.Font = Enum.Font.Gotham
        nxt.Text = ""
        nxt.TextColor3 = Color3.fromRGB(155, 155, 165)
        nxt.TextStrokeColor3 = Color3.fromRGB(8, 8, 10)
        nxt.TextStrokeTransparency = 0.55
        nxt.TextScaled = true
        nxt.ZIndex = 2
        nxt.Parent = root

        return { Surface = sg, Root = root, Scale = scale, Current = current, Translation = trans, Next = nxt }
    end
    Lyric3D.Front = buildSurface(Enum.NormalId.Back)
    Lyric3D.Back = buildSurface(Enum.NormalId.Front)

    RunService.RenderStepped:Connect(function(dt)
        local cam = workspace.CurrentCamera
        if not cam then return end
        local sound = MusicService.CurrentSound
        local lyrics = MusicLyricState.Lyrics or {}
        local hasSong = MusicLyricState.CurrentSongId ~= nil
        local pos = sound and (tonumber(sound.TimePosition) or 0) or 0
        local idx = FindActiveLine(lyrics, pos)

        if MusicLyricState.Enabled2D and hasSong then
            Lyric2DRoot.Visible = true
            if not MusicLyricState.Loaded then
                Lyric2DCurrent.Text = "歌词加载中..."
                Lyric2DGlow.Text = ""
                Lyric2DTranslation.Text = ""
                Lyric2DNext.Text = ""
            elseif idx <= 0 then
                Lyric2DCurrent.Text = "♪"
                Lyric2DGlow.Text = "♪"
                Lyric2DTranslation.Text = ""
                Lyric2DNext.Text = lyrics[1] and tostring(lyrics[1].text or "") or ""
            else
                local line = lyrics[idx]
                local nxt = lyrics[idx + 1]
                Lyric2DCurrent.Text = BuildKaraoke(line, pos)
                Lyric2DGlow.Text = tostring(line.text or "")
                if MusicLyricState.ShowTranslation and line.translation and line.translation ~= "" then
                    Lyric2DTranslation.Text = tostring(line.translation)
                    Lyric2DTranslation.Visible = true
                else
                    Lyric2DTranslation.Text = ""
                    Lyric2DTranslation.Visible = false
                end
                Lyric2DNext.Text = nxt and tostring(nxt.text or "") or ""
            end
        else
            Lyric2DRoot.Visible = false
        end

        if not MusicLyricState.Enabled3D or not hasSong then
            Lyric3D.Front.Surface.Enabled = false
            Lyric3D.Back.Surface.Enabled = false
            return
        end
        Lyric3D.Front.Surface.Enabled = true
        Lyric3D.Back.Surface.Enabled = true

        if not MusicLyricState.Loaded then return end

        local camPos = cam.CFrame.Position
        local camLook = cam.CFrame.LookVector
        local camRight = cam.CFrame.RightVector

        local function makeDesired(offsetX, offsetY, offsetZ)
            local p = camPos + camLook * ((MusicLyricState.Distance or 10) + (offsetZ or 0)) + camRight * (offsetX or 0) + Vector3.new(0, -0.15 + (offsetY or 0), 0)
            return CFrame.lookAt(p, p + camLook * 100) * CFrame.Angles(0, math.pi, 0)
        end

        if MusicLyricState.Mode == "跟随视角" then
            anchor.CFrame = makeDesired(0, 0, 0)
        elseif MusicLyricState.Mode == "固定跟随" then
            if os.clock() >= (MusicLyricState.NextFlashTime or 0) then
                MusicLyricState.OffsetX = math.random(-22, 22) / 10
                MusicLyricState.OffsetY = math.random(-10, 10) / 10
                MusicLyricState.OffsetZ = math.random(-10, 15) / 10
                MusicLyricState.FixedCFrame = makeDesired(MusicLyricState.OffsetX, MusicLyricState.OffsetY, MusicLyricState.OffsetZ)
                MusicLyricState.LastLineChange = os.clock()
                MusicLyricState.NextFlashTime = os.clock() + 3
            end
            anchor.CFrame = MusicLyricState.FixedCFrame or makeDesired(0, 0, 0)
        else
            if not MusicLyricState.FixedCFrame then
                MusicLyricState.FixedCFrame = makeDesired(0, 0, 0)
            end
            anchor.CFrame = MusicLyricState.FixedCFrame
        end

        local since = os.clock() - (MusicLyricState.LastLineChange or 0)
        local flash = 1
        if since < 0.18 then
            flash = 1 + (1 - since / 0.18) * 0.12
        end

        local text = idx > 0 and BuildKaraoke(lyrics[idx], pos) or "♪"
        local transText = idx > 0 and lyrics[idx].translation or ""
        local nextText = (idx > 0 and lyrics[idx + 1] and tostring(lyrics[idx + 1].text or "")) or ""
        for _, sf in ipairs({Lyric3D.Front, Lyric3D.Back}) do
            sf.Current.Text = text
            sf.Translation.Text = (MusicLyricState.ShowTranslation and transText) and tostring(transText) or ""
            sf.Translation.Visible = sf.Translation.Text ~= ""
            sf.Next.Text = nextText
            sf.Scale.Scale = (MusicLyricState.Scale or 100) / 100 * flash
        end
    end)

    sectionNetease = tabMusic:Section({ Name = "网易云音乐", SubName = "搜索 · 播放 · 2D/3D 歌词", Logo = "83701039519151", Collapsible = true, Collapsed = true })
    local neSearchValue, neResults, neSelectedId, neSelectedName, neVolume, neDropdown = "", {}, nil, "", 0.8, nil

    sectionNetease:Textbox({ Name = "搜索关键词", Placeholder = "歌名 / 歌手", Callback = function(v) neSearchValue = tostring(v or "") end })
    sectionNetease:Button({
        Name = "搜索",
        Callback = function()
            if neSearchValue == "" then return end
            local list = MusicService.Search(neSearchValue, 10)
            neResults = list
            local opts = {}
            for _, s in ipairs(list) do table.insert(opts, s.name .. " - " .. s.artist .. " [" .. s.id .. "]") end
            if #opts == 0 then opts = { "无结果" } end
            if neDropdown and neDropdown.Refresh then pcall(function() neDropdown.Refresh(opts) end) end
        end,
    })
    neDropdown = sectionNetease:Dropdown({
        Name = "搜索结果",
        Options = { "先搜索" },
        Callback = function(val)
            if type(val) ~= "string" then return end
            local id = val:match("%[(%d+)%]")
            if not id then return end
            neSelectedId = id
            for _, s in ipairs(neResults) do if s.id == id then neSelectedName = s.name .. " - " .. s.artist break end end
        end,
    })
    if neDropdown and neDropdown.Refresh then pcall(function() neDropdown.Refresh({ "先搜索" }) end) end
    sectionNetease:Slider({ Name = "音量", Value = { Min = 0, Max = 100, Default = 80 }, Callback = function(v) neVolume = (tonumber(v) or 80) / 100 end })
    sectionNetease:Button({
        Name = "播放选中",
        Callback = function()
            if not neSelectedId then return end
            MusicLyricState.CurrentSongId = tostring(neSelectedId)
            MusicLyricState.CurrentTitle = neSelectedName
            LoadLyrics(neSelectedId)
            MusicService.PlayAsync(neSelectedId, neVolume)
        end,
    })
    sectionNetease:Button({ Name = "停止", Callback = function() MusicService.Stop(); ClearLyrics() end })
    sectionNetease:Divider({ Name = "歌词追踪设置" })
    sectionNetease:Toggle({ Name = "启用 2D 屏幕歌词", Value = true, Callback = function(v) MusicLyricState.Enabled2D = v end })
    sectionNetease:Toggle({ Name = "启用 3D 悬浮歌词", Value = true, Callback = function(v)
        MusicLyricState.Enabled3D = v
        if not v then Lyric3D.Front.Surface.Enabled = false; Lyric3D.Back.Surface.Enabled = false end
    end })
    local neModeDropdown = sectionNetease:Dropdown({
        Name = "3D 歌词位置模式",
        Options = { "跟随视角", "固定跟随", "世界固定" },
        Callback = function(v)
            MusicLyricState.Mode = v
            MusicLyricState.FixedCFrame = nil
            MusicLyricState.NextFlashTime = 0
            MusicLyricState.OffsetX = 0
            MusicLyricState.OffsetY = 0
            MusicLyricState.OffsetZ = 0
        end,
    })
    if neModeDropdown and neModeDropdown.Refresh then
        pcall(function() neModeDropdown.Refresh({ "跟随视角", "固定跟随", "世界固定" }) end)
    end
    sectionNetease:Slider({ Name = "3D 歌词距离", Value = { Min = 6, Max = 20, Default = 10 }, Callback = function(v) MusicLyricState.Distance = tonumber(v) or 10 end })
    sectionNetease:Slider({ Name = "3D 歌词大小", Value = { Min = 65, Max = 150, Default = 100 }, Callback = function(v) MusicLyricState.Scale = tonumber(v) or 100 end })
    sectionNetease:Toggle({ Name = "逐字卡拉 OK", Value = true, Callback = function(v) MusicLyricState.Karaoke = v end })
    sectionNetease:Toggle({ Name = "显示翻译歌词", Value = true, Callback = function(v) MusicLyricState.ShowTranslation = v end })
end, function(err)
    warn("[CART3R Music Error] " .. tostring(err))
end)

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