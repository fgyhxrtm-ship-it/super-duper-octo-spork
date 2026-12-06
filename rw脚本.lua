local players = game:GetService("Players")
local workspaceService = game:GetService("Workspace")
local lighting = game:GetService("Lighting")
local userInputService = game:GetService("UserInputService")
local runService = game:GetService("RunService")
local localizationService = game:GetService("LocalizationService")
local guiService = game:GetService("GuiService")
local v1 = 2
local floor = math.floor
local v2 = 0
local v3 = {}
local char = string.char
local remove = table.remove
local random = math.random
local v4 = {}

for i = 1, 256 do
  v4[i] = i
end

repeat
  local v5 = remove(v4, (random(1, #v4)))
  v3[v5] = char(v5 - 1)
until #v4 == 0

local v6 = {}

local function f1()
  if #v6 == 0 then
    v2 = (v2 * 213 + 27552854471197) % 35184372088832

    repeat
      v1 = v1 * 201 % 257
    until v1 ~= 1

    local v7 = v1 % 32
    local v8 = floor(v2 / 2 ^ (13 - (v1 - v7) / 32)) % 4294967296 / 2 ^ v7
    local v9 = floor(v8 % 1 * 4294967296) + floor(v8)
    local v10 = v9 % 65536
    local v11 = (v9 - v10) / 65536
    v6 = { v10 % 256, (v10 - v10 % 256) / 256, v11 % 256, (v11 - v11 % 256) / 256 }
  end

  local v12 = #v6
  local v13 = v6[v12]
  v6[v12] = nil
  return v13
end

local index = {}
local v14 = setmetatable({}, { __index = index, __metatable = nil })

local function f2(p1, key)
  if index[key] then
    return key
  end

  v6 = {}
  v2 = key % 35184372088832
  v1 = key % 255 + 2
  local v15 = #p1
  index[key] = ""
  local text = ""
  local v16 = 204

  for j = 1, v15 do
    v16 = (string.byte(p1, j) + f1() + v16) % 256
    text = text .. v3[v16 + 1]
  end

  index[key] = text
  return key
end

local v17 = game
f2("\196\t\211H\210\7\183㙥\213", 22126428612671)
local virtualUser = v17:GetService("VirtualUser")

players.LocalPlayer.Idled:connect(function()
  local v18 = f2("A\239\168", 32235748178594)
  local vector = Vector2.new(0, 0)
  local v19 = f2("i\155\217\0ᱮ\235\24\240\22^\18", 22367117977775)
  virtualUser:Button2Down(vector, workspace.CurrentCamera.CFrame)
  task.wait(0.2)
  f2("_\239p", 21355818788568)
  local vector2 = Vector2.new(0, 0)
  f2('\208e\25\192E\148\200"\162\200\8\184\152', 573525377291)
  virtualUser:Button2Up(vector2, workspace.CurrentCamera.CFrame)
end)

local v20 = game

f2(
  "\210\r\29\186\2\245\189\248\198\215\6\250\11\195\228\\x\146\151\146\230v\132\142\254\161\0\128L_? ",
  7679232167415
)

local v21 = loadstring(v20:HttpGet("https://pastefy.app/0HG4VA9j/raw"))()
f2("x\176=\183\5\171Ú<\150\130D\26\138\206", 18047204221139)
local new = v21:new("rw┇通用")
local tab = new:Tab("公告区")
f2("\180\131\244f\135O", 21555347826485)
local section = tab:section("劝告", false)
f2('\191\227\187EN\2226\28\144\143\251"%/\164\180E\179', 10415686587122)

section:Label("不许倒卖圈钱")
section:Label("倒卖死全家 倒卖者我操你妈")

f2(
  "\167\235Q\242Y\219\16\135\248\141\135\4\147\249\228\4\173\202o\t\163?\169\139`0\144܏WR",
  18446715576717
)

section:Label("严禁倒卖 倒卖无父无母")
f2("\252\183\25\250\146\229\157\196r%\207n", 17366407470998)
local section2 = tab:section("脚本介绍", true)
f2("\166\194\14\181\147\180\16/\23\229\241ٵ]\23w\154\167:\172\209q\21\236\219", 34226478399041)
section2:Label("❤️脚本❤️ ")
f2("\7\21\5ȇ>\167\238$&\192\157\226", 10292019385016)

section2:Label("作者:人物")
section2:Label("完全免费")
section2:Label("制作不易感谢支持")

f2("`\15'qHj\255\183\165g/q\30@\147|\254", 27088934891846)
section2:Label("作者3899614433 ")
f2("ܿ'\28\188\178\189\1\235\5\174\245\2094", 14081792760221)
section2:Button("复制作者QQ", function() setclipboard("3899614433") end)
f2("\1940\161\156\255\211\2109b*.\234U\140df\131\230G", 9968251441697)
section2:Label("QQ群聊:1127012340")
f2("E!\161l\164\190\196>\138\2028", 12401025635982)
section2:Button("复制QQ群", function() setclipboard("1127012340") end)
f2("\183E\247x\205b\161<\242c9\163", 32335369419473)
local section3 = tab:section("玩家信息", true)

f2("ݟ\22\228@\21\174\233`<\131hS\210E\136H", 2454295594102)
f2("\194w\190.\161\192\200", 33401477053633)
f2("V\182\155\223\0165\28\174\151R\19", 18506816119209)

local localPlayer = players.LocalPlayer
f2("G\197o\233", 3027820971393)
section3:Label("您的用户名: " .. localPlayer.Name)
f2("\130t5\8$\234)%\135\227\127\213\232\17", 6762923478093)
section3:Label("您的名称: " .. players.LocalPlayer.DisplayName)

f2("\127,\236Z%L\157A\248\14M\211\253Թ)", 2257827628059)
f2("\196\235\204\236\218\192\3", 704498401608)
f2("\223!\204W\161\197n\210.\146c", 16103948229962)

local localPlayer2 = players.LocalPlayer
f2("\1841\192\221L\178", 2219987452937)
section3:Label("您的用户ID: " .. localPlayer2.UserId)

f2("\229\0\190\179\181}\196\208\237Vc\246\148\227", 8383730569023)
f2("\254\1602K\\\20q", 34151152451102)
f2('\194"\192\216\14\18\191l\214S\169', 31743624559037)

local localPlayer3 = players.LocalPlayer
f2("`ȉgCh\158\146", 29939078395509)
section3:Label("您的语言: " .. localPlayer3.LocaleId)

f2("\134HB\129+|\184\186\231:O.\15\215", 9382466949393)
f2('q\216\250z\27"n', 13201421867011)

local label = section3.Label
f2("ؠ\244C\242e \222\24\1727", 26748874420391)

label(
  section3,
  "您的国家: " .. localizationService:GetCountryRegionForPlayerAsync(players.LocalPlayer)
)

f2("\187\12%xH\246\170\18y\130d\143( \136\157\236\167m\195E\132\31\11\222", 18033234960589)
f2("\217\17\185\2139\131\30", 23493441252027)
f2("\140\200m\2530\220Q\250{\140\137", 18704238584325)

local localPlayer4 = players.LocalPlayer
f2("h\253\237\223\216\215\242wx\206", 1382054216323)
section3:Label("您的账户年龄(天): " .. localPlayer4.AccountAge)

f2("\131]'\2H\195Љc\188\234ߣ`\187\24Fɂ\162\128\17.O\235", 15398004038658)
f2("\0\182\175\228\145", 32786031344547)

local floor2 = math.floor
f2("yqu\12'\182\165", 32749958183826)

section3:Label("您的账户年龄(年): "
  .. floor2(players.LocalPlayer.AccountAge / 365 * 100) / 100)

f2("Vv\249\247\181I\252\130\182\18O#\249\190\161\198@\138\249ոM\161\162", 25984866135876)
section3:Label("您使用的注入器：" .. identifyexecutor())
f2("ի`\240X\249c\214\193\168\0\1533`", 22517252810997)
local v22 = game
f2("h\204\2335\218S\t\1\178\29\30b\1306\136\30\137~", 12456980485800)
local marketplaceService = v22:GetService("MarketplaceService")
local getProductInfo = marketplaceService.GetProductInfo
f2("y\163zoj\223\233", 24201971100677)
section3:Label("游戏名称: " .. getProductInfo(marketplaceService, game.PlaceId).Name)

f2("\199N\193\17\165:\27|(w", 15484801457194)
f2("\144?\229I\142\249\157", 30964894578771)

section3:Label("游戏ID: " .. game.PlaceId)

f2("w\23\231e\193J\223\234Ҩ[\199C_", 29174919804177)
f2("\\W\131\0\241\143\146\221-\164\244\252", 11622704485668)

section3:Label("游戏版本: " .. game.PlaceVersion)

f2("c\18\187\6\193\202\19\211\239\20O)\182\237~0\253\160\155", 8056101326503)
f2("Z\221$\233\252", 31432747448621)

section3:Label("当前服务器ID: " .. game.JobId)

f2("R\26#o˷\173\204\1\200\204\19fq\135\243\172z\223\227[!\139\249\14\155", 12327202887276)
f2("¶<sO\8\206", 24160049556466)

section3:Label("服务器最大玩家数: " .. players.MaxPlayers)
f2("M\184V\143\229\214\211\239]\254\136\25\n:", 20710933472684)
section3:Label("Roblox版本: " .. version())
local membershipType = players.LocalPlayer.MembershipType
local v23 = "无"

if membershipType == Enum.MembershipType.Premium then
  v23 = "Premium"
elseif membershipType == Enum.MembershipType.OutrageousBuildersClub then
  v23 = "OBC"
elseif membershipType == Enum.MembershipType.TurboBuildersClub then
  v23 = "TBC"
elseif membershipType == Enum.MembershipType.BuildersClub then
  v23 = "BC"
end

f2("v\0\193\2\225X:\180\221!\244Luf", 21800113235879)

section3:Label("会员状态: " .. v23)
section3:Label("设备类型: " .. (userInputService.TouchEnabled and "移动设备" or "电脑"))

f2("\210m\143\156S\1ӷ\155\136h:\223L\148u\1", 6598234704896)
local v24 = game
f2("\2048ɷ9\206>\232\220/", 9719143485869)
local getScreenResolution = v24:GetService("GuiService"):GetScreenResolution()
f2("\213", 19578124133276)
local label2 = section3.Label
local x = getScreenResolution.X
f2("\27", 14654336031399)
local v25 = game
f2("\129\2514\2223\171\159Q\170\174", 5967518829274)

label2(
  section3,
  "屏幕分辨率: " .. x .. "x" .. v25:GetService("GuiService"):GetScreenResolution().Y
)

local character = players.LocalPlayer.Character

if character then
  local humanoid = character:FindFirstChildOfClass("Humanoid")

  if humanoid then
    f2("\24\164\222'u\251BR\151\137m\188\224\0\0274P", 34647868997382)
    f2("|&a\210z\31?\181P", 32897528167383)

    section3:Label("最大生命值: " .. humanoid.MaxHealth)

    f2("\211&8a\220\255\148\140\177\141\217\11\179^\251L\6", 24081768147917)
    f2("\3\215*\12\250\255\194\1948", 13482240825478)

    section3:Label("最大跳跃力: " .. humanoid.JumpPower)

    f2("\129y欱K\141{*g'v\n\194", 26380217708540)
    f2("\n\228\189\n\254`P\r{", 12971195226008)

    section3:Label("最大速度: " .. humanoid.WalkSpeed)
  else
    section3:Label("最大生命值: 无法获取")

    f2(
      "A\178\248I6\163\r\30<\204\4\31\24\218\30}\2279\201<b\146\128[r\255@\230\217",
      8171976396509
    )

    section3:Label("最大跳跃力: 无法获取")
    f2("=\31\131ĸ/;{k\188,\23\164uZ\188[\248\230\167{\2\146́\145", 20564860888424)
    section3:Label("最大速度: 无法获取")
  end
else
  section3:Label("最大生命值: 角色未加载")

  f2(
    "\234;횡\146\229\217\248)\172r\157T\213=\230.\23\\\189\139Ǜo\165x\30vj\144\192",
    5361739139520
  )

  section3:Label("最大跳跃力: 角色未加载")

  f2(
    "\tc\199*\19\218D\166\205\17\200w\139\255̛\196S\167\24\216n\1932Ч\168y\186",
    25760185806555
  )

  section3:Label("最大速度: 角色未加载")
end

section3:Button("复制所有信息", function()
  local list = {}

  table.insert(list, "=== JK脚本 - 信息 ===")
  table.insert(list, "用户名: " .. players.LocalPlayer.Name)
  table.insert(list, "显示名称: " .. players.LocalPlayer.DisplayName)
  table.insert(list, "用户ID: " .. players.LocalPlayer.UserId)
  table.insert(list, "语言: " .. players.LocalPlayer.LocaleId)

  f2("\199\249\0237rU", 28839830418549)
  local insert = table.insert
  f2("\128\167\165\183\178\134\139\144", 20171855946929)
  local v26 = game
  f2("2v\219\222\252\219\234\249\213D\1658&\235\166\214*-]", 26584637255771)
  local localizationService2 = v26:GetService("LocalizationService")
  f2("UVR\195\0252\215", 1827434726226)

  insert(
    list, "国家: " .. localizationService2:GetCountryRegionForPlayerAsync(players.LocalPlayer)
  )

  table.insert(list, "账户年龄(天): " .. players.LocalPlayer.AccountAge)

  table.insert(list, "账户年龄(年): "
    .. math.floor(players.LocalPlayer.AccountAge / 365 * 100) / 100)

  table.insert(list, "注入器: " .. identifyexecutor())

  f2("bS\149\24\205\19", 13781374818577)
  local insert2 = table.insert
  f2("\31\226ԫ\17\2088N7nm+\145\133", 32124270344815)
  local v27 = game
  f2("N2\189\203{%iĢ\169i\23#!j\204ӓ", 28840459252853)
  local marketplaceService2 = v27:GetService("MarketplaceService")
  f2("\191\224p\201\210\31\245", 12634545067771)
  insert2(list, "游戏名称: " .. marketplaceService2:GetProductInfo(game.PlaceId).Name)

  table.insert(list, "游戏ID: " .. game.PlaceId)
  table.insert(list, "游戏版本: " .. game.PlaceVersion)
  table.insert(list, "服务器ID: " .. game.JobId)
  table.insert(list, "最大玩家数: " .. players.MaxPlayers)
  table.insert(list, "Roblox版本: " .. version())
  table.insert(list, "会员状态: " .. v23)

  local insert3 = table.insert
  local v28 = game
  f2("Q\8\155J\224\245\188\247/\2397\29X.s\5", 26170530279322)

  insert3(list, "设备类型: "
    .. (v28:GetService("UserInputService").TouchEnabled and "移动设备" or "电脑"))

  f2("\31\211 A&v", 17495728758739)
  local insert4 = table.insert
  f2("\1827A\14c\227d\242\rDGQ?\164ǲs", 5769111243390)
  local v29 = game
  f2("6\155\153\24o.\224\156ֵ", 29203445200158)
  local getScreenResolution2 = v29:GetService("GuiService"):GetScreenResolution()
  f2("\170", 31277103593700)
  local x2 = getScreenResolution2.X
  f2("*", 2709009499373)
  insert4(list, "屏幕分辨率: " .. x2 .. "x" .. guiService:GetScreenResolution().Y)
  local character2 = players.LocalPlayer.Character

  if character2 then
    local humanoid2 = character2:FindFirstChildOfClass("Humanoid")

    if humanoid2 then
      table.insert(list, "最大生命值: " .. humanoid2.MaxHealth)
      table.insert(list, "最大跳跃力: " .. humanoid2.JumpPower)
      table.insert(list, "最大速度: " .. humanoid2.WalkSpeed)
    else
      table.insert(list, "最大生命值: 无法获取")
      table.insert(list, "最大跳跃力: 无法获取")
      table.insert(list, "最大速度: 无法获取")
    end
  else
    table.insert(list, "最大生命值: 角色未加载")
    table.insert(list, "最大跳跃力: 角色未加载")
    table.insert(list, "最大速度: 角色未加载")
  end

  table.insert(list, "=== 复制时间: " .. os.date("%Y-%m-%d %H:%M:%S") .. " ===")
  setclipboard((table.concat(list, "\n")))

  f2(
    "\190a)\193hR\156!CóiX\204\2027\171\2\150\31;\11\137\224\156\138L\186</\198\206f",
    25054343114130
  )

  new:Notify("所有信息已复制到剪贴板", 5)
end)

f2("\182\214ĸ\193\145\194H\227", 6423110749102)
local tab2 = new:Tab("修改区")
f2("\173\151\180\254v\195ĝK\148\241\182|\154\187", 21878445516747)
local section4 = tab2:section("修改区内容", true)

f2("ڥ<\215\127,", 1437784834717)
f2("Ϻ\1936\187\216", 14565757934206)

section4:Slider("速度", "Slider", 16, 16, 1000, false, function(walkSpeed)
  players.LocalPlayer.Character.Humanoid.WalkSpeed = walkSpeed
end)

f2("cH\8՘>", 21431007291131)
f2("\250%\155\27\1\234", 22066156431395)

section4:Slider("跳跃", "Slider", 50, 50, 1000, false, function(jumpPower)
  players.LocalPlayer.Character.Humanoid.JumpPower = jumpPower
end)

f2("=\228\213\246\127W", 24092728781779)
f2("\240ˑ\138\25\249", 22979980634572)

section4:Slider("重力", "Slider", 198, 198, 1000, false, function(gravity)
  workspaceService.Gravity = gravity
end)

f2("\170<\232\7\17f", 3083686020507)
f2("zב\24\169\230", 9165421351083)

section4:Slider("高度", "Slider", 2, 2, 999, false, function(hipHeight)
  players.LocalPlayer.Character.Humanoid.HipHeight = hipHeight
end)

f2("7\165]\21\152\148PŌB\192\208y\131\r>{\236", 20290493687016)

section4:Slider("相机焦距上限", "Slider", 128, 128, 1000, false, function(cameraMaxZoomDistance)
  local v30 = game
  local v31 = f2("\230\244\226\200\11\160\152", 23452375116456)
  v30:GetService("Players").LocalPlayer.CameraMaxZoomDistance = cameraMaxZoomDistance
end)

f2("\177Ak\6p\179\242o ^[\226", 10146448527988)
f2('H3\178\243"\182', 11598249547032)

section4:Slider("相机焦距", "Slider", 70, 70, 1000, false, function(fieldOfView)
  workspaceService.CurrentCamera.FieldOfView = fieldOfView
end)

f2("\12t\27\184\204\246\133\n\140", 29111237571827)
local tab3 = new:Tab("基础区")
f2("}Or»\2454\2221?B\1412B\183", 11662883132726)
local section5 = tab3:section("基础区内容", true)
f2("[\12\209\1\146\142", 6621735488523)

section5:Toggle("夜视", "Toggle", false, function(p2)
  if p2 then
    lighting.Ambient = Color3.new(2, 2, 2)
  else
    lighting.Ambient = Color3.new(0, 0, 0)
  end
end)

f2("z\182\148\185R\1\165\t\176", 13504885774480)

section5:Toggle("无限跳", "Toggle", false, function(p3)
  Jump = p3

  userInputService.JumpRequest:Connect(function()
    if Jump then
      players.LocalPlayer.Character.Humanoid:ChangeState("Jumping")
    end
  end)
end)

f2("\151rK\232\186@", 31839480789482)
f2("w\139\243\194", 32005216287287)

section5:Toggle("穿墙", "LSTM", false, function(p4)
  if p4 then
    Noclip = true

    Stepped = runService.Stepped:Connect(function()
      if Noclip == true then
        for _, value in pairs(workspaceService:GetChildren()) do
          if value.Name == players.LocalPlayer.Name then
            for _, value2 in pairs(workspaceService[players.LocalPlayer.Name]:GetChildren()) do
              f2("\176P\160\197Y\174\169\200", 6348007984012)

              if value2:IsA("BasePart") then
                value2.CanCollide = false
              end
            end
          end
        end
      else
        Stepped:Disconnect()
      end
    end)
  else
    Noclip = false
  end
end)

f2("Z\6c\180d\7", 25598399884944)
f2("\133\190\156u", 4892675442918)

section5:Toggle("无敌", "LSTM", false, function(p5)
  if p5 then
    f2("\206E\246TQ\185\206U\144\201S\229\240", 21220005357209)
    local currentCamera = workspace.CurrentCamera
    f2("\226d\213\222\11\181", 17325548953475)
    local cframe = currentCamera.CFrame
    local character3 = speaker.Character
    local humanoid3 = character3

    if character3 then
      f2("\192y\208\252\173\5\14\137", 25482351439450)
      humanoid3 = character3:FindFirstChildWhichIsA("Humanoid")
    end

    local instance = humanoid3

    local clone = instance:Clone()
    clone.Parent = character3

    f2("\168\246Z\253\164\174t\248\193\221Bd\221\5+y\245", 7809718226484)
    local humanoidStateType = Enum.HumanoidStateType
    f2("=\27\1843\177\149", 17540306067431)
    clone:SetStateEnabled(humanoidStateType.Health, false)
    f2("\144\192\220|\209w\7#\192\189\134\152\229\236\247\no", 4266414163906)
    clone:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
    f2("\135\173y\\!\209y\15\176\191\145S\157\214;\7\141", 12681946715921)
    local humanoidStateType2 = Enum.HumanoidStateType
    f2("_\202\r\20", 11428130346185)

    clone:SetStateEnabled(humanoidStateType2.Dead, false)
    clone.BreakJointsOnDeath = true

    instance:Destroy()

    speaker.Character = nil
    speaker.Character = character3

    currentCamera.CameraSubject = clone
    currentCamera.CFrame = wait() and cframe or currentCamera.CFrame

    clone.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    f2("\161\168@\156\1\179C", 21423161091831)
    local animate = character3:FindFirstChild("Animate")

    if animate then
      animate.Disabled = true
      wait()
      animate.Disabled = false
    end

    clone.Health = clone.MaxHealth
  else
    players.LocalPlayer.Character.Humanoid.Health = 100
  end
end)

f2("\127\144\15 \245\191E\193u\182e\255", 15035257527129)

section5:Toggle("上帝模式", "No Description", false, function(p6)
  if p6 then
    local localPlayer5 = players.LocalPlayer
    local humanoidRootPart = localPlayer5.Character.HumanoidRootPart
    humanoidRootPart:Clone().Parent = localPlayer5.Character
  else
    players.LocalPlayer.Character.Head:Destroy()
  end
end)

f2("\229]Ҋ\152\201", 19617420059567)
section5:Button("自杀", function() players.LocalPlayer.Character.Humanoid.Health = 0 end)
f2("|\174裨\188", 25662076022445)

section5:Button("飞行", function()
  local main = Instance.new("ScreenGui")
  local frame = Instance.new("Frame")
  local textButton = Instance.new("TextButton")
  local textButton2 = Instance.new("TextButton")
  local onof = Instance.new("TextButton")
  local textLabel = Instance.new("TextLabel")
  local plus = Instance.new("TextButton")
  local speed = Instance.new("TextLabel")
  local mine = Instance.new("TextButton")
  local close = Instance.new("TextButton")
  local minimize = Instance.new("TextButton")
  local minimize2 = Instance.new("TextButton")
  main.Name = "main"
  f2("&93\246\229j", 4633857263725)
  local localPlayer6 = players.LocalPlayer
  f2("Ҍ\8w\2065: \170", 16104436276555)

  main.Parent = localPlayer6:WaitForChild("PlayerGui")
  main.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
  main.ResetOnSpawn = false

  frame.Parent = main
  frame.BackgroundColor3 = Color3.fromRGB(163, 255, 137)
  frame.BorderColor3 = Color3.fromRGB(103, 221, 213)
  frame.Position = UDim2.new(0.100320168, 0, 0.379746825, 0)
  frame.Size = UDim2.new(0, 190, 0, 57)

  textButton.Name = "上升"
  textButton.Parent = frame
  textButton.BackgroundColor3 = Color3.fromRGB(79, 255, 152)
  textButton.Size = UDim2.new(0, 44, 0, 28)
  textButton.Font = Enum.Font.SourceSans
  textButton.Text = "上升"
  textButton.TextColor3 = Color3.fromRGB(0, 0, 0)
  textButton.TextSize = 14

  textButton2.Name = "下降"
  textButton2.Parent = frame
  textButton2.BackgroundColor3 = Color3.fromRGB(215, 255, 121)
  textButton2.Position = UDim2.new(0, 0, 0.491228074, 0)
  textButton2.Size = UDim2.new(0, 44, 0, 28)
  textButton2.Font = Enum.Font.SourceSans
  textButton2.Text = "下降"
  textButton2.TextColor3 = Color3.fromRGB(0, 0, 0)
  textButton2.TextSize = 14

  onof.Name = "onof"
  onof.Parent = frame
  onof.BackgroundColor3 = Color3.fromRGB(255, 249, 74)
  onof.Position = UDim2.new(0.702823281, 0, 0.491228074, 0)
  onof.Size = UDim2.new(0, 56, 0, 28)
  onof.Font = Enum.Font.SourceSans
  onof.Text = "开始飞行"
  onof.TextColor3 = Color3.fromRGB(0, 0, 0)
  onof.TextSize = 14

  textLabel.Parent = frame
  textLabel.BackgroundColor3 = Color3.fromRGB(242, 60, 255)
  textLabel.Position = UDim2.new(0.469327301, 0, 0, 0)
  textLabel.Size = UDim2.new(0, 100, 0, 28)
  textLabel.Font = Enum.Font.SourceSans
  textLabel.Text = "飞行v3"
  textLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
  textLabel.TextScaled = true
  textLabel.TextSize = 14
  textLabel.TextWrapped = true

  plus.Name = "plus"
  plus.Parent = frame
  plus.BackgroundColor3 = Color3.fromRGB(133, 145, 255)
  plus.Position = UDim2.new(0.231578946, 0, 0, 0)
  plus.Size = UDim2.new(0, 45, 0, 28)
  plus.Font = Enum.Font.SourceSans
  plus.Text = "加速度"
  plus.TextColor3 = Color3.fromRGB(0, 0, 0)
  plus.TextScaled = true
  plus.TextSize = 14
  plus.TextWrapped = true

  speed.Name = "speed"
  speed.Parent = frame
  speed.BackgroundColor3 = Color3.fromRGB(255, 85, 0)
  speed.Position = UDim2.new(0.468421042, 0, 0.491228074, 0)
  speed.Size = UDim2.new(0, 44, 0, 28)
  speed.Font = Enum.Font.SourceSans
  speed.Text = "1"
  speed.TextColor3 = Color3.fromRGB(0, 0, 0)
  speed.TextScaled = true
  speed.TextSize = 14
  speed.TextWrapped = true

  mine.Name = "mine"
  mine.Parent = frame
  mine.BackgroundColor3 = Color3.fromRGB(123, 255, 247)
  mine.Position = UDim2.new(0.231578946, 0, 0.491228074, 0)
  mine.Size = UDim2.new(0, 45, 0, 29)
  mine.Font = Enum.Font.SourceSans
  mine.Text = "减速度"
  mine.TextColor3 = Color3.fromRGB(0, 0, 0)
  mine.TextScaled = true
  mine.TextSize = 14
  mine.TextWrapped = true

  close.Name = "Close"
  close.Parent = main.Frame
  close.BackgroundColor3 = Color3.fromRGB(225, 25, 0)
  close.Font = "SourceSans"
  close.Size = UDim2.new(0, 45, 0, 28)
  close.Text = "关闭"
  close.TextSize = 30
  close.Position = UDim2.new(0, 0, -1, 27)

  minimize.Name = "minimize"
  minimize.Parent = main.Frame
  minimize.BackgroundColor3 = Color3.fromRGB(192, 150, 230)
  minimize.Font = "SourceSans"
  minimize.Size = UDim2.new(0, 45, 0, 28)
  minimize.Text = "隐藏"
  minimize.TextSize = 30
  minimize.Position = UDim2.new(0, 44, -1, 27)

  minimize2.Name = "minimize2"
  minimize2.Parent = main.Frame
  minimize2.BackgroundColor3 = Color3.fromRGB(192, 150, 230)
  minimize2.Font = "SourceSans"
  minimize2.Size = UDim2.new(0, 45, 0, 28)
  minimize2.Text = "隐藏"
  minimize2.TextSize = 30
  minimize2.Position = UDim2.new(0, 44, -1, 57)
  minimize2.Visible = false

  speeds = 1
  local v32 = game
  f2("l\20P*\146\244\221", 16285165772191)
  local localPlayer7 = v32:GetService("Players").LocalPlayer
  local character4 = players.LocalPlayer.Character

  if character4 then
    f2("E\208\251➅\151\241", 31633780865418)
    character4:FindFirstChildWhichIsA("Humanoid")
  end

  nowe = false
  local v33 = game
  f2("\140\175\156\131\235Y\204\221\15\206", 26986894373142)
  local starterGui = v33:GetService("StarterGui")

  f2("\242\176\201|Vu81\1817\181\190\19\236\244E", 11736423978329)
  f2("\218\209\212\tl", 18884947632729)
  f2("\2262\6ĂB%\198", 7710164585990)
  f2("\n\224\141^", 16802340200080)
  f2(":\235\232\169J:$\242\236\11\21\144\127\221j\170\248:21\127", 33418831772873)

  starterGui:SetCore("SendNotification", {
    Title = "飞行V3",
    Text = "由全局注入成功",
    Icon = "rbxthumb://type=Asset&id=5107182114&w=150&h=150",
  })

  Duration = 5

  frame.Active = true
  frame.Draggable = true

  onof.MouseButton1Down:connect(function()
    if nowe == true then
      nowe = false
      local humanoid4 = localPlayer7.Character.Humanoid
      f2("\180\161(\232\237\204\247\0\8B\128\232\222\239\247`A", 31834169244135)
      humanoid4:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
      local humanoid5 = localPlayer7.Character.Humanoid
      f2("\240Қ\t aL\26E\211b\135\253\154DW\12", 11675785909564)
      local humanoidStateType3 = Enum.HumanoidStateType
      f2('"\149\14\195+\184l\164uw/', 14157444536768)
      humanoid5:SetStateEnabled(humanoidStateType3.FallingDown, true)
      localPlayer7.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying, true)
      local humanoid6 = localPlayer7.Character.Humanoid
      f2("\252\185\5\175\137(\136\254a\n\11\160\177PS\21\192", 23006354336217)
      local humanoidStateType4 = Enum.HumanoidStateType
      f2("d|\224\25\128b%@", 32247274912424)
      humanoid6:SetStateEnabled(humanoidStateType4.Freefall, true)
      local humanoid7 = localPlayer7.Character.Humanoid
      f2("ux\195\201}|<\195B7\233Al\16C|\187", 30449734334307)
      local humanoidStateType5 = Enum.HumanoidStateType
      f2("\149\233\138Zk\202\208\20r", 3862459041542)
      humanoid7:SetStateEnabled(humanoidStateType5.GettingUp, true)
      local humanoid8 = localPlayer7.Character.Humanoid
      f2('"\170\t\140A\158N\21\16\215c\198K\1492\196(', 22747406690656)
      humanoid8:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
      local humanoid9 = localPlayer7.Character.Humanoid
      f2("\170)D\26_\4b\17S\17:\244\194\197\6Mj", 2070969500612)
      humanoid9:SetStateEnabled(Enum.HumanoidStateType.Landed, true)
      local humanoid10 = localPlayer7.Character.Humanoid
      f2("\22\197\18\207(8\167\249\25N:}ΰ\246\249i", 665363038517)
      local humanoidStateType6 = Enum.HumanoidStateType
      f2("S\129\144\157|\219k", 12097843041793)
      humanoid10:SetStateEnabled(humanoidStateType6.Physics, true)
      local humanoid11 = localPlayer7.Character.Humanoid
      f2("\243\26u\19\213-]\169\229v2\29\149\153\27Z&", 21160822351485)
      humanoid11:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
      local humanoid12 = localPlayer7.Character.Humanoid
      f2("%e\227\143\16\192\165\184g\130eZh\22\16EE", 6089171208979)
      local humanoidStateType7 = Enum.HumanoidStateType
      f2("\134k\tp'0\192", 15761948712107)
      humanoid12:SetStateEnabled(humanoidStateType7.Ragdoll, true)
      local humanoid13 = localPlayer7.Character.Humanoid
      f2("\244r/]\234jPU\n\131W\211\30lp\6\153", 22483137276133)
      humanoid13:SetStateEnabled(Enum.HumanoidStateType.Running, true)
      local humanoid14 = localPlayer7.Character.Humanoid
      f2("خ\149\166\151\127\131\187\23ހ\27^\19\\6\247", 31039802882166)
      humanoid14:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics, true)
      local humanoid15 = localPlayer7.Character.Humanoid
      f2("ݻG\235\2482(N\145V\156\r\160\186[\15\11", 16740922367603)
      local humanoidStateType8 = Enum.HumanoidStateType
      f2("@m\15)\245\153", 9604880454008)
      humanoid15:SetStateEnabled(humanoidStateType8.Seated, true)
      local humanoid16 = localPlayer7.Character.Humanoid
      f2("\245,\132j);B؁q\171\12\129y\150\155\166", 30458372700007)
      local humanoidStateType9 = Enum.HumanoidStateType
      f2("r\234\138\199\12G\187\23\0\207\231\167\t\193\221gf", 21926705637346)
      humanoid16:SetStateEnabled(humanoidStateType9.StrafingNoPhysics, true)
      local humanoid17 = localPlayer7.Character.Humanoid
      f2("\253Z0L\18)\135\tx\143\t\169\141\199\20844", 6476254530503)
      humanoid17:SetStateEnabled(Enum.HumanoidStateType.Swimming, true)
      local humanoid18 = localPlayer7.Character.Humanoid
      f2("K\246\172\31s\189T\2432ms\239\251u\204\26C", 22029819897874)
      humanoid18:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
    else
      nowe = true

      for k = 1, speeds do
        spawn(function()
          local v34 = game
          local v35 = f2("\142\236\19\12\170>\250M\184\249", 4456777762843)
          local heartbeat = v34:GetService("RunService").Heartbeat
          tpwalking = true
          local character5 = players.LocalPlayer.Character
          local humanoid19 = character5 and character5:FindFirstChildWhichIsA("Humanoid")

          while tpwalking and heartbeat:Wait() and character5 and humanoid19
            and humanoid19.Parent do
            if humanoid19.MoveDirection.Magnitude > 0 then
              character5:TranslateBy(humanoid19.MoveDirection)
            end
          end
        end)
      end

      players.LocalPlayer.Character.Animate.Disabled = true
      local character6 = players.LocalPlayer.Character
      f2("\193\172\207\7\218r\219/", 19920142230588)
      local humanoid20 = character6:FindFirstChildOfClass("Humanoid")
      local animationController = humanoid20

      if not humanoid20 then
        f2("\14rid\149\155\248\208\2\192\17\r\24\28S\197\228|\142", 6709983939636)
        animationController = character6:FindFirstChildOfClass("AnimationController")
      end

      local v36 = next
      local v37, v38 = animationController:GetPlayingAnimationTracks()

      for _, v39 in v36, v37, v38 do
        v39:AdjustSpeed(0)
      end

      local humanoid21 = localPlayer7.Character.Humanoid
      f2("T\19梭D\152\133\248\167\241O\t\194\16\246\29", 28636689576982)
      local humanoidStateType10 = Enum.HumanoidStateType
      f2("\191퇼\189:N\196", 26507296485431)
      humanoid21:SetStateEnabled(humanoidStateType10.Climbing, false)
      local humanoid22 = localPlayer7.Character.Humanoid
      f2('"\205Su\145\141\28\12("\148\130\29\220\207`\245', 1254901236296)
      humanoid22:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
      local humanoid23 = localPlayer7.Character.Humanoid
      f2("\255\26\164\5\182\214%\184\149k\160\131K<J\212F", 24621571878089)
      humanoid23:SetStateEnabled(Enum.HumanoidStateType.Flying, false)
      local humanoid24 = localPlayer7.Character.Humanoid
      f2("i\169\229\168\rҊ\202\250\187п\1587\131gg", 12014842910170)
      local humanoidStateType11 = Enum.HumanoidStateType
      f2("^\169\232`\27\251\2552", 1765125538613)
      humanoid24:SetStateEnabled(humanoidStateType11.Freefall, false)
      local humanoid25 = localPlayer7.Character.Humanoid
      f2("%\147\2316\\\8{\200\245Q\21805\156\143\158j", 24583778512055)
      local humanoidStateType12 = Enum.HumanoidStateType
      f2("\187Z;\232\243\28\146\243\177", 23992988068772)
      humanoid25:SetStateEnabled(humanoidStateType12.GettingUp, false)
      local humanoid26 = localPlayer7.Character.Humanoid
      f2("\130\16\192\244\131gxt\3\130\159ʘG-z\208", 26475490684968)
      humanoid26:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
      local humanoid27 = localPlayer7.Character.Humanoid
      f2("\176\n\1620\157R;\130\236K\136\r\197\205\254 !", 20797855278548)
      humanoid27:SetStateEnabled(Enum.HumanoidStateType.Landed, false)
      local humanoid28 = localPlayer7.Character.Humanoid
      f2("\27b\230#8%f\156y4\134\29#-\2552\226", 8590215630752)
      local humanoidStateType13 = Enum.HumanoidStateType
      f2("\25\220x\18360\\", 4791073884343)
      humanoid28:SetStateEnabled(humanoidStateType13.Physics, false)
      local humanoid29 = localPlayer7.Character.Humanoid
      f2("@st\228妿\24\r\169A\238\232pK\157\182", 31298370369774)
      local humanoidStateType14 = Enum.HumanoidStateType
      f2("\23\1\195\192\147\131\212 s\182\1766o8/\211", 33266881199235)
      humanoid29:SetStateEnabled(humanoidStateType14.PlatformStanding, false)
      local humanoid30 = localPlayer7.Character.Humanoid
      f2("\210\"\238C4\232\227\197('<b\216\250\18\151\238", 16503229931012)
      local humanoidStateType15 = Enum.HumanoidStateType
      f2("\181\199\227#\159*&", 9041294725234)
      humanoid30:SetStateEnabled(humanoidStateType15.Ragdoll, false)
      local humanoid31 = localPlayer7.Character.Humanoid
      f2("X\127\7\164\224\238\23S\0:\247\237.\240\8rG", 20568262092137)
      local humanoidStateType16 = Enum.HumanoidStateType
      f2("\148\227\176\217\228\246\14", 16760239857276)
      humanoid31:SetStateEnabled(humanoidStateType16.Running, false)
      local humanoid32 = localPlayer7.Character.Humanoid
      f2("f\239h\185\165g\237 \255\252\186\192\21\150Jxu", 18525365395890)
      humanoid32:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics, false)
      local humanoid33 = localPlayer7.Character.Humanoid
      f2("@[B\219\251N\154W\162\11\146\231\132\2088ו", 9294721667304)
      humanoid33:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
      local humanoid34 = localPlayer7.Character.Humanoid
      f2("W\5\231\1980\150Z\174\186gyrY$\\e_", 32774878100381)
      local humanoidStateType17 = Enum.HumanoidStateType
      f2("\214\26\133\1*\153~\229\17\183\n\147\2166\232\128L", 12228186117694)
      humanoid34:SetStateEnabled(humanoidStateType17.StrafingNoPhysics, false)
      local humanoid35 = localPlayer7.Character.Humanoid
      f2("\174\0068\146\nÁ\134\228LR\211*\249\133\r\156", 14108417808809)
      local humanoidStateType18 = Enum.HumanoidStateType
      f2("\139\184̩\247\198\245`", 10807525479336)
      humanoid35:SetStateEnabled(humanoidStateType18.Swimming, false)
      local humanoid36 = localPlayer7.Character.Humanoid
      f2("#\153\178\25#\184\240\20{AC!3S\243\216\196", 15598599363679)
      humanoid36:ChangeState(Enum.HumanoidStateType.Swimming)
    end

    local v40 = game
    f2("\5\220Y\132\152,\166", 24741166574849)
    local character7 = v40:GetService("Players").LocalPlayer.Character
    f2("\237Ć\183\168\145\18\234", 26712271712406)

    if character7:FindFirstChildOfClass("Humanoid").RigType == Enum.HumanoidRigType.R6 then
      local localPlayer8 = players.LocalPlayer
      local torso = localPlayer8.Character.Torso

      local v41 = {
        f = 0,
        b = 0,
        l = 0,
        r = 0,
      }

      local v42 = {
        f = 0,
        b = 0,
        l = 0,
        r = 0,
      }

      local v43 = 0

      local instance2 = Instance.new("BodyGyro", torso)
      instance2.P = 90000
      instance2.maxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
      instance2.cframe = torso.CFrame

      local instance3 = Instance.new("BodyVelocity", torso)
      instance3.velocity = Vector3.new(0, 0.1, 0)
      instance3.maxForce = Vector3.new(9000000000, 9000000000, 9000000000)

      if nowe == true then
        localPlayer8.Character.Humanoid.PlatformStand = true
      end

      while nowe == true or players.LocalPlayer.Character.Humanoid.Health == 0 do
        local v44 = game
        f2("兿\170\177\137\246W\241\151", 2969947866470)
        v44:GetService("RunService").RenderStepped:Wait()

        if v41.l + v41.r ~= 0 or v41.f + v41.b ~= 0 then
          v43 = v43 + 0.5 + v43 / 50

          if v43 > 50 then
            v43 = 50
          end
        elseif not (v41.l + v41.r ~= 0 or v41.f + v41.b ~= 0) and v43 ~= 0 then
          v43 = v43 - 1

          if v43 < 0 then
            v43 = 0
          end
        end

        if v41.l + v41.r ~= 0 or v41.f + v41.b ~= 0 then
          instance3.velocity = (workspaceService.CurrentCamera.CoordinateFrame.lookVector
                * (v41.f + v41.b)
              + (workspaceService.CurrentCamera.CoordinateFrame
                  * CFrame.new(v41.l + v41.r, (v41.f + v41.b) * 0.2, 0).p
                - workspaceService.CurrentCamera.CoordinateFrame.p))
            * v43

          v42 = {
            f = v41.f,
            b = v41.b,
            l = v41.l,
            r = v41.r,
          }
        elseif v41.l + v41.r == 0 and v41.f + v41.b == 0 and v43 ~= 0 then
          instance3.velocity = (workspaceService.CurrentCamera.CoordinateFrame.lookVector
                * (v42.f + v42.b)
              + (workspaceService.CurrentCamera.CoordinateFrame
                  * CFrame.new(v42.l + v42.r, (v42.f + v42.b) * 0.2, 0).p
                - workspaceService.CurrentCamera.CoordinateFrame.p))
            * v43
        else
          instance3.velocity = Vector3.new(0, 0, 0)
        end

        instance2.cframe = workspaceService.CurrentCamera.CoordinateFrame
          * CFrame.Angles(-math.rad((v41.f + v41.b) * 50 * v43 / 50), 0, 0)
      end

      instance2:Destroy()
      instance3:Destroy()
      localPlayer8.Character.Humanoid.PlatformStand = false
      players.LocalPlayer.Character.Animate.Disabled = false
      tpwalking = false
    else
      local localPlayer9 = players.LocalPlayer
      local upperTorso = localPlayer9.Character.UpperTorso

      local v45 = {
        f = 0,
        b = 0,
        l = 0,
        r = 0,
      }

      local v46 = {
        f = 0,
        b = 0,
        l = 0,
        r = 0,
      }

      local v47 = 0

      local instance4 = Instance.new("BodyGyro", upperTorso)
      instance4.P = 90000
      instance4.maxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
      instance4.cframe = upperTorso.CFrame

      local instance5 = Instance.new("BodyVelocity", upperTorso)
      instance5.velocity = Vector3.new(0, 0.1, 0)
      instance5.maxForce = Vector3.new(9000000000, 9000000000, 9000000000)

      if nowe == true then
        localPlayer9.Character.Humanoid.PlatformStand = true
      end

      while true do
        local v48 = nowe == true
        local v49 = v48

        if not v48 then
          local v50 = game
          f2("\197\228\153w\169\131+", 16880657424052)
          v49 = v50:GetService("Players").LocalPlayer.Character.Humanoid.Health == 0
        end

        if v49 then
          wait()

          if v45.l + v45.r ~= 0 or v45.f + v45.b ~= 0 then
            v47 = v47 + 0.5 + v47 / 50

            if v47 > 50 then
              v47 = 50
            end
          elseif not (v45.l + v45.r ~= 0 or v45.f + v45.b ~= 0) and v47 ~= 0 then
            v47 = v47 - 1

            if v47 < 0 then
              v47 = 0
            end
          end

          if v45.l + v45.r ~= 0 or v45.f + v45.b ~= 0 then
            instance5.velocity = (workspaceService.CurrentCamera.CoordinateFrame.lookVector
                  * (v45.f + v45.b)
                + (workspaceService.CurrentCamera.CoordinateFrame
                    * CFrame.new(v45.l + v45.r, (v45.f + v45.b) * 0.2, 0).p
                  - workspaceService.CurrentCamera.CoordinateFrame.p))
              * v47

            v46 = {
              f = v45.f,
              b = v45.b,
              l = v45.l,
              r = v45.r,
            }
          elseif v45.l + v45.r == 0 and v45.f + v45.b == 0 and v47 ~= 0 then
            instance5.velocity = (workspaceService.CurrentCamera.CoordinateFrame.lookVector
                  * (v46.f + v46.b)
                + (workspaceService.CurrentCamera.CoordinateFrame
                    * CFrame.new(v46.l + v46.r, (v46.f + v46.b) * 0.2, 0).p
                  - workspaceService.CurrentCamera.CoordinateFrame.p))
              * v47
          else
            instance5.velocity = Vector3.new(0, 0, 0)
          end

          instance4.cframe = workspaceService.CurrentCamera.CoordinateFrame
            * CFrame.Angles(-math.rad((v45.f + v45.b) * 50 * v47 / 50), 0, 0)
        else
          break
        end
      end

      instance4:Destroy()
      instance5:Destroy()
      localPlayer9.Character.Humanoid.PlatformStand = false
      players.LocalPlayer.Character.Animate.Disabled = false
      tpwalking = false
    end
  end)

  local mouseButton1Down = textButton.MouseButton1Down
  local connect

  mouseButton1Down:connect(function()
    connect = textButton.MouseEnter:connect(function()
      while connect do
        wait()

        players.LocalPlayer.Character.HumanoidRootPart.CFrame = players.LocalPlayer.Character.HumanoidRootPart.CFrame
          * CFrame.new(0, 1, 0)
      end
    end)
  end)

  textButton.MouseLeave:connect(function()
    if connect then
      connect:Disconnect()
      connect = nil
    end
  end)

  local mouseButton1Down2 = textButton2.MouseButton1Down
  local connect2

  mouseButton1Down2:connect(function()
    connect2 = textButton2.MouseEnter:connect(function()
      while connect2 do
        wait()

        players.LocalPlayer.Character.HumanoidRootPart.CFrame = players.LocalPlayer.Character.HumanoidRootPart.CFrame
          * CFrame.new(0, -1, 0)
      end
    end)
  end)

  textButton2.MouseLeave:connect(function()
    if connect2 then
      connect2:Disconnect()
      connect2 = nil
    end
  end)

  local v51 = game
  f2("\185հ\7\130\222\214", 30039871714980)

  v51:GetService("Players").LocalPlayer.CharacterAdded:Connect(function(character8)
    wait(0.7)
    players.LocalPlayer.Character.Humanoid.PlatformStand = false
    players.LocalPlayer.Character.Animate.Disabled = false
  end)

  plus.MouseButton1Down:connect(function()
    speeds = speeds + 1
    speed.Text = speeds

    if nowe == true then
      tpwalking = false

      for m = 1, speeds do
        spawn(function()
          local v52 = game
          local v53 = f2("\1444\29\184b.y\204\1@", 16033180310826)
          local heartbeat2 = v52:GetService("RunService").Heartbeat
          tpwalking = true
          local character9 = players.LocalPlayer.Character
          local humanoid37 = character9 and character9:FindFirstChildWhichIsA("Humanoid")

          while tpwalking and heartbeat2:Wait() and character9 and humanoid37
            and humanoid37.Parent do
            if humanoid37.MoveDirection.Magnitude > 0 then
              f2("\246'\183)\238\29\12]\211\17#\153\t", 31649079409041)
              character9:TranslateBy(humanoid37.MoveDirection)
            end
          end
        end)
      end
    end
  end)

  mine.MouseButton1Down:connect(function()
    if speeds == 1 then
      speed.Text = "飞行速度不能为零！"
      wait(1)
      speed.Text = speeds
    else
      speeds = speeds - 1
      speed.Text = speeds

      if nowe == true then
        tpwalking = false

        for n = 1, speeds do
          spawn(function()
            local heartbeat3 = runService.Heartbeat
            tpwalking = true
            local character10 = players.LocalPlayer.Character
            local humanoid38 = character10

            if character10 then
              f2("\tnj\182/\233eJ", 21174901352068)
              humanoid38 = character10:FindFirstChildWhichIsA("Humanoid")
            end

            local instance6 = humanoid38

            while tpwalking and heartbeat3:Wait() and character10 and instance6
              and instance6.Parent do
              if instance6.MoveDirection.Magnitude > 0 then
                f2("\162\186Q\201\246\181n\240?\157\138\138P", 28261026542440)
                character10:TranslateBy(instance6.MoveDirection)
              end
            end
          end)
        end
      end
    end
  end)

  close.MouseButton1Click:Connect(function() main:Destroy() end)

  minimize.MouseButton1Click:Connect(function()
    textButton.Visible = false
    textButton2.Visible = false
    onof.Visible = false
    plus.Visible = false
    speed.Visible = false
    mine.Visible = false
    minimize.Visible = false
    minimize2.Visible = true
    main.Frame.BackgroundTransparency = 1
    close.Position = UDim2.new(0, 0, -1, 57)
  end)

  minimize2.MouseButton1Click:Connect(function()
    textButton.Visible = true
    textButton2.Visible = true
    onof.Visible = true
    plus.Visible = true
    speed.Visible = true
    mine.Visible = true
    minimize.Visible = true
    minimize2.Visible = false
    main.Frame.BackgroundTransparency = 0
    close.Position = UDim2.new(0, 0, -1, 27)
  end)
end)

