
local _drqeqTable = {["A"] = 0, ["B"] = 1, ["C"] = 2, ["D"] = 3, ["E"] = 4, ["F"] = 5, ["G"] = 6, ["H"] = 7, ["I"] = 8, ["J"] = 9, ["K"] = 10, ["L"] = 11, ["M"] = 12, ["N"] = 13, ["O"] = 14, ["P"] = 15, ["Q"] = 16, ["R"] = 17, ["S"] = 18, ["T"] = 19, ["U"] = 20, ["V"] = 21, ["W"] = 22, ["X"] = 23, ["Y"] = 24, ["Z"] = 25, ["a"] = 26, ["b"] = 27, ["c"] = 28, ["d"] = 29, ["e"] = 30, ["f"] = 31, ["g"] = 32, ["h"] = 33, ["i"] = 34, ["j"] = 35, ["k"] = 36, ["l"] = 37, ["m"] = 38, ["n"] = 39, ["o"] = 40, ["p"] = 41, ["q"] = 42, ["r"] = 43, ["s"] = 44, ["t"] = 45, ["u"] = 46, ["v"] = 47, ["w"] = 48, ["x"] = 49, ["y"] = 50, ["z"] = 51, ["0"] = 52, ["1"] = 53, ["2"] = 54, ["3"] = 55, ["4"] = 56, ["5"] = 57, ["6"] = 58, ["7"] = 59, ["8"] = 60, ["9"] = 61, ["+"] = 62, ["/"] = 63}
local function _drqeq(s)
    local bytes = {}
    local buffer, bits = 0, 0
    for i = 1, #s do
        local ch = s:sub(i, i)
        if ch == "=" then break end
        local val = _drqeqTable[ch]
        if val ~= nil then
            buffer = bit32.bor(bit32.lshift(buffer, 6), val)
            bits = bits + 6
            if bits >= 8 then
                bits = bits - 8
                bytes[#bytes + 1] = bit32.band(bit32.rshift(buffer, bits), 0xFF)
            end
        end
    end
    local key = "fcgreijpsqmf"
    local out = {}
    for i = 1, #bytes do
        local k = key:byte(((i - 1) % #key) + 1)
        out[i] = string.char(bit32.bxor(bytes[i], k))
    end
    return table.concat(out)
end
local _NEXORA_AUTH_PASSED = false

do
local Players = game:GetService(_drqeq("Ng8GCwAbGQ=="))
local UserInputService = game:GetService(_drqeq("MxACACwHGgUHIggUEAoEFw=="))
local TweenService = game:GetService(_drqeq("MhQCFws6DwIFGA4D"))
local HttpService = game:GetService(_drqeq("LhcTAjYMGAYaEgg="))

local localPlayer = Players.LocalPlayer
local playerGui = localPlayer:WaitForChild(_drqeq("Ng8GCwAbLQUa"))

local AuthConfig = {
	accentColor = Color3.fromRGB((104 - 49), (150 - 30), (469 - 214)),
	successColor = Color3.fromRGB((75 - 30), (309 - 94), (183 - 73)),
	errorColor = Color3.fromRGB((244 - 9), (102 - 47), (74 - 4)),
	warnColor = Color3.fromRGB((310 - 65), (258 - 73), (61 - 16)),
	storageFolder = _drqeq("KAYfHRcIKTMsMBgSDg=="),
	storageFile = _drqeq("KAYfHRcIKTMsMBgSDkwTGwgMGAMsFQ9IDBAIHA=="),
	enforceMidSessionExpiry = true,
}
local Whitelist = {
	{
		userId = 5230933816,
		key = _drqeq("KCY/PTcoPjUgJUA1ITU1XzAmLkBBQEBVLS4hNkguLykgJTsp"),
		hours = (4 - 1),
	},
	{
		userId = (12345858 - 180),
		key = _drqeq("KCY/PTcoRzQyKEAtIzo="),
		hours = (39 - 15),
	},
	{
		userId = (87654612 - 291),
		key = _drqeq("KCY/PTcoRyY6IUA2IzEq"),
		hours = _drqeq("KiohNzEgJzU="),
	},
}
local BaseColors = {
	bgWindow  = Color3.fromRGB((21 - 10), (19 - 6), (20 - 3)),
	bgSidebar = Color3.fromRGB((17 - 3), (24 - 7), (23 - 1)),
	bgGroup   = Color3.fromRGB((29 - 11), (26 - 5), (44 - 16)),
	bgElement = Color3.fromRGB((42 - 18), (39 - 11), (38 - 1)),
	border    = Color3.fromRGB((37 - 1), (69 - 27), (59 - 3)),
}
local function canUseFileSystem()
	return type(writefile) == _drqeq("ABYJEREABR4=")
		and type(readfile) == _drqeq("ABYJEREABR4=")
		and type(isfile) == _drqeq("ABYJEREABR4=")
end

local function ensureStorageFolder()
	if type(isfolder) == _drqeq("ABYJEREABR4=") and type(makefolder) == _drqeq("ABYJEREABR4=") then
		local _v1, _v2 = pcall(isfolder, AuthConfig.storageFolder)
		if _v1 and not _v2 then
			pcall(makefolder, AuthConfig.storageFolder)
		end
	end
end
local function getMemoryStore()
	if type(getgenv) == _drqeq("ABYJEREABR4=") then
		local _v3 = getgenv()
		if type(_v3._NEXORA_TIMER_DB) ~= _drqeq("EgIFHgA=") then
			_v3._NEXORA_TIMER_DB = {}
		end
		return _v3._NEXORA_TIMER_DB
	end
	return {}
end

local function loadTimerDatabase()
	local _v4 = {}
	if canUseFileSystem() then
		ensureStorageFolder()
		local _v5, _v6 = pcall(isfile, AuthConfig.storageFile)
		if _v5 and _v6 then
			local _v7, _v8 = pcall(readfile, AuthConfig.storageFile)
			if _v7 and type(_v8) == _drqeq("FRcVGwsO") and #_v8 > 0 then
				local _v9, _va = pcall(function()
					return HttpService:JSONDecode(_v8)
				end)
				if _v9 and type(_va) == _drqeq("EgIFHgA=") then
					_v4 = _va
				end
			end
		end
	end

	local _vb = getMemoryStore()
	for _vc, _vd in pairs(_vb) do
		if _v4[_vc] == nil then
			_v4[_vc] = _vd
		end
	end

	return _v4
end

local function saveTimerDatabase(_ve)
	local _vf = getMemoryStore()
	for _vg, _vh in pairs(_ve) do
		_vf[_vg] = _vh
	end

	if canUseFileSystem() then
		ensureStorageFolder()
		local _vi, _vj = pcall(function()
			return HttpService:JSONEncode(_ve)
		end)
		if _vi and type(_vj) == _drqeq("FRcVGwsO") then
			pcall(writefile, AuthConfig.storageFile, _vj)
		end
	end
end

local function makeTimerId(_vk, key)
	return tostring(_vk) .. _drqeq("XFk=") .. tostring(key)
end

local function formatRemainingTime(_vl)
	if _vl <= 0 then
		return _drqeq("VlMPUlVZB1BDQR4=")
	end
	local _vm = math.floor(_vl / (3971 - 371))
	local _vn = math.floor((_vl % (4020 - 420)) / (102 - 42))
	local _vo = math.floor(_vl % (68 - 8))
	return string.format(_drqeq("Q1NVFg1JT0BBFQBGQ1NVFhY="), _vm, _vn, _vo)
end
local function checkAndBindTimer(_vp)
	if type(_vp.hours) == _drqeq("FRcVGwsO") and string.upper(_vp.hours) == _drqeq("KiohNzEgJzU=") then
		return true, nil, nil
	end

	local _vq = tonumber(_vp.hours)
	if not _vq or _vq <= 0 then
		return false, 0, 0
	end

	local _vr = os.time()
	local _vs = loadTimerDatabase()
	local _vt = makeTimerId(_vp.userId, _vp.key)
	local _vu = _vs[_vt]
	if type(_vu) ~= _drqeq("EgIFHgA=") or type(_vu.expireAt) ~= _drqeq("CBYKEAAb") then
		local _vv = _vr + math.floor(_vq * (3755 - 155))
		_vs[_vt] = {
			activatedAt = _vr,
			expireAt = _vv,
			hours = _vq,
		}
		saveTimerDatabase(_vs)
		return true, _vv, (_vv - _vr)
	end
	local _vw = _vu.expireAt - _vr
	if _vw <= 0 then
		return false, _vu.expireAt, 0
	end

	return true, _vu.expireAt, _vw
end
local function peekExistingTimerForUser(_vx)
	local _vy = loadTimerDatabase()
	local _vz = os.time()
	for _, _v10 in ipairs(Whitelist) do
		if _v10.userId == _vx then
			if type(_v10.hours) == _drqeq("FRcVGwsO") and string.upper(_v10.hours) == _drqeq("KiohNzEgJzU=") then
				return _drqeq("KiohNzEgJzU="), nil
			end
			local _v11 = makeTimerId(_v10.userId, _v10.key)
			local _v12 = _vy[_v11]
			if type(_v12) == _drqeq("EgIFHgA=") and type(_v12.expireAt) == _drqeq("CBYKEAAb") then
				local _v13 = _v12.expireAt - _vz
				if _v13 > 0 then
					return _drqeq("JyAzOzMs"), _v13
				else
					return _drqeq("Izs3OzcsLg=="), 0
				end
			end
		end
	end
	return _drqeq("KCwpNw=="), nil
end
local oldAuth = playerGui:FindFirstChild(_drqeq("KAYfHRcIKwUHGSoTDw=="))
if oldAuth then
	oldAuth:Destroy()
end
local authGui = Instance.new(_drqeq("NQAVFwAHLQUa"))
authGui.Name = _drqeq("KAYfHRcIKwUHGSoTDw==")
authGui.ResetOnSpawn = false
authGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
authGui.Parent = playerGui

local mainFrame = Instance.new(_drqeq("IBEGHwA="))
mainFrame.Name = _drqeq("JxYTGjIABBQcBg==")
mainFrame.Size = UDim2.new(0, (438 - 8), 0, (508 - 150))
mainFrame.Position = UDim2.new(0.5, -(410 - 195), 0.5, -(249 - 70))
mainFrame.BackgroundColor3 = BaseColors.bgWindow
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.ClipsDescendants = true
mainFrame.Parent = authGui

local mainCorner = Instance.new(_drqeq("MyokHRcHDwI="))
mainCorner.CornerRadius = UDim.new(0, (7 - 3))
mainCorner.Parent = mainFrame

local mainStroke = Instance.new(_drqeq("Myo0BhcGARU="))
mainStroke.Color = BaseColors.border
mainStroke.Thickness = 1.5
mainStroke.Parent = mainFrame

local headerBar = Instance.new(_drqeq("IBEGHwA="))
headerBar.Name = _drqeq("LgYGFgAbKBEB")
headerBar.Size = UDim2.new(1, 0, 0, (62 - 28))
headerBar.BackgroundColor3 = BaseColors.bgSidebar
headerBar.BorderSizePixel = 0
headerBar.Parent = mainFrame

local headerLine = Instance.new(_drqeq("IBEGHwA="))
headerLine.Name = _drqeq("LgYGFgAbJhkdFA==")
headerLine.Size = UDim2.new(1, 0, 0, (4 - 2))
headerLine.Position = UDim2.new(0, 0, 1, -(4 - 2))
headerLine.BackgroundColor3 = AuthConfig.accentColor
headerLine.BorderSizePixel = 0
headerLine.Parent = headerBar

local logoContainer = Instance.new(_drqeq("IBEGHwA="))
logoContainer.Size = UDim2.new(0, (218 - 43), 1, -(4 - 2))
logoContainer.Position = UDim2.new(0, (22 - 10), 0, 0)
logoContainer.BackgroundTransparency = 1
logoContainer.Parent = headerBar

local logoList = Instance.new(_drqeq("MyorGxYdJhEKHhgS"))
logoList.FillDirection = Enum.FillDirection.Horizontal
logoList.HorizontalAlignment = Enum.HorizontalAlignment.Left
logoList.VerticalAlignment = Enum.VerticalAlignment.Center
logoList.SortOrder = Enum.SortOrder.LayoutOrder
logoList.Padding = UDim.new(0, 1)
logoList.Parent = logoContainer

local logoMain = Instance.new(_drqeq("MgYfBikICBUf"))
logoMain.LayoutOrder = 1
logoMain.Size = UDim2.new(0, 0, 1, 0)
logoMain.AutomaticSize = Enum.AutomaticSize.X
logoMain.BackgroundTransparency = 1
logoMain.Text = _drqeq("KCY/PTco")
logoMain.TextColor3 = Color3.fromRGB((248 - 3), (420 - 175), (366 - 116))
logoMain.Font = Enum.Font.GothamBold
logoMain.TextSize = (21 - 6)
logoMain.TextXAlignment = Enum.TextXAlignment.Left
logoMain.Parent = logoContainer

local logoExt = Instance.new(_drqeq("MgYfBikICBUf"))
logoExt.LayoutOrder = (3 - 1)
logoExt.Size = UDim2.new(0, 0, 1, 0)
logoExt.AutomaticSize = Enum.AutomaticSize.X
logoExt.BackgroundTransparency = 1
logoExt.Text = _drqeq("SCAk")
logoExt.TextColor3 = AuthConfig.accentColor
logoExt.Font = Enum.Font.GothamBold
logoExt.TextSize = (17 - 2)
logoExt.TextXAlignment = Enum.TextXAlignment.Left
logoExt.Parent = logoContainer

local headerSub = Instance.new(_drqeq("MgYfBikICBUf"))
headerSub.Size = UDim2.new(0, (169 - 19), 1, -(4 - 2))
headerSub.Position = UDim2.new(1, -(312 - 126), 0, 0)
headerSub.BackgroundTransparency = 1
headerSub.Text = _drqeq("LSY+UjYwOSQ2PE1GGg==")
headerSub.TextColor3 = Color3.fromRGB((265 - 115), (223 - 68), (293 - 125))
headerSub.Font = Enum.Font.Code
headerSub.TextSize = (16 - 5)
headerSub.TextXAlignment = Enum.TextXAlignment.Right
headerSub.Parent = headerBar

local closeBtn = Instance.new(_drqeq("MgYfBiccHgQcHw=="))
closeBtn.Name = _drqeq("JQ8IAQArHh4=")
closeBtn.Size = UDim2.new(0, (45 - 15), 1, -(4 - 2))
closeBtn.Position = UDim2.new(1, -(56 - 24), 0, 0)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = _drqeq("Pg==")
closeBtn.TextColor3 = Color3.fromRGB((181 - 16), (339 - 169), (259 - 79))
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = (17 - 4)
closeBtn.Parent = headerBar

closeBtn.MouseEnter:Connect(function()
	TweenService:Create(closeBtn, TweenInfo.new(0.15), { TextColor3 = AuthConfig.errorColor }):Play()
end)
closeBtn.MouseLeave:Connect(function()
	TweenService:Create(closeBtn, TweenInfo.new(0.15), { TextColor3 = Color3.fromRGB((201 - 36), (298 - 128), (187 - 7)) }):Play()
end)

do
	local dragging = false
	local dragInput, dragStart, startPos

	headerBar.InputBegan:Connect(function(_v14)
		if _v14.UserInputType == Enum.UserInputType.MouseButton1 or _v14.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = _v14.Position
			startPos = mainFrame.Position
			_v14.Changed:Connect(function()
				if _v14.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)

	headerBar.InputChanged:Connect(function(_v15)
		if _v15.UserInputType == Enum.UserInputType.MouseMovement or _v15.UserInputType == Enum.UserInputType.Touch then
			dragInput = _v15
		end
	end)

	UserInputService.InputChanged:Connect(function(_v16)
		if _v16 == dragInput and dragging then
			local _v17 = _v16.Position - dragStart
			mainFrame.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + _v17.X,
				startPos.Y.Scale,
				startPos.Y.Offset + _v17.Y
			)
		end
	end)
end

local bodyFrame = Instance.new(_drqeq("IBEGHwA="))
bodyFrame.Size = UDim2.new(1, -(23 - 7), 1, -(65 - 19))
bodyFrame.Position = UDim2.new(0, (15 - 7), 0, (65 - 25))
bodyFrame.BackgroundColor3 = BaseColors.bgSidebar
bodyFrame.BorderSizePixel = 0
bodyFrame.Parent = mainFrame

local bodyStroke = Instance.new(_drqeq("Myo0BhcGARU="))
bodyStroke.Color = BaseColors.border
bodyStroke.Thickness = 1
bodyStroke.Parent = bodyFrame

local bodyLayout = Instance.new(_drqeq("MyorGxYdJhEKHhgS"))
bodyLayout.SortOrder = Enum.SortOrder.LayoutOrder
bodyLayout.Padding = UDim.new(0, (18 - 8))
bodyLayout.Parent = bodyFrame

local bodyPad = Instance.new(_drqeq("Myo3EwENAx4U"))
bodyPad.PaddingTop = UDim.new(0, (17 - 7))
bodyPad.PaddingBottom = UDim.new(0, (15 - 5))
bodyPad.PaddingLeft = UDim.new(0, (20 - 10))
bodyPad.PaddingRight = UDim.new(0, (13 - 3))
bodyPad.Parent = bodyFrame

local function createAuthSection(_v18, _v19)
	local _v1a = Instance.new(_drqeq("IBEGHwA="))
	_v1a.LayoutOrder = _v19
	_v1a.Size = UDim2.new(1, 0, 0, 0)
	_v1a.AutomaticSize = Enum.AutomaticSize.Y
	_v1a.BackgroundColor3 = BaseColors.bgGroup
	_v1a.BorderSizePixel = 0
	_v1a.ClipsDescendants = true
	_v1a.Parent = bodyFrame

	local _v1b = Instance.new(_drqeq("MyorGxYdJhEKHhgS"))
	_v1b.SortOrder = Enum.SortOrder.LayoutOrder
	_v1b.Padding = UDim.new(0, 0)
	_v1b.Parent = _v1a

	local _v1c = Instance.new(_drqeq("Myo0BhcGARU="))
	_v1c.Color = BaseColors.border
	_v1c.Thickness = 1
	_v1c.Parent = _v1a

	local _v1d = Instance.new(_drqeq("IBEGHwA="))
	_v1d.LayoutOrder = 1
	_v1d.Size = UDim2.new(1, 0, 0, (28 - 4))
	_v1d.BackgroundColor3 = BaseColors.bgElement
	_v1d.BorderSizePixel = 0
	_v1d.Parent = _v1a

	local _v1e = Instance.new(_drqeq("IBEGHwA="))
	_v1e.Size = UDim2.new(1, 0, 0, 1)
	_v1e.Position = UDim2.new(0, 0, 1, -1)
	_v1e.BackgroundColor3 = AuthConfig.accentColor
	_v1e.BorderSizePixel = 0
	_v1e.Parent = _v1d

	local _v1f = Instance.new(_drqeq("MgYfBikICBUf"))
	_v1f.Size = UDim2.new(1, -(31 - 15), 1, 0)
	_v1f.Position = UDim2.new(0, (10 - 2), 0, 0)
	_v1f.BackgroundTransparency = 1
	_v1f.Text = string.upper(_v18)
	_v1f.TextColor3 = Color3.fromRGB((411 - 186), (446 - 216), (424 - 184))
	_v1f.Font = Enum.Font.GothamBold
	_v1f.TextSize = (21 - 10)
	_v1f.TextXAlignment = Enum.TextXAlignment.Left
	_v1f.Parent = _v1d

	local _v1g = Instance.new(_drqeq("IBEGHwA="))
	_v1g.LayoutOrder = (3 - 1)
	_v1g.Size = UDim2.new(1, 0, 0, 0)
	_v1g.AutomaticSize = Enum.AutomaticSize.Y
	_v1g.BackgroundTransparency = 1
	_v1g.Parent = _v1a

	local _v1h = Instance.new(_drqeq("MyorGxYdJhEKHhgS"))
	_v1h.SortOrder = Enum.SortOrder.LayoutOrder
	_v1h.Padding = UDim.new(0, (15 - 7))
	_v1h.Parent = _v1g

	local _v1i = Instance.new(_drqeq("Myo3EwENAx4U"))
	_v1i.PaddingTop = UDim.new(0, (13 - 3))
	_v1i.PaddingBottom = UDim.new(0, (18 - 8))
	_v1i.PaddingLeft = UDim.new(0, (14 - 4))
	_v1i.PaddingRight = UDim.new(0, (19 - 9))
	_v1i.Parent = _v1g

	return _v1g
end
local secAccount = createAuthSection(_drqeq("JwAEHRAHHlAlFB8PAAoEExEABR4="), 1)

local profileCard = Instance.new(_drqeq("IBEGHwA="))
profileCard.Name = _drqeq("NhEIFAwFDzMSAwk=")
profileCard.LayoutOrder = 1
profileCard.Size = UDim2.new(1, 0, 0, (124 - 62))
profileCard.BackgroundColor3 = BaseColors.bgWindow
profileCard.BorderSizePixel = 0
profileCard.ClipsDescendants = true
profileCard.Parent = secAccount

local cardCorner = Instance.new(_drqeq("MyokHRcHDwI="))
cardCorner.CornerRadius = UDim.new(0, (5 - 1))
cardCorner.Parent = profileCard

local cardStroke = Instance.new(_drqeq("Myo0BhcGARU="))
cardStroke.Color = BaseColors.border
cardStroke.Thickness = 1
cardStroke.Parent = profileCard

local cardGradient = Instance.new(_drqeq("MyogAAQNAxUdBQ=="))
cardGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB((35 - 13), (48 - 21), (40 - 2))),
	ColorSequenceKeypoint.new(1, Color3.fromRGB((12 - 1), (18 - 5), (33 - 16))),
})
cardGradient.Rotation = (25 - 10)
cardGradient.Parent = profileCard
local cardAccentBar = Instance.new(_drqeq("IBEGHwA="))
cardAccentBar.Name = _drqeq("JQIVFiQKCRUdBS8HFA==")
cardAccentBar.Size = UDim2.new(0, (6 - 3), 1, 0)
cardAccentBar.Position = UDim2.new(0, 0, 0, 0)
cardAccentBar.BackgroundColor3 = AuthConfig.accentColor
cardAccentBar.BorderSizePixel = 0
cardAccentBar.Parent = profileCard
local avatarHolder = Instance.new(_drqeq("IBEGHwA="))
avatarHolder.Name = _drqeq("JxUGBgQbIh8fFQgU")
avatarHolder.Size = UDim2.new(0, (82 - 38), 0, (70 - 26))
avatarHolder.Position = UDim2.new(0, (20 - 8), 0.5, -(43 - 21))
avatarHolder.BackgroundColor3 = BaseColors.bgElement
avatarHolder.BorderSizePixel = 0
avatarHolder.Parent = profileCard

local avatarHolderCorner = Instance.new(_drqeq("MyokHRcHDwI="))
avatarHolderCorner.CornerRadius = UDim.new(1, 0)
avatarHolderCorner.Parent = avatarHolder

local avatarStroke = Instance.new(_drqeq("Myo0BhcGARU="))
avatarStroke.Color = AuthConfig.accentColor
avatarStroke.Thickness = 1.5
avatarStroke.Parent = avatarHolder

local avatarImage = Instance.new(_drqeq("Lw4GFQAlCxIWHQ=="))
avatarImage.Size = UDim2.new(1, 0, 1, 0)
avatarImage.BackgroundTransparency = 1
avatarImage.Image = ""
avatarImage.ScaleType = Enum.ScaleType.Crop
avatarImage.Parent = avatarHolder

local avatarImgCorner = Instance.new(_drqeq("MyokHRcHDwI="))
avatarImgCorner.CornerRadius = UDim.new(1, 0)
avatarImgCorner.Parent = avatarImage

local statusDot = Instance.new(_drqeq("IBEGHwA="))
statusDot.Name = _drqeq("NRcGBhAaLh8H")
statusDot.Size = UDim2.new(0, (16 - 5), 0, (22 - 11))
statusDot.Position = UDim2.new(1, -(17 - 7), 1, -(16 - 6))
statusDot.BackgroundColor3 = AuthConfig.warnColor
statusDot.BorderSizePixel = 0
statusDot.ZIndex = (6 - 3)
statusDot.Parent = avatarHolder

local dotCorner = Instance.new(_drqeq("MyokHRcHDwI="))
dotCorner.CornerRadius = UDim.new(1, 0)
dotCorner.Parent = statusDot

local dotStroke = Instance.new(_drqeq("Myo0BhcGARU="))
dotStroke.Color = BaseColors.bgWindow
dotStroke.Thickness = (4 - 2)
dotStroke.Parent = statusDot

task.spawn(function()
	local _v1j, _v1k = pcall(function()
		return Players:GetUserThumbnailAsync(
			localPlayer.UserId,
			Enum.ThumbnailType.HeadShot,
			Enum.ThumbnailSize.Size150x150
		)
	end)
	if _v1j and _v1k and avatarImage and avatarImage.Parent then
		avatarImage.Image = _v1k
	end
end)

local userTextContainer = Instance.new(_drqeq("IBEGHwA="))
userTextContainer.Name = _drqeq("MxACADEMEgQ=")
userTextContainer.Size = UDim2.new(1, -(178 - 18), 0, (52 - 16))
userTextContainer.Position = UDim2.new(0, (111 - 45), 0.5, -(26 - 8))
userTextContainer.BackgroundTransparency = 1
userTextContainer.Parent = profileCard

local displayNameLbl = Instance.new(_drqeq("MgYfBikICBUf"))
displayNameLbl.Size = UDim2.new(1, 0, 0, (34 - 16))
displayNameLbl.Position = UDim2.new(0, 0, 0, 0)
displayNameLbl.BackgroundTransparency = 1
displayNameLbl.Text = localPlayer.DisplayName
displayNameLbl.TextColor3 = Color3.fromRGB((463 - 223), (451 - 207), (458 - 206))
displayNameLbl.Font = Enum.Font.GothamBold
displayNameLbl.TextSize = (15 - 2)
displayNameLbl.TextTruncate = Enum.TextTruncate.AtEnd
displayNameLbl.TextXAlignment = Enum.TextXAlignment.Left
displayNameLbl.Parent = userTextContainer

local usernameLbl = Instance.new(_drqeq("MgYfBikICBUf"))
usernameLbl.Size = UDim2.new(1, 0, 0, (29 - 14))
usernameLbl.Position = UDim2.new(0, 0, 0, (32 - 12))
usernameLbl.BackgroundTransparency = 1
usernameLbl.Text = _drqeq("Jg==") .. localPlayer.Name
usernameLbl.TextColor3 = Color3.fromRGB((220 - 90), (244 - 106), (169 - 14))
usernameLbl.Font = Enum.Font.Code
usernameLbl.TextSize = (13 - 2)
usernameLbl.TextTruncate = Enum.TextTruncate.AtEnd
usernameLbl.TextXAlignment = Enum.TextXAlignment.Left
usernameLbl.Parent = userTextContainer
local function createBlurBar(_v1l, _v1m, _v1n, _v1o)
	local _v1p = Instance.new(_drqeq("IBEGHwA="))
	_v1p.Name = _v1l
	_v1p.Size = UDim2.new(_v1m, 0, 0, _v1n)
	_v1p.Position = UDim2.new(0, 0, 0, _v1o)
	_v1p.BackgroundColor3 = Color3.fromRGB((96 - 48), (101 - 45), (128 - 54))
	_v1p.BackgroundTransparency = 0.15
	_v1p.BorderSizePixel = 0
	_v1p.ZIndex = (5 - 1)
	_v1p.Parent = userTextContainer

	local _v1q = Instance.new(_drqeq("MyokHRcHDwI="))
	_v1q.CornerRadius = UDim.new(0, (5 - 1))
	_v1q.Parent = _v1p

	local _v1r = Instance.new(_drqeq("MyogAAQNAxUdBQ=="))
	_v1r.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB((364 - 144), (396 - 166), (370 - 120))),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB((273 - 133), (194 - 39), (277 - 92))),
		ColorSequenceKeypoint.new(1, Color3.fromRGB((180 - 90), (204 - 102), (211 - 83))),
	})
	_v1r.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.12),
		NumberSequenceKeypoint.new(0.75, 0.22),
		NumberSequenceKeypoint.new(1, 0.65),
	})
	_v1r.Parent = _v1p

	local _v1s = Instance.new(_drqeq("IBEGHwA="))
	_v1s.Size = UDim2.new(0.82, 0, 0, math.max((5 - 1), _v1n - (11 - 5)))
	_v1s.Position = UDim2.new(0.05, 0, 0.5, -math.floor(math.max((7 - 3), _v1n - (7 - 1)) / (3 - 1)))
	_v1s.BackgroundColor3 = Color3.fromRGB((319 - 144), (298 - 108), (242 - 22))
	_v1s.BackgroundTransparency = 0.65
	_v1s.BorderSizePixel = 0
	_v1s.ZIndex = (7 - 2)
	_v1s.Parent = _v1p

	local _v1t = Instance.new(_drqeq("MyokHRcHDwI="))
	_v1t.CornerRadius = UDim.new(1, 0)
	_v1t.Parent = _v1s

	return _v1p
end

local displayBlurBar = createBlurBar(_drqeq("IgoUAgkIEzIfBB8="), 0.78, (21 - 6), (4 - 2))
local userBlurBar = createBlurBar(_drqeq("MxACACcFHwI="), 0.58, (20 - 8), (25 - 3))
local statusBadge = Instance.new(_drqeq("IBEGHwA="))
statusBadge.Name = _drqeq("NRcGBhAaKBEXFgg=")
statusBadge.Size = UDim2.new(0, (141 - 59), 0, (42 - 20))
statusBadge.Position = UDim2.new(1, -(144 - 52), 0.5, -(14 - 3))
statusBadge.BackgroundColor3 = BaseColors.bgElement
statusBadge.BorderSizePixel = 0
statusBadge.Parent = profileCard

local badgeCorner = Instance.new(_drqeq("MyokHRcHDwI="))
badgeCorner.CornerRadius = UDim.new(0, (5 - 2))
badgeCorner.Parent = statusBadge

local badgeStroke = Instance.new(_drqeq("Myo0BhcGARU="))
badgeStroke.Color = AuthConfig.warnColor
badgeStroke.Thickness = 1
badgeStroke.Parent = statusBadge