f2("\180\153a\1}\142", 30681773406159)

section5:Button("爬墙", function()
  local v54 = game

  local v55 = f2(
    "\230˻^5\254\237\166\193\131\216]\212\202\20\127Z'\31g@x\182n\225m_秫\28W\180",
    10032794800703
  )

  loadstring(v54:HttpGet("https://pastebin.com/raw/zXk4Rq2r"))()
end)

f2("\rh\140\228\195\r", 19447725253472)

section5:Button("铁拳", function()
  local v56 = game

  local v57 = f2(
    "\25\28r\152\1400\0159Q\222\242\154\154Ù\204\194\140\162\174\177\253s\145>\187\149\179\182Ps<uԢ\200\231\\J/rd\134\162|ye\236A\179\188MUj\132\22zl\12\190\1^j\202?\3\2341S\156/\193(\157g\241\206\1\148Û\16ʘ\172\144\216\255\129\169\31\2\255a\25=\140\29\221 ,MI\161\241hKkj\1777e\236+\6Wy\180\146dk0\130)",
    23758427843383
  )

  loadstring(v56:HttpGet("https://raw.githubusercontent.com/0Ben1/fe/main/obf_rf6iQURzu1fqrytcnLBAvW34C9N55kS9g9G3CKz086rC47M6632sEd4ZZYB0AYgV.lua.txt"))()
end)

f2("\254\7\188\14\1^\1Ҙ\\\0\30", 33696401915211)

section5:Toggle("自动互动", "AutoInteract", false, function(p7)
  if p7 then
    autoInteract = true

    while autoInteract do
      for _, value3 in pairs(workspace:GetDescendants()) do
        f2("\249\223\231D\tkM5'\215\222\244\241\193z", 22440812030161)

        if value3:IsA("ProximityPrompt") then
          fireproximityprompt(value3)
        end
      end

      task.wait(0.25)
    end
  else
    autoInteract = false
  end
end)

f2("J)\144\208B\150a#\8+s{", 301481328780)
f2("\149d\144\128R{", 35045096390591)

section5:Toggle("快速交互", "Faster", false, function(p8) Faster = p8 end)
f2("Mp\141\242K\251\235H\226h\223*", 12797523121991)

section5:Button("电脑键盘", function()
  local v58 = game

  local v59 = f2(
    "\30\154\145\r/\15t\224ܤ\221z\224\148\223\0170?\134wrd&\168\148\160\130\152fz8L\0Ɵ\137\199\16\241\137\207wGO\17\158\2558\127\202W\211Ĭ\235|k\1968&G\191\144\167\224-\174@GZ=\213\208\244SЃ\158\149>L\137\242",
    32560304732986
  )

  loadstring(v58:HttpGet(
    "https://raw.githubusercontent.com/advxzivhsjjdhxhsidifvsh/mobkeyboard/main/main.txt",
    true
  ))()
end)