local badgeLabel = Instance.new(_drqeq("MgYfBikICBUf"))
badgeLabel.Size = UDim2.new(1, 0, 1, 0)
badgeLabel.BackgroundTransparency = 1
badgeLabel.Text = _drqeq("KiwkOSAt")
badgeLabel.TextColor3 = AuthConfig.warnColor
badgeLabel.Font = Enum.Font.GothamBold
badgeLabel.TextSize = (13 - 3)
badgeLabel.Parent = statusBadge

local function setProfileVisualState(_v1u, _v1v)
	badgeLabel.Text = _v1u
	TweenService:Create(badgeLabel, TweenInfo.new(0.2), { TextColor3 = _v1v }):Play()
	TweenService:Create(badgeStroke, TweenInfo.new(0.2), { Color = _v1v }):Play()
	TweenService:Create(statusDot, TweenInfo.new(0.2), { BackgroundColor3 = _v1v }):Play()
	TweenService:Create(cardAccentBar, TweenInfo.new(0.2), { BackgroundColor3 = _v1v }):Play()
	TweenService:Create(avatarStroke, TweenInfo.new(0.2), { Color = _v1v }):Play()
end

local streamerMode = true

local streamerBtn = Instance.new(_drqeq("MgYfBiccHgQcHw=="))
streamerBtn.Name = _drqeq("NRcVFwQEDwI+HgkDJBcJ")
streamerBtn.LayoutOrder = (4 - 2)
streamerBtn.Size = UDim2.new(1, 0, 0, (48 - 24))
streamerBtn.BackgroundColor3 = BaseColors.bgElement
streamerBtn.BorderSizePixel = 0
streamerBtn.Text = ""
streamerBtn.AutoButtonColor = false
streamerBtn.Parent = secAccount

local streamerCorner = Instance.new(_drqeq("MyokHRcHDwI="))
streamerCorner.CornerRadius = UDim.new(0, (4 - 1))
streamerCorner.Parent = streamerBtn

local streamerStroke = Instance.new(_drqeq("Myo0BhcGARU="))
streamerStroke.Color = AuthConfig.accentColor
streamerStroke.Thickness = 1
streamerStroke.Parent = streamerBtn

local streamerTitle = Instance.new(_drqeq("MgYfBikICBUf"))
streamerTitle.Size = UDim2.new(1, -(208 - 98), 1, 0)
streamerTitle.Position = UDim2.new(0, (12 - 4), 0, 0)
streamerTitle.BackgroundTransparency = 1
streamerTitle.Text = _drqeq("NTc1NyQkLyJTPCIiI0NPOiwtL1A6NSgoMiozK0w=")
streamerTitle.TextColor3 = Color3.fromRGB((372 - 167), (271 - 59), (341 - 116))
streamerTitle.Font = Enum.Font.Code
streamerTitle.TextSize = (16 - 5)
streamerTitle.TextXAlignment = Enum.TextXAlignment.Left
streamerTitle.Parent = streamerBtn

local streamerStateLbl = Instance.new(_drqeq("MgYfBikICBUf"))
streamerStateLbl.Size = UDim2.new(0, (132 - 38), 1, 0)
streamerStateLbl.Position = UDim2.new(1, -(114 - 12), 0, 0)
streamerStateLbl.BackgroundTransparency = 1
streamerStateLbl.Text = _drqeq("KS1HKSEgOTExPSg7")
streamerStateLbl.TextColor3 = AuthConfig.accentColor
streamerStateLbl.Font = Enum.Font.GothamBold
streamerStateLbl.TextSize = (13 - 3)
streamerStateLbl.TextXAlignment = Enum.TextXAlignment.Right
streamerStateLbl.Parent = streamerBtn

local function applyStreamerMode(_v1w, _v1x)
	streamerMode = _v1w
	local _v1y = _v1x and 0 or 0.18

	if _v1w then
		displayNameLbl.Text = _drqeq("hOPFkOXLiPDRk+3EhOPFkOXLiPDRk+3EhOPFkOXLiPDRk+3E")
		usernameLbl.Text = _drqeq("JoHn0IfpyJLz04/mxIHn0IfpyJLz04/mxIHn0IfpyA==")
		displayNameLbl.TextTransparency = 0.85
		usernameLbl.TextTransparency = 0.88

		displayBlurBar.Visible = true
		userBlurBar.Visible = true
		streamerStateLbl.Text = _drqeq("KS1HKSEgOTExPSg7")

		TweenService:Create(displayBlurBar, TweenInfo.new(_v1y), { BackgroundTransparency = 0.15 }):Play()
		TweenService:Create(userBlurBar, TweenInfo.new(_v1y), { BackgroundTransparency = 0.15 }):Play()
		TweenService:Create(streamerStateLbl, TweenInfo.new(_v1y), { TextColor3 = AuthConfig.accentColor }):Play()
		TweenService:Create(streamerStroke, TweenInfo.new(_v1y), { Color = AuthConfig.accentColor }):Play()
	else
		displayNameLbl.Text = localPlayer.DisplayName
		usernameLbl.Text = _drqeq("Jg==") .. localPlayer.Name
		displayNameLbl.TextTransparency = 0
		usernameLbl.TextTransparency = 0

		displayBlurBar.Visible = false
		userBlurBar.Visible = false
		streamerStateLbl.Text = _drqeq("KSUhUj4sJDExPSg7")

		TweenService:Create(streamerStateLbl, TweenInfo.new(_v1y), { TextColor3 = Color3.fromRGB((146 - 6), (231 - 86), (261 - 101)) }):Play()
		TweenService:Create(streamerStroke, TweenInfo.new(_v1y), { Color = BaseColors.border }):Play()
	end
end

streamerBtn.MouseEnter:Connect(function()
	TweenService:Create(streamerBtn, TweenInfo.new(0.15), {
		BackgroundColor3 = Color3.fromRGB((44 - 14), (63 - 27), (65 - 17)),
	}):Play()
end)

streamerBtn.MouseLeave:Connect(function()
	TweenService:Create(streamerBtn, TweenInfo.new(0.15), {
		BackgroundColor3 = BaseColors.bgElement,
	}):Play()
end)

streamerBtn.MouseButton1Click:Connect(function()
	applyStreamerMode(not streamerMode, false)
end)

applyStreamerMode(true, true)

local secKey = createAuthSection(_drqeq("KgoEFwsaD1AyEhkPEAITGwoH"), (3 - 1))

local keyInput = Instance.new(_drqeq("MgYfBicGEg=="))
keyInput.LayoutOrder = 1
keyInput.Size = UDim2.new(1, 0, 0, (38 - 8))
keyInput.BackgroundColor3 = BaseColors.bgWindow
keyInput.BorderSizePixel = 0
keyInput.Text = ""
keyInput.PlaceholderText = _drqeq("Iw0TFxdJEx8GA00KDwACHBYMSgASAh4RCREDXEtH")
keyInput.PlaceholderColor3 = Color3.fromRGB((194 - 94), (147 - 39), (188 - 63))
keyInput.TextColor3 = Color3.fromRGB((449 - 214), (344 - 104), (434 - 184))
keyInput.Font = Enum.Font.Code
keyInput.TextSize = (21 - 9)
keyInput.ClearTextOnFocus = false
keyInput.TextXAlignment = Enum.TextXAlignment.Left
keyInput.Parent = secKey

local inputCorner = Instance.new(_drqeq("MyokHRcHDwI="))
inputCorner.CornerRadius = UDim.new(0, (5 - 2))
inputCorner.Parent = keyInput

local inputPad = Instance.new(_drqeq("Myo3EwENAx4U"))
inputPad.PaddingLeft = UDim.new(0, (14 - 4))
inputPad.PaddingRight = UDim.new(0, (15 - 5))
inputPad.Parent = keyInput

local inputStroke = Instance.new(_drqeq("Myo0BhcGARU="))
inputStroke.Color = BaseColors.border
inputStroke.Thickness = 1
inputStroke.Parent = keyInput

keyInput.Focused:Connect(function()
	TweenService:Create(inputStroke, TweenInfo.new(0.15), { Color = AuthConfig.accentColor }):Play()
end)
keyInput.FocusLost:Connect(function()
	TweenService:Create(inputStroke, TweenInfo.new(0.15), { Color = BaseColors.border }):Play()
end)

local verifyBtn = Instance.new(_drqeq("MgYfBiccHgQcHw=="))
verifyBtn.LayoutOrder = (3 - 1)
verifyBtn.Size = UDim2.new(1, 0, 0, (37 - 7))
verifyBtn.BackgroundColor3 = BaseColors.bgElement
verifyBtn.BorderSizePixel = 0
verifyBtn.Text = _drqeq("MCY1OyMw")
verifyBtn.TextColor3 = AuthConfig.accentColor
verifyBtn.Font = Enum.Font.GothamBold
verifyBtn.TextSize = (18 - 6)
verifyBtn.AutoButtonColor = false
verifyBtn.Parent = secKey

local verifyCorner = Instance.new(_drqeq("MyokHRcHDwI="))
verifyCorner.CornerRadius = UDim.new(0, (4 - 1))
verifyCorner.Parent = verifyBtn

local verifyStroke = Instance.new(_drqeq("Myo0BhcGARU="))
verifyStroke.Color = AuthConfig.accentColor
verifyStroke.Thickness = 1
verifyStroke.Parent = verifyBtn

verifyBtn.MouseEnter:Connect(function()
	TweenService:Create(verifyBtn, TweenInfo.new(0.15), {
		BackgroundColor3 = AuthConfig.accentColor,
		TextColor3 = Color3.fromRGB((495 - 240), (268 - 13), (470 - 215)),
	}):Play()
end)
verifyBtn.MouseLeave:Connect(function()
	TweenService:Create(verifyBtn, TweenInfo.new(0.15), {
		BackgroundColor3 = BaseColors.bgElement,
		TextColor3 = AuthConfig.accentColor,
	}):Play()
end)

local statusLabel = Instance.new(_drqeq("MgYfBikICBUf"))
statusLabel.LayoutOrder = (5 - 2)
statusLabel.Size = UDim2.new(1, 0, 0, (23 - 5))
statusLabel.BackgroundTransparency = 1
statusLabel.Text = _drqeq("NRcGBhAaUFAkEAQSDw0AUgMGGFADEB4VEQwVFktHRA==")
statusLabel.TextColor3 = Color3.fromRGB((159 - 14), (168 - 13), (327 - 157))
statusLabel.Font = Enum.Font.Code
statusLabel.TextSize = (13 - 2)
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.TextTruncate = Enum.TextTruncate.AtEnd
statusLabel.Parent = secKey

local function shakeWindow()
	local _v1z = mainFrame.Position
	for _, _v20 in ipairs({ -(10 - 3), (14 - 7), -(6 - 1), (8 - 3), -(3 - 1), (3 - 1), 0 }) do
		mainFrame.Position = UDim2.new(
			_v1z.X.Scale,
			_v1z.X.Offset + _v20,
			_v1z.Y.Scale,
			_v1z.Y.Offset
		)
		task.wait(0.025)
	end
end

local authFinished = false
local authSuccess = false
local activeExpireAt = nil

local function setStatus(_v21, _v22)
	statusLabel.Text = _v21
	statusLabel.TextColor3 = _v22
end

local previewState, previewRemaining = peekExistingTimerForUser(localPlayer.UserId)
if previewState == _drqeq("JyAzOzMs") and previewRemaining then
	setStatus(_drqeq("NQYUAQwGBFAHGAADFEMGEREAHBVJUQ==") .. formatRemainingTime(previewRemaining) .. _drqeq("Rg8CFBE="), Color3.fromRGB((258 - 93), (265 - 90), (340 - 145)))
end

local function attemptVerify()
	if authFinished then
		return
	end

	local _v23 = string.gsub(keyInput.Text or "", _drqeq("OEYUWE1HR1lWAkdC"), _drqeq("Q1I="))
	if _v23 == "" then
		setStatus(_drqeq("Lw0REwkADlADEB4VEQwVFks="), AuthConfig.errorColor)
		setProfileVisualState(_drqeq("IiYpOyAt"), AuthConfig.errorColor)
		task.spawn(shakeWindow)
		return
	end

	local _v24 = nil
	for _, _v25 in ipairs(Whitelist) do
		if _v25.userId == localPlayer.UserId and _v25.key == _v23 then
			_v24 = _v25
			break
		end
	end
	if not _v24 then
		setStatus(_drqeq("Lw0REwkADlADEB4VEQwVFks="), AuthConfig.errorColor)
		setProfileVisualState(_drqeq("IiYpOyAt"), AuthConfig.errorColor)
		task.spawn(shakeWindow)
		return
	end
	local _v26, _v27, _v28 = checkAndBindTimer(_v24)
	if not _v26 then
		setStatus(_drqeq("KgoEFwsaD1AYFBRGDgIUUgARGhkBFAlI"), AuthConfig.errorColor)
		setProfileVisualState(_drqeq("Izs3OzcsLg=="), AuthConfig.errorColor)
		task.spawn(shakeWindow)
		return
	end
	authSuccess = true
	authFinished = true
	activeExpireAt = _v27

	local _v29 = _v28 and (_drqeq("NAYKEwwHAx4US00=") .. formatRemainingTime(_v28)) or _drqeq("KgoBFxEABxVTMA4FAxAU")
	setStatus(_drqeq("JwAEFxYaShcBEAMSAwdGUg==") .. _v29, AuthConfig.successColor)
	setProfileVisualState(_drqeq("MCY1OyMgLzQ="), AuthConfig.successColor)

	verifyBtn.Text = _drqeq("JyAkNzY6SjchMCMyIyc=")
	verifyBtn.TextColor3 = AuthConfig.successColor
	verifyStroke.Color = AuthConfig.successColor
	inputStroke.Color = AuthConfig.successColor

	task.wait(0.85)
	TweenService:Create(
		mainFrame,
		TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
		{ Size = UDim2.new(0, (564 - 134), 0, 0) }
	):Play()
	task.wait(0.24)
	authGui:Destroy()
end

verifyBtn.MouseButton1Click:Connect(attemptVerify)
keyInput.FocusLost:Connect(function(_v2a)
	if _v2a then
		attemptVerify()
	end
end)

closeBtn.MouseButton1Click:Connect(function()
	authSuccess = false
	authFinished = true
	authGui:Destroy()
end)

mainFrame.Size = UDim2.new(0, (598 - 168), 0, 0)
TweenService:Create(
	mainFrame,
	TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	{ Size = UDim2.new(0, (609 - 179), 0, (692 - 334)) }
):Play()

while not authFinished do
	task.wait(0.1)
end

_NEXORA_AUTH_PASSED = authSuccess

if authSuccess and activeExpireAt and AuthConfig.enforceMidSessionExpiry then
	task.spawn(function()
		while true do
			if os.time() >= activeExpireAt then
				local _v2b = playerGui:FindFirstChild(_drqeq("KAYfHRcIPENKNhgP"))
				if _v2b then
					_v2b:Destroy()
				end
				break
			end
			task.wait((10 - 5))
		end
	end)
end


end

if not _NEXORA_AUTH_PASSED then
return
end
local Players = game:GetService(_drqeq("Ng8GCwAbGQ=="))
local UserInputService = game:GetService(_drqeq("MxACACwHGgUHIggUEAoEFw=="))
local RunService = game:GetService(_drqeq("NBYJIQAbHBkQFA=="))
local TweenService = game:GetService(_drqeq("MhQCFws6DwIFGA4D"))
local GuiService = game:GetService(_drqeq("IRYOIQAbHBkQFA=="))

local localPlayer = Players.LocalPlayer
local playerGui = localPlayer:WaitForChild(_drqeq("Ng8GCwAbLQUa"))

local sharedEnv = nil
pcall(function()
if getgenv then
sharedEnv = getgenv()
end
end)
if not sharedEnv then
sharedEnv = _G
end

for _, cleanupKey in ipairs({ _drqeq("OS0CCgobCyZHQC4KAwIJBxU="), _drqeq("OS0CCgobCyZHQy4KAwIJBxU="), _drqeq("OS0CCgobCyZHQi4KAwIJBxU="), _drqeq("OS0CCgobCyZHRS4KAwIJBxU="), _drqeq("OS0CCgobCyZHRC4KAwIJBxU=") }) do
if type(sharedEnv[cleanupKey]) == _drqeq("ABYJEREABR4=") then
pcall(sharedEnv[cleanupKey])
end
end

local runtimeConnections = {}
local function trackRuntimeConn(_v2c)
if _v2c then
table.insert(runtimeConnections, _v2c)
end
return _v2c
end

if type(sharedEnv._NexoraCloneOriginals) ~= _drqeq("EgIFHgA=") then
sharedEnv._NexoraCloneOriginals = {}
end
local cloneToRootOriginal = sharedEnv._NexoraCloneOriginals

if type(sharedEnv._NexoraTowerInfoSnapshots) ~= _drqeq("EgIFHgA=") then
sharedEnv._NexoraTowerInfoSnapshots = {}
end
local towerInfoSnapshots = sharedEnv._NexoraTowerInfoSnapshots

local MAX_UNIT_LIMIT = (1467 - 467)
local SLIDER_MAX_AMOUNT = (171 - 71)
local ANALYZE_SECONDS_PER_UNIT = 0.25
local MIN_ANALYZE_DURATION = 1.50
local DUPE_SECONDS_PER_UNIT = 1.50
local DUPE_FPS_CAP = (16 - 1)

local Config = {
theme = _drqeq("JA8SFw=="),
rainbowSpeed = 0.08,
guiVisible = true,
dupeMenuOpen = false,
dupeAmount = 1,
}

local BaseColors = {
bgWindow  = Color3.fromRGB((17 - 6), (26 - 13), (24 - 7)),
bgSidebar = Color3.fromRGB((24 - 10), (27 - 10), (39 - 17)),
bgGroup   = Color3.fromRGB((20 - 2), (30 - 9), (30 - 2)),
bgElement = Color3.fromRGB((45 - 21), (42 - 14), (69 - 32)),
bgHover   = Color3.fromRGB((35 - 3), (61 - 23), (81 - 31)),
border    = Color3.fromRGB((45 - 9), (58 - 16), (83 - 27)),
textMain  = Color3.fromRGB((301 - 63), (456 - 214), (254 - 4)),
textSub   = Color3.fromRGB((265 - 115), (284 - 126), (241 - 67)),
warning   = Color3.fromRGB((402 - 157), (179 - 4), (84 - 39)),
danger    = Color3.fromRGB((450 - 215), (112 - 47), (145 - 65)),
success   = Color3.fromRGB((49 - 4), (349 - 134), (224 - 109)),
}

local Themes = {
[_drqeq("IRECFws=")] = { accent = Color3.fromRGB((87 - 42), (428 - 213), (183 - 73)) },
[_drqeq("JA8SFw==")] = { accent = Color3.fromRGB((76 - 21), (151 - 31), (468 - 213)) },
[_drqeq("IQwLFg==")] = { accent = Color3.fromRGB((351 - 106), (326 - 141), (58 - 13)) },
[_drqeq("NAYD")] = { accent = Color3.fromRGB((460 - 225), (78 - 23), (119 - 49)) },
[_drqeq("NAIOHAcGHQ==")] = { accent = Color3.fromRGB((110 - 55), (205 - 85), (507 - 252)) },
[_drqeq("IRECCw==")] = { accent = Color3.fromRGB((234 - 69), (198 - 28), (246 - 66)) },
}

for _, oldName in ipairs({
_drqeq("LgILHgoeDxUdNQIJFCAIHBEbBRwfFB8hEwo="),_drqeq("NgIVEwEGEjgcHgYkAxcGNRAA"),_drqeq("KAYfHRcIKTM0BAQ="),_drqeq("KAYfHRcIPEM0BAQ="),
_drqeq("KAYfHRcIPENFNhgP"),_drqeq("KAYfHRcIPENENhgP"),_drqeq("KAYfHRcIPENLNhgP"),_drqeq("KAYfHRcIPENKNhgP"),_drqeq("KAYfHRcIPERDNhgP"),
_drqeq("KAYfHRcIPERCNhgP"),_drqeq("KAYfHRcIPERBNhgP"),_drqeq("KAYfHRcIPERANhgP"),_drqeq("KAYfHRcIPERHNhgP"),_drqeq("KAYfHRcIPERGNhgP"),
}) do
local old = playerGui:FindFirstChild(oldName)
if old then
old:Destroy()
end
end