f2("\245DGn\227\2330\246\188\254\132\171", 3493284595290)
f2("\203\229\179\1\231\151V{,", 9310623469807)
f2("۫;\130^\203", 28183522145091)

section5:Textbox("旋转速度", "SpinSpeed", "输入", function(p9)
  local v60 = tonumber(p9)
  local v61 = game
  local v62 = f2("\245\14\128\178\156\178\168", 10240657658528)
  local localPlayer10 = v61:GetService("Players").LocalPlayer

  repeat
    task.wait()
  until localPlayer10.Character

  local humanoidRootPart2 = localPlayer10.Character:WaitForChild("HumanoidRootPart")
  local character11 = localPlayer10.Character
  f2("\177?\247\234\190M\182\21", 410977894591)
  character11:WaitForChild("Humanoid").AutoRotate = false

  if not spinVelocity then
    spinVelocity = Instance.new("AngularVelocity")
    local v63 = spinVelocity

    f2("_\152Կt#\152\127\177a)", 5215388338556)
    f2("orIws\169\135\127\192\194k1\158\\", 32558868478777)

    v63.Attachment0 = humanoidRootPart2:WaitForChild("RootAttachment")

    spinVelocity.MaxTorque = math.huge
    spinVelocity.AngularVelocity = Vector3.new(0, v60, 0)
    spinVelocity.Parent = humanoidRootPart2
    spinVelocity.Name = "Spinbot"
  else
    spinVelocity.AngularVelocity = Vector3.new(0, v60, 0)
  end
end)