local TWEEN_FAST = TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local TWEEN_SMOOTH = TweenInfo.new(0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
local TWEEN_WATERMARK = TweenInfo.new(0.34, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local TWEEN_STAGE_SWAP = TweenInfo.new(0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

local function tweenObject(_v2d, _v2e, _v2f)
if not _v2d or not _v2d.Parent then
return
end
TweenService:Create(_v2d, _v2f or TWEEN_FAST, _v2e):Play()
end

local fpsLockActive = false
local savedPreviousFpsCap = nil
local fpsPacerConn = nil
local fpsLastClock = 0
local fpsMeasuredSamples = 0
local fpsForcePacer = false

local function getSetFpsCapFunc()
if type(setfpscap) == _drqeq("ABYJEREABR4=") then return setfpscap end
if sharedEnv and type(sharedEnv.setfpscap) == _drqeq("ABYJEREABR4=") then return sharedEnv.setfpscap end
if type(set_fps_cap) == _drqeq("ABYJEREABR4=") then return set_fps_cap end
return nil
end

local function getGetFpsCapFunc()
if type(getfpscap) == _drqeq("ABYJEREABR4=") then return getfpscap end
if sharedEnv and type(sharedEnv.getfpscap) == _drqeq("ABYJEREABR4=") then return sharedEnv.getfpscap end
return nil
end

local function enableDupeFpsLimit(_v2g)
_v2g = _v2g or DUPE_FPS_CAP
fpsLockActive = true
fpsMeasuredSamples = 0
fpsForcePacer = false
local _v2h = getSetFpsCapFunc()
local _v2i = getGetFpsCapFunc()
if _v2i then
local _v2j, _v2k = pcall(_v2i)
if _v2j and type(_v2k) == _drqeq("CBYKEAAb") then
savedPreviousFpsCap = _v2k
else
savedPreviousFpsCap = 0
end
else
savedPreviousFpsCap = 0
end
local _v2l = false
if _v2h then
local _v2j = pcall(_v2h, _v2g)
_v2l = _v2j
end
if fpsPacerConn then
fpsPacerConn:Disconnect()
fpsPacerConn = nil
end
local _v2m = 1 / _v2g
fpsLastClock = os.clock()
if not _v2l then
fpsForcePacer = true
end
fpsPacerConn = RunService.RenderStepped:Connect(function()
if not fpsLockActive then return end
local _v2q = os.clock()
local _v2r = _v2q - fpsLastClock
if not fpsForcePacer then
if _v2r < (_v2m * 0.65) then
fpsMeasuredSamples += 1
if fpsMeasuredSamples >= (10 - 4) then fpsForcePacer = true end
else
fpsMeasuredSamples = math.max(0, fpsMeasuredSamples - 1)
end
end
if fpsForcePacer and _v2r < _v2m then
local _v2s = fpsLastClock + _v2m
while os.clock() < _v2s do end
end
fpsLastClock = os.clock()
end)
end

local function restoreFpsLimit()
fpsLockActive = false
fpsForcePacer = false
fpsMeasuredSamples = 0
if fpsPacerConn then
fpsPacerConn:Disconnect()
fpsPacerConn = nil
end
local _v2t = getSetFpsCapFunc()
if _v2t then
local _v2u = (type(savedPreviousFpsCap) == _drqeq("CBYKEAAb") and savedPreviousFpsCap >= (57 - 27)) and savedPreviousFpsCap or 0
pcall(_v2t, _v2u)
end
end

local UIRegistry = {
windowBg = {}, sidebarBg = {}, groupBg = {}, elementBg = {}, borders = {},
accentBg = {}, accentText = {}, accentStroke = {}, checkboxes = {}, sliders = {},
tabButtons = {}, segmentedGroups = {}, customThemeCallbacks = {},
}

local selectedSlotMap = {}
local dupeSlotRegistry = {}

local function getCurrentAccent()
if Config.theme == _drqeq("NAIOHAcGHQ==") then
local _v2v = (os.clock() * Config.rainbowSpeed) % 1
return Color3.fromHSV(_v2v, 0.78, 0.96)
end
local _v2w = Themes[Config.theme] or Themes[_drqeq("JA8SFw==")]
return _v2w.accent
end

local function applySlotVisual(_v2x, selected, _v2y)
if not _v2x or not _v2x.btn or not _v2x.btn.Parent then
return
end
if selected then
_v2x.btn.BackgroundColor3 = BaseColors.bgGroup
_v2x.stroke.Color = _v2y
_v2x.stroke.Thickness = (3 - 1)
_v2x.overlay.BackgroundColor3 = _v2y
_v2x.overlay.Visible = true
_v2x.dot.BackgroundColor3 = _v2y
_v2x.dot.Visible = true
else
_v2x.btn.BackgroundColor3 = BaseColors.bgElement
_v2x.stroke.Color = BaseColors.border
_v2x.stroke.Thickness = 1
_v2x.overlay.Visible = false
_v2x.dot.Visible = false
end
end

local function refreshThemeColors(_v2z)
local _v30 = getCurrentAccent()
if _v2z then
for _, _v31 in ipairs(UIRegistry.windowBg) do if _v31 and _v31.Parent then _v31.BackgroundColor3 = BaseColors.bgWindow end end
for _, _v31 in ipairs(UIRegistry.sidebarBg) do if _v31 and _v31.Parent then _v31.BackgroundColor3 = BaseColors.bgSidebar end end
for _, _v31 in ipairs(UIRegistry.groupBg) do if _v31 and _v31.Parent then _v31.BackgroundColor3 = BaseColors.bgGroup end end
for _, _v31 in ipairs(UIRegistry.elementBg) do if _v31 and _v31.Parent then _v31.BackgroundColor3 = BaseColors.bgElement end end
for _, _v32 in ipairs(UIRegistry.borders) do if _v32 and _v32.Parent then _v32.Color = BaseColors.border end end
end
for _, _v31 in ipairs(UIRegistry.accentBg) do if _v31 and _v31.Parent then _v31.BackgroundColor3 = _v30 end end
for _, _v31 in ipairs(UIRegistry.accentText) do if _v31 and _v31.Parent then _v31.TextColor3 = _v30 end end
for _, _v32 in ipairs(UIRegistry.accentStroke) do if _v32 and _v32.Parent then _v32.Color = _v30 end end
for _, _v33 in ipairs(UIRegistry.checkboxes) do
_v33.box.BackgroundColor3 = _v33.getState() and _v30 or BaseColors.bgWindow
_v33.stroke.Color = _v33.getState() and _v30 or BaseColors.border
end
for _, _v34 in ipairs(UIRegistry.segmentedGroups) do _v34.refresh(_v30, BaseColors) end
for _, _v35 in ipairs(UIRegistry.tabButtons) do
if _v35.isActive() then
_v35.btn.BackgroundColor3 = BaseColors.bgElement
_v35.title.TextColor3 = _v30
_v35.bar.BackgroundColor3 = _v30
_v35.bar.Visible = true
else
_v35.btn.BackgroundColor3 = BaseColors.bgGroup
_v35.title.TextColor3 = Color3.fromRGB((320 - 150), (226 - 51), (328 - 143))
_v35.bar.Visible = false
end
end
for _v36, _v37 in pairs(selectedSlotMap) do
if _v37.btn and _v37.btn.Parent and _v36 and _v36.Parent then
_v37.stroke.Color = _v30
_v37.overlay.BackgroundColor3 = _v30
_v37.dot.BackgroundColor3 = _v30
else
selectedSlotMap[_v36] = nil
end
end
for _, _v38 in ipairs(UIRegistry.customThemeCallbacks) do _v38(_v30) end
end

local function makeDraggable(_v39, _v3a)
local _v3b = false
local _v3c, _v3d, _v3e
_v39.InputBegan:Connect(function(_v3g)
if _v3g.UserInputType == Enum.UserInputType.MouseButton1 or _v3g.UserInputType == Enum.UserInputType.Touch then
_v3b = true
_v3d = _v3g.Position
_v3e = _v3a.Position
_v3g.Changed:Connect(function()
if _v3g.UserInputState == Enum.UserInputState.End then
_v3b = false
end
end)
end
end)
_v39.InputChanged:Connect(function(_v3h)
if _v3h.UserInputType == Enum.UserInputType.MouseMovement or _v3h.UserInputType == Enum.UserInputType.Touch then
_v3c = _v3h
end
end)
trackRuntimeConn(UserInputService.InputChanged:Connect(function(_v3i)
if _v3i == _v3c and _v3b then
local _v3j = _v3i.Position - _v3d
_v3a.Position = UDim2.new(
_v3e.X.Scale,
_v3e.X.Offset + _v3j.X,
_v3e.Y.Scale,
_v3e.Y.Offset + _v3j.Y
)
end
end))
end

local screenGui = Instance.new(_drqeq("NQAVFwAHLQUa"))
screenGui.Name = _drqeq("KAYfHRcIPERGNhgP")
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.DisplayOrder = (1188 - 189)
screenGui.Parent = playerGui

local mainFrame = Instance.new(_drqeq("IBEGHwA="))
mainFrame.Name = _drqeq("KwIOHCMbCx0W")
mainFrame.Size = UDim2.new(0, (996 - 276), 0, (620 - 140))
mainFrame.Position = UDim2.new(0.5, -(516 - 156), 0.5, -(396 - 156))
mainFrame.BackgroundColor3 = BaseColors.bgWindow
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui
table.insert(UIRegistry.windowBg, mainFrame)

local mainCorner = Instance.new(_drqeq("MyokHRcHDwI="))
mainCorner.CornerRadius = UDim.new(0, (9 - 3))
mainCorner.Parent = mainFrame

local mainStroke = Instance.new(_drqeq("Myo0BhcGARU="))
mainStroke.Color = BaseColors.border
mainStroke.Thickness = 1.5
mainStroke.Parent = mainFrame
table.insert(UIRegistry.borders, mainStroke)

local headerBar = Instance.new(_drqeq("IBEGHwA="))
headerBar.Name = _drqeq("LgYGFgAbKBEB")
headerBar.Size = UDim2.new(1, 0, 0, (36 - 2))
headerBar.BackgroundColor3 = BaseColors.bgSidebar
headerBar.BorderSizePixel = 0
headerBar.Parent = mainFrame
table.insert(UIRegistry.sidebarBg, headerBar)

local headerLine = Instance.new(_drqeq("IBEGHwA="))
headerLine.Name = _drqeq("LgYGFgAbJhkdFA==")
headerLine.Size = UDim2.new(1, 0, 0, (4 - 2))
headerLine.Position = UDim2.new(0, 0, 1, -(3 - 1))
headerLine.BackgroundColor3 = Themes.Blue.accent
headerLine.BorderSizePixel = 0
headerLine.Parent = headerBar
table.insert(UIRegistry.accentBg, headerLine)

local logoContainer = Instance.new(_drqeq("IBEGHwA="))
logoContainer.Name = _drqeq("KgwAHSYGBAQSGAMDFA==")
logoContainer.Size = UDim2.new(0, (211 - 56), 1, -(3 - 1))
logoContainer.Position = UDim2.new(0, (15 - 3), 0, 0)
logoContainer.BackgroundTransparency = 1
logoContainer.Parent = headerBar

local logoList = Instance.new(_drqeq("MyorGxYdJhEKHhgS"))
logoList.FillDirection = Enum.FillDirection.Horizontal
logoList.HorizontalAlignment = Enum.HorizontalAlignment.Left
logoList.VerticalAlignment = Enum.VerticalAlignment.Center
logoList.SortOrder = Enum.SortOrder.LayoutOrder
logoList.Padding = UDim.new(0, 1)
logoList.Parent = logoContainer

local logoMain = Instance.new(_drqeq("MgYfBikICBUf"))
logoMain.LayoutOrder = 1
logoMain.Size = UDim2.new(0, 0, 1, 0)
logoMain.AutomaticSize = Enum.AutomaticSize.X
logoMain.BackgroundTransparency = 1
logoMain.Text = _drqeq("KCY/PTco")
logoMain.TextColor3 = Color3.fromRGB((471 - 226), (266 - 21), (472 - 222))
logoMain.Font = Enum.Font.GothamBold
logoMain.TextSize = (30 - 15)
logoMain.TextXAlignment = Enum.TextXAlignment.Left
logoMain.Parent = logoContainer

local logoExt = Instance.new(_drqeq("MgYfBikICBUf"))
logoExt.LayoutOrder = (3 - 1)
logoExt.Size = UDim2.new(0, 0, 1, 0)
logoExt.AutomaticSize = Enum.AutomaticSize.X
logoExt.BackgroundTransparency = 1
logoExt.Text = _drqeq("SCAk")
logoExt.TextColor3 = Themes.Blue.accent
logoExt.Font = Enum.Font.GothamBold
logoExt.TextSize = (16 - 1)
logoExt.TextXAlignment = Enum.TextXAlignment.Left
logoExt.Parent = logoContainer
table.insert(UIRegistry.accentText, logoExt)

local statusTopLabel = Instance.new(_drqeq("MgYfBikICBUf"))
statusTopLabel.Size = UDim2.new(1, -(269 - 89), 1, -(3 - 1))
statusTopLabel.Position = UDim2.new(0, (170 - 2), 0, 0)
statusTopLabel.BackgroundTransparency = 1
statusTopLabel.Text = _drqeq("PSg6UjEGDRcfFE0rAw0SUkUVSlAgBQwSExBdUjcMCxQK")
statusTopLabel.TextColor3 = Color3.fromRGB((277 - 117), (169 - 4), (311 - 136))
statusTopLabel.Font = Enum.Font.Code
statusTopLabel.TextSize = (22 - 10)
statusTopLabel.TextTruncate = Enum.TextTruncate.AtEnd
statusTopLabel.TextXAlignment = Enum.TextXAlignment.Right
statusTopLabel.Parent = headerBar

makeDraggable(headerBar, mainFrame)

local sidebarFrame = Instance.new(_drqeq("IBEGHwA="))
sidebarFrame.Name = _drqeq("NQoDFwcIGA==")
sidebarFrame.Size = UDim2.new(0, (239 - 89), 1, -(83 - 37))
sidebarFrame.Position = UDim2.new(0, (10 - 4), 0, (80 - 40))
sidebarFrame.BackgroundColor3 = BaseColors.bgSidebar
sidebarFrame.BorderSizePixel = 0
sidebarFrame.Parent = mainFrame
table.insert(UIRegistry.sidebarBg, sidebarFrame)

local sidebarCorner = Instance.new(_drqeq("MyokHRcHDwI="))
sidebarCorner.CornerRadius = UDim.new(0, (5 - 1))
sidebarCorner.Parent = sidebarFrame

local sidebarStroke = Instance.new(_drqeq("Myo0BhcGARU="))
sidebarStroke.Color = BaseColors.border
sidebarStroke.Thickness = 1
sidebarStroke.Parent = sidebarFrame
table.insert(UIRegistry.borders, sidebarStroke)

local sidebarList = Instance.new(_drqeq("MyorGxYdJhEKHhgS"))
sidebarList.SortOrder = Enum.SortOrder.LayoutOrder
sidebarList.Padding = UDim.new(0, (11 - 5))
sidebarList.Parent = sidebarFrame

local sidebarPad = Instance.new(_drqeq("Myo3EwENAx4U"))
sidebarPad.PaddingTop = UDim.new(0, (12 - 4))
sidebarPad.PaddingLeft = UDim.new(0, (13 - 5))
sidebarPad.PaddingRight = UDim.new(0, (12 - 4))
sidebarPad.Parent = sidebarFrame

local pagesContainer = Instance.new(_drqeq("IBEGHwA="))
pagesContainer.Name = _drqeq("NgIAFxYqBR4HEAQIAxE=")
pagesContainer.Size = UDim2.new(1, -(318 - 150), 1, -(63 - 17))
pagesContainer.Position = UDim2.new(0, (212 - 50), 0, (67 - 27))
pagesContainer.BackgroundColor3 = BaseColors.bgSidebar
pagesContainer.BorderSizePixel = 0
pagesContainer.ClipsDescendants = true
pagesContainer.Parent = mainFrame
table.insert(UIRegistry.sidebarBg, pagesContainer)

local pagesCorner = Instance.new(_drqeq("MyokHRcHDwI="))
pagesCorner.CornerRadius = UDim.new(0, (8 - 4))
pagesCorner.Parent = pagesContainer

local pagesStroke = Instance.new(_drqeq("Myo0BhcGARU="))
pagesStroke.Color = BaseColors.border
pagesStroke.Thickness = 1
pagesStroke.Parent = pagesContainer
table.insert(UIRegistry.borders, pagesStroke)

local activeTabIndex = 1
local tabPages = {}

local function createTab(_v3k, _v3l, _v3m)
local _v3n = Instance.new(_drqeq("IBEGHwA="))
_v3n.Name = _drqeq("NgIAFzo=") .. _v3k
_v3n.Size = UDim2.new(1, -(23 - 7), 1, -(25 - 9))
_v3n.Position = UDim2.new(0, (11 - 3), 0, (15 - 7))
_v3n.BackgroundTransparency = 1
_v3n.Visible = (_v3m == 1)
_v3n.Parent = pagesContainer
tabPages[_v3m] = _v3n

local _v3o = Instance.new(_drqeq("MgYfBiccHgQcHw=="))
_v3o.Name = _drqeq("MgIFMBEHNQ==") .. _v3k
_v3o.LayoutOrder = _v3m
_v3o.Size = UDim2.new(1, 0, 0, (57 - 13))
_v3o.BackgroundColor3 = BaseColors.bgGroup
_v3o.BorderSizePixel = 0
_v3o.Text = ""
_v3o.AutoButtonColor = false
_v3o.ClipsDescendants = true
_v3o.Parent = sidebarFrame

local _v3p = Instance.new(_drqeq("MyokHRcHDwI="))
_v3p.CornerRadius = UDim.new(0, (8 - 4))
_v3p.Parent = _v3o

local _v3q = Instance.new(_drqeq("Myo0BhcGARU="))
_v3q.Color = BaseColors.border
_v3q.Thickness = 1
_v3q.Parent = _v3o
table.insert(UIRegistry.borders, _v3q)

local _v3r = Instance.new(_drqeq("IBEGHwA="))
_v3r.Size = UDim2.new(0, (4 - 1), 1, 0)
_v3r.Position = UDim2.new(0, 0, 0, 0)
_v3r.BackgroundColor3 = Themes.Blue.accent
_v3r.BorderSizePixel = 0
_v3r.Visible = (_v3m == 1)
_v3r.Parent = _v3o

local _v3s = Instance.new(_drqeq("MgYfBikICBUf"))
_v3s.Size = UDim2.new(1, -(24 - 10), 0, (22 - 4))
_v3s.Position = UDim2.new(0, (19 - 9), 0, (9 - 3))
_v3s.BackgroundTransparency = 1
_v3s.Text = _v3k
_v3s.Font = Enum.Font.GothamBold
_v3s.TextSize = (16 - 4)
_v3s.TextTruncate = Enum.TextTruncate.AtEnd
_v3s.TextXAlignment = Enum.TextXAlignment.Left
_v3s.Parent = _v3o

local _v3t = Instance.new(_drqeq("MgYfBikICBUf"))
_v3t.Size = UDim2.new(1, -(15 - 1), 0, (16 - 2))
_v3t.Position = UDim2.new(0, (11 - 1), 0, (31 - 7))
_v3t.BackgroundTransparency = 1
_v3t.Text = _v3l
_v3t.TextColor3 = Color3.fromRGB((189 - 69), (148 - 23), (172 - 37))
_v3t.Font = Enum.Font.Code
_v3t.TextSize = (17 - 7)
_v3t.TextTruncate = Enum.TextTruncate.AtEnd
_v3t.TextXAlignment = Enum.TextXAlignment.Left
_v3t.Parent = _v3o

table.insert(UIRegistry.tabButtons, {
btn = _v3o,
title = _v3s,
bar = _v3r,
isActive = function()
return activeTabIndex == _v3m
end,
})

_v3o.MouseButton1Click:Connect(function()
activeTabIndex = _v3m
for _v42, _v43 in pairs(tabPages) do
_v43.Visible = (_v42 == _v3m)
end
refreshThemeColors(false)
end)

local _v3w = Instance.new(_drqeq("NQAVHQkFAx4UNx8HCwY="))
_v3w.Name = _drqeq("KgYBBiYGBgUeHw==")
_v3w.Size = UDim2.new(0.49, 0, 1, 0)
_v3w.Position = UDim2.new(0, 0, 0, 0)
_v3w.BackgroundTransparency = 1
_v3w.BorderSizePixel = 0
_v3w.ScrollBarThickness = (3 - 1)
_v3w.AutomaticCanvasSize = Enum.AutomaticSize.Y
_v3w.CanvasSize = UDim2.new(0, 0, 0, 0)
_v3w.Parent = _v3n

local _v3x = Instance.new(_drqeq("MyorGxYdJhEKHhgS"))
_v3x.SortOrder = Enum.SortOrder.LayoutOrder
_v3x.Padding = UDim.new(0, (19 - 9))
_v3x.Parent = _v3w

local _v3y = Instance.new(_drqeq("Myo3EwENAx4U"))
_v3y.PaddingTop = UDim.new(0, (3 - 1))
_v3y.PaddingBottom = UDim.new(0, (13 - 5))
_v3y.PaddingLeft = UDim.new(0, (4 - 2))
_v3y.PaddingRight = UDim.new(0, (10 - 5))
_v3y.Parent = _v3w

local _v3z = Instance.new(_drqeq("NQAVHQkFAx4UNx8HCwY="))
_v3z.Name = _drqeq("NAoAGhEqBRwGHAM=")
_v3z.Size = UDim2.new(0.49, 0, 1, 0)
_v3z.Position = UDim2.new(0.51, 0, 0, 0)
_v3z.BackgroundTransparency = 1
_v3z.BorderSizePixel = 0
_v3z.ScrollBarThickness = (4 - 2)
_v3z.AutomaticCanvasSize = Enum.AutomaticSize.Y
_v3z.CanvasSize = UDim2.new(0, 0, 0, 0)
_v3z.Parent = _v3n

local _v40 = Instance.new(_drqeq("MyorGxYdJhEKHhgS"))
_v40.SortOrder = Enum.SortOrder.LayoutOrder
_v40.Padding = UDim.new(0, (16 - 6))
_v40.Parent = _v3z

local _v41 = Instance.new(_drqeq("Myo3EwENAx4U"))
_v41.PaddingTop = UDim.new(0, (3 - 1))
_v41.PaddingBottom = UDim.new(0, (15 - 7))
_v41.PaddingLeft = UDim.new(0, (3 - 1))
_v41.PaddingRight = UDim.new(0, (6 - 1))
_v41.Parent = _v3z

return _v3w, _v3z
end

local function createSection(_v44, _v45, _v46)
local _v47 = Instance.new(_drqeq("IBEGHwA="))
_v47.Name = _drqeq("NQYEBgwGBC8=") .. _v45
_v47.LayoutOrder = _v46
_v47.Size = UDim2.new(1, 0, 0, 0)
_v47.AutomaticSize = Enum.AutomaticSize.Y
_v47.BackgroundColor3 = BaseColors.bgGroup
_v47.BorderSizePixel = 0
_v47.ClipsDescendants = true
_v47.Parent = _v44
table.insert(UIRegistry.groupBg, _v47)

local _v48 = Instance.new(_drqeq("MyokHRcHDwI="))
_v48.CornerRadius = UDim.new(0, (5 - 1))
_v48.Parent = _v47

local _v49 = Instance.new(_drqeq("MyorGxYdJhEKHhgS"))
_v49.SortOrder = Enum.SortOrder.LayoutOrder
_v49.Padding = UDim.new(0, 0)
_v49.Parent = _v47

local _v4a = Instance.new(_drqeq("Myo0BhcGARU="))
_v4a.Color = BaseColors.border
_v4a.Thickness = 1
_v4a.Parent = _v47
table.insert(UIRegistry.borders, _v4a)

local _v4b = Instance.new(_drqeq("IBEGHwA="))
_v4b.LayoutOrder = 1
_v4b.Size = UDim2.new(1, 0, 0, (27 - 3))
_v4b.BackgroundColor3 = BaseColors.bgElement
_v4b.BorderSizePixel = 0
_v4b.Parent = _v47
table.insert(UIRegistry.elementBg, _v4b)

local _v4c = Instance.new(_drqeq("IBEGHwA="))
_v4c.Size = UDim2.new(1, 0, 0, 1)
_v4c.Position = UDim2.new(0, 0, 1, -1)
_v4c.BackgroundColor3 = Themes.Blue.accent
_v4c.BorderSizePixel = 0
_v4c.Parent = _v4b
table.insert(UIRegistry.accentBg, _v4c)

local _v4d = Instance.new(_drqeq("MgYfBikICBUf"))
_v4d.Size = UDim2.new(1, -(17 - 1), 1, 0)
_v4d.Position = UDim2.new(0, (10 - 2), 0, 0)
_v4d.BackgroundTransparency = 1
_v4d.Text = string.upper(_v45)
_v4d.TextColor3 = Color3.fromRGB((307 - 82), (423 - 193), (296 - 56))
_v4d.Font = Enum.Font.GothamBold
_v4d.TextSize = (15 - 4)
_v4d.TextTruncate = Enum.TextTruncate.AtEnd
_v4d.TextXAlignment = Enum.TextXAlignment.Left
_v4d.Parent = _v4b

local _v4e = Instance.new(_drqeq("IBEGHwA="))
_v4e.Name = _drqeq("JQwJBgAHHg==")
_v4e.LayoutOrder = (4 - 2)
_v4e.Size = UDim2.new(1, 0, 0, 0)
_v4e.AutomaticSize = Enum.AutomaticSize.Y
_v4e.BackgroundTransparency = 1
_v4e.Parent = _v47

local _v4f = Instance.new(_drqeq("MyorGxYdJhEKHhgS"))
_v4f.SortOrder = Enum.SortOrder.LayoutOrder
_v4f.Padding = UDim.new(0, (11 - 3))
_v4f.Parent = _v4e

local _v4g = Instance.new(_drqeq("Myo3EwENAx4U"))
_v4g.PaddingTop = UDim.new(0, (19 - 9))
_v4g.PaddingBottom = UDim.new(0, (11 - 1))
_v4g.PaddingLeft = UDim.new(0, (20 - 10))
_v4g.PaddingRight = UDim.new(0, (14 - 4))
_v4g.Parent = _v4e

return _v4e
end

local function addToggle(_v4h, _v4i, _v4j, _v4k, _v4l, _v4m)
local _v4n = Instance.new(_drqeq("IBEGHwA="))
_v4n.LayoutOrder = _v4i
_v4n.Size = UDim2.new(1, 0, 0, (36 - 14))
_v4n.BackgroundTransparency = 1
_v4n.Parent = _v4h

local _v4o = Instance.new(_drqeq("MgYfBiccHgQcHw=="))
_v4o.Size = UDim2.new(0, (15 - 1), 0, (21 - 7))
_v4o.Position = UDim2.new(0, 0, 0.5, -(9 - 2))
_v4o.BackgroundColor3 = _v4l and getCurrentAccent() or BaseColors.bgWindow
_v4o.BorderSizePixel = 0
_v4o.Text = ""
_v4o.AutoButtonColor = false
_v4o.Parent = _v4n

local _v4p = Instance.new(_drqeq("MyokHRcHDwI="))
_v4p.CornerRadius = UDim.new(0, (6 - 3))
_v4p.Parent = _v4o

local _v4q = Instance.new(_drqeq("Myo0BhcGARU="))
_v4q.Color = _v4l and getCurrentAccent() or BaseColors.border
_v4q.Thickness = 1
_v4q.Parent = _v4o

local _v4r = _v4k and (55 - 1) or (7 - 3)
local _v4s = Instance.new(_drqeq("MgYfBiccHgQcHw=="))
_v4s.Size = UDim2.new(1, -((38 - 16) + _v4r), 1, 0)
_v4s.Position = UDim2.new(0, (38 - 16), 0, 0)
_v4s.BackgroundTransparency = 1
_v4s.Text = _v4j
_v4s.TextColor3 = Color3.fromRGB((228 - 13), (280 - 60), (454 - 224))
_v4s.Font = Enum.Font.Code
_v4s.TextSize = (24 - 12)
_v4s.TextTruncate = Enum.TextTruncate.AtEnd
_v4s.TextXAlignment = Enum.TextXAlignment.Left
_v4s.Parent = _v4n

if _v4k then
local _v4t = Instance.new(_drqeq("MgYfBikICBUf"))
_v4t.Size = UDim2.new(0, (78 - 28), 1, 0)
_v4t.Position = UDim2.new(1, -(82 - 32), 0, 0)
_v4t.BackgroundTransparency = 1
_v4t.Text = _v4k
_v4t.TextColor3 = Color3.fromRGB((161 - 31), (207 - 72), (147 - 2))
_v4t.Font = Enum.Font.Code
_v4t.TextSize = (15 - 5)
_v4t.TextXAlignment = Enum.TextXAlignment.Right
_v4t.Parent = _v4n
end

local _v4u = _v4l
local function _v4v(_v4x)
_v4u = _v4x
local _v4y = getCurrentAccent()
_v4o.BackgroundColor3 = _v4u and _v4y or BaseColors.bgWindow
_v4q.Color = _v4u and _v4y or BaseColors.border
if _v4m then
_v4m(_v4u)
end
end

_v4o.MouseButton1Click:Connect(function()
_v4v(not _v4u)
end)
_v4s.MouseButton1Click:Connect(function()
_v4v(not _v4u)
end)

table.insert(UIRegistry.checkboxes, {
box = _v4o,
stroke = _v4q,
getState = function()
return _v4u
end,
})

return {
Set = _v4v,
Get = function()
return _v4u
end,
}
end

local function addSlider(_v4z, _v50, _v51, _v52, _v53, _v54, _v55, _v56)
local _v57 = Instance.new(_drqeq("IBEGHwA="))
_v57.LayoutOrder = _v50
_v57.Size = UDim2.new(1, 0, 0, (48 - 14))
_v57.BackgroundTransparency = 1
_v57.Parent = _v4z

local _v58 = Instance.new(_drqeq("MgYfBikICBUf"))
_v58.Size = UDim2.new(1, -(101 - 39), 0, (19 - 4))
_v58.Position = UDim2.new(0, 0, 0, 0)
_v58.BackgroundTransparency = 1
_v58.Text = _v51
_v58.TextColor3 = Color3.fromRGB((273 - 83), (331 - 136), (366 - 161))
_v58.Font = Enum.Font.Code
_v58.TextSize = (13 - 2)
_v58.TextTruncate = Enum.TextTruncate.AtEnd
_v58.TextXAlignment = Enum.TextXAlignment.Left
_v58.Parent = _v57

local _v59 = Instance.new(_drqeq("MgYfBikICBUf"))
_v59.Size = UDim2.new(0, (102 - 42), 0, (30 - 15))
_v59.Position = UDim2.new(1, -(119 - 59), 0, 0)
_v59.BackgroundTransparency = 1
_v59.Text = tostring(_v54) .. (_v55 or "")
_v59.TextColor3 = Color3.fromRGB((311 - 76), (331 - 91), (450 - 200))
_v59.Font = Enum.Font.Code
_v59.TextSize = (14 - 3)
_v59.TextXAlignment = Enum.TextXAlignment.Right
_v59.Parent = _v57

local _v5a = Instance.new(_drqeq("IBEGHwA="))
_v5a.Size = UDim2.new(1, 0, 0, (15 - 5))
_v5a.Position = UDim2.new(0, 0, 0, (21 - 1))
_v5a.BackgroundColor3 = BaseColors.bgWindow
_v5a.BorderSizePixel = 0
_v5a.Parent = _v57
table.insert(UIRegistry.windowBg, _v5a)

local _v5b = Instance.new(_drqeq("MyokHRcHDwI="))
_v5b.CornerRadius = UDim.new(1, 0)
_v5b.Parent = _v5a

local _v5c = Instance.new(_drqeq("Myo0BhcGARU="))
_v5c.Color = BaseColors.border
_v5c.Thickness = 1
_v5c.Parent = _v5a
table.insert(UIRegistry.borders, _v5c)

local _v5d = math.clamp((_v54 - _v52) / (_v53 - _v52), 0, 1)
local _v5e = Instance.new(_drqeq("IBEGHwA="))
_v5e.Size = UDim2.new(_v5d, 0, 1, 0)
_v5e.BackgroundColor3 = Themes.Blue.accent
_v5e.BorderSizePixel = 0
_v5e.Parent = _v5a
table.insert(UIRegistry.accentBg, _v5e)

local _v5f = Instance.new(_drqeq("MyokHRcHDwI="))
_v5f.CornerRadius = UDim.new(1, 0)
_v5f.Parent = _v5e

local _v5g = false
local function _v5h(_v5n)
local _v5o = _v5a.AbsolutePosition.X
local _v5p = _v5a.AbsoluteSize.X
if _v5p <= 0 then
return
end
local _v5q = math.clamp((_v5n.Position.X - _v5o) / _v5p, 0, 1)
local _v5r = math.floor(_v52 + (_v53 - _v52) * _v5q + 0.5)
local _v5s = (_v5r - _v52) / (_v53 - _v52)
_v5e.Size = UDim2.new(_v5s, 0, 1, 0)
_v59.Text = tostring(_v5r) .. (_v55 or "")
if _v56 then
_v56(_v5r)
end
end

_v5a.InputBegan:Connect(function(_v5t)
if _v5t.UserInputType == Enum.UserInputType.MouseButton1 or _v5t.UserInputType == Enum.UserInputType.Touch then
_v5g = true
_v5h(_v5t)
end
end)

trackRuntimeConn(UserInputService.InputEnded:Connect(function(_v5u)
if _v5u.UserInputType == Enum.UserInputType.MouseButton1 or _v5u.UserInputType == Enum.UserInputType.Touch then
_v5g = false
end
end))

trackRuntimeConn(UserInputService.InputChanged:Connect(function(_v5v)
if _v5g and (_v5v.UserInputType == Enum.UserInputType.MouseMovement or _v5v.UserInputType == Enum.UserInputType.Touch) then
_v5h(_v5v)
end
end))
end

local function addSegmentedSelector(_v5w, _v5x, _v5y, _v5z, _v60, _v61)
local _v62 = Instance.new(_drqeq("IBEGHwA="))
_v62.LayoutOrder = _v5x
_v62.Size = UDim2.new(1, 0, 0, (77 - 33))
_v62.BackgroundTransparency = 1
_v62.Parent = _v5w

local _v63 = Instance.new(_drqeq("MgYfBikICBUf"))
_v63.Size = UDim2.new(1, 0, 0, (21 - 6))
_v63.BackgroundTransparency = 1
_v63.Text = _v5y
_v63.TextColor3 = Color3.fromRGB((290 - 100), (373 - 178), (373 - 168))
_v63.Font = Enum.Font.Code
_v63.TextSize = (21 - 10)
_v63.TextTruncate = Enum.TextTruncate.AtEnd
_v63.TextXAlignment = Enum.TextXAlignment.Left
_v63.Parent = _v62

local _v64 = Instance.new(_drqeq("IBEGHwA="))
_v64.Size = UDim2.new(1, 0, 0, (46 - 22))
_v64.Position = UDim2.new(0, 0, 0, (22 - 4))
_v64.BackgroundTransparency = 1
_v64.Parent = _v62

local _v65 = _v60
local _v66 = {}

local _v67 = #_v5z
for _v68, _v69 in ipairs(_v5z) do
local _v6a = Instance.new(_drqeq("MgYfBiccHgQcHw=="))
_v6a.Size = UDim2.new(1 / _v67, -(8 - 4), 1, 0)
_v6a.Position = UDim2.new((_v68 - 1) / _v67, (_v68 == 1) and 0 or (3 - 1), 0, 0)
_v6a.BackgroundColor3 = BaseColors.bgElement
_v6a.BorderSizePixel = 0
_v6a.Text = string.upper(tostring(_v69))
_v6a.Font = Enum.Font.GothamBold
_v6a.TextSize = (15 - 4)
_v6a.AutoButtonColor = false
_v6a.ClipsDescendants = true
_v6a.Parent = _v64
table.insert(UIRegistry.elementBg, _v6a)

local _v6b = Instance.new(_drqeq("MyokHRcHDwI="))
_v6b.CornerRadius = UDim.new(0, (5 - 1))
_v6b.Parent = _v6a

local _v6c = Instance.new(_drqeq("Myo0BhcGARU="))
_v6c.Thickness = 1
_v6c.Parent = _v6a

_v66[_v69] = { btn = _v6a, stroke = _v6c }

_v6a.MouseButton1Click:Connect(function()
_v65 = _v69
local _v6h = getCurrentAccent()
for _v6i, _v6j in pairs(_v66) do
if _v6i == _v65 then
_v6j.btn.TextColor3 = _v6h
_v6j.stroke.Color = _v6h
else
_v6j.btn.TextColor3 = Color3.fromRGB((272 - 107), (249 - 79), (285 - 105))
_v6j.stroke.Color = BaseColors.border
end
end
if _v61 then
_v61(_v69)
end
end)
end

local function _v6g(_v6k, _v6l)
for _v6m, _v6n in pairs(_v66) do
if _v6m == _v65 then
_v6n.btn.TextColor3 = _v6k
_v6n.stroke.Color = _v6k
else
_v6n.btn.TextColor3 = Color3.fromRGB((310 - 145), (215 - 45), (338 - 158))
_v6n.stroke.Color = _v6l.border
end
end
end

table.insert(UIRegistry.segmentedGroups, { refresh = _v6g })
_v6g(getCurrentAccent(), BaseColors)
end

local function addButton(_v6o, _v6p, _v6q, _v6r)
local _v6s = Instance.new(_drqeq("MgYfBiccHgQcHw=="))
_v6s.LayoutOrder = _v6p
_v6s.Size = UDim2.new(1, 0, 0, (54 - 26))
_v6s.BackgroundColor3 = BaseColors.bgElement
_v6s.BorderSizePixel = 0
_v6s.Text = _v6q
_v6s.TextColor3 = Color3.fromRGB((379 - 154), (395 - 165), (419 - 179))
_v6s.Font = Enum.Font.Code
_v6s.TextSize = (20 - 9)
_v6s.TextTruncate = Enum.TextTruncate.AtEnd
_v6s.AutoButtonColor = false
_v6s.ClipsDescendants = true
_v6s.Parent = _v6o
table.insert(UIRegistry.elementBg, _v6s)

local _v6t = Instance.new(_drqeq("MyokHRcHDwI="))
_v6t.CornerRadius = UDim.new(0, (8 - 4))
_v6t.Parent = _v6s

local _v6u = Instance.new(_drqeq("Myo3EwENAx4U"))
_v6u.PaddingLeft = UDim.new(0, (10 - 2))
_v6u.PaddingRight = UDim.new(0, (16 - 8))
_v6u.Parent = _v6s

local _v6v = Instance.new(_drqeq("Myo0BhcGARU="))
_v6v.Color = BaseColors.border
_v6v.Thickness = 1
_v6v.Parent = _v6s
table.insert(UIRegistry.borders, _v6v)

_v6s.MouseEnter:Connect(function()
tweenObject(_v6s, { BackgroundColor3 = BaseColors.bgHover })
end)
_v6s.MouseLeave:Connect(function()
tweenObject(_v6s, { BackgroundColor3 = BaseColors.bgElement })
end)

_v6s.MouseButton1Click:Connect(function()
if _v6r then
_v6r()
end
end)
return _v6s
end

local function addInfoLabel(_v6w, _v6x, _v6y)
local _v6z = Instance.new(_drqeq("MgYfBikICBUf"))
_v6z.LayoutOrder = _v6x
_v6z.Size = UDim2.new(1, 0, 0, (23 - 5))
_v6z.BackgroundTransparency = 1
_v6z.Text = _v6y
_v6z.TextColor3 = Color3.fromRGB((162 - 17), (306 - 151), (195 - 25))
_v6z.Font = Enum.Font.Code
_v6z.TextSize = (19 - 8)
_v6z.TextTruncate = Enum.TextTruncate.AtEnd
_v6z.TextXAlignment = Enum.TextXAlignment.Left
_v6z.Parent = _v6w
return _v6z
end

local watermarkHiddenPos = UDim2.new(1, (549 - 189), 1, -(19 - 1))
local watermarkShownPos = UDim2.new(1, -(23 - 5), 1, -(36 - 18))

local watermarkFrame = Instance.new(_drqeq("IBEGHwA="))
watermarkFrame.Name = _drqeq("IhYXFzYdCwQGAjoHEgYVHwQbAQ==")
watermarkFrame.Size = UDim2.new(0, (361 - 13), 0, (166 - 62))
watermarkFrame.AnchorPoint = Vector2.new(1, 1)
watermarkFrame.Position = watermarkHiddenPos
watermarkFrame.BackgroundColor3 = Color3.fromRGB((300 - 45), (421 - 166), (332 - 77))
watermarkFrame.BorderSizePixel = 0
watermarkFrame.ClipsDescendants = true
watermarkFrame.Visible = false
watermarkFrame.ZIndex = (55 - 15)
watermarkFrame.Parent = screenGui

local wmCorner = Instance.new(_drqeq("MyokHRcHDwI="))
wmCorner.CornerRadius = UDim.new(0, (18 - 8))
wmCorner.Parent = watermarkFrame

local wmBgGradient = Instance.new(_drqeq("MyogAAQNAxUdBQ=="))
wmBgGradient.Rotation = (165 - 30)
wmBgGradient.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB((29 - 10), (42 - 19), (60 - 28))),
ColorSequenceKeypoint.new(0.55, Color3.fromRGB((17 - 4), (27 - 11), (24 - 2))),
ColorSequenceKeypoint.new(1, Color3.fromRGB((14 - 5), (20 - 9), (28 - 12))),
})
wmBgGradient.Parent = watermarkFrame

local wmStroke = Instance.new(_drqeq("Myo0BhcGARU="))
wmStroke.Color = Color3.fromRGB((290 - 35), (419 - 164), (257 - 2))
wmStroke.Thickness = 1.4
wmStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
wmStroke.Parent = watermarkFrame

local wmStrokeGradient = Instance.new(_drqeq("MyogAAQNAxUdBQ=="))
wmStrokeGradient.Rotation = (44 - 9)
wmStrokeGradient.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Themes.Blue.accent:Lerp(Color3.fromRGB((306 - 51), (334 - 79), (481 - 226)), 0.2)),
ColorSequenceKeypoint.new(0.5, Themes.Blue.accent:Lerp(BaseColors.border, 0.55)),
ColorSequenceKeypoint.new(1, BaseColors.border),
})
wmStrokeGradient.Parent = wmStroke

local wmTopGlow = Instance.new(_drqeq("IBEGHwA="))
wmTopGlow.Name = _drqeq("MgwXMwgLAxUdBSoKCRQ=")
wmTopGlow.Size = UDim2.new(1, 0, 0, (4 - 2))
wmTopGlow.Position = UDim2.new(0, 0, 0, 0)
wmTopGlow.BackgroundColor3 = Color3.fromRGB((317 - 62), (448 - 193), (288 - 33))
wmTopGlow.BorderSizePixel = 0
wmTopGlow.ZIndex = (77 - 33)
wmTopGlow.Parent = watermarkFrame

local wmTopGlowGradient = Instance.new(_drqeq("MyogAAQNAxUdBQ=="))
wmTopGlowGradient.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Themes.Blue.accent),
ColorSequenceKeypoint.new(0.6, Themes.Blue.accent:Lerp(Color3.fromRGB((500 - 245), (276 - 21), (500 - 245)), 0.25)),
ColorSequenceKeypoint.new(1, BaseColors.bgWindow),
})
wmTopGlowGradient.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0.05),
NumberSequenceKeypoint.new(0.75, 0.35),
NumberSequenceKeypoint.new(1, 1),
})
wmTopGlowGradient.Parent = wmTopGlow

local wmAccentWash = Instance.new(_drqeq("IBEGHwA="))
wmAccentWash.Name = _drqeq("JwAEFwsdPREAGQ==")
wmAccentWash.Size = UDim2.new(1, 0, 0, (67 - 23))
wmAccentWash.Position = UDim2.new(0, 0, 0, 0)
wmAccentWash.BackgroundColor3 = Themes.Blue.accent
wmAccentWash.BackgroundTransparency = 0.88
wmAccentWash.BorderSizePixel = 0
wmAccentWash.ZIndex = (55 - 14)
wmAccentWash.Parent = watermarkFrame

local wmWashGradient = Instance.new(_drqeq("MyogAAQNAxUdBQ=="))
wmWashGradient.Rotation = (176 - 86)
wmWashGradient.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0.15),
NumberSequenceKeypoint.new(1, 1),
})
wmWashGradient.Parent = wmAccentWash

local wmLeftAccentPill = Instance.new(_drqeq("IBEGHwA="))
wmLeftAccentPill.Name = _drqeq("KgYBBiQKCRUdBT0PCg8=")
wmLeftAccentPill.Size = UDim2.new(0, (5 - 2), 1, -(30 - 8))
wmLeftAccentPill.Position = UDim2.new(0, (15 - 7), 0, (21 - 10))
wmLeftAccentPill.BackgroundColor3 = Themes.Blue.accent
wmLeftAccentPill.BorderSizePixel = 0
wmLeftAccentPill.ZIndex = (65 - 21)
wmLeftAccentPill.Parent = watermarkFrame

local wmLeftPillCorner = Instance.new(_drqeq("MyokHRcHDwI="))
wmLeftPillCorner.CornerRadius = UDim.new(1, 0)
wmLeftPillCorner.Parent = wmLeftAccentPill

local wmHeaderRow = Instance.new(_drqeq("IBEGHwA="))
wmHeaderRow.Name = _drqeq("LgYGFgAbOB8E")
wmHeaderRow.Size = UDim2.new(1, -(34 - 8), 0, (29 - 5))
wmHeaderRow.Position = UDim2.new(0, (31 - 13), 0, (10 - 2))
wmHeaderRow.BackgroundTransparency = 1
wmHeaderRow.ZIndex = (78 - 35)
wmHeaderRow.Parent = watermarkFrame

local wmBrandGroup = Instance.new(_drqeq("IBEGHwA="))
wmBrandGroup.Size = UDim2.new(0, (192 - 47), 1, 0)
wmBrandGroup.Position = UDim2.new(0, 0, 0, 0)
wmBrandGroup.BackgroundTransparency = 1
wmBrandGroup.ZIndex = (68 - 25)
wmBrandGroup.Parent = wmHeaderRow

local wmBrandList = Instance.new(_drqeq("MyorGxYdJhEKHhgS"))
wmBrandList.FillDirection = Enum.FillDirection.Horizontal
wmBrandList.HorizontalAlignment = Enum.HorizontalAlignment.Left
wmBrandList.VerticalAlignment = Enum.VerticalAlignment.Center
wmBrandList.SortOrder = Enum.SortOrder.LayoutOrder
wmBrandList.Padding = UDim.new(0, 1)
wmBrandList.Parent = wmBrandGroup

local wmBrandMain = Instance.new(_drqeq("MgYfBikICBUf"))
wmBrandMain.LayoutOrder = 1
wmBrandMain.Size = UDim2.new(0, 0, 1, 0)
wmBrandMain.AutomaticSize = Enum.AutomaticSize.X
wmBrandMain.BackgroundTransparency = 1
wmBrandMain.Text = _drqeq("KCY/PTco")
wmBrandMain.TextColor3 = Color3.fromRGB((445 - 199), (389 - 141), (382 - 127))
wmBrandMain.Font = Enum.Font.GothamBold
wmBrandMain.TextSize = (21 - 10)
wmBrandMain.TextXAlignment = Enum.TextXAlignment.Left
wmBrandMain.ZIndex = (73 - 29)
wmBrandMain.Parent = wmBrandGroup

local wmBrandExt = Instance.new(_drqeq("MgYfBikICBUf"))
wmBrandExt.LayoutOrder = (3 - 1)
wmBrandExt.Size = UDim2.new(0, 0, 1, 0)
wmBrandExt.AutomaticSize = Enum.AutomaticSize.X
wmBrandExt.BackgroundTransparency = 1
wmBrandExt.Text = _drqeq("SCAk")
wmBrandExt.TextColor3 = Themes.Blue.accent
wmBrandExt.Font = Enum.Font.GothamBold
wmBrandExt.TextSize = (22 - 11)
wmBrandExt.TextXAlignment = Enum.TextXAlignment.Left
wmBrandExt.ZIndex = (82 - 38)
wmBrandExt.Parent = wmBrandGroup
table.insert(UIRegistry.accentText, wmBrandExt)

local wmBrandTag = Instance.new(_drqeq("MgYfBikICBUf"))
wmBrandTag.LayoutOrder = (5 - 2)
wmBrandTag.Size = UDim2.new(0, 0, 1, 0)
wmBrandTag.AutomaticSize = Enum.AutomaticSize.X
wmBrandTag.BackgroundTransparency = 1
wmBrandTag.Text = _drqeq("IjY3Nw==")
wmBrandTag.TextColor3 = BaseColors.textSub
wmBrandTag.Font = Enum.Font.Code
wmBrandTag.TextSize = (13 - 3)
wmBrandTag.TextXAlignment = Enum.TextXAlignment.Left
wmBrandTag.ZIndex = (88 - 44)
wmBrandTag.Parent = wmBrandGroup

local wmStageBadge = Instance.new(_drqeq("IBEGHwA="))
wmStageBadge.Name = _drqeq("NRcGFQArCxQUFA==")
wmStageBadge.Size = UDim2.new(0, (213 - 95), 0, (32 - 13))
wmStageBadge.Position = UDim2.new(1, -(276 - 132), 0.5, -(11 - 2))
wmStageBadge.BackgroundColor3 = BaseColors.bgElement
wmStageBadge.BorderSizePixel = 0
wmStageBadge.ClipsDescendants = true
wmStageBadge.ZIndex = (72 - 28)
wmStageBadge.Parent = wmHeaderRow

local wmStageBadgeCorner = Instance.new(_drqeq("MyokHRcHDwI="))
wmStageBadgeCorner.CornerRadius = UDim.new(0, (9 - 4))
wmStageBadgeCorner.Parent = wmStageBadge

local wmStageBadgeStroke = Instance.new(_drqeq("Myo0BhcGARU="))
wmStageBadgeStroke.Color = Themes.Blue.accent
wmStageBadgeStroke.Thickness = 1
wmStageBadgeStroke.Parent = wmStageBadge

local wmStageBadgeLabel = Instance.new(_drqeq("MgYfBikICBUf"))
wmStageBadgeLabel.Size = UDim2.new(1, -(13 - 5), 1, 0)
wmStageBadgeLabel.Position = UDim2.new(0, (8 - 4), 0, 0)
wmStageBadgeLabel.BackgroundTransparency = 1
wmStageBadgeLabel.Text = _drqeq("Jy0mPjwzIz40")
wmStageBadgeLabel.TextColor3 = Color3.fromRGB((331 - 86), (334 - 86), (435 - 180))
wmStageBadgeLabel.Font = Enum.Font.GothamBold
wmStageBadgeLabel.TextSize = (12 - 3)
wmStageBadgeLabel.TextTruncate = Enum.TextTruncate.AtEnd
wmStageBadgeLabel.ZIndex = (72 - 27)
wmStageBadgeLabel.Parent = wmStageBadge

local wmCancelBtn = Instance.new(_drqeq("MgYfBiccHgQcHw=="))
wmCancelBtn.Name = _drqeq("JQIJEQAFLgUDFC8SCA==")
wmCancelBtn.Size = UDim2.new(0, (39 - 19), 0, (20 - 1))
wmCancelBtn.Position = UDim2.new(1, -(30 - 10), 0.5, -(15 - 6))
wmCancelBtn.BackgroundColor3 = BaseColors.bgElement
wmCancelBtn.BorderSizePixel = 0
wmCancelBtn.Text = _drqeq("Pg==")
wmCancelBtn.TextColor3 = BaseColors.textSub
wmCancelBtn.Font = Enum.Font.GothamBold
wmCancelBtn.TextSize = (18 - 9)
wmCancelBtn.AutoButtonColor = false
wmCancelBtn.ZIndex = (66 - 21)
wmCancelBtn.Parent = wmHeaderRow

local wmCancelCorner = Instance.new(_drqeq("MyokHRcHDwI="))
wmCancelCorner.CornerRadius = UDim.new(0, (8 - 3))
wmCancelCorner.Parent = wmCancelBtn

local wmCancelStroke = Instance.new(_drqeq("Myo0BhcGARU="))
wmCancelStroke.Color = BaseColors.border
wmCancelStroke.Thickness = 1
wmCancelStroke.Parent = wmCancelBtn
table.insert(UIRegistry.borders, wmCancelStroke)

wmCancelBtn.MouseEnter:Connect(function()
tweenObject(wmCancelBtn, { BackgroundColor3 = BaseColors.danger, TextColor3 = Color3.fromRGB((379 - 124), (389 - 134), (435 - 180)) })
end)
wmCancelBtn.MouseLeave:Connect(function()
tweenObject(wmCancelBtn, { BackgroundColor3 = BaseColors.bgElement, TextColor3 = BaseColors.textSub })
end)

local wmDivider = Instance.new(_drqeq("IBEGHwA="))
wmDivider.Size = UDim2.new(1, -(51 - 23), 0, 1)
wmDivider.Position = UDim2.new(0, (28 - 10), 0, (42 - 6))
wmDivider.BackgroundColor3 = BaseColors.border
wmDivider.BackgroundTransparency = 0.35
wmDivider.BorderSizePixel = 0
wmDivider.ZIndex = (61 - 18)
wmDivider.Parent = watermarkFrame
table.insert(UIRegistry.borders, wmDivider)

local wmTitleClip = Instance.new(_drqeq("IBEGHwA="))
wmTitleClip.Name = _drqeq("NRcGFQA9AwQfFC4KDxM=")
wmTitleClip.Size = UDim2.new(1, -(155 - 69), 0, (39 - 17))
wmTitleClip.Position = UDim2.new(0, (23 - 5), 0, (68 - 26))
wmTitleClip.BackgroundTransparency = 1
wmTitleClip.ClipsDescendants = true
wmTitleClip.ZIndex = (56 - 13)
wmTitleClip.Parent = watermarkFrame

local wmStageTitle = Instance.new(_drqeq("MgYfBikICBUf"))
wmStageTitle.Size = UDim2.new(1, 0, 1, 0)
wmStageTitle.Position = UDim2.new(0, 0, 0, 0)
wmStageTitle.BackgroundTransparency = 1
wmStageTitle.Text = _drqeq("Jy0mPjwzIz40X0NI")
wmStageTitle.TextColor3 = Color3.fromRGB((313 - 63), (443 - 191), (445 - 190))
wmStageTitle.Font = Enum.Font.GothamBold
wmStageTitle.TextSize = (16 - 1)
wmStageTitle.TextTruncate = Enum.TextTruncate.AtEnd
wmStageTitle.TextXAlignment = Enum.TextXAlignment.Left
wmStageTitle.ZIndex = (80 - 36)
wmStageTitle.Parent = wmTitleClip

local wmPercentLabel = Instance.new(_drqeq("MgYfBikICBUf"))
wmPercentLabel.Name = _drqeq("NgYVEQAHHjwSEwgK")
wmPercentLabel.Size = UDim2.new(0, (76 - 20), 0, (27 - 5))
wmPercentLabel.Position = UDim2.new(1, -(77 - 11), 0, (53 - 11))
wmPercentLabel.BackgroundTransparency = 1
wmPercentLabel.Text = _drqeq("VkY=")
wmPercentLabel.TextColor3 = Themes.Blue.accent
wmPercentLabel.Font = Enum.Font.GothamBold
wmPercentLabel.TextSize = (19 - 6)
wmPercentLabel.TextXAlignment = Enum.TextXAlignment.Right
wmPercentLabel.ZIndex = (64 - 20)
wmPercentLabel.Parent = watermarkFrame

local wmStageSub = Instance.new(_drqeq("MgYfBikICBUf"))
wmStageSub.Size = UDim2.new(1, -(49 - 21), 0, (17 - 2))
wmStageSub.Position = UDim2.new(0, (27 - 9), 0, (96 - 32))
wmStageSub.BackgroundTransparency = 1
wmStageSub.Text = _drqeq("Jw0GHhwTAx4UURgIDxdHQ0VGSkE=")
wmStageSub.TextColor3 = BaseColors.textSub
wmStageSub.Font = Enum.Font.Code
wmStageSub.TextSize = (21 - 10)
wmStageSub.TextTruncate = Enum.TextTruncate.AtEnd
wmStageSub.TextXAlignment = Enum.TextXAlignment.Left
wmStageSub.ZIndex = (65 - 22)
wmStageSub.Parent = watermarkFrame

local wmProgTrack = Instance.new(_drqeq("IBEGHwA="))
wmProgTrack.Name = _drqeq("NhEIFRcMGQMnAwwFDQ==")
wmProgTrack.Size = UDim2.new(1, -(38 - 10), 0, (16 - 8))
wmProgTrack.Position = UDim2.new(0, (27 - 9), 1, -(25 - 9))
wmProgTrack.BackgroundColor3 = BaseColors.bgWindow
wmProgTrack.BorderSizePixel = 0
wmProgTrack.ClipsDescendants = true
wmProgTrack.ZIndex = (60 - 17)
wmProgTrack.Parent = watermarkFrame

local wmProgTrackCorner = Instance.new(_drqeq("MyokHRcHDwI="))
wmProgTrackCorner.CornerRadius = UDim.new(1, 0)
wmProgTrackCorner.Parent = wmProgTrack

local wmProgTrackStroke = Instance.new(_drqeq("Myo0BhcGARU="))
wmProgTrackStroke.Color = BaseColors.border
wmProgTrackStroke.Thickness = 1
wmProgTrackStroke.Parent = wmProgTrack
table.insert(UIRegistry.borders, wmProgTrackStroke)

local wmProgFill = Instance.new(_drqeq("IBEGHwA="))
wmProgFill.Name = _drqeq("NhEIFRcMGQM1GAEK")
wmProgFill.Size = UDim2.new(0, 0, 1, 0)
wmProgFill.BackgroundColor3 = Color3.fromRGB((375 - 120), (466 - 211), (369 - 114))
wmProgFill.BorderSizePixel = 0
wmProgFill.ClipsDescendants = true
wmProgFill.ZIndex = (61 - 17)
wmProgFill.Parent = wmProgTrack

local wmProgFillCorner = Instance.new(_drqeq("MyokHRcHDwI="))
wmProgFillCorner.CornerRadius = UDim.new(1, 0)
wmProgFillCorner.Parent = wmProgFill

local wmProgGradient = Instance.new(_drqeq("MyogAAQNAxUdBQ=="))
wmProgGradient.Color = ColorSequence.new(
Themes.Blue.accent:Lerp(Color3.fromRGB(0, 0, 0), 0.14),
Themes.Blue.accent:Lerp(Color3.fromRGB((473 - 218), (476 - 221), (415 - 160)), 0.28)
)
wmProgGradient.Parent = wmProgFill

local wmProgShimmer = Instance.new(_drqeq("IBEGHwA="))
wmProgShimmer.Name = _drqeq("NhEIFRcMGQMgGQQLCwYV")
wmProgShimmer.Size = UDim2.new(0, (92 - 44), 1, 0)
wmProgShimmer.Position = UDim2.new(-0.3, 0, 0, 0)
wmProgShimmer.BackgroundColor3 = Color3.fromRGB((439 - 184), (503 - 248), (260 - 5))
wmProgShimmer.BackgroundTransparency = 0.62
wmProgShimmer.BorderSizePixel = 0
wmProgShimmer.ZIndex = (51 - 6)
wmProgShimmer.Parent = wmProgFill

local wmShimmerGradient = Instance.new(_drqeq("MyogAAQNAxUdBQ=="))
wmShimmerGradient.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 1),
NumberSequenceKeypoint.new(0.5, 0.2),
NumberSequenceKeypoint.new(1, 1),
})
wmShimmerGradient.Parent = wmProgShimmer

local watermarkState = _drqeq("DgoDFgAH")
local lastWatermarkStageKey = ""
local watermarkHideToken = 0

local function refreshWatermarkTheme(_v70)
if watermarkState == _drqeq("DgoDFgAH") then
return
end
local _v71 = _v70 or getCurrentAccent()
local _v72 = _v71
if watermarkState == _drqeq("FhEIEQAaGRkdFg==") then
_v72 = _v71
elseif watermarkState == _drqeq("AhYXGwsO") then
_v72 = _v71:Lerp(BaseColors.warning, 0.28)
elseif watermarkState == _drqeq("AAoJEwkAEBkdFg==") then
_v72 = _v71:Lerp(BaseColors.success, 0.35)
elseif watermarkState == _drqeq("AgwJFw==") then
_v72 = BaseColors.success
elseif watermarkState == _drqeq("BQIJEQAFBhUX") then
_v72 = BaseColors.danger
end

wmStrokeGradient.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, _v72:Lerp(Color3.fromRGB((499 - 244), (330 - 75), (385 - 130)), 0.22)),
ColorSequenceKeypoint.new(0.55, _v72:Lerp(BaseColors.border, 0.45)),
ColorSequenceKeypoint.new(1, BaseColors.border),
})
wmTopGlowGradient.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, _v72),
ColorSequenceKeypoint.new(0.6, _v72:Lerp(Color3.fromRGB((436 - 181), (344 - 89), (474 - 219)), 0.32)),
ColorSequenceKeypoint.new(1, BaseColors.bgWindow),
})
wmAccentWash.BackgroundColor3 = _v72
wmLeftAccentPill.BackgroundColor3 = _v72
wmPercentLabel.TextColor3 = _v72:Lerp(Color3.fromRGB((264 - 9), (340 - 85), (394 - 139)), 0.2)
wmStageBadge.BackgroundColor3 = _v72:Lerp(BaseColors.bgWindow, 0.78)
wmStageBadgeStroke.Color = _v72
wmStageBadgeLabel.TextColor3 = _v72:Lerp(Color3.fromRGB((409 - 154), (468 - 213), (380 - 125)), 0.65)
wmProgGradient.Color = ColorSequence.new(
_v72:Lerp(Color3.fromRGB(0, 0, 0), 0.14),
_v72:Lerp(Color3.fromRGB((492 - 237), (368 - 113), (509 - 254)), 0.30)
)
end

table.insert(UIRegistry.customThemeCallbacks, refreshWatermarkTheme)

local function showWatermark(_v73, _v74, _v75, _v76, _v77, _v78, _v79)
watermarkHideToken += 1
local _v7a = (watermarkState ~= _v73)
watermarkState = _v73
if not watermarkFrame.Visible then
watermarkFrame.Position = watermarkHiddenPos
watermarkFrame.Visible = true
tweenObject(watermarkFrame, { Position = watermarkShownPos }, TWEEN_WATERMARK)
_v7a = true
end
if _v7a or lastWatermarkStageKey ~= _v74 then
lastWatermarkStageKey = _v74 or ""
wmStageTitle.Position = UDim2.new(0, 0, 0, (30 - 14))
wmStageTitle.TextTransparency = 0.5
wmStageTitle.Text = _v75
tweenObject(wmStageTitle, { Position = UDim2.new(0, 0, 0, 0), TextTransparency = 0 }, TWEEN_STAGE_SWAP)
wmStageBadgeLabel.Text = _v74 or ""
wmStageBadgeLabel.TextTransparency = 0.4
tweenObject(wmStageBadgeLabel, { TextTransparency = 0 }, TWEEN_STAGE_SWAP)
else
wmStageTitle.Text = _v75
wmStageBadgeLabel.Text = _v74 or ""
end
wmStageSub.Text = _v76 or ""
wmPercentLabel.Text = _v78 or string.format(_drqeq("QwdCVw=="), math.floor(math.clamp(_v77 or 0, 0, 1) * (115 - 15)))
wmProgFill.Size = UDim2.new(math.clamp(_v77 or 0, 0, 1), 0, 1, 0)
wmCancelBtn.Visible = _v79 and true or false
local _v7b = _v79 and UDim2.new(1, -(211 - 67), 0.5, -(17 - 8)) or UDim2.new(1, -(138 - 20), 0.5, -(18 - 9))
if wmStageBadge.Position ~= _v7b then
tweenObject(wmStageBadge, { Position = _v7b }, TWEEN_FAST)
end
refreshWatermarkTheme()
end

local function hideWatermarkAfter(_v7c)
watermarkHideToken += 1
local _v7d = watermarkHideToken
task.delay(_v7c or 2.4, function()
if watermarkHideToken ~= _v7d then return end
tweenObject(watermarkFrame, { Position = watermarkHiddenPos }, TWEEN_WATERMARK)
task.delay(0.36, function()
if watermarkHideToken == _v7d then
watermarkFrame.Visible = false
watermarkState = _drqeq("DgoDFgAH")
lastWatermarkStageKey = ""
end
end)
end)
end
local cachedUnitFrame = nil
local cachedUnitHolder = nil
local cachedUnitList = nil
local cachedUnitAmount = nil
local cachedInfoTooltips = nil
local cachedHoverInfo = nil

local cachedAmountPrefix = ""
local cachedAmountSuffix = _drqeq("SQ==") .. tostring(MAX_UNIT_LIMIT)
local cachedFormatInitialized = false

local trackedUnitSet = {}
local trackedUnitCount = 0

local watchedUnitList = nil
local unitListConns = {}
local suppressWatcherDisplaySync = false
local onInventoryCountChanged = nil

local function isInventoryUnit(_v7e)
if not _v7e or not _v7e:IsA(_drqeq("IRYOPQcDDxMH")) or _v7e.Name == _drqeq("MgYKAgkIHhU=") then
return false
end
local _v7f = _v7e:FindFirstChild(_drqeq("MhEIHRUaLAISHAg="))
if _v7f and _v7f:FindFirstChild(_drqeq("MhEIHRUgCR8d")) then
return true
end
return false
end

local function isGuiActuallyVisible(_v7g)
local _v7h = _v7g
while _v7h and _v7h ~= playerGui do
if _v7h:IsA(_drqeq("IRYOPQcDDxMH")) and not _v7h.Visible then
return false
elseif _v7h:IsA(_drqeq("KgIeFxcqBRwfFA4SCRE=")) and not _v7h.Enabled then
return false
end
_v7h = _v7h.Parent
end
return _v7h == playerGui
end

local function getUnitFrame()
if cachedUnitFrame and cachedUnitFrame.Parent then
return cachedUnitFrame
end
local _v7i = playerGui:FindFirstChild(_drqeq("KgwFEBw="))
if not _v7i then
cachedUnitFrame = nil
return nil
end
cachedUnitFrame = _v7i:FindFirstChild(_drqeq("Mw0OBiMbCx0W"))
return cachedUnitFrame
end

local function getUnitHolder()
if cachedUnitHolder and cachedUnitHolder.Parent then
return cachedUnitHolder
end
local _v7j = getUnitFrame()
if not _v7j then
cachedUnitHolder = nil
return nil
end
cachedUnitHolder = _v7j:FindFirstChild(_drqeq("Mw0OBi0GBhQWAw=="))
return cachedUnitHolder
end

local function getUnitList()
if cachedUnitList and cachedUnitList.Parent then
return cachedUnitList
end
local _v7k = getUnitHolder()
if not _v7k then
cachedUnitList = nil
return nil
end
cachedUnitList = _v7k:FindFirstChild(_drqeq("Mw0OBikAGQQ="))
return cachedUnitList
end

local function getUnitAmountObject()
if cachedUnitAmount and cachedUnitAmount.Parent then
return cachedUnitAmount
end
local _v7l = getUnitHolder()
if not _v7l then
cachedUnitAmount = nil
return nil
end
local _v7m = _v7l:FindFirstChild(_drqeq("MgwXMBAdHh8dAg=="))
if not _v7m then
cachedUnitAmount = nil
return nil
end
local _v7n = _v7m:FindFirstChild(_drqeq("Mw0OBikABxkH"))
if not _v7n then
cachedUnitAmount = nil
return nil
end
cachedUnitAmount = _v7n:FindFirstChild(_drqeq("Mw0OBiQEBQUdBQ=="))
cachedFormatInitialized = false
return cachedUnitAmount
end

local function getHoverInfoGui()
if cachedInfoTooltips and cachedInfoTooltips.Parent then
local h = cachedInfoTooltips:FindFirstChild(_drqeq("LgwRFxcgBBYc"))
if h and h:IsA(_drqeq("IRYOPQcDDxMH")) then
cachedHoverInfo = h
return h
end
end
local _v7o = playerGui:FindFirstChild(_drqeq("Lw0BHTEGBRwHGB0V"))
if _v7o then
cachedInfoTooltips = _v7o
local h = _v7o:FindFirstChild(_drqeq("LgwRFxcgBBYc"))
if h and h:IsA(_drqeq("IRYOPQcDDxMH")) then
cachedHoverInfo = h
return h
end
end
if not _v7o then
for _, _v7p in ipairs(playerGui:GetDescendants()) do
if _v7p.Name == _drqeq("Lw0BHTEGBRwHGB0V") and _v7p:IsA(_drqeq("KgIeFxcqBRwfFA4SCRE=")) then
cachedInfoTooltips = _v7p
local h = _v7p:FindFirstChild(_drqeq("LgwRFxcgBBYc"))
if h and h:IsA(_drqeq("IRYOPQcDDxMH")) then
cachedHoverInfo = h
return h
end
end
end
end
cachedHoverInfo = nil
return nil
end

local function waitForHoverInfo(_v7q)
local _v7r = os.clock() + (_v7q or 0)
while os.clock() <= _v7r do
local h = getHoverInfoGui()
if h then return h end
task.wait(0.05)
end
return nil
end

local function cacheUnitAmountFormat(_v7s)
if not _v7s then
return
end
if _v7s:IsA(_drqeq("MgYfBikICBUf")) or _v7s:IsA(_drqeq("MgYfBicGEg==")) or _v7s:IsA(_drqeq("MgYfBiccHgQcHw==")) then
local _v7t = _v7s.Text or ""
local _v7u, _, _v7v = string.match(_v7t, _drqeq("OEtJX0xBTxRYWEVDFUlIVxZDTxRYX0RC"))
if _v7u and _v7v then
cachedAmountPrefix = _v7u
cachedAmountSuffix = _v7v
cachedFormatInitialized = true
return
end
local _v7w, _, _v7x = string.match(_v7t, _drqeq("OEtJX0xBTxRYWEVIT0c="))
if _v7w and _v7x then
cachedAmountPrefix = _v7w
cachedAmountSuffix = _v7x
cachedFormatInitialized = true
return
end
cachedAmountPrefix = ""
cachedAmountSuffix = ""
cachedFormatInitialized = true
end
end