section5:Button("停止旋转", function()
  local localPlayer11 = players.LocalPlayer

  repeat
    task.wait()
  until localPlayer11.Character

  local character12 = localPlayer11.Character
  f2("\178\225z.-\194ZNR\139\158$\193M\240\193", 33640160886064)
  local humanoidRootPart3 = character12:WaitForChild("HumanoidRootPart")
  local character13 = localPlayer11.Character
  f2("L\19E܁\147\170x", 6603866295299)
  local humanoid39 = character13:WaitForChild("Humanoid")
  local spinbot = humanoidRootPart3:FindFirstChild("Spinbot")

  if spinbot then
    spinbot:Destroy()
    spinVelocity = nil
  end

  humanoid39.AutoRotate = true
end)

f2("3/r\140f\176\170\238\154", 32277957720758)
local tab4 = new:Tab("自瞄区")
f2("}\22\158\188\n\148t\207G\154@9\21\180\146", 22091558578223)
local section6 = tab4:section("自瞄区内容", true)
local flag = false
local v64 = false
local v65 = false
local radius = 50
local localPlayer12 = players.LocalPlayer
local v66 = game
f2("\189_\227\166\216\229\187", 13327810598974)
local players2 = v66:GetService("Players")
local currentCamera2 = workspace.CurrentCamera

local circle = Drawing.new("Circle")
circle.Visible = false
circle.Thickness = 2
circle.Color = Color3.fromRGB(255, 0, 0)
circle.Filled = false
circle.Radius = radius

circle.Position = Vector2.new(
  currentCamera2.ViewportSize.X / 2, currentCamera2.ViewportSize.Y / 2
)

f2("\15\161\190\212", 11752135365984)

local function f3(p10)
  v64 = p10
end

local function f4(position)
  local v67 = f2("\153/\175\167t\207", 13555891378344)
  local cframe2 = currentCamera2.CFrame
  local v68 = f2("\2148%\175U\16905", 27367379857863)
  local position2 = cframe2.Position
  local v69 = f2("\195W\157\245", 4562125293644)
  local unit = (position - position2).Unit
  local v70 = f2("@3\138", 463077851351)
  local new2 = CFrame.new
  local v71 = f2("^\178\149\199\3\30", 5099840457030)
  local cframe3 = currentCamera2.CFrame
  local v72 = f2("H\15ץ\210c\182\252", 26217789829040)
  local position3 = cframe3.Position
  local v73 = f2("\173\151\199z#\169", 18667145798132)
  local cframe4 = currentCamera2.CFrame
  local v74 = f2("]\19\155\130ڕ\131\238", 18427651072389)
  currentCamera2.CFrame = new2(position3, cframe4.Position + unit)
end

local function f5(p11)
  v65 = p11
end

local v75 = "Head"

local function f6(p12, delta)
  local character14 = p12.Character

  if not character14 or not character14:FindFirstChild(v75) then
    return
  end

  local v76 = character14[v75]
  f2("\250\217)\144\7W7W", 10646092272477)
  local velocity = v76.Velocity
  return v76.Position + velocity * delta * 1.2
end

local function f7()
  circle.Visible = false
end

local function f8()
  circle.Position = Vector2.new(
    currentCamera2.ViewportSize.X / 2, currentCamera2.ViewportSize.Y / 2
  )
end

local function f9()
  local huge = math.huge
  local huge2 = math.huge

  local vector3 = Vector2.new(
    currentCamera2.ViewportSize.X / 2, currentCamera2.ViewportSize.Y / 2
  )

  local v77, v78

  for _, value4 in ipairs(players2:GetPlayers()) do
    if value4 ~= localPlayer12 then
      local character15 = value4.Character

      if character15 and character15:FindFirstChild(v75) then
        local v79 = character15[v75]
        f2("\230 \234\241?.\1370", 3254334080491)
        local screenPoint, onScreen = currentCamera2:WorldToViewportPoint(v79.Position)
        local magnitude = (Vector2.new(screenPoint.x, screenPoint.y) - vector3).Magnitude

        if magnitude < huge and onScreen and magnitude < radius then
          huge = magnitude
          v77 = value4
        end

        f2("\150\181{ͣe\158h", 9373819818253)
        local humanoid40 = character15:FindFirstChildOfClass("Humanoid")

        if humanoid40 and humanoid40.Health > 0 then
          if humanoid40.Health < huge2 then
            v78 = value4
            huge2 = humanoid40.Health
          end
        end
      end
    end
  end

  if v65 and v78 then
    return v78
  end

  return v77
end

local function f10(p13)
  if p13 then
    flag = true
    circle.Visible = true
    v75 = "Head"
    f2("^\191\201\225\21\242p\140:\29", 34192812260914)

    circle.Connection = runService.RenderStepped:Connect(function(delta2)
      f8()
      local v80 = f9()

      if v80 and v80.Character and v80.Character:FindFirstChild(v75) then
        local position4 = v80.Character[v75].Position

        if v64 then
          position4 = f6(v80, delta2)
        end

        f4(position4)
      end
    end)
  else
    flag = false
    circle.Visible = false

    if circle.Connection then
      circle.Connection:Disconnect()
      circle.Connection = nil
    end

    currentCamera2.CFrame = workspace.CurrentCamera.CFrame
    v75 = nil
  end
end

f2("\30\170\4\173\183\15\241S\253\14_\131\207\228\195\216", 3505395893856)
f2("\254\31 \207ӛ", 33456301178075)

section6:Toggle("自瞄 (开/关)", "开关", false, function(p14) f10(p14) end)

f2("\16?\181\240\129\218<W\165%\146\19n\128\128\250\175\0\23\1\14\156", 11391110878392)
f2("F\24\146:~\22", 20283063821541)

section6:Toggle("预判自瞄 (开/关)", "开关", false, function(p15) f3(p15) end)

f2(
  "\134\152!Lϵv#Y\23\149\254\182\r,\22I\201̄\215\255\30~\172p\240\17\149\127A\2\225\158\231w\134dj\247",
  1526263153350
)

f2("\191\132\242l\245\210", 27697027052129)

section6:Toggle("优先瞄准血量低的玩家 (开/关)", "开关", false, function(p16)
  f5(p16)
end)

f2("\142\144\185\212\7\234\251\254\254\211;\245wXf", 18215731700002)
f2("\18\137\6G\169\164", 32514022341412)

section6:Slider("自瞄圈大小", "拉条", radius, 1, 600, false, function(radius2)
  radius = radius2

  if flag then
    circle.Radius = radius
  else
    f7()
  end
end)

f2("\171\154\167LD\0\142\160\234\217q\177\128\2035", 27589551518255)
f2("\244ʴ\247V\253", 4885172701410)
f2("#\137\0016\8*܅S", 24815535631651)

section6:Slider("自瞄圈厚度", "拉条", circle.Thickness, 1, 10, false, function(thickness)
  if flag then
    circle.Thickness = thickness
  else
    f7()
  end
end)

f2("\30\224D|\2r\183ҟ\188\14\221 \237\136_\234r\29\21ë\139\243", 21009063929399)
f2("e\221_<\179C\245_", 277255798913)
f2("݆\228", 28819576255596)
f2("\183*\155", 16643808697926)
f2("\250\253\\bt\236", 18391887749492)
f2("\n\1794\220f\238", 27828016427678)
f2("1\151Jx\158\136", 4461561219101)