local function applyUnitAmountFast(_v7y)
local _v7z = getUnitAmountObject()
if not _v7z then
return false
end
local _v80 = math.min(_v7y, MAX_UNIT_LIMIT)
if _v7z:IsA(_drqeq("MgYfBikICBUf")) or _v7z:IsA(_drqeq("MgYfBicGEg==")) or _v7z:IsA(_drqeq("MgYfBiccHgQcHw==")) then
if not cachedFormatInitialized then
cacheUnitAmountFormat(_v7z)
end
local _v81 = cachedAmountPrefix .. tostring(_v80) .. cachedAmountSuffix
if _v7z.Text ~= _v81 then
_v7z.Text = _v81
end
elseif _v7z:IsA(_drqeq("Lw0TJAQFHxU=")) or _v7z:IsA(_drqeq("KBYKEAAbPBEfBAg=")) then
if _v7z.Value ~= _v80 then
_v7z.Value = _v80
end
elseif _v7z:IsA(_drqeq("NRcVGwsOPBEfBAg=")) then
local _v82 = tostring(_v80)
if _v7z.Value ~= _v82 then
_v7z.Value = _v82
end
end
return true
end

local HOVER_SIGNAL_NAMES = {
_drqeq("KwwSAQAsBAQWAw=="),
_drqeq("KwwSAQAlDxEFFA=="),
_drqeq("KwwSAQAkBQYWFQ=="),
_drqeq("Lw0XBxErDxcSHw=="),
_drqeq("Lw0XBxEsBBQWFQ=="),
_drqeq("Lw0XBxEqAhEdFggC"),
}

local originalHoverTargetsCache = {}
local discoveredGameSlotTables = {}
local hasScannedGameTables = false

local scriptOwnedTables = {
[Config] = true,
[BaseColors] = true,
[Themes] = true,
[UIRegistry] = true,
[selectedSlotMap] = true,
[dupeSlotRegistry] = true,
[trackedUnitSet] = true,
[cloneToRootOriginal] = true,
[towerInfoSnapshots] = true,
[originalHoverTargetsCache] = true,
[discoveredGameSlotTables] = true,
[runtimeConnections] = true,
[unitListConns] = true,
}

local selectedUnits = {}
scriptOwnedTables[selectedUnits] = true

local function resolveRootOriginal(_v83)
local _v84 = _v83
local _v85 = 0
while _v84 and cloneToRootOriginal[_v84] and _v85 < (18 - 2) do
local _v86 = cloneToRootOriginal[_v84]
if _v86 == _v84 then
break
end
_v84 = _v86
_v85 += 1
end
return _v84
end

local function injectCloneIntoGameTables(_v87, _v88)
if not _v87 or not _v88 then
return
end
if hasScannedGameTables then
for _, _v89 in ipairs(discoveredGameSlotTables) do
local _v8a, _v8b = pcall(rawget, _v89, _v88)
if _v8a and _v8b ~= nil then
local _v8c = (table.isfrozen and table.isfrozen(_v89)) or false
if not _v8c then
pcall(rawset, _v89, _v87, _v8b)
end
end
end
return
end
if type(getgc) ~= _drqeq("ABYJEREABR4=") then
hasScannedGameTables = true
return
end
hasScannedGameTables = true
local _v8d, _v8e = pcall(getgc, true)
if not _v8d or type(_v8e) ~= _drqeq("EgIFHgA=") then
return
end
for _v8f = 1, #_v8e do
local _v8g = _v8e[_v8f]
if type(_v8g) == _drqeq("EgIFHgA=") and not scriptOwnedTables[_v8g] and _v8g ~= sharedEnv and _v8g ~= _G then
local _v8a, _v8b = pcall(rawget, _v8g, _v88)
if _v8a and _v8b ~= nil then
local _v8h = type(_v8b)
if _v8h == _drqeq("EgIFHgA=") or _v8h == _drqeq("FRcVGwsO") or _v8h == _drqeq("CBYKEAAb") or _v8h == _drqeq("BAwIHgAIBA==") then
local _v8c = (table.isfrozen and table.isfrozen(_v8g)) or false
if not _v8c then
table.insert(discoveredGameSlotTables, _v8g)
pcall(rawset, _v8g, _v87, _v8b)
end
end
end
end
end
end

local function getActiveGameConnections(_v8i)
if type(getconnections) ~= _drqeq("ABYJEREABR4=") then
return nil
end
local _v8j, _v8k = pcall(getconnections, _v8i)
if not _v8j or type(_v8k) ~= _drqeq("EgIFHgA=") then
return nil
end
local active = {}
for _, _v8l in ipairs(_v8k) do
local _v8m = true
pcall(function()
if _v8l.Enabled == false then
_v8m = false
end
end)
if _v8m then
local _v8n = nil
pcall(function()
_v8n = _v8l.Function
end)
table.insert(active, { conn = _v8l, fn = _v8n })
end
end
return active
end

local function invokeGuiSignalDirect(_v8o, ...)
if not _v8o then
return false
end
local _v8p = false
if type(getconnections) == _drqeq("ABYJEREABR4=") then
local _v8q = getActiveGameConnections(_v8o)
if _v8q and #_v8q > 0 then
for _, _v8r in ipairs(_v8q) do
local _v8s = false
if type(_v8r.fn) == _drqeq("ABYJEREABR4=") then
local _v8t = pcall(_v8r.fn, ...)
if _v8t then
_v8s = true
end
end
if not _v8s and _v8r.conn and _v8r.conn.Fire then
local _v8t = pcall(_v8r.conn.Fire, _v8r.conn, ...)
if _v8t then
_v8s = true
end
end
if _v8s then
_v8p = true
end
end
end
end
if not _v8p and type(firesignal) == _drqeq("ABYJEREABR4=") then
local _v8t = pcall(firesignal, _v8o, ...)
if _v8t then
_v8p = true
end
end
return _v8p
end

local function getHoverTargetsForOriginal(_v8u)
if not _v8u or not _v8u.Parent then
return nil
end
local _v8v = originalHoverTargetsCache[_v8u]
if _v8v then
return _v8v
end
local _v8w = {
MouseEnter = {},
MouseLeave = {},
MouseMoved = {},
InputBegan = {},
InputEnded = {},
InputChanged = {},
}
local _v8x = { _v8u }
for _, _v8y in ipairs(_v8u:GetDescendants()) do
if _v8y:IsA(_drqeq("IRYOPQcDDxMH")) then
table.insert(_v8x, _v8y)
end
end
local _v8z = 0
if type(getconnections) == _drqeq("ABYJEREABR4=") then
for _, _v90 in ipairs(_v8x) do
for _, _v91 in ipairs(HOVER_SIGNAL_NAMES) do
local _v92, _v93 = pcall(function()
return _v90[_v91]
end)
if _v92 and _v93 then
local active = getActiveGameConnections(_v93)
if active and #active > 0 then
table.insert(_v8w[_v91], _v93)
_v8z += 1
end
end
end
end
else
for _, _v90 in ipairs(_v8x) do
if _v90 == _v8u or _v90.Name == _drqeq("MhEIHRUaLAISHAg=") or _v90:IsA(_drqeq("IRYOMBAdHh8d")) then
for _, _v91 in ipairs(HOVER_SIGNAL_NAMES) do
local _v92, _v93 = pcall(function()
return _v90[_v91]
end)
if _v92 and _v93 then
table.insert(_v8w[_v91], _v93)
_v8z += 1
end
end
end
end
end
if _v8z > 0 then
originalHoverTargetsCache[_v8u] = _v8w
end
return _v8w, _v8z
end

local function fireSignalList(_v94, ...)
if not _v94 or #_v94 == 0 then
return false
end
local _v95 = false
for _, _v96 in ipairs(_v94) do
if invokeGuiSignalDirect(_v96, ...) then
_v95 = true
end
end
return _v95
end

local mirrorHolder = Instance.new(_drqeq("IBEGHwA="))
mirrorHolder.Name = _drqeq("KAYfHRcIIh8FFB8vCAUIPwwbGB8BOQIKAgYV")
mirrorHolder.Size = UDim2.new(1, 0, 1, 0)
mirrorHolder.BackgroundTransparency = 1
mirrorHolder.BorderSizePixel = 0
mirrorHolder.ZIndex = (98 - 38)
mirrorHolder.Parent = screenGui

local activeMirrorGui = nil
local activeHoveredRoot = nil
local fallbackCardGui = nil

local function positionHoverInfoNearCursor(_v97, _v98, _v99)
if not _v97 or not _v97.Parent then
return
end
local _v9a = workspace.CurrentCamera
local _v9b = _v9a and _v9a.ViewportSize or Vector2.new((1453 - 173), (1053 - 333))
local _v9c = _v97.AbsoluteSize
local _v9d = (_v9c.X > (20 - 10)) and _v9c.X or (366 - 146)
local h = (_v9c.Y > (15 - 5)) and _v9c.Y or (128 - 8)
local _v9e = _v98 + (24 - 6)
local _v9f = _v99 + (26 - 12)
if _v9e + _v9d > _v9b.X - (18 - 8) then
_v9e = _v98 - _v9d - (23 - 9)
end
if _v9f + h > _v9b.Y - (16 - 6) then
_v9f = _v9b.Y - h - (17 - 7)
end
_v9e = math.max((16 - 8), _v9e)
_v9f = math.max((14 - 6), _v9f)
local _v9g = _v97.AnchorPoint
local _v9h = _v9e + (_v9d * _v9g.X)
local _v9i = _v9f + (h * _v9g.Y)
_v97.Position = UDim2.fromOffset(math.floor(_v9h), math.floor(_v9i))
end

local function hashHoverInfoContent(_v9j)
if not _v9j then
return nil
end
local _v9k = {}
local _v9l = false
for _, _v9m in ipairs(_v9j:GetDescendants()) do
if _v9m:IsA(_drqeq("MgYfBikICBUf")) or _v9m:IsA(_drqeq("MgYfBicGEg==")) or _v9m:IsA(_drqeq("MgYfBiccHgQcHw==")) then
local _v9n = _v9m.Text or ""
if #_v9n > 0 then
_v9l = true
end
table.insert(_v9k, _v9n)
elseif _v9m:IsA(_drqeq("Lw4GFQAlCxIWHQ==")) or _v9m:IsA(_drqeq("Lw4GFQArHwQHHgM=")) then
local _v9o = _v9m.Image or ""
if #_v9o > 0 then
_v9l = true
end
table.insert(_v9k, tostring(_v9o))
end
end
if not _v9l then
return nil
end
return table.concat(_v9k, _drqeq("Gg=="))
end

local lastSnapshotHashByOriginal = {}

local function captureHoverInfoSnapshot(_v9p, _v9q)
if not _v9p or not _v9q or not _v9q.Visible then
return
end
local _v9r = hashHoverInfoContent(_v9q)
if not _v9r or _v9r == "" then
return
end
if lastSnapshotHashByOriginal[_v9p] == _v9r then
return
end
local _v9s, _v9t = pcall(function()
return _v9q:Clone()
end)
if not _v9s or not _v9t then
return
end
for _, _v9u in ipairs(_v9t:GetDescendants()) do
if _v9u:IsA(_drqeq("JAIUFzYKGBkDBQ==")) then
_v9u:Destroy()
elseif _v9u:IsA(_drqeq("IRYOPQcDDxMH")) then
_v9u.Active = false
if _v9u:IsA(_drqeq("IRYOMBAdHh8d")) then
_v9u.Active = false
end
end
end
_v9t.Name = _drqeq("LgwRFxcgBBYcIgMHFhAPHRE=")
_v9t.Active = false
_v9t.Visible = true
local _v9v = towerInfoSnapshots[_v9p]
if _v9v and _v9v ~= _v9t then
pcall(function()
_v9v:Destroy()
end)
end
towerInfoSnapshots[_v9p] = _v9t
lastSnapshotHashByOriginal[_v9p] = _v9r
end

local function hideMirrorHoverInfo()
if activeMirrorGui then
if activeMirrorGui == fallbackCardGui then
activeMirrorGui.Visible = false
else
activeMirrorGui.Visible = false
activeMirrorGui.Parent = nil
end
activeMirrorGui = nil
end
end

local function buildFallbackCard()
if fallbackCardGui and fallbackCardGui.Parent then
return fallbackCardGui
end
local _v9w = Instance.new(_drqeq("IBEGHwA="))
_v9w.Name = _drqeq("KAYfHRcILBEfHQ8HBQgkExcN")
_v9w.Size = UDim2.new(0, (464 - 224), 0, 0)
_v9w.AutomaticSize = Enum.AutomaticSize.Y
_v9w.BackgroundColor3 = BaseColors.bgWindow
_v9w.BackgroundTransparency = 0.05
_v9w.BorderSizePixel = 0
_v9w.ZIndex = (67 - 2)
_v9w.Parent = mirrorHolder

local _v9x = Instance.new(_drqeq("MyokHRcHDwI="))
_v9x.CornerRadius = UDim.new(0, (15 - 7))
_v9x.Parent = _v9w

local _v9y = Instance.new(_drqeq("Myo0BhcGARU="))
_v9y.Name = _drqeq("JQIVFjYdGB8YFA==")
_v9y.Color = getCurrentAccent()
_v9y.Thickness = 1.5
_v9y.Parent = _v9w

local _v9z = Instance.new(_drqeq("Myo3EwENAx4U"))
_v9z.PaddingTop = UDim.new(0, (12 - 2))
_v9z.PaddingBottom = UDim.new(0, (15 - 5))
_v9z.PaddingLeft = UDim.new(0, (16 - 4))
_v9z.PaddingRight = UDim.new(0, (16 - 4))
_v9z.Parent = _v9w

local _va0 = Instance.new(_drqeq("MyorGxYdJhEKHhgS"))
_va0.SortOrder = Enum.SortOrder.LayoutOrder
_va0.Padding = UDim.new(0, (9 - 3))
_va0.Parent = _v9w

local _va1 = Instance.new(_drqeq("IBEGHwA="))
_va1.Name = _drqeq("LgYGFgAbOB8E")
_va1.LayoutOrder = 1
_va1.Size = UDim2.new(1, 0, 0, (52 - 24))
_va1.BackgroundTransparency = 1
_va1.Parent = _v9w

local _va2 = Instance.new(_drqeq("Lw4GFQAlCxIWHQ=="))
_va2.Name = _drqeq("LwAIHA==")
_va2.Size = UDim2.new(0, (29 - 1), 0, (53 - 25))
_va2.BackgroundTransparency = 1
_va2.ScaleType = Enum.ScaleType.Fit
_va2.Parent = _va1

local _va3 = Instance.new(_drqeq("MgYfBikICBUf"))
_va3.Name = _drqeq("MgoTHgA=")
_va3.Size = UDim2.new(1, -(42 - 8), 1, 0)
_va3.Position = UDim2.new(0, (59 - 25), 0, 0)
_va3.BackgroundTransparency = 1
_va3.TextColor3 = Color3.fromRGB((458 - 212), (390 - 142), (353 - 98))
_va3.Font = Enum.Font.GothamBold
_va3.TextSize = (26 - 12)
_va3.TextTruncate = Enum.TextTruncate.AtEnd
_va3.TextXAlignment = Enum.TextXAlignment.Left
_va3.Parent = _va1

local _va4 = Instance.new(_drqeq("MgYfBikICBUf"))
_va4.Name = _drqeq("JAwDCw==")
_va4.LayoutOrder = (4 - 2)
_va4.Size = UDim2.new(1, 0, 0, 0)
_va4.AutomaticSize = Enum.AutomaticSize.Y
_va4.BackgroundTransparency = 1
_va4.TextColor3 = BaseColors.textSub
_va4.Font = Enum.Font.Code
_va4.TextSize = (20 - 9)
_va4.TextWrapped = true
_va4.TextXAlignment = Enum.TextXAlignment.Left
_va4.Parent = _v9w

fallbackCardGui = _v9w
return _v9w
end

local function updateFallbackCard(_va5)
local _va6 = buildFallbackCard()
local _va7 = _va6:FindFirstChild(_drqeq("LgYGFgAbOB8E"))
local _va8 = _va7 and _va7:FindFirstChild(_drqeq("MgoTHgA="))
local _va9 = _va7 and _va7:FindFirstChild(_drqeq("LwAIHA=="))
local _vaa = _va6:FindFirstChild(_drqeq("JAwDCw=="))
local _vab = _va6:FindFirstChild(_drqeq("JQIVFjYdGB8YFA=="))

if _vab then
_vab.Color = getCurrentAccent()
end
if _va8 then
_va8.Text = tostring(_va5.Name)
end

local _vac = _va5:FindFirstChild(_drqeq("MhEIHRUaLAISHAg="))
if _va9 and _vac then
local _vad = _vac:FindFirstChild(_drqeq("MhEIHRUgCR8d"))
if _vad and (_vad:IsA(_drqeq("Lw4GFQAlCxIWHQ==")) or _vad:IsA(_drqeq("Lw4GFQArHwQHHgM="))) and _vad.Image ~= "" then
_va9.Image = _vad.Image
_va9.Visible = true
if _va8 then
_va8.Position = UDim2.new(0, (42 - 8), 0, 0)
_va8.Size = UDim2.new(1, -(67 - 33), 1, 0)
end
else
_va9.Visible = false
if _va8 then
_va8.Position = UDim2.new(0, 0, 0, 0)
_va8.Size = UDim2.new(1, 0, 1, 0)
end
end
end

if _vaa then
local _vae = {}
local _vaf, _vag = pcall(function()
return _va5:GetAttributes()
end)
if _vaf and type(_vag) == _drqeq("EgIFHgA=") then
for _vah, _vai in pairs(_vag) do
local _vaj = tostring(_vai)
if #_vaj > 0 and #_vaj < (133 - 53) then
table.insert(_vae, tostring(_vah) .. _drqeq("XEM=") .. _vaj)
end
end
end
local _vak = {}
for _, _val in ipairs(_va5:GetDescendants()) do
if _val:IsA(_drqeq("MgYfBikICBUf")) and _val.Visible and _val.Text ~= "" then
local _vam = string.gsub(_val.Text, _drqeq("OEYUWE1HR1lWAkdC"), _drqeq("Q1I="))
if #_vam > 0 and #_vam < (150 - 70) and not _vak[_vam] then
_vak[_vam] = true
table.insert(_vae, _vam)
if #_vae >= (11 - 1) then
break
end
end
end
end
if #_vae > 0 then
_vaa.Text = table.concat(_vae, _drqeq("bA=="))
else
_vaa.Text = _drqeq("Mw0OBkUgLkpT") .. tostring(_va5.Name) .. _drqeq("bDgvHRMMGFAHGQhGCREOFQwHCxxTBAMPEkMIHAYMShYcA00AEw8LUhYdCwQALA==")
end
end

_va6.Parent = mirrorHolder
_va6.Visible = true
return _va6
end

local function showSnapshotOrFallback(_van, _vao, _vap)
local _vaq = towerInfoSnapshots[_van]
if _vaq then
hideMirrorHoverInfo()
_vaq.Parent = mirrorHolder
_vaq.Visible = true
activeMirrorGui = _vaq
positionHoverInfoNearCursor(_vaq, _vao, _vap)
return
end
local _var = updateFallbackCard(_van)
activeMirrorGui = _var
positionHoverInfoNearCursor(_var, _vao, _vap)
end

local primingActive = false