section6:Dropdown("自瞄玩家身体部位", "Dropdown", { "头", "胸", "左手", "右手", "左腿", "右腿" }, function(key2)
  if flag then
    v75 = ({
      ["头"] = "Head",
      ["胸"] = "UpperTorso",
      ["左手"] = "LeftHand",
      ["右手"] = "RightHand",
      ["左腿"] = "LeftFoot",
      ["右腿"] = "RightFoot",
    })[key2]
  end
end)

f2(">8\189\143\205\2505>\228i\150y1b\201", 33060970822691)
f2("\142N\244\130\20\29\237\230", 27734617993842)
f2("\209I\252\171\148\184", 25386931891757)
f2("߷S?\178,", 25573625769604)
f2("''\14ۑ\243", 10765977588629)
f2("\2023l\227\235\248", 22716582127954)

section6:Dropdown("自瞄圈颜色", "Dropdown", { "红色", "黄色", "绿色", "蓝色", "紫色", "橙色", "黑色" }, function(key3)
  if flag then
    f2("\25\22s\131\r\153", 30238906021633)
    f2("\186\173\187\231\234\250\133", 11353812374695)

    local color = Color3.fromRGB(255, 0, 0)

    f2("\22\179骦(", 13426446653548)
    f2("),\170=Ǚ\182", 30516161836930)

    local color2 = Color3.fromRGB(255, 255, 0)

    f2("|㢆ӆ", 4989016541459)
    f2("y\176çǽ\29", 30070255351474)

    local color3 = Color3.fromRGB(0, 255, 0)

    f2("$\0\29\3\30\5", 13723677481206)
    f2("4\155.\129\130\24\253", 32817032969137)

    local color4 = Color3.fromRGB(0, 0, 255)

    f2("\154r\186\235\31V", 34531816570576)
    f2("\193[\194\r\171\226\15", 19607950386090)

    local color5 = Color3.fromRGB(128, 0, 128)

    f2(",\254\161\152k\12", 24932195298649)
    f2("\175\16083\254\232\6", 31910970784267)

    local color6 = Color3.fromRGB(255, 165, 0)

    f2("JT\19\231)5", 4018026137423)
    f2("\24^\165\194䨊", 1649360896)

    circle.Color = ({
      ["红色"] = color,
      ["黄色"] = color2,
      ["绿色"] = color3,
      ["蓝色"] = color4,
      ["紫色"] = color5,
      ["橙色"] = color6,
      ["黑色"] = Color3.fromRGB(0, 0, 0),
    })[key3]
  else
    f7()
  end
end)

f2("9\178\166vT\202\228\31\238", 10828455728050)
local tab5 = new:Tab("甩飞区")
f2("\180N\24\232\206T:\148\145^Ŷ\27\t\153", 1113699156486)
local section7 = tab5:section("甩飞区内容", true)
local v81 = { playernamedied = "", dropdown = {}, LoopTeleport = false }
local v82 = game
f2("\26YH2(\249\158", 25093492010405)
local localPlayer13 = v82:GetService("Players").LocalPlayer

local function f11(p17)
  v81.dropdown = {}

  for _, value5 in pairs(players:GetPlayers()) do
    if p17 or value5 ~= localPlayer13 then
      table.insert(v81.dropdown, value5.Name)
    end
  end
end

f11(true)

f2("\16pY\137Sѐ*\130\25m\188", 16472781889014)
f2("\200|\244/:\150\1969", 23336089889394)
f2("\203`\251\210\220`\233\163", 30430016665434)

local dropdown = section7:Dropdown("选择玩家", "Dropdown", v81.dropdown, function(playernamedied)
  v81.playernamedied = playernamedied
end)

section7:Button("重置玩家名字", function()
  f11(true)
  f2("\1zmi\12\139P\24", 8672091230150)
  dropdown:SetOptions(v81.dropdown)
end)

f2("ߑD,E\183\150,>&rB\180S\163&yiۧ\26\187x+\\\217dV\184\21F\176\230[\171\177", 6859105553530)
f2("r!\1\244E\255\157\206\5", 4494546716716)

section7:Toggle("循环甩飞【可能会出现bug】", "AutoFling", false, function(autofling)
  getgenv().autofling = autofling

  if autofling then
    spawn(function()
      while getgenv().autofling do
        local v83 = game
        f2("W\143\209e\24&\236", 2127207580638)
        local players3 = v83:GetService("Players")
        local v84 = f2
        local v85 = v14[v84("\214:\178\129qlЪ\31\157~˨\212", 2905418958152)]
        local findFirstChild = players3:FindFirstChild(v81[v85])
        local v86 = not findFirstChild
        local v87 = v86

        if not v86 then
          v84 = v14
          v85 = findFirstChild[v84[f2('\218\27 \251\177\240v$"', 5006361315611)]]
          v87 = not v85
        end

        if v87 then
          break
        end

        local character16 = localPlayer13.Character
        local humanoidRootPart4 = character16 and character16:FindFirstChild("HumanoidRootPart")
        local humanoid41 = character16 and character16:FindFirstChildOfClass("Humanoid")

        if not humanoidRootPart4 or not humanoid41 then
          break
        end

        local character17 = findFirstChild.Character
        f2("0\221\225\231<Խ\207\237\249\222v\174\6\172\14", 5083014580542)
        local humanoidRootPart5 = character17:FindFirstChild("HumanoidRootPart")
        f2("\189=r\133", 19852843197468)
        local head = character17:FindFirstChild("Head")
        f2("\154\144c,\183^\19\243", 28174751396671)
        local humanoid42 = character17:FindFirstChildOfClass("Humanoid")

        if not (humanoidRootPart5 or head) or not humanoid42 then
          break
        end

        local cframe5 = humanoidRootPart4.CFrame

        local bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.Parent = humanoidRootPart4
        bodyVelocity.Velocity = Vector3.new(900000000, 900000000, 900000000)
        bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)

        f2("\131\136u\1779~7?\156f\242\149Q\254f\171\172", 28771917509717)
        humanoid42:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
        local v88 = humanoidRootPart5 or head

        local function f12(instance7)
          local total = 0
          local v89

          repeat
            total = total + 100

            humanoidRootPart4.CFrame = CFrame.new(instance7.Position) * CFrame.new(0, 1.5, 0)
              * CFrame.Angles(math.rad(total), 0, 0)

            task.wait()

            humanoidRootPart4.CFrame = CFrame.new(instance7.Position) * CFrame.new(0, -1.5, 0)
              * CFrame.Angles(math.rad(total), 0, 0)

            task.wait()
            local v90 = instance7.Velocity.Magnitude > 500

            v89 = v90
            v89 = v90 or not instance7:IsDescendantOf(character17)
          until v89
        end

        f12(v88)

        bodyVelocity:Destroy()
        f2("~\25\158r\242˔\221\ns\224^\4\163\174M\214", 31255969724634)
        local humanoidStateType19 = Enum.HumanoidStateType
        f2("\236\25\245$\19U", 31913859856909)
        humanoid42:SetStateEnabled(humanoidStateType19.Seated, true)
        humanoidRootPart4.CFrame = cframe5
        task.wait(0.5)
      end
    end)
  end
end)

f2("\151\139\163\11\252 '\11,", 12503426160318)
local tab6 = new:Tab("传送区")
f2("\149i\245=\180\163\209\7_", 19655566287808)
local section8 = tab6:section("传送区", true)

f2("\233\4Z\238U\217\18l\225_6\244", 28152050512693)
f2("\240\251mk\253\234z\193", 13753150281988)
f2("?\147\150\215\248\134z/", 25199028678102)

local dropdown2 = section8:Dropdown("选择玩家", "Dropdown", v81.dropdown, function(playernamedied2)
  v81.playernamedied = playernamedied2
end)

f2("\158\189\248\167\135\235\248\176\169\31\230M\27H\29\184\145\168", 26052285902691)

section8:Button("重置玩家名字", function()
  f11(true)
  f2("\188\17\15b\255\226&\197", 15723051834521)
  dropdown2:SetOptions(v81.dropdown)
end)

section8:Toggle("查看玩家", "Toggleflag", false, function(p18)
  local v91 = game
  local v92 = f2("\149'.\251\179\29\201", 29583164896719)
  local players4 = v91:GetService("Players")
  local v93 = f2("\136\181\161J\1760x\28\201q\159\238\n|", 2373617075281)
  local findFirstChild2 = players4:FindFirstChild(v81.playernamedied)
  local v94 = game
  local character18 = p18
  local currentCamera3 = v94:GetService("Workspace").CurrentCamera

  if p18 then
    character18 = findFirstChild2 and findFirstChild2.Character
  end

  if character18 then
    f2("@F\154\218\253ȏ\\\138➂\n", 1544287224527)
    currentCamera3.CameraSubject = findFirstChild2.Character:FindFirstChildOfClass("Humanoid")
    Notify("KG", "已打开查看玩家", "rbxassetid://", 5)
  else
    local character19 = localPlayer13.Character
    local humanoid43 = character19

    if character19 then
      local character20 = localPlayer13.Character
      f2(".h\215f\0\181\173\145", 12698530518809)
      humanoid43 = character20:FindFirstChildOfClass("Humanoid")
    end

    currentCamera3.CameraSubject = humanoid43
    Notify("KG", "已关闭查看玩家", "rbxassetid://", 5)
  end
end)

f2("\0\241Ɓ(\2325\150\182`\15\134\180&\240\185\249%\18e\174%\225\173", 22758675949925)

section8:Toggle("传送到玩家的地方", "ToggleTeleport", false, function(loopTeleport)
  v81.LoopTeleport = loopTeleport

  while v81.LoopTeleport do
    local character21 = localPlayer13.Character
    local humanoidRootPart6 = character21

    if character21 then
      local character22 = localPlayer13.Character
      f2("\180\19\185\208E\187\152g\130r0\194:\4Y)", 13830880287016)
      humanoidRootPart6 = character22:FindFirstChild("HumanoidRootPart")
    end

    local v95 = humanoidRootPart6
    local v96 = game
    f2("dO\133Ϲ\197\207", 16928050421450)
    local players5 = v96:GetService("Players")
    f2("=\231\240\144-d\187\168\213\246\21\134ܧ", 2969215190374)
    local findFirstChild3 = players5:FindFirstChild(v81.playernamedied)
    local v97 = findFirstChild3

    if findFirstChild3 then
      local character23 = findFirstChild3.Character
      local humanoidRootPart7 = character23

      if character23 then
        local character24 = findFirstChild3.Character
        f2("\198y\215\212=\195r\189\175\210ˁ\171E\169m", 16162459770214)
        humanoidRootPart7 = character24:FindFirstChild("HumanoidRootPart")
      end

      v97 = humanoidRootPart7
    end

    local v98 = v97

    if v95 and v98 then
      v95.CFrame = v98.CFrame + Vector3.new(0, 3, 0)
    end

    task.wait()
  end

  Notify(
    "KG", loopTeleport and "已开启循环传送" or "已停止循环传送", "rbxassetid://",
    5
  )
end)