local function primeAllOriginalsSnapshots()
if primingActive then
return
end
primingActive = true
local _vas = getUnitList()
if not _vas then
primingActive = false
return
end
for _, _vat in ipairs(_vas:GetChildren()) do
if isInventoryUnit(_vat) and not cloneToRootOriginal[_vat] and not towerInfoSnapshots[_vat] then
local _vau = getHoverTargetsForOriginal(_vat)
if _vau and (#_vau.MouseEnter > 0 or #_vau.MouseMoved > 0) then
local _vav = UserInputService:GetMouseLocation()
local _vaw = GuiService:GetGuiInset()
local _vax = _vav.X - _vaw.X
local _vay = _vav.Y - _vaw.Y
fireSignalList(_vau.MouseEnter, _vax, _vay)
fireSignalList(_vau.MouseMoved, _vax, _vay)
local _vaz = getHoverInfoGui()
if _vaz then
local _vb0 = os.clock()
while os.clock() - _vb0 < 0.15 do
if _vaz.Visible then
captureHoverInfoSnapshot(_vat, _vaz)
break
end
task.wait(0.02)
end
end
fireSignalList(_vau.MouseLeave, _vax, _vay)
task.wait(0.02)
end
end
end
primingActive = false
end

local activeHoveredClone = nil
local activeHoveredOriginal = nil
local activeHoveredTargets = nil
local activeHoverMode = _drqeq("CAwJFw==")
local lastOriginalUnderMouse = nil
local lastOriginalHoverStart = 0
local lastNativePos = nil
local nativeGameControlsPosition = false
local pendingSnapshotCapture = nil

local function endCloneHover(_vb1, _vb2, _vb3)
local _vb4 = activeHoveredOriginal
local _vb5 = activeHoveredTargets
local _vb6 = activeHoverMode
activeHoveredClone = nil
activeHoveredOriginal = nil
activeHoveredTargets = nil
activeHoveredRoot = nil
activeHoverMode = _drqeq("CAwJFw==")
lastNativePos = nil
nativeGameControlsPosition = false
pendingSnapshotCapture = nil
hideMirrorHoverInfo()
if _vb4 and _vb4.Parent and _vb5 and not _vb3 then
if _vb1 == nil or _vb2 == nil then
local _vb7 = UserInputService:GetMouseLocation()
local _vb8 = GuiService:GetGuiInset()
_vb1 = _vb7.X - _vb8.X
_vb2 = _vb7.Y - _vb8.Y
end
fireSignalList(_vb5.MouseLeave, _vb1, _vb2)
fireSignalList(_vb5.InputEnded, {
UserInputType = Enum.UserInputType.MouseMovement,
UserInputState = Enum.UserInputState.End,
Position = Vector3.new(_vb1, _vb2, 0),
})
end
if _vb6 == _drqeq("CAITGxMM") and not _vb3 then
local _vb9 = getHoverInfoGui()
if _vb9 then
_vb9.Visible = false
end
end
end

local function beginCloneHover(_vba, _vbb, _vbc, _vbd)
if not _vba or not _vba.Parent or not _vbb or not _vbb.Parent then
return
end
if activeHoveredClone ~= nil then
endCloneHover(_vbc, _vbd, false)
end
activeHoveredClone = _vba
activeHoveredOriginal = _vbb
activeHoveredRoot = _vbb
lastNativePos = nil
nativeGameControlsPosition = false

local _vbe = getHoverInfoGui()
local _vbf = getHoverTargetsForOriginal(_vbb)
activeHoveredTargets = _vbf

if _vbf then
fireSignalList(_vbf.MouseEnter, _vbc, _vbd)
fireSignalList(_vbf.MouseMoved, _vbc, _vbd)
fireSignalList(_vbf.InputBegan, {
UserInputType = Enum.UserInputType.MouseMovement,
UserInputState = Enum.UserInputState.Begin,
Position = Vector3.new(_vbc, _vbd, 0),
})
end

if _vbe and _vbe.Visible then
activeHoverMode = _drqeq("CAITGxMM")
lastNativePos = _vbe.Position
local _vbg = _vbe.AbsolutePosition
local _vbh = (Vector2.new(_vbg.X, _vbg.Y) - Vector2.new(_vbc, _vbd)).Magnitude
if _vbh > (573 - 153) then
positionHoverInfoNearCursor(_vbe, _vbc, _vbd)
lastNativePos = _vbe.Position
end
pendingSnapshotCapture = { original = _vbb, at = os.clock() + 0.06 }
else
activeHoverMode = _drqeq("CwoVAAob")
showSnapshotOrFallback(_vbb, _vbc, _vbd)
pendingSnapshotCapture = { original = _vbb, at = os.clock() + 0.10 }

local _vbi = _vbb
task.spawn(function()
for _vbk = 1, (32 - 12) do
task.wait(0.05)
if activeHoveredRoot ~= _vbi then
return
end
local h = getHoverInfoGui()
if h and h.Visible and hashHoverInfoContent(h) then
task.wait(0.05)
captureHoverInfoSnapshot(_vbi, h)
if activeHoveredRoot == _vbi then
hideMirrorHoverInfo()
activeHoverMode = _drqeq("CAITGxMM")
lastNativePos = h.Position
nativeGameControlsPosition = false
positionHoverInfoNearCursor(h, _vbc, _vbd)
end
return
end
end
end)
end
end

local function getUnitUnderCursor(_vbl, _vbm)
local _vbn = getUnitList()
if not _vbn or not isGuiActuallyVisible(_vbn) then
return nil, false
end
local _vbo = _vbn.AbsolutePosition
local _vbp = _vbn.AbsoluteSize
if _vbl < _vbo.X or _vbl > (_vbo.X + _vbp.X) or _vbm < _vbo.Y or _vbm > (_vbo.Y + _vbp.Y) then
return nil, true
end
local _vbq, _vbr = pcall(function()
return playerGui:GetGuiObjectsAtPosition(_vbl, _vbm)
end)
if not _vbq or type(_vbr) ~= _drqeq("EgIFHgA=") then
return nil, true
end
for _, _vbs in ipairs(_vbr) do
if _vbs:IsDescendantOf(screenGui) then
if not _vbs:IsDescendantOf(mirrorHolder) and _vbs ~= mirrorHolder then
return nil, true
end
else
local _vbt = _vbs
while _vbt and _vbt ~= playerGui do
if _vbt.Parent == _vbn and isInventoryUnit(_vbt) then
return _vbt, true
end
_vbt = _vbt.Parent
end
end
end
return nil, true
end

trackRuntimeConn(RunService.RenderStepped:Connect(function()
local _vbu = UserInputService:GetMouseLocation()
local _vbv = GuiService:GetGuiInset()
local _vbw = _vbu.X - _vbv.X
local _vbx = _vbu.Y - _vbv.Y

if pendingSnapshotCapture and os.clock() >= pendingSnapshotCapture.at then
local _vby = pendingSnapshotCapture.original
pendingSnapshotCapture = nil
if activeHoveredRoot == _vby then
local h = getHoverInfoGui()
if h and h.Visible then
captureHoverInfoSnapshot(_vby, h)
end
end
end

local _vbz, _vc0 = getUnitUnderCursor(_vbw, _vbx)
if not _vc0 or not _vbz then
lastOriginalUnderMouse = nil
if activeHoveredClone ~= nil then
endCloneHover(_vbw, _vbx, false)
end
return
end

local _vc1 = cloneToRootOriginal[_vbz]
if _vc1 then
lastOriginalUnderMouse = nil
local _vc2 = resolveRootOriginal(_vc1)
if not _vc2 or not _vc2.Parent then
if activeHoveredClone ~= nil then
endCloneHover(_vbw, _vbx, false)
end
return
end
if activeHoveredClone ~= _vbz or activeHoveredRoot ~= _vc2 then
beginCloneHover(_vbz, _vc2, _vbw, _vbx)
return
end

if activeHoverMode == _drqeq("CAITGxMM") then
local _vc3 = getHoverInfoGui()
if _vc3 then
if lastNativePos ~= nil and _vc3.Position ~= lastNativePos then
nativeGameControlsPosition = true
end
if not _vc3.Visible then
_vc3.Visible = true
end
if not nativeGameControlsPosition then
positionHoverInfoNearCursor(_vc3, _vbw, _vbx)
end
lastNativePos = _vc3.Position
else
activeHoverMode = _drqeq("CwoVAAob")
showSnapshotOrFallback(_vc2, _vbw, _vbx)
end
elseif activeHoverMode == _drqeq("CwoVAAob") then
local _vc3 = getHoverInfoGui()
if _vc3 and _vc3.Visible and hashHoverInfoContent(_vc3) then
hideMirrorHoverInfo()
activeHoverMode = _drqeq("CAITGxMM")
lastNativePos = _vc3.Position
nativeGameControlsPosition = true
local _vc4 = _vc2
task.delay(0.05, function()
if activeHoveredRoot == _vc4 and _vc3.Visible then
captureHoverInfoSnapshot(_vc4, _vc3)
end
end)
else
if activeMirrorGui and activeMirrorGui.Parent and activeMirrorGui.Visible then
positionHoverInfoNearCursor(activeMirrorGui, _vbw, _vbx)
else
showSnapshotOrFallback(_vc2, _vbw, _vbx)
end
end
end
else
if activeHoveredClone ~= nil then
endCloneHover(_vbw, _vbx, true)
end
if lastOriginalUnderMouse ~= _vbz then
lastOriginalUnderMouse = _vbz
lastOriginalHoverStart = os.clock()
else
local _vc3 = getHoverInfoGui()
if _vc3 and _vc3.Visible and (os.clock() - lastOriginalHoverStart) >= 0.04 then
if not towerInfoSnapshots[_vbz] then
captureHoverInfoSnapshot(_vbz, _vc3)
end
end
end
end
end))

local function disconnectUnitListWatcher()
for _, _vc5 in ipairs(unitListConns) do
if _vc5 then
_vc5:Disconnect()
end
end
table.clear(unitListConns)
watchedUnitList = nil
end

local function recountUnitsFast()
local _vc6 = getUnitList()
table.clear(trackedUnitSet)
trackedUnitCount = 0
if not _vc6 then
return 0, false
end
for _, _vc7 in ipairs(_vc6:GetChildren()) do
if isInventoryUnit(_vc7) then
trackedUnitSet[_vc7] = true
trackedUnitCount += 1
local _vc8 = cloneToRootOriginal[_vc7]
if _vc8 and _vc8.Parent == _vc6 then
injectCloneIntoGameTables(_vc7, resolveRootOriginal(_vc8))
end
end
end
applyUnitAmountFast(trackedUnitCount)
return trackedUnitCount, true
end

local function ensureUnitListWatched()
local _vc9 = getUnitList()
if not _vc9 then
if watchedUnitList then
disconnectUnitListWatcher()
end
return nil
end
if watchedUnitList == _vc9 then
return _vc9
end
disconnectUnitListWatcher()
watchedUnitList = _vc9
recountUnitsFast()

table.insert(unitListConns, _vc9.ChildAdded:Connect(function(_vcc)
if isInventoryUnit(_vcc) then
if trackedUnitCount >= MAX_UNIT_LIMIT then
task.defer(function()
if _vcc and _vcc.Parent == _vc9 then
_vcc:Destroy()
end
end)
return
end
if not trackedUnitSet[_vcc] then
trackedUnitSet[_vcc] = true
trackedUnitCount += 1
if not suppressWatcherDisplaySync then
applyUnitAmountFast(trackedUnitCount)
if onInventoryCountChanged then
onInventoryCountChanged(trackedUnitCount)
end
end
end
end
end))

table.insert(unitListConns, _vc9.ChildRemoved:Connect(function(_vcd)
if trackedUnitSet[_vcd] then
trackedUnitSet[_vcd] = nil
trackedUnitCount = math.max(0, trackedUnitCount - 1)
selectedSlotMap[_vcd] = nil
originalHoverTargetsCache[_vcd] = nil
if activeHoveredClone == _vcd then
endCloneHover(nil, nil, false)
end
cloneToRootOriginal[_vcd] = nil
if not suppressWatcherDisplaySync then
applyUnitAmountFast(trackedUnitCount)
if onInventoryCountChanged then
onInventoryCountChanged(trackedUnitCount)
end
end
end
end))

local _vca = getUnitAmountObject()
if _vca and (_vca:IsA(_drqeq("MgYfBikICBUf")) or _vca:IsA(_drqeq("MgYfBicGEg==")) or _vca:IsA(_drqeq("MgYfBiccHgQcHw=="))) then
table.insert(unitListConns, _vca:GetPropertyChangedSignal(_drqeq("MgYfBg==")):Connect(function()
if not suppressWatcherDisplaySync and trackedUnitCount > 0 then
local _vce = cachedAmountPrefix .. tostring(math.min(trackedUnitCount, MAX_UNIT_LIMIT)) .. cachedAmountSuffix
if cachedFormatInitialized and _vca.Text ~= _vce then
cacheUnitAmountFormat(_vca)
applyUnitAmountFast(trackedUnitCount)
end
end
end))
end

return _vc9
end

local function getFastUnitCount()
local _vcf = ensureUnitListWatched()
if not _vcf then
return 0, false
end
return trackedUnitCount, true
end

local function getInventoryUnitsSorted()
local _vcg = ensureUnitListWatched()
if not _vcg then
return {}, nil
end
local _vch = {}
local _vci = {}
local _vcj = {}
for _vck in pairs(trackedUnitSet) do
if _vck and _vck.Parent == _vcg then
table.insert(_vci, _vck)
if _vck.Visible then
table.insert(_vch, _vck)
end
_vcj[_vck] = tonumber(_vck.Name)
else
trackedUnitSet[_vck] = nil
end
end
local _vcl = (#_vch > 0) and _vch or _vci
table.sort(_vcl, function(_vco, _vcp)
if _vco.LayoutOrder ~= _vcp.LayoutOrder then
return _vco.LayoutOrder < _vcp.LayoutOrder
end
local _vcq = _vcj[_vco]
local _vcr = _vcj[_vcp]
if _vcq and _vcr and _vcq ~= _vcr then
return _vcq < _vcr
end
return _vco.Name < _vcp.Name
end)
return _vcl, _vcg
end

local function renderTroopIcon(_vcs, _vct)
if not _vcs then
return
end
if _vcs:IsA(_drqeq("Lw4GFQAlCxIWHQ==")) or _vcs:IsA(_drqeq("Lw4GFQArHwQHHgM=")) then
local _vcu = Instance.new(_drqeq("Lw4GFQAlCxIWHQ=="))
_vcu.Name = _drqeq("LwAIHDMAGQUSHQ==")
_vcu.Size = UDim2.new(1, -(20 - 10), 1, -(19 - 9))
_vcu.Position = UDim2.new(0, (10 - 5), 0, (10 - 5))
_vcu.BackgroundTransparency = 1
_vcu.BorderSizePixel = 0
_vcu.Image = _vcs.Image
_vcu.ImageColor3 = _vcs.ImageColor3
_vcu.ImageTransparency = _vcs.ImageTransparency
_vcu.ImageRectOffset = _vcs.ImageRectOffset
_vcu.ImageRectSize = _vcs.ImageRectSize
_vcu.ScaleType = Enum.ScaleType.Fit
_vcu.ZIndex = (4 - 2)
_vcu.Parent = _vct
local _vcv = Instance.new(_drqeq("MyokHRcHDwI="))
_vcv.CornerRadius = UDim.new(0, (6 - 1))
_vcv.Parent = _vcu
elseif _vcs:IsA(_drqeq("MAoCBRUGGAQ1AwwLAw==")) then
local _vcw, _vcx = pcall(function()
return _vcs:Clone()
end)
if _vcw and _vcx then
for _, _vcy in ipairs(_vcx:GetDescendants()) do
if _vcy:IsA(_drqeq("JAIUFzYKGBkDBQ==")) then
_vcy:Destroy()
end
end
_vcx.Name = _drqeq("LwAIHDMAGQUSHQ==")
_vcx.Size = UDim2.new(1, -(10 - 2), 1, -(15 - 7))
_vcx.Position = UDim2.new(0, (8 - 4), 0, (6 - 2))
_vcx.AnchorPoint = Vector2.new(0, 0)
_vcx.BackgroundTransparency = 1
_vcx.BorderSizePixel = 0
_vcx.Visible = true
_vcx.Active = false
_vcx.ZIndex = (4 - 2)
_vcx.Parent = _vct
local _vcz = _vcx:FindFirstChildOfClass(_drqeq("JQIKFxcI"))
if _vcz then
_vcx.CurrentCamera = _vcz
elseif _vcs.CurrentCamera then
_vcx.CurrentCamera = _vcs.CurrentCamera
end
end
elseif _vcs:IsA(_drqeq("IRYOPQcDDxMH")) then
local _vcw, _vd0 = pcall(function()
return _vcs:Clone()
end)
if _vcw and _vd0 then
for _, _vcy in ipairs(_vd0:GetDescendants()) do
if _vcy:IsA(_drqeq("JAIUFzYKGBkDBQ==")) then
_vcy:Destroy()
end
end
_vd0.Name = _drqeq("LwAIHDMAGQUSHQ==")
_vd0.Size = UDim2.new(1, -(11 - 1), 1, -(14 - 4))
_vd0.Position = UDim2.new(0, (10 - 5), 0, (9 - 4))
_vd0.AnchorPoint = Vector2.new(0, 0)
_vd0.BackgroundTransparency = 1
_vd0.Visible = true
_vd0.Active = false
_vd0.ZIndex = (4 - 2)
_vd0.Parent = _vct
end
end
end

local isDuping = false
local cancelDupeRequested = false
local isHoveringExecBtn = false
local isPressingExecBtn = false

local dupeMenuFrame = Instance.new(_drqeq("IBEGHwA="))
dupeMenuFrame.Name = _drqeq("IhYXFygMBAU1AwwLAw==")
dupeMenuFrame.Size = UDim2.new(0, (866 - 356), 0, (645 - 109))
dupeMenuFrame.Position = UDim2.new(0.5, -(478 - 223), 0.5, -(328 - 60))
dupeMenuFrame.BackgroundColor3 = BaseColors.bgWindow
dupeMenuFrame.BorderSizePixel = 0
dupeMenuFrame.Active = true
dupeMenuFrame.ClipsDescendants = true
dupeMenuFrame.Visible = false
dupeMenuFrame.Parent = screenGui
table.insert(UIRegistry.windowBg, dupeMenuFrame)

local dupeMenuCorner = Instance.new(_drqeq("MyokHRcHDwI="))
dupeMenuCorner.CornerRadius = UDim.new(0, (14 - 6))
dupeMenuCorner.Parent = dupeMenuFrame

local dupeMenuStroke = Instance.new(_drqeq("Myo0BhcGARU="))
dupeMenuStroke.Color = BaseColors.border
dupeMenuStroke.Thickness = 1.5
dupeMenuStroke.Parent = dupeMenuFrame
table.insert(UIRegistry.borders, dupeMenuStroke)

local dupeHeaderBar = Instance.new(_drqeq("IBEGHwA="))
dupeHeaderBar.Name = _drqeq("IhYXFy0MCxQWAy8HFA==")
dupeHeaderBar.Size = UDim2.new(1, 0, 0, (64 - 26))
dupeHeaderBar.BackgroundColor3 = BaseColors.bgSidebar
dupeHeaderBar.BorderSizePixel = 0
dupeHeaderBar.Parent = dupeMenuFrame
table.insert(UIRegistry.sidebarBg, dupeHeaderBar)

local dupeHeaderLine = Instance.new(_drqeq("IBEGHwA="))
dupeHeaderLine.Name = _drqeq("IhYXFy0MCxQWAyEPCAY=")
dupeHeaderLine.Size = UDim2.new(1, 0, 0, (4 - 2))
dupeHeaderLine.Position = UDim2.new(0, 0, 1, -(3 - 1))
dupeHeaderLine.BackgroundColor3 = Themes.Blue.accent
dupeHeaderLine.BorderSizePixel = 0
dupeHeaderLine.Parent = dupeHeaderBar
table.insert(UIRegistry.accentBg, dupeHeaderLine)

local dupeLogoContainer = Instance.new(_drqeq("IBEGHwA="))
dupeLogoContainer.Size = UDim2.new(1, -(97 - 37), 1, -(4 - 2))
dupeLogoContainer.Position = UDim2.new(0, (27 - 13), 0, 0)
dupeLogoContainer.BackgroundTransparency = 1
dupeLogoContainer.Parent = dupeHeaderBar

local dupeLogoList = Instance.new(_drqeq("MyorGxYdJhEKHhgS"))
dupeLogoList.FillDirection = Enum.FillDirection.Horizontal
dupeLogoList.HorizontalAlignment = Enum.HorizontalAlignment.Left
dupeLogoList.VerticalAlignment = Enum.VerticalAlignment.Center
dupeLogoList.SortOrder = Enum.SortOrder.LayoutOrder
dupeLogoList.Padding = UDim.new(0, (4 - 1))
dupeLogoList.Parent = dupeLogoContainer

local dupeLogoMain = Instance.new(_drqeq("MgYfBikICBUf"))
dupeLogoMain.LayoutOrder = 1
dupeLogoMain.Size = UDim2.new(0, 0, 1, 0)
dupeLogoMain.AutomaticSize = Enum.AutomaticSize.X
dupeLogoMain.BackgroundTransparency = 1
dupeLogoMain.Text = _drqeq("KCY/PTco")
dupeLogoMain.TextColor3 = Color3.fromRGB((433 - 188), (289 - 42), (261 - 9))
dupeLogoMain.Font = Enum.Font.GothamBold
dupeLogoMain.TextSize = (27 - 13)
dupeLogoMain.TextXAlignment = Enum.TextXAlignment.Left
dupeLogoMain.Parent = dupeLogoContainer

local dupeLogoExt = Instance.new(_drqeq("MgYfBikICBUf"))
dupeLogoExt.LayoutOrder = (4 - 2)
dupeLogoExt.Size = UDim2.new(0, 0, 1, 0)
dupeLogoExt.AutomaticSize = Enum.AutomaticSize.X
dupeLogoExt.BackgroundTransparency = 1
dupeLogoExt.Text = _drqeq("SCAk")
dupeLogoExt.TextColor3 = Themes.Blue.accent
dupeLogoExt.Font = Enum.Font.GothamBold
dupeLogoExt.TextSize = (25 - 11)
dupeLogoExt.TextXAlignment = Enum.TextXAlignment.Left
dupeLogoExt.Parent = dupeLogoContainer
table.insert(UIRegistry.accentText, dupeLogoExt)

local dupeLogoSub = Instance.new(_drqeq("MgYfBikICBUf"))
dupeLogoSub.LayoutOrder = (5 - 2)
dupeLogoSub.Size = UDim2.new(0, 0, 1, 0)
dupeLogoSub.AutomaticSize = Enum.AutomaticSize.X
dupeLogoSub.BackgroundTransparency = 1
dupeLogoSub.Text = _drqeq("IjY3N0UkLz4m")
dupeLogoSub.TextColor3 = BaseColors.textSub
dupeLogoSub.Font = Enum.Font.Code
dupeLogoSub.TextSize = (23 - 11)
dupeLogoSub.TextXAlignment = Enum.TextXAlignment.Left
dupeLogoSub.Parent = dupeLogoContainer

local dupeVersionBadge = Instance.new(_drqeq("IBEGHwA="))
dupeVersionBadge.LayoutOrder = (5 - 1)
dupeVersionBadge.Size = UDim2.new(0, (63 - 25), 0, (22 - 4))
dupeVersionBadge.BackgroundColor3 = BaseColors.bgElement
dupeVersionBadge.BorderSizePixel = 0
dupeVersionBadge.Parent = dupeLogoContainer
table.insert(UIRegistry.elementBg, dupeVersionBadge)

local versionBadgeCorner = Instance.new(_drqeq("MyokHRcHDwI="))
versionBadgeCorner.CornerRadius = UDim.new(1, 0)
versionBadgeCorner.Parent = dupeVersionBadge

local versionBadgeStroke = Instance.new(_drqeq("Myo0BhcGARU="))
versionBadgeStroke.Color = Themes.Blue.accent
versionBadgeStroke.Thickness = 1
versionBadgeStroke.Parent = dupeVersionBadge
table.insert(UIRegistry.accentStroke, versionBadgeStroke)

local versionBadgeText = Instance.new(_drqeq("MgYfBikICBUf"))
versionBadgeText.Size = UDim2.new(1, 0, 1, 0)
versionBadgeText.BackgroundTransparency = 1
versionBadgeText.Text = _drqeq("EFJJQktZREE=")
versionBadgeText.TextColor3 = Themes.Blue.accent
versionBadgeText.Font = Enum.Font.GothamBold
versionBadgeText.TextSize = (15 - 5)
versionBadgeText.Parent = dupeVersionBadge
table.insert(UIRegistry.accentText, versionBadgeText)

local dupeCloseBtn = Instance.new(_drqeq("MgYfBiccHgQcHw=="))
dupeCloseBtn.Name = _drqeq("JQ8IAQArHh4=")
dupeCloseBtn.Size = UDim2.new(0, (50 - 24), 0, (41 - 17))
dupeCloseBtn.Position = UDim2.new(1, -(67 - 31), 0, (12 - 6))
dupeCloseBtn.BackgroundColor3 = BaseColors.bgElement
dupeCloseBtn.BorderSizePixel = 0
dupeCloseBtn.Text = _drqeq("Pg==")
dupeCloseBtn.TextColor3 = Color3.fromRGB((326 - 106), (445 - 220), (462 - 227))
dupeCloseBtn.Font = Enum.Font.GothamBold
dupeCloseBtn.TextSize = (20 - 9)
dupeCloseBtn.AutoButtonColor = false
dupeCloseBtn.Parent = dupeHeaderBar
table.insert(UIRegistry.elementBg, dupeCloseBtn)

local dupeCloseCorner = Instance.new(_drqeq("MyokHRcHDwI="))
dupeCloseCorner.CornerRadius = UDim.new(0, (10 - 5))
dupeCloseCorner.Parent = dupeCloseBtn

local dupeCloseStroke = Instance.new(_drqeq("Myo0BhcGARU="))
dupeCloseStroke.Color = BaseColors.border
dupeCloseStroke.Thickness = 1
dupeCloseStroke.Parent = dupeCloseBtn
table.insert(UIRegistry.borders, dupeCloseStroke)

dupeCloseBtn.MouseEnter:Connect(function()
tweenObject(dupeCloseBtn, { BackgroundColor3 = BaseColors.danger, TextColor3 = Color3.fromRGB((296 - 41), (386 - 131), (411 - 156)) })
end)
dupeCloseBtn.MouseLeave:Connect(function()
tweenObject(dupeCloseBtn, { BackgroundColor3 = BaseColors.bgElement, TextColor3 = Color3.fromRGB((423 - 203), (381 - 156), (247 - 12)) })
end)

makeDraggable(dupeHeaderBar, dupeMenuFrame)
local dupeUtilityBar = Instance.new(_drqeq("IBEGHwA="))
dupeUtilityBar.Name = _drqeq("MxcOHgwdEzISAw==")
dupeUtilityBar.Size = UDim2.new(1, -(32 - 16), 0, (60 - 18))
dupeUtilityBar.Position = UDim2.new(0, (10 - 2), 0, (71 - 25))
dupeUtilityBar.BackgroundColor3 = BaseColors.bgGroup
dupeUtilityBar.BorderSizePixel = 0
dupeUtilityBar.ClipsDescendants = true
dupeUtilityBar.Parent = dupeMenuFrame
table.insert(UIRegistry.groupBg, dupeUtilityBar)

local dupeUtilityCorner = Instance.new(_drqeq("MyokHRcHDwI="))
dupeUtilityCorner.CornerRadius = UDim.new(0, (7 - 1))
dupeUtilityCorner.Parent = dupeUtilityBar

local dupeUtilityStroke = Instance.new(_drqeq("Myo0BhcGARU="))
dupeUtilityStroke.Color = BaseColors.border
dupeUtilityStroke.Thickness = 1
dupeUtilityStroke.Parent = dupeUtilityBar
table.insert(UIRegistry.borders, dupeUtilityStroke)

local dupeStatsLabel = Instance.new(_drqeq("MgYfBikICBUf"))
dupeStatsLabel.Size = UDim2.new(1, -(297 - 91), 0, (45 - 17))
dupeStatsLabel.Position = UDim2.new(0, (19 - 7), 0, (7 - 3))
dupeStatsLabel.BackgroundTransparency = 1
dupeStatsLabel.Text = _drqeq("NQYLFwYdDxRJUV1GRkMbUkVJJhkeGBlcRlNHXUVYWkBD")
dupeStatsLabel.TextColor3 = Color3.fromRGB((208 - 3), (235 - 23), (437 - 211))
dupeStatsLabel.Font = Enum.Font.Code
dupeStatsLabel.TextSize = (20 - 9)
dupeStatsLabel.TextTruncate = Enum.TextTruncate.AtEnd
dupeStatsLabel.TextXAlignment = Enum.TextXAlignment.Left
dupeStatsLabel.Parent = dupeUtilityBar

local function createUtilityMiniBtn(_vd1, _vd2, _vd3, _vd4)
local _vd5 = Instance.new(_drqeq("MgYfBiccHgQcHw=="))
_vd5.Name = _vd1
_vd5.Size = UDim2.new(0, _vd4, 0, (24 - 2))
_vd5.Position = UDim2.new(1, _vd3, 0, (9 - 2))
_vd5.BackgroundColor3 = BaseColors.bgElement
_vd5.BorderSizePixel = 0
_vd5.Text = _vd2
_vd5.TextColor3 = Color3.fromRGB((337 - 127), (304 - 88), (330 - 102))
_vd5.Font = Enum.Font.GothamBold
_vd5.TextSize = (13 - 3)
_vd5.AutoButtonColor = false
_vd5.Parent = dupeUtilityBar
table.insert(UIRegistry.elementBg, _vd5)
local _vd6 = Instance.new(_drqeq("MyokHRcHDwI="))
_vd6.CornerRadius = UDim.new(0, (6 - 2))
_vd6.Parent = _vd5
local _vd7 = Instance.new(_drqeq("Myo0BhcGARU="))
_vd7.Color = BaseColors.border
_vd7.Thickness = 1
_vd7.Parent = _vd5
table.insert(UIRegistry.borders, _vd7)
_vd5.MouseEnter:Connect(function()
tweenObject(_vd5, { BackgroundColor3 = BaseColors.bgHover, TextColor3 = Color3.fromRGB((432 - 177), (410 - 155), (334 - 79)) })
end)
_vd5.MouseLeave:Connect(function()
tweenObject(_vd5, { BackgroundColor3 = BaseColors.bgElement, TextColor3 = Color3.fromRGB((218 - 8), (330 - 114), (336 - 108)) })
end)
return _vd5
end

local dupeSelectAllBtn = createUtilityMiniBtn(_drqeq("NQYLFwYdKxwfMxkI"), _drqeq("Jy8r"), -(324 - 138), (69 - 25))
local dupeClearBtn     = createUtilityMiniBtn(_drqeq("JQ8CExcrHh4="), _drqeq("JS8iMzc="), -(238 - 102), (88 - 30))
local dupeRefreshBtn   = createUtilityMiniBtn(_drqeq("NAYBAAAaAjIHHw=="), _drqeq("NCYhICA6Ig=="), -(111 - 39), (121 - 57))

local capTrack = Instance.new(_drqeq("IBEGHwA="))
capTrack.Name = _drqeq("JQIXEwYAHgknAwwFDQ==")
capTrack.Size = UDim2.new(1, 0, 0, (8 - 4))
capTrack.Position = UDim2.new(0, 0, 1, -(6 - 2))
capTrack.BackgroundColor3 = BaseColors.bgWindow
capTrack.BorderSizePixel = 0
capTrack.Parent = dupeUtilityBar
table.insert(UIRegistry.windowBg, capTrack)

local capFill = Instance.new(_drqeq("IBEGHwA="))
capFill.Name = _drqeq("JQIXEwYAHgk1GAEK")
capFill.Size = UDim2.new(0, 0, 1, 0)
capFill.BackgroundColor3 = Themes.Blue.accent
capFill.BorderSizePixel = 0
capFill.Parent = capTrack

local unitListContainer = Instance.new(_drqeq("IBEGHwA="))
unitListContainer.Name = _drqeq("Mw0OBikAGQQwHgMSBwoJFxc=")
unitListContainer.Size = UDim2.new(1, -(17 - 1), 1, -(294 - 18))
unitListContainer.Position = UDim2.new(0, (14 - 6), 0, (117 - 21))
unitListContainer.BackgroundColor3 = BaseColors.bgSidebar
unitListContainer.BorderSizePixel = 0
unitListContainer.ClipsDescendants = true
unitListContainer.Parent = dupeMenuFrame
table.insert(UIRegistry.sidebarBg, unitListContainer)

local unitListCorner = Instance.new(_drqeq("MyokHRcHDwI="))
unitListCorner.CornerRadius = UDim.new(0, (11 - 5))
unitListCorner.Parent = unitListContainer

local unitListStroke = Instance.new(_drqeq("Myo0BhcGARU="))
unitListStroke.Color = BaseColors.border
unitListStroke.Thickness = 1
unitListStroke.Parent = unitListContainer
table.insert(UIRegistry.borders, unitListStroke)

local unitScroll = Instance.new(_drqeq("NQAVHQkFAx4UNx8HCwY="))
unitScroll.Name = _drqeq("Mw0OBjYKGB8fHQ==")
unitScroll.Size = UDim2.new(1, 0, 1, 0)
unitScroll.BackgroundTransparency = 1
unitScroll.BorderSizePixel = 0
unitScroll.ScrollBarThickness = (6 - 3)
unitScroll.ScrollBarImageColor3 = Color3.fromRGB((101 - 11), (199 - 99), (194 - 74))
unitScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
unitScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
unitScroll.Parent = unitListContainer

local unitGrid = Instance.new(_drqeq("MyogAAwNJhEKHhgS"))
unitGrid.CellSize = UDim2.new(0, (91 - 23), 0, (107 - 39))
unitGrid.CellPadding = UDim2.new(0, (12 - 4), 0, (9 - 1))
unitGrid.SortOrder = Enum.SortOrder.LayoutOrder
unitGrid.HorizontalAlignment = Enum.HorizontalAlignment.Left
unitGrid.Parent = unitScroll

local unitScrollPad = Instance.new(_drqeq("Myo3EwENAx4U"))
unitScrollPad.PaddingTop = UDim.new(0, (11 - 1))
unitScrollPad.PaddingBottom = UDim.new(0, (20 - 10))
unitScrollPad.PaddingLeft = UDim.new(0, (11 - 1))
unitScrollPad.PaddingRight = UDim.new(0, (11 - 1))
unitScrollPad.Parent = unitScroll

local emptyUnitsLabel = Instance.new(_drqeq("MgYfBikICBUf"))
emptyUnitsLabel.Name = _drqeq("Iw4XBhwlCxIWHQ==")
emptyUnitsLabel.Size = UDim2.new(1, -(26 - 2), 1, -(31 - 7))
emptyUnitsLabel.Position = UDim2.new(0, (20 - 8), 0, (23 - 11))
emptyUnitsLabel.BackgroundTransparency = 1
emptyUnitsLabel.Text = _drqeq("KAxHBwsAHgNTFwITCAdHGwtJOhwSCAgUIRYOXCkGCBIKXzgIDxchAAQED14mHwQSLgwLFgAbRCUdGBkqDxAT")
emptyUnitsLabel.TextColor3 = Color3.fromRGB((224 - 94), (159 - 21), (265 - 113))
emptyUnitsLabel.Font = Enum.Font.Code
emptyUnitsLabel.TextSize = (20 - 8)
emptyUnitsLabel.TextWrapped = true
emptyUnitsLabel.Visible = false
emptyUnitsLabel.Parent = unitListContainer

local dupeBottomPanel = Instance.new(_drqeq("IBEGHwA="))
dupeBottomPanel.Name = _drqeq("JAwTBgoEKR8dBR8JCicCEQ4=")
dupeBottomPanel.Size = UDim2.new(1, -(24 - 8), 0, (296 - 130))
dupeBottomPanel.Position = UDim2.new(0, (11 - 3), 1, -(263 - 89))
dupeBottomPanel.BackgroundColor3 = BaseColors.bgGroup
dupeBottomPanel.BorderSizePixel = 0
dupeBottomPanel.ClipsDescendants = true
dupeBottomPanel.Parent = dupeMenuFrame
table.insert(UIRegistry.groupBg, dupeBottomPanel)

local dupeBottomCorner = Instance.new(_drqeq("MyokHRcHDwI="))
dupeBottomCorner.CornerRadius = UDim.new(0, (14 - 6))
dupeBottomCorner.Parent = dupeBottomPanel

local dupeBottomStroke = Instance.new(_drqeq("Myo0BhcGARU="))
dupeBottomStroke.Color = BaseColors.border
dupeBottomStroke.Thickness = 1
dupeBottomStroke.Parent = dupeBottomPanel
table.insert(UIRegistry.borders, dupeBottomStroke)

local dupeBottomTopAccent = Instance.new(_drqeq("IBEGHwA="))
dupeBottomTopAccent.Size = UDim2.new(1, 0, 0, (4 - 2))
dupeBottomTopAccent.Position = UDim2.new(0, 0, 0, 0)
dupeBottomTopAccent.BackgroundColor3 = Themes.Blue.accent
dupeBottomTopAccent.BorderSizePixel = 0
dupeBottomTopAccent.Parent = dupeBottomPanel
table.insert(UIRegistry.accentBg, dupeBottomTopAccent)

local qtyHeaderRow = Instance.new(_drqeq("IBEGHwA="))
qtyHeaderRow.Name = _drqeq("NxceOgAIDhUBIwIR")
qtyHeaderRow.Size = UDim2.new(1, -(38 - 14), 0, (48 - 20))
qtyHeaderRow.Position = UDim2.new(0, (15 - 3), 0, (14 - 4))
qtyHeaderRow.BackgroundTransparency = 1
qtyHeaderRow.Parent = dupeBottomPanel
local qtyTitleLabel = Instance.new(_drqeq("MgYfBikICBUf"))
qtyTitleLabel.Size = UDim2.new(0, (193 - 43), 0, (28 - 12))
qtyTitleLabel.Position = UDim2.new(0, 0, 0, 1)
qtyTitleLabel.BackgroundTransparency = 1
qtyTitleLabel.Text = _drqeq("IjY3N0U4PzE9JSQyPw==")
qtyTitleLabel.TextColor3 = BaseColors.textMain
qtyTitleLabel.Font = Enum.Font.GothamBold
qtyTitleLabel.TextSize = (19 - 8)
qtyTitleLabel.TextXAlignment = Enum.TextXAlignment.Left
qtyTitleLabel.Parent = qtyHeaderRow

local qtySubLabel = Instance.new(_drqeq("MgYfBikICBUf"))
qtySubLabel.Size = UDim2.new(0, (278 - 18), 0, (14 - 2))
qtySubLabel.Position = UDim2.new(0, 0, 0, (22 - 6))
qtySubLabel.BackgroundTransparency = 1
qtySubLabel.Text = _drqeq("IhYXF0UZDwJTAggKAwATFwFJHx4aBU1GKwIfUlRZWkA=")
qtySubLabel.TextColor3 = BaseColors.textSub
qtySubLabel.Font = Enum.Font.Code
qtySubLabel.TextSize = (16 - 6)
qtySubLabel.TextXAlignment = Enum.TextXAlignment.Left
qtySubLabel.Parent = qtyHeaderRow

local amountPill = Instance.new(_drqeq("IBEGHwA="))
amountPill.Name = _drqeq("Jw4IBwsdOhkfHQ==")
amountPill.Size = UDim2.new(0, (140 - 44), 0, (39 - 11))
amountPill.Position = UDim2.new(1, -(189 - 93), 0, 0)
amountPill.BackgroundColor3 = BaseColors.bgWindow
amountPill.BorderSizePixel = 0
amountPill.Parent = qtyHeaderRow
table.insert(UIRegistry.windowBg, amountPill)

local amountPillCorner = Instance.new(_drqeq("MyokHRcHDwI="))
amountPillCorner.CornerRadius = UDim.new(0, (8 - 2))
amountPillCorner.Parent = amountPill

local amountPillStroke = Instance.new(_drqeq("Myo0BhcGARU="))
amountPillStroke.Color = BaseColors.border
amountPillStroke.Thickness = 1.2
amountPillStroke.Parent = amountPill

local amountPrefixLbl = Instance.new(_drqeq("MgYfBikICBUf"))
amountPrefixLbl.Size = UDim2.new(0, (32 - 8), 1, 0)
amountPrefixLbl.Position = UDim2.new(0, (3 - 1), 0, 0)
amountPrefixLbl.BackgroundTransparency = 1
amountPrefixLbl.Text = _drqeq("Hg==")
amountPrefixLbl.TextColor3 = Themes.Blue.accent
amountPrefixLbl.Font = Enum.Font.GothamBold
amountPrefixLbl.TextSize = (24 - 11)
amountPrefixLbl.Parent = amountPill
table.insert(UIRegistry.accentText, amountPrefixLbl)

local amountBox = Instance.new(_drqeq("MgYfBicGEg=="))
amountBox.Name = _drqeq("Jw4IBwsdIx4DBBk=")
amountBox.Size = UDim2.new(1, -(40 - 10), 1, 0)
amountBox.Position = UDim2.new(0, (46 - 22), 0, 0)
amountBox.BackgroundTransparency = 1
amountBox.BorderSizePixel = 0
amountBox.Text = tostring(Config.dupeAmount)
amountBox.PlaceholderText = _drqeq("Vw==")
amountBox.PlaceholderColor3 = Color3.fromRGB((181 - 86), (129 - 27), (156 - 38))
amountBox.TextColor3 = BaseColors.textMain
amountBox.Font = Enum.Font.GothamBold
amountBox.TextSize = (15 - 2)
amountBox.TextXAlignment = Enum.TextXAlignment.Center
amountBox.ClearTextOnFocus = false
amountBox.Parent = amountPill

local isAmountFocused = false
amountBox.Focused:Connect(function()
isAmountFocused = true
tweenObject(amountPillStroke, { Color = getCurrentAccent(), Thickness = 1.6 })
end)

local sliderHitArea = Instance.new(_drqeq("IBEGHwA="))
sliderHitArea.Name = _drqeq("KwwDFxcHOwQKIgEPAgYV")
sliderHitArea.Size = UDim2.new(1, -(30 - 6), 0, (44 - 20))
sliderHitArea.Position = UDim2.new(0, (17 - 5), 0, (73 - 29))
sliderHitArea.BackgroundTransparency = 1
sliderHitArea.Active = true
sliderHitArea.Parent = dupeBottomPanel

local sliderTrack = Instance.new(_drqeq("IBEGHwA="))
sliderTrack.Name = _drqeq("MhEGEQ4=")
sliderTrack.Size = UDim2.new(1, 0, 0, (10 - 3))
sliderTrack.Position = UDim2.new(0, 0, 0.5, -(4 - 1))
sliderTrack.BackgroundColor3 = BaseColors.bgWindow
sliderTrack.BorderSizePixel = 0
sliderTrack.Parent = sliderHitArea
table.insert(UIRegistry.windowBg, sliderTrack)

local sliderTrackCorner = Instance.new(_drqeq("MyokHRcHDwI="))
sliderTrackCorner.CornerRadius = UDim.new(1, 0)
sliderTrackCorner.Parent = sliderTrack

local sliderTrackStroke = Instance.new(_drqeq("Myo0BhcGARU="))
sliderTrackStroke.Color = BaseColors.border
sliderTrackStroke.Thickness = 1
sliderTrackStroke.Parent = sliderTrack
table.insert(UIRegistry.borders, sliderTrackStroke)

local sliderFill = Instance.new(_drqeq("IBEGHwA="))
sliderFill.Name = _drqeq("IAoLHg==")
sliderFill.Size = UDim2.new(0, 0, 1, 0)
sliderFill.BackgroundColor3 = Color3.fromRGB((316 - 61), (480 - 225), (467 - 212))
sliderFill.BorderSizePixel = 0
sliderFill.Parent = sliderTrack

local sliderFillCorner = Instance.new(_drqeq("MyokHRcHDwI="))
sliderFillCorner.CornerRadius = UDim.new(1, 0)
sliderFillCorner.Parent = sliderFill

local sliderFillGradient = Instance.new(_drqeq("MyogAAQNAxUdBQ=="))
sliderFillGradient.Color = ColorSequence.new(
Themes.Blue.accent:Lerp(Color3.fromRGB(0, 0, 0), 0.18),
Themes.Blue.accent:Lerp(Color3.fromRGB((411 - 156), (271 - 16), (363 - 108)), 0.2)
)
sliderFillGradient.Parent = sliderFill

local sliderKnob = Instance.new(_drqeq("IBEGHwA="))
sliderKnob.Name = _drqeq("LQ0IEA==")
sliderKnob.Size = UDim2.new(0, (19 - 3), 0, (32 - 16))
sliderKnob.AnchorPoint = Vector2.new(0.5, 0.5)
sliderKnob.Position = UDim2.new(0, 0, 0.5, 0)
sliderKnob.BackgroundColor3 = Color3.fromRGB((414 - 166), (484 - 234), (305 - 50))
sliderKnob.BorderSizePixel = 0
sliderKnob.ZIndex = (4 - 1)
sliderKnob.Parent = sliderTrack

local sliderKnobCorner = Instance.new(_drqeq("MyokHRcHDwI="))
sliderKnobCorner.CornerRadius = UDim.new(1, 0)
sliderKnobCorner.Parent = sliderKnob

local sliderKnobStroke = Instance.new(_drqeq("Myo0BhcGARU="))
sliderKnobStroke.Color = Themes.Blue.accent
sliderKnobStroke.Thickness = 2.5
sliderKnobStroke.Parent = sliderKnob
table.insert(UIRegistry.accentStroke, sliderKnobStroke)

local sliderKnobCore = Instance.new(_drqeq("IBEGHwA="))
sliderKnobCore.Size = UDim2.new(0, (12 - 6), 0, (11 - 5))
sliderKnobCore.AnchorPoint = Vector2.new(0.5, 0.5)
sliderKnobCore.Position = UDim2.new(0.5, 0, 0.5, 0)
sliderKnobCore.BackgroundColor3 = Themes.Blue.accent
sliderKnobCore.BorderSizePixel = 0
sliderKnobCore.ZIndex = (8 - 4)
sliderKnobCore.Parent = sliderKnob
table.insert(UIRegistry.accentBg, sliderKnobCore)

local sliderKnobCoreCorner = Instance.new(_drqeq("MyokHRcHDwI="))
sliderKnobCoreCorner.CornerRadius = UDim.new(1, 0)
sliderKnobCoreCorner.Parent = sliderKnobCore

local presetRow = Instance.new(_drqeq("IBEGHwA="))
presetRow.Name = _drqeq("NhECAQAdKRgaAR40CRQ=")
presetRow.Size = UDim2.new(1, -(39 - 15), 0, (48 - 22))
presetRow.Position = UDim2.new(0, (18 - 6), 0, (91 - 17))
presetRow.BackgroundTransparency = 1
presetRow.Parent = dupeBottomPanel

local presetLayout = Instance.new(_drqeq("MyorGxYdJhEKHhgS"))
presetLayout.FillDirection = Enum.FillDirection.Horizontal
presetLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
presetLayout.VerticalAlignment = Enum.VerticalAlignment.Center
presetLayout.SortOrder = Enum.SortOrder.LayoutOrder
presetLayout.Padding = UDim.new(0, (8 - 2))
presetLayout.Parent = presetRow

local presetConfigs = {
{ id = _drqeq("Vw=="),   label = _drqeq("HlI="),   val = 1 },
{ id = _drqeq("Uw=="),   label = _drqeq("HlY="),   val = (9 - 4) },
{ id = _drqeq("V1M="),  label = _drqeq("HlJX"),  val = (11 - 1) },
{ id = _drqeq("VFY="),  label = _drqeq("HlFS"),  val = (36 - 11) },
{ id = _drqeq("U1M="),  label = _drqeq("HlZX"),  val = (74 - 24) },
{ id = _drqeq("V1NX"), label = _drqeq("HlJXQg=="), val = (131 - 31) },
{ id = _drqeq("KyI/"), label = _drqeq("KyI/"),  val = _drqeq("KyI/") },
}

local presetChips = {}
local chipCount = #presetConfigs
local chipPaddingTotal = (chipCount - 1) * (8 - 2)

for idx, pCfg in ipairs(presetConfigs) do
local chip = Instance.new(_drqeq("MgYfBiccHgQcHw=="))
chip.Name = _drqeq("JQsOAjo=") .. pCfg.id
chip.LayoutOrder = idx
chip.Size = UDim2.new(1 / chipCount, -(chipPaddingTotal / chipCount), 1, 0)
chip.BackgroundColor3 = BaseColors.bgElement
chip.BorderSizePixel = 0
chip.Text = pCfg.label
chip.TextColor3 = BaseColors.textSub
chip.Font = Enum.Font.GothamBold
chip.TextSize = (15 - 4)
chip.AutoButtonColor = false
chip.ClipsDescendants = true
chip.Parent = presetRow

local chipCorner = Instance.new(_drqeq("MyokHRcHDwI="))
chipCorner.CornerRadius = UDim.new(0, (6 - 1))
chipCorner.Parent = chip

local chipStroke = Instance.new(_drqeq("Myo0BhcGARU="))
chipStroke.Color = BaseColors.border
chipStroke.Thickness = 1
chipStroke.Parent = chip

local chipTint = Instance.new(_drqeq("IBEGHwA="))
chipTint.Name = _drqeq("JwATGxMMPhkdBQ==")
chipTint.Size = UDim2.new(1, 0, 1, 0)
chipTint.BackgroundColor3 = Themes.Blue.accent
chipTint.BackgroundTransparency = 0.84
chipTint.BorderSizePixel = 0
chipTint.Visible = false
chipTint.ZIndex = 0
chipTint.Parent = chip

local record = {
btn = chip,
stroke = chipStroke,
tint = chipTint,
val = pCfg.val,
hovered = false,
}
table.insert(presetChips, record)

chip.MouseEnter:Connect(function()
record.hovered = true
if Config.dupeAmount ~= pCfg.val then
tweenObject(chip, { BackgroundColor3 = BaseColors.bgHover, TextColor3 = BaseColors.textMain })
end
end)
chip.MouseLeave:Connect(function()
record.hovered = false
if Config.dupeAmount ~= pCfg.val then
tweenObject(chip, { BackgroundColor3 = BaseColors.bgElement, TextColor3 = BaseColors.textSub })
end
end)
end

local dupeExecHolder = Instance.new(_drqeq("IBEGHwA="))
dupeExecHolder.Name = _drqeq("IhYXFyARDxMGBQguCQ8DFxc=")
dupeExecHolder.Size = UDim2.new(1, -(43 - 19), 0, (55 - 11))
dupeExecHolder.Position = UDim2.new(0, (20 - 8), 0, (129 - 19))
dupeExecHolder.BackgroundTransparency = 1
dupeExecHolder.Parent = dupeBottomPanel

local dupeExecuteBtn = Instance.new(_drqeq("MgYfBiccHgQcHw=="))
dupeExecuteBtn.Name = _drqeq("IhYXFyARDxMGBQgkEg0=")
dupeExecuteBtn.Size = UDim2.new(1, 0, 1, 0)
dupeExecuteBtn.AnchorPoint = Vector2.new(0.5, 0.5)
dupeExecuteBtn.Position = UDim2.new(0.5, 0, 0.5, 0)
dupeExecuteBtn.BackgroundColor3 = Color3.fromRGB((262 - 7), (495 - 240), (456 - 201))
dupeExecuteBtn.BorderSizePixel = 0
dupeExecuteBtn.Text = ""
dupeExecuteBtn.AutoButtonColor = false
dupeExecuteBtn.ClipsDescendants = true
dupeExecuteBtn.Parent = dupeExecHolder

local dupeExecCorner = Instance.new(_drqeq("MyokHRcHDwI="))
dupeExecCorner.CornerRadius = UDim.new(0, (9 - 1))
dupeExecCorner.Parent = dupeExecuteBtn

local dupeExecStroke = Instance.new(_drqeq("Myo0BhcGARU="))
dupeExecStroke.Color = Themes.Blue.accent
dupeExecStroke.Thickness = 1.4
dupeExecStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
dupeExecStroke.Parent = dupeExecuteBtn

local dupeExecGradient = Instance.new(_drqeq("MyogAAQNAxUdBQ=="))
dupeExecGradient.Rotation = (174 - 84)
dupeExecGradient.Color = ColorSequence.new(
Themes.Blue.accent:Lerp(Color3.fromRGB((455 - 200), (441 - 186), (358 - 103)), 0.12),
Themes.Blue.accent:Lerp(Color3.fromRGB(0, 0, 0), 0.25)
)
dupeExecGradient.Parent = dupeExecuteBtn

local dupeExecShine = Instance.new(_drqeq("IBEGHwA="))
dupeExecShine.Name = _drqeq("MgwXIRUMCQUfEB8=")
dupeExecShine.Size = UDim2.new(1, -(27 - 11), 0, 1)
dupeExecShine.Position = UDim2.new(0, (11 - 3), 0, 1)
dupeExecShine.BackgroundColor3 = Color3.fromRGB((498 - 243), (434 - 179), (412 - 157))
dupeExecShine.BackgroundTransparency = 0.72
dupeExecShine.BorderSizePixel = 0
dupeExecShine.ZIndex = (5 - 2)
dupeExecShine.Parent = dupeExecuteBtn

local dupeExecProgress = Instance.new(_drqeq("IBEGHwA="))
dupeExecProgress.Name = _drqeq("NhEIFRcMGQM1GAEK")
dupeExecProgress.Size = UDim2.new(0, 0, 1, 0)
dupeExecProgress.Position = UDim2.new(0, 0, 0, 0)
dupeExecProgress.BackgroundColor3 = Color3.fromRGB((262 - 7), (404 - 149), (477 - 222))
dupeExecProgress.BackgroundTransparency = 0.82
dupeExecProgress.BorderSizePixel = 0
dupeExecProgress.Visible = false
dupeExecProgress.ZIndex = (4 - 2)
dupeExecProgress.Parent = dupeExecuteBtn

local dupeIconHolder = Instance.new(_drqeq("IBEGHwA="))
dupeIconHolder.Name = _drqeq("IhYXFywKBR4=")
dupeIconHolder.Size = UDim2.new(0, (27 - 5), 0, (33 - 11))
dupeIconHolder.Position = UDim2.new(0, (24 - 10), 0.5, -(16 - 5))
dupeIconHolder.BackgroundTransparency = 1
dupeIconHolder.ZIndex = (5 - 1)
dupeIconHolder.Parent = dupeExecuteBtn

local iconBackLayer = Instance.new(_drqeq("IBEGHwA="))
iconBackLayer.Size = UDim2.new(0, (23 - 11), 0, (18 - 6))
iconBackLayer.Position = UDim2.new(0, (12 - 4), 0, (3 - 1))
iconBackLayer.BackgroundTransparency = 1
iconBackLayer.ZIndex = (8 - 4)
iconBackLayer.Parent = dupeIconHolder

local iconBackCorner = Instance.new(_drqeq("MyokHRcHDwI="))
iconBackCorner.CornerRadius = UDim.new(0, (6 - 3))
iconBackCorner.Parent = iconBackLayer

local iconBackStroke = Instance.new(_drqeq("Myo0BhcGARU="))
iconBackStroke.Color = Color3.fromRGB((326 - 86), (403 - 158), (375 - 120))
iconBackStroke.Thickness = 1.6
iconBackStroke.Transparency = 0.25
iconBackStroke.Parent = iconBackLayer

local iconFrontLayer = Instance.new(_drqeq("IBEGHwA="))
iconFrontLayer.Size = UDim2.new(0, (22 - 10), 0, (19 - 7))
iconFrontLayer.Position = UDim2.new(0, (3 - 1), 0, (11 - 3))
iconFrontLayer.BackgroundColor3 = Color3.fromRGB((408 - 153), (448 - 193), (303 - 48))
iconFrontLayer.BackgroundTransparency = 0.12
iconFrontLayer.BorderSizePixel = 0
iconFrontLayer.ZIndex = (7 - 2)
iconFrontLayer.Parent = dupeIconHolder

local iconFrontCorner = Instance.new(_drqeq("MyokHRcHDwI="))
iconFrontCorner.CornerRadius = UDim.new(0, (4 - 1))
iconFrontCorner.Parent = iconFrontLayer

local dupeExecTitle = Instance.new(_drqeq("MgYfBikICBUf"))
dupeExecTitle.Name = _drqeq("KwIOHDEAHhwW")
dupeExecTitle.Size = UDim2.new(1, -(331 - 147), 0, (22 - 2))
dupeExecTitle.Position = UDim2.new(0, (54 - 10), 0.5, -(20 - 10))
dupeExecTitle.BackgroundTransparency = 1
dupeExecTitle.Text = _drqeq("NSYrNyY9SiU9ODk1RjcoUiE8OjU=")
dupeExecTitle.TextColor3 = Color3.fromRGB((310 - 60), (279 - 27), (439 - 184))
dupeExecTitle.Font = Enum.Font.GothamBold
dupeExecTitle.TextSize = (15 - 2)
dupeExecTitle.TextTruncate = Enum.TextTruncate.AtEnd
dupeExecTitle.TextXAlignment = Enum.TextXAlignment.Left
dupeExecTitle.ZIndex = (6 - 2)
dupeExecTitle.Parent = dupeExecuteBtn

local dupeSummaryPill = Instance.new(_drqeq("IBEGHwA="))
dupeSummaryPill.Name = _drqeq("NRYKHwQbEyAaHQE=")
dupeSummaryPill.Size = UDim2.new(0, (148 - 24), 0, (31 - 7))
dupeSummaryPill.Position = UDim2.new(1, -(202 - 68), 0.5, -(20 - 8))
dupeSummaryPill.BackgroundColor3 = Color3.fromRGB((11 - 1), (23 - 11), (31 - 13))
dupeSummaryPill.BackgroundTransparency = 0.35
dupeSummaryPill.BorderSizePixel = 0
dupeSummaryPill.ZIndex = (7 - 3)
dupeSummaryPill.Parent = dupeExecuteBtn

local summaryPillCorner = Instance.new(_drqeq("MyokHRcHDwI="))
summaryPillCorner.CornerRadius = UDim.new(0, (10 - 4))
summaryPillCorner.Parent = dupeSummaryPill

local summaryPillStroke = Instance.new(_drqeq("Myo0BhcGARU="))
summaryPillStroke.Color = Color3.fromRGB((457 - 202), (438 - 183), (296 - 41))
summaryPillStroke.Transparency = 0.82
summaryPillStroke.Thickness = 1
summaryPillStroke.Parent = dupeSummaryPill

local dupeSummaryText = Instance.new(_drqeq("MgYfBikICBUf"))
dupeSummaryText.Size = UDim2.new(1, -(18 - 8), 1, 0)
dupeSummaryText.Position = UDim2.new(0, (6 - 1), 0, 0)
dupeSummaryText.BackgroundTransparency = 1
dupeSummaryText.Text = _drqeq("VkM0NyksKSQ2NQ==")
dupeSummaryText.TextColor3 = Color3.fromRGB((432 - 202), (436 - 200), (414 - 166))
dupeSummaryText.Font = Enum.Font.Code
dupeSummaryText.TextSize = (18 - 7)
dupeSummaryText.TextTruncate = Enum.TextTruncate.AtEnd
dupeSummaryText.ZIndex = (6 - 1)
dupeSummaryText.Parent = dupeSummaryPill

local dupeLeft, dupeRight = createTab(_drqeq("IjY3Nw=="), _drqeq("Mw0OBkUtHwAW"), 1)
local thmLeft, thmRight   = createTab(_drqeq("MisiPyA6"), _drqeq("JwAEFwsdSjMcHQIUFQ=="), (3 - 1))

local secDupeControl = createSection(dupeLeft, _drqeq("IhYXF0UkDx4G"), 1)
local secDupeStatus  = createSection(dupeRight, _drqeq("Lw0RFwsdBQIKUT4SBxcSAQ=="), 1)

local infoMenuState  = addInfoLabel(secDupeStatus, 1, _drqeq("IhYXF0UkDx4GS00lCgwUFwE="))
local infoTotalUnits = addInfoLabel(secDupeStatus, (3 - 1), _drqeq("Lw0RFwsdBQIKUTgIDxcUSEVZSl9TQF1WVg=="))
local infoSelected   = addInfoLabel(secDupeStatus, (6 - 3), _drqeq("NQYLFwYdDxRTJAMPEhBdUlU="))
local infoAmount     = addInfoLabel(secDupeStatus, (8 - 4), _drqeq("IhYXF0UoBx8GHxlcRhtW"))
local infoCapStatus  = addInfoLabel(secDupeStatus, (10 - 5), _drqeq("NAYKEwwHAx4UUT4WBwACSEVYWkBD"))

local secThemes  = createSection(thmLeft, _drqeq("NQYLFwYdSj42KSI0J00kMUU9AhUeFA=="), 1)
local secRainbow = createSection(thmRight, _drqeq("NAIOHAcGHVAmOE01AxcTGwsOGQ=="), 1)

local themeDescriptions = {
{ id = _drqeq("IRECFws="),   name = _drqeq("V01HNRcMDx4=") },
{ id = _drqeq("JA8SFw=="),    name = _drqeq("VE1HMAkcDw==") },
{ id = _drqeq("IQwLFg=="),    name = _drqeq("VU1HNQoFDg==") },
{ id = _drqeq("NAYD"),     name = _drqeq("Uk1HIAAN") },
{ id = _drqeq("NAIOHAcGHQ=="), name = _drqeq("U01HIAQABBIcBg==") },
{ id = _drqeq("IRECCw=="),    name = _drqeq("UE1HNRcMEw==") },
}

for idx, tData in ipairs(themeDescriptions) do
addButton(secThemes, idx, tData.name, function()
Config.theme = tData.id
refreshThemeColors(false)
end)
end

addSlider(secRainbow, 1, _drqeq("NAIOHAcGHVAgAQgDAg=="), (3 - 1), (37 - 12), (12 - 4), "", function(_vd8)
Config.rainbowSpeed = _vd8 * 0.01
end)

local currentExecMode = _drqeq("DwcLFw==")

local function getSelectedCount()
local _vd9 = 0
for _vda, _vdb in pairs(selectedUnits) do
if _vdb and _vda and _vda.Parent then
_vd9 += 1
else
selectedUnits[_vda] = nil
selectedSlotMap[_vda] = nil
end
end
return _vd9
end

local function refreshExecuteButtonVisuals(_vdc)
local _vdd = _vdc or getCurrentAccent()
if currentExecMode == _drqeq("FAYGFhw=") then
local _vde = isPressingExecBtn and 0.02 or (isHoveringExecBtn and 0.24 or 0.14)
local _vdf = isPressingExecBtn and 0.34 or (isHoveringExecBtn and 0.14 or 0.24)
dupeExecGradient.Color = ColorSequence.new(
_vdd:Lerp(Color3.fromRGB((367 - 112), (270 - 15), (407 - 152)), _vde),
_vdd:Lerp(Color3.fromRGB(0, 0, 0), _vdf)
)
dupeExecStroke.Color = _vdd:Lerp(Color3.fromRGB((444 - 189), (484 - 229), (279 - 24)), isHoveringExecBtn and 0.38 or 0.18)
dupeExecTitle.TextColor3 = Color3.fromRGB((413 - 158), (452 - 197), (382 - 127))
iconFrontLayer.BackgroundColor3 = Color3.fromRGB((320 - 65), (384 - 129), (429 - 174))
iconBackStroke.Color = Color3.fromRGB((357 - 102), (264 - 9), (364 - 109))
dupeSummaryText.TextColor3 = Color3.fromRGB((331 - 76), (399 - 144), (483 - 228))
elseif currentExecMode == _drqeq("BQIXAgAN") then
local _vdg = BaseColors.warning
local _vde = isPressingExecBtn and 0.02 or (isHoveringExecBtn and 0.22 or 0.12)
dupeExecGradient.Color = ColorSequence.new(
_vdg:Lerp(Color3.fromRGB((340 - 85), (272 - 17), (424 - 169)), _vde),
_vdg:Lerp(Color3.fromRGB(0, 0, 0), 0.30)
)
dupeExecStroke.Color = _vdg:Lerp(Color3.fromRGB((308 - 53), (373 - 118), (428 - 173)), 0.25)
dupeExecTitle.TextColor3 = Color3.fromRGB((430 - 175), (478 - 223), (382 - 127))
iconFrontLayer.BackgroundColor3 = Color3.fromRGB((473 - 218), (390 - 135), (502 - 247))
iconBackStroke.Color = Color3.fromRGB((272 - 17), (510 - 255), (462 - 207))
dupeSummaryText.TextColor3 = Color3.fromRGB((498 - 243), (363 - 131), (344 - 169))
elseif currentExecMode == _drqeq("AhYXGwsO") then
dupeExecGradient.Color = ColorSequence.new(
_vdd:Lerp(Color3.fromRGB((26 - 11), (26 - 8), (49 - 23)), 0.45),
_vdd:Lerp(Color3.fromRGB((19 - 9), (17 - 5), (20 - 2)), 0.65)
)
dupeExecStroke.Color = _vdd
dupeExecTitle.TextColor3 = Color3.fromRGB((279 - 24), (346 - 91), (506 - 251))
dupeSummaryText.TextColor3 = _vdd:Lerp(Color3.fromRGB((478 - 223), (494 - 239), (423 - 168)), 0.4)
elseif currentExecMode == _drqeq("AgwJFw==") then
local _vdh = BaseColors.success
dupeExecGradient.Color = ColorSequence.new(
_vdh:Lerp(Color3.fromRGB((341 - 86), (438 - 183), (382 - 127)), 0.10),
_vdh:Lerp(Color3.fromRGB(0, 0, 0), 0.28)
)
dupeExecStroke.Color = _vdh:Lerp(Color3.fromRGB((339 - 84), (471 - 216), (352 - 97)), 0.25)
dupeExecTitle.TextColor3 = Color3.fromRGB((336 - 81), (371 - 116), (455 - 200))
dupeSummaryText.TextColor3 = Color3.fromRGB((372 - 152), (276 - 21), (325 - 93))
elseif currentExecMode == _drqeq("CgoKGxE=") or currentExecMode == _drqeq("AxEVHRc=") then
local _vdi = BaseColors.danger
dupeExecGradient.Color = ColorSequence.new(
_vdi:Lerp(BaseColors.bgElement, 0.55),
_vdi:Lerp(BaseColors.bgWindow, 0.72)
)
dupeExecStroke.Color = _vdi
dupeExecTitle.TextColor3 = Color3.fromRGB((381 - 126), (362 - 167), (399 - 199))
iconFrontLayer.BackgroundColor3 = Color3.fromRGB((503 - 248), (316 - 151), (266 - 91))
iconBackStroke.Color = Color3.fromRGB((317 - 62), (191 - 51), (151 - 1))
dupeSummaryText.TextColor3 = Color3.fromRGB((435 - 180), (288 - 118), (349 - 169))
else
local _vdj = isHoveringExecBtn and Color3.fromRGB((66 - 30), (80 - 38), (73 - 17)) or Color3.fromRGB((37 - 9), (50 - 17), (88 - 44))
local _vdk = Color3.fromRGB((28 - 9), (46 - 23), (51 - 20))
dupeExecGradient.Color = ColorSequence.new(_vdj, _vdk)
dupeExecStroke.Color = isHoveringExecBtn and _vdd:Lerp(BaseColors.border, 0.4) or BaseColors.border
dupeExecTitle.TextColor3 = Color3.fromRGB((243 - 68), (262 - 78), (303 - 103))
iconFrontLayer.BackgroundColor3 = Color3.fromRGB((175 - 35), (211 - 61), (187 - 19))
iconBackStroke.Color = Color3.fromRGB((140 - 20), (230 - 100), (202 - 54))
dupeSummaryText.TextColor3 = Color3.fromRGB((203 - 53), (202 - 44), (184 - 10))
end
end

local function refreshCustomDupeVisuals(_vdl)
local _vdm = _vdl or getCurrentAccent()
sliderFillGradient.Color = ColorSequence.new(
_vdm:Lerp(Color3.fromRGB(0, 0, 0), 0.15),
_vdm:Lerp(Color3.fromRGB((323 - 68), (488 - 233), (398 - 143)), 0.24)
)
if isAmountFocused then
amountPillStroke.Color = _vdm
else
amountPillStroke.Color = BaseColors.border
end
local _vdn = getSelectedCount()
local _vdo = trackedUnitCount
local _vdp = math.max(0, MAX_UNIT_LIMIT - _vdo)
local _vdq = (_vdp > 0) and math.max(1, math.floor(_vdp / math.max(1, _vdn))) or 0

for _, _vdr in ipairs(presetChips) do
local _vds = false
if _vdr.val == _drqeq("KyI/") then
_vds = (_vdq > 0 and Config.dupeAmount == _vdq and Config.dupeAmount > 1)
else
_vds = (Config.dupeAmount == _vdr.val)
end
if _vds then
_vdr.btn.BackgroundColor3 = BaseColors.bgGroup
_vdr.stroke.Color = _vdm
_vdr.tint.BackgroundColor3 = _vdm
_vdr.tint.Visible = true
_vdr.btn.TextColor3 = Color3.fromRGB((436 - 181), (472 - 217), (469 - 214))
else
_vdr.btn.BackgroundColor3 = _vdr.hovered and BaseColors.bgHover or BaseColors.bgElement
_vdr.stroke.Color = BaseColors.border
_vdr.tint.Visible = false
_vdr.btn.TextColor3 = _vdr.hovered and BaseColors.textMain or BaseColors.textSub
end
end

local _vdt = math.clamp(_vdo / MAX_UNIT_LIMIT, 0, 1)
if _vdo >= MAX_UNIT_LIMIT then
capFill.BackgroundColor3 = BaseColors.danger
elseif _vdt >= 0.8 then
capFill.BackgroundColor3 = BaseColors.warning
else
capFill.BackgroundColor3 = _vdm
end
refreshExecuteButtonVisuals(_vdm)
end

table.insert(UIRegistry.customThemeCallbacks, refreshCustomDupeVisuals)

dupeExecuteBtn.MouseEnter:Connect(function()
isHoveringExecBtn = true
refreshExecuteButtonVisuals()
end)
dupeExecuteBtn.MouseLeave:Connect(function()
isHoveringExecBtn = false
isPressingExecBtn = false
tweenObject(dupeExecuteBtn, { Size = UDim2.new(1, 0, 1, 0) }, TWEEN_FAST)
refreshExecuteButtonVisuals()
end)
dupeExecuteBtn.MouseButton1Down:Connect(function()
if not isDuping and (currentExecMode == _drqeq("FAYGFhw=") or currentExecMode == _drqeq("BQIXAgAN")) then
isPressingExecBtn = true
tweenObject(dupeExecuteBtn, { Size = UDim2.new(0.985, 0, 0.94, 0) }, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out))
refreshExecuteButtonVisuals()
end
end)
dupeExecuteBtn.MouseButton1Up:Connect(function()
isPressingExecBtn = false
tweenObject(dupeExecuteBtn, { Size = UDim2.new(1, 0, 1, 0) }, TWEEN_FAST)
refreshExecuteButtonVisuals()
end)

local function updateDupeCounters(_vdu)
local _vdv = getSelectedCount()
local _vdw = _vdu
if _vdw == nil then
_vdw = getFastUnitCount()
end
local _vdx = math.max(0, MAX_UNIT_LIMIT - _vdw)
local _vdy = math.clamp(_vdw / MAX_UNIT_LIMIT, 0, 1)

dupeStatsLabel.Text = string.format(_drqeq("NQYLFwYdDxRJUUgCRkNHDkVJSjwaHAQSXENCFkVGSlUX"), _vdv, _vdw, MAX_UNIT_LIMIT)
tweenObject(capFill, { Size = UDim2.new(_vdy, 0, 1, 0) }, TWEEN_SMOOTH)
infoMenuState.Text  = _drqeq("IhYXF0UkDx4GS00=") .. (Config.dupeMenuOpen and _drqeq("KRMCHA==") or _drqeq("JQ8IAQAN"))
infoTotalUnits.Text = string.format(_drqeq("Lw0RFwsdBQIKUTgIDxcUSEVMDlBcUUgC"), _vdw, MAX_UNIT_LIMIT)
infoSelected.Text   = _drqeq("NQYLFwYdDxRTJAMPEhBdUg==") .. tostring(_vdv)
infoAmount.Text     = _drqeq("IhYXF0UoBx8GHxlcRhs=") .. tostring(Config.dupeAmount)
infoCapStatus.Text  = _drqeq("NAYKEwwHAx4UUT4WBwACSEU=") .. tostring(_vdx)

if not isDuping then
dupeExecProgress.Visible = false
dupeExecProgress.Size = UDim2.new(0, 0, 1, 0)
if _vdx <= 0 then
currentExecMode = _drqeq("CgoKGxE=")
dupeExecTitle.Text = _drqeq("My0uJkUlIz06JU00IyIkOiAtSlhCQV1WTw==")
dupeSummaryText.Text = _drqeq("KyI/UlRZWkBTXk1XVlNX")
elseif _vdv == 0 then
currentExecMode = _drqeq("DwcLFw==")
dupeExecTitle.Text = _drqeq("NSYrNyY9SiU9ODk1RjcoUiE8OjU=")
dupeSummaryText.Text = _drqeq("VkM0NyksKSQ2NQ==")
else
local _vdz = _vdv * Config.dupeAmount
local _ve0 = math.min(_vdz, _vdx)
if _vdz > _vdx then
currentExecMode = _drqeq("BQIXAgAN")
dupeExecTitle.Text = string.format(_drqeq("IjY3N0VMDlAgNCEjJTciNkVBKTEjISgiTw=="), _vdv)
dupeSummaryText.Text = string.format(_drqeq("TUYDUjAnIyQg"), _ve0)
else
currentExecMode = _drqeq("FAYGFhw=")
dupeExecTitle.Text = string.format(_drqeq("IzsiMTA9L1A3JD0jRktCFkw="), _vdv)
dupeSummaryText.Text = string.format(_drqeq("TUYDUjAnIyQg"), _ve0)
end
end
end
refreshCustomDupeVisuals()
end

onInventoryCountChanged = function(_ve1)
updateDupeCounters(_ve1)
end

local function syncQuantitySliderVisual(_ve2, _ve3)
local _ve4 = math.clamp((_ve2 - 1) / (SLIDER_MAX_AMOUNT - 1), 0, 1)
if _ve3 then
tweenObject(sliderFill, { Size = UDim2.new(_ve4, 0, 1, 0) }, TWEEN_FAST)
tweenObject(sliderKnob, { Position = UDim2.new(_ve4, 0, 0.5, 0) }, TWEEN_FAST)
else
sliderFill.Size = UDim2.new(_ve4, 0, 1, 0)
sliderKnob.Position = UDim2.new(_ve4, 0, 0.5, 0)
end
end

local function setDupeAmount(_ve5, _ve6)
local _ve7 = math.clamp(math.floor(tonumber(_ve5) or 1), 1, MAX_UNIT_LIMIT)
Config.dupeAmount = _ve7
if not isAmountFocused then
amountBox.Text = tostring(_ve7)
end
syncQuantitySliderVisual(_ve7, _ve6)
updateDupeCounters()
end

local draggingQtySlider = false
local function updateQtySliderFromInput(_ve8)
local _ve9 = sliderTrack.AbsolutePosition.X
local _vea = sliderTrack.AbsoluteSize.X
if _vea <= 0 then
return
end
local _veb = math.clamp((_ve8.Position.X - _ve9) / _vea, 0, 1)
local _vec = math.floor(1 + (SLIDER_MAX_AMOUNT - 1) * _veb + 0.5)
if _vec ~= Config.dupeAmount then
Config.dupeAmount = _vec
amountBox.Text = tostring(_vec)
syncQuantitySliderVisual(_vec, false)
updateDupeCounters()
else
syncQuantitySliderVisual(_vec, false)
end
end

sliderHitArea.MouseEnter:Connect(function()
if not draggingQtySlider then
tweenObject(sliderKnob, { Size = UDim2.new(0, (24 - 6), 0, (21 - 3)) }, TWEEN_FAST)
end
end)
sliderHitArea.MouseLeave:Connect(function()
if not draggingQtySlider then
tweenObject(sliderKnob, { Size = UDim2.new(0, (24 - 8), 0, (18 - 2)) }, TWEEN_FAST)
end
end)
sliderHitArea.InputBegan:Connect(function(_ved)
if _ved.UserInputType == Enum.UserInputType.MouseButton1 or _ved.UserInputType == Enum.UserInputType.Touch then
draggingQtySlider = true
tweenObject(sliderKnob, { Size = UDim2.new(0, (30 - 10), 0, (38 - 18)) }, TWEEN_FAST)
updateQtySliderFromInput(_ved)
end
end)
trackRuntimeConn(UserInputService.InputEnded:Connect(function(_vee)
if draggingQtySlider and (_vee.UserInputType == Enum.UserInputType.MouseButton1 or _vee.UserInputType == Enum.UserInputType.Touch) then
draggingQtySlider = false
tweenObject(sliderKnob, { Size = UDim2.new(0, (24 - 8), 0, (28 - 12)) }, TWEEN_FAST)
end
end))
trackRuntimeConn(UserInputService.InputChanged:Connect(function(_vef)
if draggingQtySlider and (_vef.UserInputType == Enum.UserInputType.MouseMovement or _vef.UserInputType == Enum.UserInputType.Touch) then
updateQtySliderFromInput(_vef)
end
end))

amountBox.FocusLost:Connect(function()
isAmountFocused = false
tweenObject(amountPillStroke, { Color = BaseColors.border, Thickness = 1.2 })
local _veg = tonumber(amountBox.Text)
if _veg then
setDupeAmount(_veg, true)
else
amountBox.Text = tostring(Config.dupeAmount)
end
end)

for _, chip in ipairs(presetChips) do
chip.btn.MouseButton1Click:Connect(function()
if chip.val == _drqeq("KyI/") then
local _veh = getFastUnitCount()
local _vei = math.max(0, MAX_UNIT_LIMIT - _veh)
local _vej = math.max(1, getSelectedCount())
local _vek = math.max(1, math.floor(_vei / _vej))
setDupeAmount(_vek, true)
else
setDupeAmount(chip.val, true)
end
end)
end

local function createUnitSlotTile(_vel, _vem, _ven)
local _veo = Instance.new(_drqeq("MgYfBiccHgQcHw=="))
_veo.Name = _drqeq("Mw0OBjYFBQQs") .. tostring(_vem)
_veo.LayoutOrder = _vem
_veo.BackgroundColor3 = BaseColors.bgElement
_veo.BorderSizePixel = 0
_veo.Text = ""
_veo.AutoButtonColor = false
_veo.ClipsDescendants = true
_veo.Parent = unitScroll

local _vep = Instance.new(_drqeq("MyokHRcHDwI="))
_vep.CornerRadius = UDim.new(0, (11 - 5))
_vep.Parent = _veo

local _veq = Instance.new(_drqeq("Myo0BhcGARU="))
_veq.Color = BaseColors.border
_veq.Thickness = 1
_veq.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
_veq.Parent = _veo

local _ver = Instance.new(_drqeq("IBEGHwA="))
_ver.Name = _drqeq("NQYLFwYdJQYWAwEHHw==")
_ver.Size = UDim2.new(1, 0, 1, 0)
_ver.BackgroundColor3 = _ven
_ver.BackgroundTransparency = 0.80
_ver.BorderSizePixel = 0
_ver.Visible = false
_ver.ZIndex = 1
_ver.Parent = _veo

local _ves = Instance.new(_drqeq("IBEGHwA="))
_ves.Name = _drqeq("NQYLFwYdLh8H")
_ves.Size = UDim2.new(0, (12 - 3), 0, (16 - 7))
_ves.Position = UDim2.new(1, -(17 - 4), 0, (8 - 4))
_ves.BackgroundColor3 = _ven
_ves.BorderSizePixel = 0
_ves.Visible = false
_ves.ZIndex = (6 - 3)
_ves.Parent = _veo

local _vet = Instance.new(_drqeq("MyokHRcHDwI="))
_vet.CornerRadius = UDim.new(1, 0)
_vet.Parent = _ves

local _veu = Instance.new(_drqeq("Myo0BhcGARU="))
_veu.Color = BaseColors.bgWindow
_veu.Thickness = 1.5
_veu.Parent = _ves

local _vev = _vel:FindFirstChild(_drqeq("MhEIHRUaLAISHAg="))
local _vew = _vev and _vev:FindFirstChild(_drqeq("MhEIHRUgCR8d"))
renderTroopIcon(_vew, _veo)

local _vex = {
unitObj = _vel,
btn = _veo,
stroke = _veq,
overlay = _ver,
dot = _ves,
}
table.insert(dupeSlotRegistry, _vex)

if selectedUnits[_vel] then
selectedSlotMap[_vel] = _vex
applySlotVisual(_vex, true, _ven)
end

_veo.MouseEnter:Connect(function()
if not selectedUnits[_vel] then
_veo.BackgroundColor3 = BaseColors.bgHover
end
end)
_veo.MouseLeave:Connect(function()
if not selectedUnits[_vel] then
_veo.BackgroundColor3 = BaseColors.bgElement
end
end)
_veo.MouseButton1Click:Connect(function()
local _vez = getCurrentAccent()
if selectedUnits[_vel] then
selectedUnits[_vel] = nil
selectedSlotMap[_vel] = nil
applySlotVisual(_vex, false, _vez)
else
selectedUnits[_vel] = true
selectedSlotMap[_vel] = _vex
applySlotVisual(_vex, true, _vez)
end
updateDupeCounters(trackedUnitCount)
end)
return _vex
end

local function appendUnitToDupeGrid(_vf0)
if not Config.dupeMenuOpen or not _vf0 or not _vf0.Parent then
return
end
emptyUnitsLabel.Visible = false
local _vf1 = #dupeSlotRegistry + 1
local _vf2 = getCurrentAccent()
createUnitSlotTile(_vf0, _vf1, _vf2)
end

local function refreshUnitList()
table.clear(dupeSlotRegistry)
table.clear(selectedSlotMap)
for _, _vf3 in ipairs(unitScroll:GetChildren()) do
if _vf3:IsA(_drqeq("IRYOPQcDDxMH")) then
_vf3:Destroy()
end
end
local units, _vf4 = getInventoryUnitsSorted()
for _vf5 in pairs(selectedUnits) do
if not _vf5 or _vf5.Parent ~= _vf4 then
selectedUnits[_vf5] = nil
end
end
if not _vf4 or #units == 0 then
emptyUnitsLabel.Visible = true
emptyUnitsLabel.Text = _vf4
and _drqeq("Lw0RFwsdBQIKUTgIDxcrGxYdShkAUQ4TFBECHBEFE1AWHB0SH00=")
or _drqeq("NgITGkUHBQRTFwITCAddUjUFCwkWAyoTD00rHQcLE14mHwQSIBEGHwBHPx4aBSUJCgcCAEs8BBkHPQQVEg==")
updateDupeCounters(0)
return
end
emptyUnitsLabel.Visible = false
local _vf6 = getCurrentAccent()
for _vf7, _vf5 in ipairs(units) do
createUnitSlotTile(_vf5, _vf7, _vf6)
end
updateDupeCounters(trackedUnitCount)
end

local function setDupeMenuOpen(_vf8)
Config.dupeMenuOpen = _vf8
dupeMenuFrame.Visible = _vf8 and Config.guiVisible
if _vf8 then
recountUnitsFast()
refreshUnitList()
task.spawn(function()
task.wait(0.2)
primeAllOriginalsSnapshots()
end)
end
updateDupeCounters(trackedUnitCount)
end

addButton(secDupeControl, 1, _drqeq("KRMCHEUtHwAWUSADCBY="), function()
setDupeMenuOpen(not Config.dupeMenuOpen)
end)
addButton(secDupeControl, (4 - 2), _drqeq("NRoJEUU8BBkHUS4JEw0TFxdJQjYSAhlP"), function()
local _vf9, found = recountUnitsFast()
if found then
statusTopLabel.Text = string.format(_drqeq("PSg6UjEGDRcfFE0rAw0SUkUVSlAgCAMFAwdHJwsAHgNJUUgCRkxHVwE="), _vf9, MAX_UNIT_LIMIT)
else
statusTopLabel.Text = _drqeq("PSg6UjEGDRcfFE0rAw0SUkUVSlAmHwQSKgoUBkUnBQRTNwITCAc=")
end
if Config.dupeMenuOpen then
refreshUnitList()
else
updateDupeCounters(_vf9)
end
end)

dupeCloseBtn.MouseButton1Click:Connect(function()
setDupeMenuOpen(false)
end)
dupeSelectAllBtn.MouseButton1Click:Connect(function()
local _vfa = getCurrentAccent()
for _, _vfb in ipairs(dupeSlotRegistry) do
if _vfb.unitObj and _vfb.unitObj.Parent then
selectedUnits[_vfb.unitObj] = true
selectedSlotMap[_vfb.unitObj] = _vfb
applySlotVisual(_vfb, true, _vfa)
end
end
updateDupeCounters(trackedUnitCount)
end)
dupeClearBtn.MouseButton1Click:Connect(function()
local _vfc = getCurrentAccent()
for _, _vfd in pairs(selectedSlotMap) do
applySlotVisual(_vfd, false, _vfc)
end
table.clear(selectedUnits)
table.clear(selectedSlotMap)
updateDupeCounters(trackedUnitCount)
end)
dupeRefreshBtn.MouseButton1Click:Connect(function()
recountUnitsFast()
refreshUnitList()
task.spawn(function()
task.wait(0.1)
primeAllOriginalsSnapshots()
end)
end)
wmCancelBtn.MouseButton1Click:Connect(function()
if isDuping then
cancelDupeRequested = true
end
end)

dupeExecuteBtn.MouseButton1Click:Connect(function()
if isDuping then
return
end
local _vfe = ensureUnitListWatched()
if not _vfe then
currentExecMode = _drqeq("AxEVHRc=")
statusTopLabel.Text = _drqeq("PSg6UjEGDRcfFE0rAw0SUkUVSlA2Ax8JFFlHJwsAHjwaAhlGKAwTUiMGHx4X")
dupeExecTitle.Text = _drqeq("My0uJikgOSRTPyIyRiUoJyst")
dupeSummaryText.Text = _drqeq("IzE1PTc=")
refreshExecuteButtonVisuals()
task.delay(1.5, function()
if not isDuping then
updateDupeCounters()
end
end)
return
end
local _vff = {}
for _vfg, _vfh in pairs(selectedUnits) do
if _vfh and _vfg and _vfg.Parent == _vfe then
table.insert(_vff, _vfg)
end
end
if #_vff == 0 then
currentExecMode = _drqeq("AxEVHRc=")
statusTopLabel.Text = _drqeq("PSg6UjEGDRcfFE0rAw0SUkUVSlAgFAEDBRdHExFJBhUSAhlGV0MSHAwdShYaAx4S")
dupeExecTitle.Text = _drqeq("NSYrNyY9SjEnUSEjJzAzUlRJPz46JQ==")
dupeSummaryText.Text = _drqeq("KCwpNw==")
refreshExecuteButtonVisuals()
task.delay(1.2, function()
if not isDuping then
updateDupeCounters()
end
end)
return
end
local _vfi = trackedUnitCount
local _vfj = MAX_UNIT_LIMIT - _vfi
if _vfj <= 0 then
currentExecMode = _drqeq("CgoKGxE=")
statusTopLabel.Text = string.format(_drqeq("PSg6UjEGDRcfFE0rAw0SUkUVSlAxHQIFDQYDSEUkCwhTHQQLDxdHVwFJGBUSEgUDAg=="), MAX_UNIT_LIMIT)
dupeExecTitle.Text = _drqeq("My0uJkUlIz06JU00IyIkOiAtSlhCQV1WTw==")
dupeSummaryText.Text = _drqeq("JC8oMS4sLg==")
refreshExecuteButtonVisuals()
task.delay(1.4, function()
if not isDuping then
updateDupeCounters(_vfi)
end
end)
return
end
local _vfk = math.max(1, Config.dupeAmount)
local _vfl = #_vff * _vfk
local _vfm = math.min(_vfl, _vfj)
local _vfn = {}
local _vfo = false
for _ = 1, _vfk do
if _vfo then
break
end
for _, _vfg in ipairs(_vff) do
if #_vfn >= _vfm then
_vfo = true
break
end
if _vfg and _vfg.Parent == _vfe then
table.insert(_vfn, _vfg)
end
end
end
if #_vfn == 0 then
return
end
isDuping = true
cancelDupeRequested = false
currentExecMode = _drqeq("AhYXGwsO")
local _vfp = #_vfn
local _vfq = 0
enableDupeFpsLimit(DUPE_FPS_CAP)
dupeExecProgress.Visible = true
dupeExecProgress.Size = UDim2.new(0, 0, 1, 0)
dupeExecTitle.Text = string.format(_drqeq("Jy0mPjwzIz40UVxGSUNCFktHRA=="), _vfp)
dupeSummaryText.Text = _drqeq("VkY=")
refreshExecuteButtonVisuals()

local _vfr = math.max(MIN_ANALYZE_DURATION, _vfp * ANALYZE_SECONDS_PER_UNIT)
local _vfs = os.clock()
showWatermark(_drqeq("FhEIEQAaGRkdFg=="), _drqeq("NTcmNSBJW19BUU0nKCIrKz8gJDc="), string.format(_drqeq("Jy0mPjwzIz40UVxGSUNCFg=="), _vfp), string.format(_drqeq("NQAGHAsABBdTBAMPEkNWUgoPSlUXUY/mxEMRFxcADAkaHwpGCwYTEwEIHhE="), _vfp), 0, _drqeq("VkY="), true)

while true do
if cancelDupeRequested then
break
end
local _vft = os.clock() - _vfs
local _vfu = math.clamp(_vft / _vfr, 0, 1)
local _vfv = math.floor(_vfu * (118 - 18))
local _vfw = math.clamp(math.floor(_vfu * _vfp) + 1, 1, _vfp)
if _vfu >= 1 then
_vfw = _vfp
_vfv = (146 - 46)
end
local _vfx = string.format(_drqeq("QwdCVw=="), _vfv)
dupeExecProgress.Size = UDim2.new(_vfu, 0, 1, 0)
dupeExecTitle.Text = string.format(_drqeq("Jy0mPjwzIz40UUgCRkxHVwFHRF4="), _vfw, _vfp)
dupeSummaryText.Text = _vfx
statusTopLabel.Text = string.format(_drqeq("PSg6UjEGDRcfFE0rAw0SUkUVSlAgBQwBA0NWXVdTSjEdEAEfHAoJFUVMDlBcUUgCRktCAUw="), _vfw, _vfp, _vfx)
showWatermark(_drqeq("FhEIEQAaGRkdFg=="), _drqeq("NTcmNSBJW19BUU0nKCIrKz8gJDc="), string.format(_drqeq("Jy0mPjwzIz40UUgCRkxHVwE="), _vfw, _vfp), string.format(_drqeq("NQAGHAsABBdTBAMPEkNCFkUGDFBWFU1GEAYVGwMQAx4UUQADEgIDExEI"), _vfw, _vfp), _vfu, _vfx, true)
if _vft >= _vfr then
break
end
RunService.Heartbeat:Wait()
end

if not cancelDupeRequested then
showWatermark(_drqeq("FhEIEQAaGRkdFg=="), _drqeq("NTcmNSBJW19BUU0nKCIrKz8sLg=="), string.format(_drqeq("Jy0mPjwzLzRTVAlGSUNCFg=="), _vfp, _vfp), string.format(_drqeq("Jw8LUkANSgUdGBkVRhUCAAwPAxUXUU0VEgIVBgwHDVAXBB0DSE1J"), _vfp), 1, _drqeq("V1NXVw=="), true)
task.wait(0.28)
end

if not cancelDupeRequested then
dupeExecProgress.Size = UDim2.new(0, 0, 1, 0)
for _vfy = 1, _vfp do
if cancelDupeRequested or trackedUnitCount >= MAX_UNIT_LIMIT then
break
end
local _vfg = _vfn[_vfy]
local _vfz = os.clock()
while true do
if cancelDupeRequested then
break
end
local _vg0 = os.clock() - _vfz
local _vg1 = math.clamp(_vg0 / DUPE_SECONDS_PER_UNIT, 0, 1)
local _vg2 = ((_vfy - 1) + _vg1) / _vfp
local _vg3 = math.floor(_vg2 * (157 - 57))
local _vfx = string.format(_drqeq("QwdCVw=="), _vg3)
dupeExecProgress.Size = UDim2.new(_vg2, 0, 1, 0)
dupeExecTitle.Text = string.format(_drqeq("IjY3OysuSlUXUUJGQwdJXEs="), _vfy, _vfp)
dupeSummaryText.Text = string.format(_drqeq("QwdHXUVMDg=="), _vfq, _vfp)
statusTopLabel.Text = string.format(_drqeq("PSg6UjEGDRcfFE0rAw0SUkUVSlAgBQwBA0NVXVdTSjQGAQQIAUNCFkVGSlUXUUUvCEMuHBMMBAQcAxRcRkYDWw=="), _vfy, _vfp, _vfq)
showWatermark(_drqeq("AhYXGwsO"), _drqeq("NTcmNSBJWF9BUU0iMzMuPCI="), string.format(_drqeq("IjY3OysuSlUXUUJGQwc="), _vfy, _vfp), string.format(_drqeq("IhYXGwsOSgUdGBlGQwdHHQNJTxRTS01DAkNIUkAN"), _vfy, _vfp, _vfq, _vfp), _vg2, _vfx, true)
if _vg0 >= DUPE_SECONDS_PER_UNIT then
break
end
RunService.Heartbeat:Wait()
end
if cancelDupeRequested then
break
end
if _vfg and _vfg.Parent == _vfe and trackedUnitCount < MAX_UNIT_LIMIT then
local _vg4 = resolveRootOriginal(_vfg)
local _vg5, _vg6 = pcall(function()
return _vfg:Clone()
end)
if _vg5 and _vg6 then
_vg6.Name = _vg4.Name
_vg6.Visible = true
_vg6.Parent = _vfe
cloneToRootOriginal[_vg6] = _vg4
injectCloneIntoGameTables(_vg6, _vg4)
getHoverTargetsForOriginal(_vg4)
_vfq += 1
applyUnitAmountFast(trackedUnitCount)
updateDupeCounters(trackedUnitCount)
appendUnitToDupeGrid(_vg6)
local _vg7 = _vfy / _vfp
local _vg8 = string.format(_drqeq("QwdCVw=="), math.floor(_vg7 * (179 - 79)))
dupeExecProgress.Size = UDim2.new(_vg7, 0, 1, 0)
dupeSummaryText.Text = string.format(_drqeq("QwdHXUVMDg=="), _vfq, _vfp)
showWatermark(_drqeq("AhYXGwsO"), _drqeq("NTcmNSBJWF9BUY/mxEMjJzUgJDc="), string.format(_drqeq("IjY3OysuSlUXUUJGQwc="), _vfy, _vfp), string.format(_drqeq("Mw0OBkVMDl9WFU0HAgcCFkRJQiQcBQwKXENCFkpMDlk="), _vfq, _vfp, trackedUnitCount, MAX_UNIT_LIMIT), _vg7, _vg8, true)
end
end
end
end

if cancelDupeRequested then
restoreFpsLimit()
isDuping = false
cancelDupeRequested = false
currentExecMode = _drqeq("AxEVHRc=")
applyUnitAmountFast(trackedUnitCount)
if Config.dupeMenuOpen then
refreshUnitList()
end
dupeExecProgress.Visible = false
dupeExecTitle.Text = string.format(_drqeq("JSIpMSAlJjU3UUVNQwdHISQ/LzRa"), _vfq)
dupeSummaryText.Text = string.format(_drqeq("QwdHXUVMDg=="), _vfq, _vfp)
refreshExecuteButtonVisuals()
statusTopLabel.Text = string.format(_drqeq("PSg6UjEGDRcfFE0rAw0SUkUVSlAwEAMFAw8LFwFJQlUXUUJGQwdHBwsAHgNTEAkCAwdO"), _vfq, _vfp)
showWatermark(_drqeq("BQIJEQAFBhUX"), _drqeq("JSIpMSAlJjU3"), _drqeq("IjY3N0UqKz4wNCEqIyc="), string.format(_drqeq("NRcIAhUMDlARCE0TFQYVUofpyFBWFU1JRkYDUhAHAwQAUR4HEAYD"), _vfq, _vfp), _vfq / math.max(1, _vfp), _drqeq("NTcoIg=="), false)
hideWatermarkAfter(2.2)
task.delay(1.6, function()
if not isDuping then
updateDupeCounters(trackedUnitCount)
end
end)
return
end

showWatermark(_drqeq("AAoJEwkAEBkdFg=="), _drqeq("ICopMykgMDk9Ng=="), _drqeq("ICopMykgMDk9NkNISA=="), string.format(_drqeq("MAYVGwMADxRTWkgCRhYJGxEaShkdUQQIEAYJBgobE1E="), _vfq), 1, _drqeq("V1NXVw=="), false)
task.wait(0.35)
applyUnitAmountFast(trackedUnitCount)
restoreFpsLimit()
local _vg9 = trackedUnitCount
isDuping = false
currentExecMode = _drqeq("AgwJFw==")
dupeExecProgress.Size = UDim2.new(1, 0, 1, 0)
dupeExecTitle.Text = string.format(_drqeq("Jy8rUiEmJDVSUUZDAkMyPCw9OQ=="), _vfq)
dupeSummaryText.Text = string.format(_drqeq("QwdHXUVMDg=="), _vg9, MAX_UNIT_LIMIT)
refreshExecuteButtonVisuals()
statusTopLabel.Text = string.format(_drqeq("PSg6UjEGDRcfFE0rAw0SUkUVSlA3HgMDR0NMVwFJSgxTUTgIDxcUSEVMDlBcUUgC"), _vfq, _vg9, MAX_UNIT_LIMIT)
showWatermark(_drqeq("AgwJFw=="), _drqeq("JSwqIiksPjU="), _drqeq("Jy8rUiEmJDVS"), string.format(_drqeq("Jw8LUkANSgUdGBkVRgIDFgANSpLz000yCRcGHl9JTxRTXk1DAg=="), _vfq, _vg9, MAX_UNIT_LIMIT), 1, _drqeq("IiwpNw=="), false)
hideWatermarkAfter(2.8)
if Config.dupeMenuOpen then
refreshUnitList()
end
currentExecMode = _drqeq("AgwJFw==")
dupeExecProgress.Visible = false
dupeExecTitle.Text = string.format(_drqeq("Jy8rUiEmJDVSUUZDAkMyPCw9OQ=="), _vfq)
dupeSummaryText.Text = string.format(_drqeq("QwdHXUVMDg=="), _vg9, MAX_UNIT_LIMIT)
refreshExecuteButtonVisuals()
task.delay(2.0, function()
if not isDuping then
updateDupeCounters(trackedUnitCount)
end
end)
end)

trackRuntimeConn(RunService.Heartbeat:Connect(function()
if Config.theme == _drqeq("NAIOHAcGHQ==") then
refreshThemeColors(false)
end
if watermarkFrame.Visible and (watermarkState == _drqeq("FhEIEQAaGRkdFg==") or watermarkState == _drqeq("AhYXGwsO") or watermarkState == _drqeq("AAoJEwkAEBkdFg==")) then
wmProgShimmer.Visible = true
local _vga = (os.clock() * 1.15) % 1.6
wmProgShimmer.Position = UDim2.new(_vga - 0.3, 0, 0, 0)
else
wmProgShimmer.Visible = false
end
end))

trackRuntimeConn(UserInputService.InputBegan:Connect(function(_vgb, _vgc)
if not _vgc and _vgb.KeyCode == Enum.KeyCode.K then
Config.guiVisible = not Config.guiVisible
mainFrame.Visible = Config.guiVisible
dupeMenuFrame.Visible = Config.guiVisible and Config.dupeMenuOpen
end
end))

sharedEnv._NexoraV45Cleanup = function()
cancelDupeRequested = true
restoreFpsLimit()
endCloneHover(nil, nil, false)
disconnectUnitListWatcher()
for _, _vgd in ipairs(runtimeConnections) do
if _vgd then
_vgd:Disconnect()
end
end
table.clear(runtimeConnections)
end

ensureUnitListWatched()
syncQuantitySliderVisual(Config.dupeAmount, false)
updateDupeCounters(trackedUnitCount)
refreshThemeColors(true)

task.spawn(function()
task.wait(1.2)
primeAllOriginalsSnapshots()
end)