f2("\252\19\251d/:l\157\230\229W%\1857\253\ng\6", 20398676731162)

section8:Toggle("传送玩家过来", "TeleportLoop", false, function(loopTeleport2)
  v81.LoopTeleport = loopTeleport2

  while v81.LoopTeleport do
    local humanoidRootPart8 = localPlayer13.Character
      and localPlayer13.Character:FindFirstChild("HumanoidRootPart")

    local findFirstChild4 = players:FindFirstChild(v81.playernamedied)
    local v99 = findFirstChild4

    if findFirstChild4 then
      local character25 = findFirstChild4.Character
      local humanoidRootPart9 = character25

      if character25 then
        local character26 = findFirstChild4.Character
        f2('c+\6v1i0~\188\237|n\2344\219"', 1207063986738)
        humanoidRootPart9 = character26:FindFirstChild("HumanoidRootPart")
      end

      v99 = humanoidRootPart9
    end

    local v100 = v99

    if humanoidRootPart8 and v100 then
      v100.CFrame = humanoidRootPart8.CFrame + Vector3.new(0, 3, 0)
      Notify("KG", "已传送过来", "rbxassetid://", 5)
    end

    task.wait()
  end
end)

f2("\143-\26\233\212\204\223l4", 14556894648954)
local tab7 = new:Tab("吸人区")
f2("\212LK\11\144\152\4\234\11\6\6\141\24p\193", 19814468396042)
local section9 = tab7:section("吸人区内容", true)
local v101 = { playernamedied = "", dropdown = {}, LoopPull = false }
local localPlayer14 = players.LocalPlayer

local function f13(p19)
  v101.dropdown = {}
  local v102 = game
  f2('\144k2\236\171"\217', 32833216838585)

  for _, value6 in pairs(v102:GetService("Players"):GetPlayers()) do
    if p19 or value6 ~= localPlayer14 then
      table.insert(v101.dropdown, value6.Name)
    end
  end
end

f13(true)

f2("\221 +\145\146\150\1914\205c\t\156", 17516426567644)
f2("\160\5\145\160\136\1\201t", 15443261463575)
f2("PKc\138C{\244$", 9214202335426)

local dropdown3 = section9:Dropdown("选择玩家", "Dropdown", v101.dropdown, function(playernamedied3)
  v101.playernamedied = playernamedied3
end)

f2("\237Q\186\209Cw\163\17\224\14\206\18Z\148RXC\166", 3046833407370)

section9:Button("重置玩家名字", function()
  f13(true)
  f2("A\141\128\160\180\135\186\238", 10281134248627)
  dropdown3:SetOptions(v101.dropdown)
end)

f2('\178e5FK"\241\167)\242\235\212"2\252', 26361189101555)
f2("T\224\243\247\177.\239\25\223\236", 16679593549399)

section9:Toggle("吸选中玩家", "PullPlayer", false, function(loopPull)
  v101.LoopPull = loopPull

  while v101.LoopPull do
    local character27 = localPlayer14.Character
    local humanoidRootPart10 = character27

    if character27 then
      local character28 = localPlayer14.Character
      f2(";u\1jjD\216X\184\136\1\254\n,\228 ", 21003386496564)
      humanoidRootPart10 = character28:FindFirstChild("HumanoidRootPart")
    end

    local v103 = humanoidRootPart10
    local v104 = game
    f2("%$2\241=\176i", 19171451544287)
    local findFirstChild5 = v104:GetService("Players"):FindFirstChild(v101.playernamedied)

    local humanoidRootPart11 = findFirstChild5 and findFirstChild5.Character
      and findFirstChild5.Character:FindFirstChild("HumanoidRootPart")

    if v103 and humanoidRootPart11 then
      f2("k\198\250\147\186{\159\30", 11963588482498)
      local position5 = v103.Position
      f2(":\168\18\204<\192n\131", 18917222146665)
      local position6 = humanoidRootPart11.Position
      f2("Y\220\26\177", 5075214272827)
      local unit2 = (position5 - position6).Unit
      humanoidRootPart11.CFrame = humanoidRootPart11.CFrame + unit2 * 1.5
    end

    task.wait()
  end
end)

f2("\214\231+\180\11\209 -\199\196\24\159\221&\21", 21569629972284)
f2("\213yѺ\135", 15579239291990)

section9:Toggle("吸全部玩家", "TpAll", false, function(p20)
  while p20 do
    local humanoidRootPart12 = localPlayer14.Character
      and localPlayer14.Character:FindFirstChild("HumanoidRootPart")

    if humanoidRootPart12 then
      local lookVector = humanoidRootPart12.CFrame.lookVector
      local v105 = game
      f2("r\158\12Q\160\228\179", 1057822294508)

      for _, value7 in pairs(v105:GetService("Players"):GetPlayers()) do
        if value7 ~= localPlayer14 then
          local character29 = value7.Character

          local humanoidRootPart13 = character29

          humanoidRootPart13 = character29
            and value7.Character:FindFirstChild("HumanoidRootPart")

          if humanoidRootPart13 then
            humanoidRootPart13.CFrame = CFrame.new(
              humanoidRootPart12.Position + lookVector * 3,
              humanoidRootPart12.Position + lookVector * 4
            )
          end
        end
      end
    end

    task.wait()
  end
end)

f2("m\28\202S>c2&\31", 18542773526970)
local tab8 = new:Tab("光影区")
f2("\188}>\18)\24\245\203\14f@\224\230\244\198", 17644250587160)
local section10 = tab8:section("光影区内容", true)
f2("\233s\220JB\252\163\130\16wQ=Üѫ\237\228\1859p\224\25\5", 3838157571835)
section10:Label("教你们如何调好看")

f2(
  "\206-\203o\232\8\0075\130\188\157nW\146.z<\143\5\184aϢT\129\rh\n\17\155\192Z6B\251ZM\178\163\218&a^M6</\214%:\174Ę\1771\25m\1800\227\132\11\148\22\2\175\215\0 ",
  4361787918319
)

section10:Label("如果你点了光影滤镜，感觉不好看点光赢钱就可以了")

f2(
  '\200\200\12\2\205\26q,\187-\209\3uz\244\246b\2(/a\157;Y\136\2143\200\236"\3uTMZ\129\230\255L\1J\180\\k2\161\141\221',
  1631330042615
)

section10:Label("点一下光影浅可以获得超牛逼的画质")

f2(
  "\179b8F\179ߚC\246\139g\135`E\163Ƚ\145}\239tv\2285r\173\176|l\204\213[\127A ބ\"\207\16)\226'\141\205.\133\159T\133\1580\175\t\134\17\218\26{\154\0248\155B\199H\30\154\244\8-\215\15y\21\241\241\192\229\170\199xZ\128u3\167",
  9989441638955
)

section10:Label("如果你点一下光影，且再点一下光影滤镜，那会获得很牛逼的黄昏")
f2("\5\238\5\198y \203o\n\25\240ѼuH\189\215IˢJR~\194\237Rf", 1768481768247)

section10:Label("这个是我个人的观点")
section10:Label("----------------------------------------------------------")

f2("b\0008\228qv\29˱tn\133", 16869325725359)

section10:Button("光影滤镜", function()
  local v106 = game

  local v107 = f2(
    "wc\165\18\150\248\219\200\27\232\2460\141\171\6h\231i~\167\166v\204[T\188\211\255\30Ҍ\20\166\133\19_)\203\203_}\247w\252w]\5\4\185_\204\30'T7\244\199r\235\229F\12\166\210\1\212Xj\180\189",
    13732070250746
  )

  loadstring(v106:HttpGet("https://raw.githubusercontent.com/MZEEN2424/Graphics/main/Graphics.xml"))()
end)

f2("Z\205JLo\254\207J\167", 19651305939902)

section10:Button("光影浅", function()
  local v108 = game

  local v109 = f2(
    "\135<,\128\2085r\21|\137\246\226\214X\235\162O~\7\248\1752\251]\156\192\212,6k\7\236>",
    21944539998186
  )

  loadstring(v108:HttpGet("https://pastebin.com/raw/jHBfJYmS"))()
end)

section10:Label("----------------------懒人方法------------------------------------")

f2("\195\199n\218\232\245r\150\206\231)\214\127\214b", 12352877680248)

section10:Button("黄昏的画质", function()
  local v110 = game

  local v111 = f2(
    "\168˃ߘC\141\229(\14ڳ󜢁\186\240`\231\1542\200!\27q\5\180\214\28`\20z\139}|\223lɜI\17\150\229\13997\254Ŕ\26\208\201\22}C\199\0#\137lV\25{\252\165\170vÛ",
    17080607432465
  )

  loadstring(v110:HttpGet("https://raw.githubusercontent.com/MZEEN2424/Graphics/main/Graphics.xml"))()
  local v112 = game

  f2(
    "\203\197sA Y\166\215\194\2133\"\154\200 \225Mn\129\182'\14\2305ˇ\203a\227p\138\239\164",
    7615898930650
  )

  loadstring(v112:HttpGet("https://pastebin.com/raw/jHBfJYmS"))()
end)

f2('#]\229v"\142\245;.\139\205\250E\154e', 27932116972238)

section10:Button("牛逼的画质", function()
  local v113 = game

  local v114 = f2(
    "\\2+\215\251\1336f\22\6Ӵ\231\251\137?\164\171\137{\133S\221\16\223\5\178\225IeL\5\n",
    1907487015800
  )

  loadstring(v113:HttpGet("https://pastebin.com/raw/jHBfJYmS"))()
end)

f2("\211e_\232\201n\1666\248", 26834373636303)
local tab9 = new:Tab("其他区")
f2("\214\194\20$\146\128\134\253P\3,\1G\179u", 11473512682718)
local section11 = tab9:section("其他区内容", true)
f2("UV\182\179\234+\160\234\238\230\17\22", 1679763751694)

section11:Button("移除声音", function()
  for _, value8 in pairs(workspaceService._WorldOrigin:GetChildren()) do
    if value8.Name == "CurvedRing" or value8.Name == "SlashHit" or value8.Name == "SwordSlash"
      or value8.Name == "Sounds" then
      value8:Destroy()
    end
  end
end)
