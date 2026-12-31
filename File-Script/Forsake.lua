for i, v in pairs({"xeno", "solara", "celery", "nezur", "luna"}) do
    if string.find(identifyexecutor():lower(), v) then
        game:GetService("StarterGui"):SetCore("SendNotification", {Title = "Executor Waning", Text = "Unfortunately, " .. identifyexecutor() .. " won't be able to run many of the features in the script due to its power, goodluck", Duration = 60})
    end
end

pcall(function()
Fixed = loadstring(game:HttpGet("https://raw.githubusercontent.com/Articles-Hub/ROBLOXScript/refs/heads/main/SCRIPT/Fix.lua"))()
fireclickdetector = fireclickdetector or Fixed.fireclickdetector
fireproximityprompt = fireproximityprompt or Fixed.fireproximityprompt
end)

local WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/darkfantasyisreal/Macos-Windui/refs/heads/main/main.luau"))()
WindUI:SetNotificationStyle("MacOS")
WindUI:SetNotificationPosition("TopRight")

local Elements = {}
function SetElementVisible(name, visible)
	local el = Elements[name]
	if not el then return end
	if visible then
		if el.Unlock then pcall(function() el:Unlock() end) end
	else
		if el.Lock then pcall(function() el:Lock() end) end
	end
end

function SetElementValue(name, value)
	local el = Elements[name]
	if el and el.Set then pcall(function() el:Set(value) end) end
	if el and el.Select then pcall(function() el:Select(value) end) end
end
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
local PathfindingService = game:GetService("PathfindingService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local VirtualInputManager = game:GetService("VirtualInputManager")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ProximityPromptService = game:GetService("ProximityPromptService")
local TextChatService = game:GetService("TextChatService")
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local VirtualUser = game:GetService("VirtualUser")
local LocalizationService = game:GetService("LocalizationService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer
local DataPlayers = LocalPlayer:WaitForChild("PlayerData")
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local MainUI = PlayerGui:WaitForChild("MainUI")
Translate = "Translate/Forsaken"
if makefolder then makefolder("Translate") end
if writefile and isfile then
	if not isfile(Translate) then
		local defaultData = {Translate = "N/A", AutoTranslate = false}
		writefile(Translate, HttpService:JSONEncode(defaultData, true))
	end
end
if readfile and isfile and isfile(Translate) then
	config = HttpService:JSONDecode(readfile(Translate))
end
if config then _G.TranslateCountry = config.AutoTranslate end
pcall(function()
	Config = loadstring(game:HttpGet("https://raw.githubusercontent.com/Articles-Hub/ROBLOXScript/refs/heads/main/Translate/Config"))()
	if _G.TranslateCountry then
		local success, countryCode = pcall(function()
		    return LocalizationService:GetCountryRegionForPlayerAsync(LocalPlayer)
		end)

		if success and countryCode then
		    config.Translate = countryCode
		end
	end
	if config and config.Translate then
		if Config and config and config.Translate then
		    local code = Config.getCode(config.Translate)
			local name = Config.getName(config.Translate)
		    if code ~= "N/A" then
		        config.Translate = code
		    end
			if name ~= "Unknown" then
				local oldTranslate = config.Translate
				config.Translate = name
				writefile(Translate, HttpService:JSONEncode(config, true))
				config.Translate = oldTranslate
			end
		end
		local langCode = tostring(config.Translate):lower()
		local success, result = pcall(function()
		    return loadstring(game:HttpGet("https://raw.githubusercontent.com/Articles-Hub/ROBLOXScript/refs/heads/main/Translate/Forsaken/" .. langCode .. ".luau"))()
		end)

		if success and result then
			Translate = result
		end
	end
end)

function stringChar(s)
	return string.char(3, (#s), 0, 0, 0)..s
end

function stringBool(value)
	return string.char(1, value and 1 or 0)
end

_G.ListAsset = {
	["Slash"] = { ["Animation"] = {}, ["Sound"] = {} },
	["Clone"] = { ["Animation"] = {}, ["Sound"] = {} },
	["Punch"] = { ["Animation"] = {}, ["Sound"] = {} },
	["Block"] = { ["Animation"] = {}, ["Sound"] = {} },
	["Gun"] = { ["Animation"] = {}, ["Sound"] = {} },
	["Parry"] = { ["Animation"] = {}, ["Sound"] = {} },
	["Stab"] = { ["Animation"] = {}, ["Sound"] = {} },
	["Corrupt Nature"] = { ["Animation"] = {}, ["Sound"] = {} },
	["Corrupt Energy"] = { ["Animation"] = {}, ["Sound"] = {} },
	["Axe"] = { ["Animation"] = {}, ["Sound"] = {} },
	["Pizza"] = { ["Animation"] = {}, ["Sound"] = {} },
	["Sword"] = { ["Animation"] = {}, ["Sound"] = {} },
	["Skateboard"] = { ["Animation"] = {}, ["Sound"] = {} },
	["Walkspeed Override"] = { ["Animation"] = {}, ["Sound"] = {} },
	["Entanglement"] = { ["Animation"] = {}, ["Sound"] = {} },
	["MassInfection"] = { ["Animation"] = {}, ["Sound"] = {} },
}
_G.Connect = {}
_G.Hookmetamethods = {}
_G.Hookfunction = {}
_G.UpdateBasePart = {}
_G.UpdateParticle = {}
_G.UpdateDecal = {}
_G.Config = {Survivors = {}, Killers = {}}
_G.GetOldBright = {
	["Old"] = {
		Brightness = Lighting.Brightness,
		ClockTime = Lighting.ClockTime,
		FogEnd = Lighting.FogEnd,
		FogStart = Lighting.FogStart,
		GlobalShadows = Lighting.GlobalShadows,
		OutdoorAmbient = Lighting.OutdoorAmbient
	},
	["New"] = {
		Brightness = 2,
		ClockTime = 14,
		FogEnd = 9e9,
		FogStart = 9e9,
		GlobalShadows = false,
		OutdoorAmbient = Color3.fromRGB(128, 128, 128)
	}
}
getgenv().Toggle = {}
function Create(className: string?, props: table?, children: table?)
	local obj = Instance.new(className)
	if props then
		for k, v in pairs(props) do
			pcall(function()
				obj[k] = v
			end)

		end
	end
	if children then
		for _, child in ipairs(children) do
			if typeof(child) == "Instance" then
				child.Parent = obj
			end
		end
	end
	return obj
end

function Connect(Signal, Function)
	local SignalConnect = Signal:Connect(Function)
    table.insert(_G.Connect, SignalConnect)
    return SignalConnect
end

function WaitUntil(getFn, timeout, step)
	timeout = timeout or 5.7
	step = step or 0.15
	local t0 = tick()
	local v = getFn()
	while not v and tick() - t0 < timeout do
		task.wait(step)
		v = getFn()
	end
	return v
end

_G.Test = {}
function t(text)
	if Translate and not Translate[text] then
		table.insert(_G.Test, text)
	end
	return (Translate and Translate[text]) or text
end

function ExportMissingTranslations()
	local result = "{\n"
	local added = {}
	for _, text in ipairs(_G.Test) do
		if not added[text] then
			local formattedText = text:gsub("\\", "\\\\"):gsub('"', '\\"')
			result = result .. '    ["' .. formattedText .. '"] = "",\n'
			added[text] = true
		end
	end
	result = result .. "}"
	return result
end

function foundObject(object, name)
	local targetObject
	local targetName = name:lower():gsub("%s+", "")
	local function check(item)
		if item and item.Name and item.Name:lower():gsub("%s+", ""):find(targetName) then
			targetObject = item
			return true
		end
	end
	if type(object) == "table" then
		for _, parentInstance in pairs(object) do
			if typeof(parentInstance) == "Instance" then
				for _, child in ipairs(parentInstance:GetChildren()) do
					if check(child) then break end
				end
			end
			if targetObject then break end
		end
	elseif typeof(object) == "Instance" then
		for _, child in ipairs(object:GetChildren()) do
			if check(child) then break end
		end
	end
	return targetObject
end

function CooldownReady(ability)
	ability = ability or {}
	ability.Name = ability.Name or "Block"
	ability.NoChange = ability.NoChange or true
	ability.Cooldown = ability.Cooldown or true
	local abilityGui = foundObject(MainUI:FindFirstChild("AbilityContainer"), ability.Name)
	local nochanges = not ability.NoChange or (abilityGui and abilityGui:FindFirstChild("NoChanges"))
	local cooldown = not ability.Cooldown or (abilityGui and abilityGui:FindFirstChild("CooldownTime"))
	if not nochanges then
		return cooldown and cooldown.Text == ""
	end
	return false
end

function GetButtonAbility(ability)
	ability = ability or {}
	ability.Name = ability.Name or "Block"
	local abilityGui = foundObject(MainUI:FindFirstChild("AbilityContainer"), ability.Name)
	if abilityGui then
		return abilityGui
	end
	return nil
end
local Character, RootPart, Humanoid, AnimationTrack, Emotes, Remote, Unreliable
local staminaModule, networkModule, characterreplicationModule, getmouseposModule
function UpdateCharacterRefs()
	Character = LocalPlayer.Character
	RootPart = Character and Character:FindFirstChild("HumanoidRootPart")
	Hitbox = Character and Character:FindFirstChild("QueryHitbox")
	Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
	AnimationTrack = Humanoid and Humanoid:FindFirstChildOfClass("Animator")
end

Connect(LocalPlayer.CharacterAdded, function(char)
	UpdateCharacterRefs()
	char:WaitForChild("HumanoidRootPart", 5)
	char:WaitForChild("Humanoid", 5)
	char:WaitForChild("QueryHitbox", 5)
	UpdateCharacterRefs()
end)

UpdateCharacterRefs()
task.spawn(function()
	while true do
		if not Emotes then
			Emotes = (DataPlayers and DataPlayers:FindFirstChild("Equipped", true) and DataPlayers:FindFirstChild("Equipped", true):FindFirstChild("Emotes", true)) or nil
		end
		if not Remote then
			Remote = (ReplicatedStorage and ReplicatedStorage:FindFirstChild("RemoteEvent", true)) or nil
		end
		if not RemoteFunction then
			RemoteFunction = (ReplicatedStorage and ReplicatedStorage:FindFirstChild("RemoteFunction", true)) or nil
		end
		if not Unreliable then
			Unreliable = (ReplicatedStorage and ReplicatedStorage:FindFirstChild("UnreliableRemoteEvent", true)) or nil
		end
		if require then
			local function safeRequire(parent, path, transform)
				local current = parent
				for _, name in ipairs(path) do
					current = current and current:FindFirstChild(name, true)
				end
				if not current then return nil end
				local module
				local success, res = pcall(require, current)
				if success and res then
					module = res
				elseif typeof(decompile) == "function" then
					local okSrc, src = pcall(decompile, current)
					if okSrc and type(src) == "string" and #src > 10 then
						local okLoad, fn = pcall(loadstring, src)
						if okLoad and fn then
							local okRun, mod = pcall(fn)
							if okRun and mod then module = mod end
						end
					end
				end
				if module then
					if typeof(transform) == "function" then
						return transform(module)
					end
					return module
				end
				return nil
			end
			staminaModule = staminaModule or safeRequire(ReplicatedStorage, {"Systems", "Character", "Game", "Sprinting"})
			networkModule = networkModule or safeRequire(ReplicatedStorage, {"Modules", "Network", "Network"})
			characterreplicationModule = characterreplicationModule or safeRequire(ReplicatedStorage, {"Systems", "Character", "Game", "CharacterReplication"})
			utilModule = utilModule or safeRequire(ReplicatedStorage, {"Modules", "Util"})
			getmouseposModule = getmouseposModule or safeRequire(ReplicatedStorage, {"Systems", "Player", "Miscellaneous", "GetPlayerMousePosition"}, function(module)
				return module.GetMousePos
			end)
			
			local function AddConfigList(name, faction)
				if typeof(faction) ~= "string" or typeof(name) ~= "string" then return end
				local cleanFaction = faction:lower()
				local targetFolder = cleanFaction:find("survivor") and "Survivors" or cleanFaction:find("killer") and "Killers"
				if not targetFolder then return end
				local targetTable = _G.Config[targetFolder]
				if targetTable and not targetTable[name] then
					targetTable[name] = safeRequire(ReplicatedStorage, {"Assets", targetFolder, name, "Config"})
				end
			end
			
			AddConfigList("Taph", "survivor")
			AddConfigList("Azure", "killer")
		end
		task.wait(1)
	end
end)

function foundConfigList(name, faction)
	if typeof(faction) ~= "string" or typeof(name) ~= "string" then return end
	local cleanFaction = faction:lower()
	local targetFolder = cleanFaction:find("survivor") and "Survivors" or cleanFaction:find("killer") and "Killers"
	if not targetFolder then return end
	local targetTable = _G.Config[targetFolder]
	if targetTable and not targetTable[name] then
		return targetTable[name]
	end
	return nil
end

function Distance(pos)
	if RootPart then
		return (RootPart.Position - pos).Magnitude
	end
end

function Wallcheck(myRoot, targetRoot)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {Character, targetRoot.Parent}
    local direction = targetRoot.Position - myRoot.Position
    local result = workspace:Raycast(myRoot.Position, direction, params)
    if not result then
        return true
    end
    return result.Instance:IsDescendantOf(targetRoot.Parent)
end

function RootPartLock(lock)
	if lock then
        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        if RootPart then
            local objectCF = Camera.CFrame
            RootPart.CFrame = CFrame.new(RootPart.Position, Vector3.new(
                objectCF.LookVector.X + RootPart.Position.X,
                RootPart.Position.Y,
                objectCF.LookVector.Z + RootPart.Position.Z
            ))
        end
    else
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    end
end

function TryAbility(name)
	if networkModule then
		networkModule:FireServerConnection("UseActorAbility", "REMOTE_EVENT", name)
	else
		Remote:FireServer("UseActorAbility", {buffer.fromstring(stringChar(name))})
	end
end

function HasSound(character, folder, listTrue)
    local soundList = _G.ListAsset[folder] and _G.ListAsset[folder].Sound
    if not soundList then return false end
    for _, sound in ipairs(character:GetDescendants()) do
        if sound:IsA("Sound") and sound.IsPlaying then
            local soundId = tostring(sound.SoundId):match("%d+")
            if soundId and soundList[soundId] then
                return true
            end
        end
    end
    return false
end

function HasAnimation(humanoid, folder, listTrue)
    local animationList = _G.ListAsset[folder] and _G.ListAsset[folder].Animation
    if not animationList then return false end
    local animator = humanoid and humanoid:FindFirstChildOfClass("Animator")
    if not animator then
        return false
    end
    for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
        local animId = tostring(track.Animation.AnimationId):match("%d+")
        if animId and animationList[animId] then
            return true, track
        end
    end
    return false
end

function AddedSound(character, folder, listTrue, func)
    listTrue = listTrue or false
    func = func or function() end
    if not character or not character.Parent then return end
    local function checkSound(sound)
        if not sound:IsA("Sound") then return end
        local soundId = tostring(sound.SoundId):match("%d+")
        if not soundId then return end
        local soundList = _G.ListAsset[folder] and _G.ListAsset[folder].Sound
        if not soundList then return end
        local found = soundList[soundId]
        if found then
            task.spawn(func, sound)
        end
    end
    for _, descendant in ipairs(character:GetDescendants()) do
        if descendant:IsA("Sound") and descendant.IsPlaying then
            checkSound(descendant)
        end
    end
    character.DescendantAdded:Connect(function(descendant)
        if descendant:IsA("Sound") and descendant.IsPlaying then
            checkSound(descendant)
        end
    end)
end

function AddedAnimation(humanoid, folder, listTrue, func)
    listTrue = listTrue or false
    func = func or function() end
    if not humanoid or not humanoid:IsA("Humanoid") or not humanoid.Parent then return end
    local animator = humanoid:WaitForChild("Animator", 10)
	if not animator then return end
    animator.AnimationPlayed:Connect(function(track)
        if not track or not track.Animation then return end
        local animId = tostring(track.Animation.AnimationId):match("%d+")
        if not animId then return end
        local animationList = _G.ListAsset[folder] and _G.ListAsset[folder].Animation
        if not animationList then return end
        local found = animationList[animId]
        if found then
            task.spawn(func, track)
        end
    end)
end

function IsOverlapping(a, b)
	local aPos, aSize = a.AbsolutePosition, a.AbsoluteSize
	local bPos, bSize = b.AbsolutePosition, b.AbsoluteSize
	return not (aPos.X + aSize.X < bPos.X or aPos.X > bPos.X + bSize.X or aPos.Y + aSize.Y < bPos.Y or aPos.Y > bPos.Y + bSize.Y)
end

function getAttributes(object, name)
	if not (object and object.Parent) then
		return
	end
	name = name:lower()
	for i, v in pairs(object:GetAttributes()) do
		if i:lower():find(name) then
			return v, i
		end
	end
end

function ConnectPropertyChanged(instance, propOrAttr, fn, signalType)
    if not (instance and fn) then return end
    local ok, signal
    if signalType == "Attribute" then
        ok, signal = pcall(function()
	        local foundAttributes = getAttributes(instance, propOrAttr) or nil
            return instance:GetAttributeChangedSignal(foundAttributes)
        end)
    elseif signalType == "Changed" then
        ok, signal = pcall(function()
            return instance.Changed
        end)
    else
        ok, signal = pcall(function()
            return instance:GetPropertyChangedSignal(propOrAttr)
        end)

    end
    if ok and signal then
        return Connect(signal, fn)
    end
end

_G.UpdateBasePart = _G.UpdateBasePart or setmetatable({}, {__mode = "k"})
_G.UpdateDecal = _G.UpdateDecal or setmetatable({}, {__mode = "k"})
_G.UpdateParticle = _G.UpdateParticle or setmetatable({}, {__mode = "k"})
_G.UpdateMesh = _G.UpdateMesh or setmetatable({}, {__mode = "k"})

function SetTerrain()
	pcall(function()
		if not _G.AntiLag then return end
		local Terrain = workspace:FindFirstChildOfClass("Terrain")
		if Terrain then
			pcall(function() Terrain.WaterWaveSize = 0 end)
			pcall(function() Terrain.WaterWaveSpeed = 0 end)
			pcall(function() Terrain.WaterReflectance = 0 end)
			pcall(function() Terrain.WaterTransparency = 1 end)
		end
		pcall(function() Lighting.GlobalShadows = false end)
		pcall(function() Lighting.FogEnd = 9e9 end)
		pcall(function() Lighting.FogStart = 9e9 end)
		pcall(function() Lighting.Technology = Enum.Technology.Compatibility end)
		for _, effect in ipairs(Lighting:GetChildren()) do
			pcall(function()
				if effect:IsA("PostEffect") then
					effect.Enabled = false
				end
			end)
		end
	end)
end

function IsEspProtected(obj)
	if not obj then return true end
	if EspCache and EspCache[obj] then return true end
	if EspTracked and EspTracked[obj] then return true end
	local parent = obj.Parent
	while parent and parent ~= game do
		if EspCache and EspCache[parent] then return true end
		if EspTracked and EspTracked[parent] then return true end
		if parent.Name == "Players" and parent.Parent == workspace then
			return true
		end
		parent = parent.Parent
	end
	if obj:IsA("Highlight") then
		return true
	end
	return false
end

function RemoveLagTo(obj)
	if not obj then return end
	pcall(function()
		if IsEspProtected(obj) then return end
		if _G.AntiLag then
			if obj:IsA("ForceField") or obj:IsA("Sparkles") or obj:IsA("Smoke") or obj:IsA("Fire") or obj:IsA("Beam") or obj:IsA("Explosion") then
				pcall(function() obj:Destroy() end)
				return
			end
			if obj:IsA("PostEffect") then
				pcall(function() obj.Enabled = false end)
				return
			end
			if obj:IsA("BasePart") then
				if not _G.UpdateBasePart[obj] then
					_G.UpdateBasePart[obj] = {
						Material = obj.Material,
						Color = obj.Color,
						Reflectance = obj.Reflectance,
						CastShadow = obj.CastShadow
					}
				end
				pcall(function() obj.Reflectance = 0 end)
				pcall(function() obj.CastShadow = false end)
				pcall(function() obj.Material = Enum.Material.SmoothPlastic end)
				if _G.AntiLagMode == "Whiten" then
					pcall(function() obj.Color = Color3.fromRGB(163, 162, 165) end)
				end
			elseif obj:IsA("Decal") or obj:IsA("Texture") then
				if not _G.UpdateDecal[obj] then
					_G.UpdateDecal[obj] = obj.Transparency
				end
				pcall(function() obj.Transparency = 1 end)
			elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") then
				if not _G.UpdateParticle[obj] then
					_G.UpdateParticle[obj] = obj.Enabled
				end
				pcall(function() obj.Enabled = false end)
			elseif obj:IsA("SpecialMesh") then
				if not _G.UpdateMesh[obj] then
					_G.UpdateMesh[obj] = obj.TextureId
				end
				pcall(function() obj.TextureId = "" end)
			end
		else
			if obj:IsA("BasePart") and _G.UpdateBasePart[obj] then
				local data = _G.UpdateBasePart[obj]
				pcall(function() obj.Material = data.Material end)
				pcall(function() obj.Color = data.Color end)
				pcall(function() obj.Reflectance = data.Reflectance end)
				pcall(function() obj.CastShadow = data.CastShadow end)
				_G.UpdateBasePart[obj] = nil
			elseif (obj:IsA("Decal") or obj:IsA("Texture")) and _G.UpdateDecal[obj] then
				pcall(function() obj.Transparency = _G.UpdateDecal[obj] end)
				_G.UpdateDecal[obj] = nil
			elseif (obj:IsA("ParticleEmitter") or obj:IsA("Trail")) and _G.UpdateParticle[obj] then
				pcall(function() obj.Enabled = _G.UpdateParticle[obj] end)
				_G.UpdateParticle[obj] = nil
			elseif obj:IsA("SpecialMesh") and _G.UpdateMesh[obj] then
				pcall(function() obj.TextureId = _G.UpdateMesh[obj] end)
				_G.UpdateMesh[obj] = nil
			end
		end
	end)
end

Connect(workspace.DescendantAdded, function(v)
	if not _G.AntiLag then return end
	task.defer(function()
		pcall(RemoveLagTo, v)
	end)
end)

task.spawn(function()
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local function norm(s) return tostring(s or ""):lower():gsub("%s+", "") end

	local function findChildNorm(p, w)
		if not p then return end
		w = norm(w)
		for _, c in ipairs(p:GetChildren()) do
			if norm(c.Name) == w then return c end
		end
	end

	local function flatten(node, out, seen)
		out, seen = out or {}, seen or {}
		if type(node) == "string" or type(node) == "number" then
			local id = tostring(node):match("%d+")
			if id and not seen[id] then seen[id], out[#out + 1] = true, id end
		elseif type(node) == "table" then
			for _, v in pairs(node) do flatten(v, out, seen) end
		end
		return out
	end

	local function resolveKind(k)
		k = norm(k or "Animations")
		return (k == "sounds" or k == "sound" or k == "soundkey") and "Sounds" or "Animations"
	end

	local function getRoot(cfg, isSound)
		if not cfg then return end
		local ok, m = pcall(require, cfg)
		if not ok or type(m) ~= "table" then return end
		local r = isSound and (m.Sounds or m.SoundKey or m.Sound or m.sounds)
			or (m.Animations or m.AnimationKey or m.Animation or m.animations)
		return type(r) == "table" and r or nil
	end

	local function readAsset(cfg, keyPath, kind)
		local root = getRoot(cfg, resolveKind(kind) == "Sounds")
		if not root then return end
		local parts = tostring(keyPath):split("/")
		if #parts > 1 then
			local p1 = norm(parts[1])
			local subRoot = root[parts[1]]
			if not subRoot then
				for k, v in pairs(root) do
					if norm(k) == p1 then subRoot = v break end
				end
			end
			root, keyPath = subRoot, parts[2]
			if type(root) ~= "table" then return end
		end
		local keyN, fuzzy = norm(keyPath), {}
		for k, v in pairs(root) do
			if norm(k) == keyN then return v end
		end
		if root[keyPath] ~= nil then return root[keyPath] end
		for k, v in pairs(root) do
			local nk = norm(k)
			if nk:find(keyN, 1, true) or keyN:find(nk, 1, true) then fuzzy[#fuzzy + 1] = v end
		end
		return #fuzzy > 0 and fuzzy or nil
	end

	local cache = { Animations = {}, Sounds = {} }
	_G.AttackIdToName, _G.AttackIdToWindup, _G.AttackIdToLinger = {}, {}, {}
	_G.NamePhase, _G.ListAsset = _G.NamePhase or {}, _G.ListAsset or {}

	local phases = { timeout = "timeout", collide = "collide", miss = "miss", loop = "loop", lunge = "lunge", start = "start", hit = "hit", ["end"] = "miss", stop = "miss" }
	local function phaseOf(ak)
		ak = tostring(ak):lower()
		for kw, res in pairs(phases) do
			if ak:find(kw, 1, true) then return res end
		end
	end

	local function getNameBag(char, list)
		_G.NamePhase[char] = _G.NamePhase[char] or {}
		local b = _G.NamePhase[char][list] or {}
		b.Animation, b.Sound = b.Animation or {}, b.Sound or {}
		_G.NamePhase[char][list] = b
		return b
	end

	local function eachCharCfg(teamKind, charName, fn)
		local assets = ReplicatedStorage:FindFirstChild("Assets")
		if not assets then return end
		local tName = teamKind == "Killer" and "Killers" or "Survivors"
		local skins = assets:FindFirstChild("Skins")
		local fSkins = skins and findChildNorm(skins, tName)
		local cSkins = fSkins and findChildNorm(fSkins, charName)
		if cSkins then
			for _, s in ipairs(cSkins:GetChildren()) do
				fn(s:FindFirstChild("Config"), charName .. "_Skin_" .. s.Name)
			end
		end
		local fDef = findChildNorm(assets, tName)
		local cDef = fDef and findChildNorm(fDef, charName)
		if cDef then
			fn(cDef:FindFirstChild("Config"), charName .. "_Def_" .. cDef.Name)
		end
	end

	local function Fill(folder, sub, idSet)
		_G.ListAsset[folder] = _G.ListAsset[folder] or { Animation = {}, Sound = {} }
		local target = _G.ListAsset[folder][sub] or {}
		_G.ListAsset[folder][sub] = target
		for id in pairs(idSet) do
			if target[id] == nil then target[id] = true end
		end
	end

	local function NewSearch(charName, entries, kind, teamKind, listName)
		if not ReplicatedStorage:FindFirstChild("Assets") then return {} end
		if type(entries) == "string" then entries = { entries } end
		kind = resolveKind(kind)
		local first = entries[1]
		listName = listName or tostring((type(first) == "table" and first[1] or first) or "Unknown")
		local bag, results, seen = cache[kind], {}, {}
		local nameBag = getNameBag(charName, listName)

		for _, entry in ipairs(entries) do
			local isTbl = type(entry) == "table"
			local abilityKey = isTbl and entry[1] or entry
			local windup = isTbl and entry[2] or 0
			local linger = isTbl and entry[3] or 0.36
			local uKind = resolveKind(isTbl and entry[4] or kind)
			local slot = abilityKey .. "@" .. uKind

			eachCharCfg(teamKind, charName, function(cfg, key)
				if not cfg then return end
				bag[key] = bag[key] or {}
				local got = bag[key][slot]
				if got == nil then
					got = readAsset(cfg, abilityKey, uKind) or false
					bag[key][slot] = got
				end
				if got and got ~= false then
					local phase = phaseOf(abilityKey)
					local pBag = nameBag[uKind == "Sounds" and "Sound" or "Animation"]
					if phase then pBag[phase] = pBag[phase] or {} end

					for _, id in ipairs(flatten(got)) do
						if phase then pBag[phase][id] = true end
						if not seen[id] then
							seen[id], results[#results + 1] = true, id
							_G.AttackIdToName[id], _G.AttackIdToWindup[id], _G.AttackIdToLinger[id] = abilityKey, windup, linger
						end
					end
				end
			end)
		end
		return results
	end

	local function MassIdSearch(charMap, kind, teamKind, listName)
		local seen, all = {}, {}
		kind = resolveKind(kind)
		for charName, entries in pairs(charMap) do
			for _, id in ipairs(NewSearch(charName, entries, kind, teamKind or "Killer", listName)) do
				if not seen[id] then seen[id], all[#all + 1] = true, id end
			end
		end
		return all, seen
	end

	local function runPhase(charMap, listName, teamKind, sub)
		if not ReplicatedStorage:FindFirstChild("Assets") then return end
		teamKind, listName, sub = teamKind or "Killer", listName or "Unknown", sub or "Animation"
		local idSet = {}
		for charName, entry in pairs(charMap) do
			local findKey, allow = entry[1], entry[2]
			if type(findKey) == "string" then
				local allowSet = { start = true, loop = true, miss = true, hit = true }
				if type(allow) == "table" then
					allowSet = {}
					for _, p in ipairs(allow) do allowSet[tostring(p):lower()] = true end
				end
				local findN = norm(findKey)
				local pBag = getNameBag(charName, listName)[sub]
				eachCharCfg(teamKind, charName, function(cfg)
					local root = getRoot(cfg, sub == "Sound")
					if not root then return end
					for k, v in pairs(root) do
						local nk = norm(k)
						if nk:find(findN, 1, true) or findN:find(nk, 1, true) then
							local phase = phaseOf(k)
							if phase and allowSet[phase] then
								pBag[phase] = pBag[phase] or {}
								for _, id in ipairs(flatten(v)) do
									pBag[phase][id], idSet[id], _G.AttackIdToName[id] = true, true, tostring(k)
								end
							end
						end
					end
				end)
			end
		end
		Fill(listName, sub, idSet)
	end

	local assets
	for _ = 1, 50 do
		assets = ReplicatedStorage:FindFirstChild("Assets")
		if assets and findChildNorm(assets, "Killers") then break end
		task.wait(0.2)
	end
	if not assets then return end

	local function run(team, folder, kind, map)
		local k = resolveKind(kind)
		local _, set = MassIdSearch(map, k, team, folder)
		Fill(folder, k == "Sounds" and "Sound" or "Animation", set)
	end

	local tasks = {
		Killer = {
			{ "Slash", "Animations", { Slasher = {"Slash", "EnragedSlash"}, c00lkidd = "Attack", JohnDoe = "Slash", Sixer = {"Slash/Slash", "Slash/Bite"}, Noli = "Stab", ["1x1x1x1"] = "Slash", Nosferatu = "Slash", Azure = {"Slash", "GolemSlash"} } },
			{ "Slash", "Sounds", { Slasher = "Hit", c00lkidd = "Hit", JohnDoe = "Hit", Noli = "Hit", ["1x1x1x1"] = "Hit", Sixer = "Hit", Nosferatu = "Hit", Azure = "Slash" } },
			{ "Clone", "Animations", { Slasher = {"Slash", "EnragedSlash", "GashingWoundStart"}, c00lkidd = {"Attack", "WalkspeedOverrideLoop", "WalkspeedOverrideLunge"}, JohnDoe = "Slash", Sixer = {"Slash/Slash", "Slash/Bite", "DemonicPursuitStart", "DemonicPursuitLoop", "DemonicPursuitLunge"}, Noli = {"Stab", "VoidRush/StartCharge", "VoidRush/LoopCharge", "VoidRush/StartDashInit", "VoidRush/LoopDashInit"}, ["1x1x1x1"] = "Hit", Nosferatu = "Hit", Azure = {"Slash", "GolemSlash"} } },
			{ "Clone", "Sounds", { Slasher = "Hit", c00lkidd = {"Hit", "WalkspeedOverrideLoop", "WalkspeedOverrideStart"}, JohnDoe = "Hit", Noli = {"Hit", "VoidRushLoop", "VoidRushDashLoop"}, ["1x1x1x1"] = "Hit", Nosferatu = "Hit", Azure = "Slash" } },
			{ "Corrupt Nature", "Animations", { c00lkidd = "CorruptNature" } },
			{ "Corrupt Energy", "Animations", { JohnDoe = "CorruptEnergy" } },
			{ "MassInfection", "Animations", { ["1x1x1x1"] = "MassInfection" } },
			{ "Entanglement", "Animations", { ["1x1x1x1"] = "Entanglement" } },
		},
		Survivor = {
			{ "Punch", "Animations", { Guest1337 = {"Punch", "ParryPunch", "CriticalPunch"} } },
			{ "Parry", "Animations", { Guest1337 = {"ParryPunch", "Punch"}, Shedletsky = "Slash", JaneDoe = "Axe", Chance = {"AimGun"}, TwoTime = {"Stab", "LungeStart", "LungeLoop"} } },
			{ "Parry", "Sounds", { Guest1337 = {"CriticalPunch", "Parry", "Punch"}, TwoTime = {"Stab", "CrouchStab"} } },
			{ "Stab",  "Animations", { TwoTime = {"Stab", "LungeLoop"} } },
			{ "Block", "Animations", { Guest1337 = "Block" } },
			{ "Axe", "Animations", { JaneDoe = "Axe" } },
			{ "Sword", "Animations", { Shedletsky = "Slash" } },
			{ "Pizza", "Animations", { Elliot = {"ThrowPizza", "Pizza"} } },
			{ "Gun", "Animations", { Chance = {"AimGun"} } },
			{ "Skateboard", "Animations", { Veeronica = {"Sk8Skating", "Sk8Start"} } },
		}
	}

	for team, list in pairs(tasks) do
		for _, t in ipairs(list) do
			run(team, t[1], t[2], t[3])
		end
	end

	local wsMap = { c00lkidd = { "WalkspeedOverride", { "start", "loop", "miss", "hit", "lunge", "timeout", "collide" } } }
	runPhase(wsMap, "Walkspeed Override", "Killer", "Animation")
	runPhase(wsMap, "Walkspeed Override", "Killer", "Sound")
	_G.MassIdSearch, _G.NewSearch, _G.runPhase = MassIdSearch, NewSearch, runPhase
end)

local activeMonitors = {}
local descendantAddedConn = nil
function monitorHighlight(h)
    if not h or activeMonitors[h] then return end
    local connections = {}
    local prevState = false
    local function cleanup()
        for _, conn in ipairs(connections) do
            if conn and conn.Connected then conn:Disconnect() end
        end
        activeMonitors[h] = nil
    end

    local function adorneeIsPlayerCharacter()
        local adornee = h.Adornee
        if not adornee or not Character then return false end
        return adornee == Character or adornee:IsDescendantOf(Character)
    end

    local function triggerSprint()
        local sprintBtn = MainUI and MainUI:FindFirstChild("SprintingButton", true)
        if sprintBtn and typeof(getconnections) == "function" then
            for _, conn in pairs(getconnections(sprintBtn.MouseButton1Down)) do
                pcall(function() conn.Function() end)
            end
        else
            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.LeftShift, false, game)
            task.delay(0.03, function()
                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.LeftShift, false, game)
            end)
        end
    end

    local function onChanged()
        if not _G.AutoSkateboard then return end
        if not h or not h.Parent then
            cleanup()
            return
        end
        local currState = adorneeIsPlayerCharacter()
        if not prevState and currState then
            triggerSprint()
        end
        prevState = currState
    end
    local propConn = ConnectPropertyChanged(h, "Adornee", onChanged)
    if propConn then table.insert(connections, propConn) end
    table.insert(connections, h.AncestryChanged:Connect(function(_, parent)
        if not parent then
            cleanup()
        else
            onChanged()
        end
    end))
    activeMonitors[h] = cleanup
    task.spawn(onChanged)
end

function autoVeeronica(toggle)
    if toggle then
        if descendantAddedConn then return end
        local assets = ReplicatedStorage:WaitForChild("Assets", 5)
        local survivors = assets and assets:WaitForChild("Survivors", 5)
        local veeronica = survivors and survivors:WaitForChild("Veeronica", 5)
        local behaviorFolder = veeronica and veeronica:WaitForChild("Behavior", 5)
        if not behaviorFolder then return end
        for _, obj in ipairs(behaviorFolder:GetDescendants()) do
            if obj:IsA("Highlight") then
                monitorHighlight(obj)
            end
        end
        descendantAddedConn = behaviorFolder.DescendantAdded:Connect(function(child)
            if child:IsA("Highlight") then
                monitorHighlight(child)
            end
        end)
    else
        if descendantAddedConn and descendantAddedConn.Connected then
            descendantAddedConn:Disconnect()
        end
        descendantAddedConn = nil
        for h, cleanup in pairs(activeMonitors) do
            if type(cleanup) == "function" then
                pcall(cleanup)
            end
        end
        table.clear(activeMonitors)
    end
end

local LocalCharacter, LocalRoot, GameMap
function RefreshCharacter()
	LocalCharacter = LocalPlayer.Character
	if not LocalCharacter then
		LocalRoot = nil
		return
	end
	local hum = LocalCharacter:FindFirstChildOfClass("Humanoid")
	LocalRoot = (hum and hum.RootPart) or LocalCharacter:FindFirstChild("HumanoidRootPart")
end

function RefreshMap()
	local map = workspace:FindFirstChild("Map")
	local ingame = map and map:FindFirstChild("Ingame")
	GameMap = ingame and ingame:FindFirstChild("Map") or nil
end

local AutoGens = _G.AutoGens or {}
_G.AutoGens = AutoGens
AutoGens.Enabled = AutoGens.Enabled == true
AutoGens.Cooldown = tonumber(AutoGens.Cooldown) or 4
AutoGens.UseLegacy = AutoGens.UseLegacy == true
AutoGens.SpeedUp = AutoGens.SpeedUp ~= false
AutoGens.Solving = false
AutoGens.Sessions = AutoGens.Sessions or {}
AutoGens.RNG = Random.new()
AutoGens.Controller = nil
AutoGens.LockBoardModule = nil
AutoGens.SoundsModule = nil
AutoGens.GearsHandler = nil
AutoGens.ContextActionService = nil
AutoGens.UsesNewSystem = false
AutoGens.Installing = false

function GetValue(name, returnInstance)
	if name == "AutoGeneratorPuzzle" then
		if returnInstance then
			return {
				Value = AutoGens.Enabled == true,
				GetPropertyChangedSignal = function()
					local b = Instance.new("BindableEvent")
					return b.Event
				end,
			}
		end
		return AutoGens.Enabled == true
	elseif name == "GeneratorCooldown" then
		if returnInstance then
			return {
				GetAttribute = function(_, attr)
					if attr == "MinValue" then
						return 1.5
					end
					if attr == "CurrentSpeed" then
						return 0.05
					end
					return nil
				end,
			}
		end
		return tonumber(AutoGens.Cooldown) or 4
	elseif name == "SpeedUpNearby" or name == "SpeedUpCooldown" then
		return AutoGens.SpeedUp == true
	elseif name == "require" then
		return not AutoGens.UseLegacy
	end
	return nil
end

function AutoGens:GenCheck()
	RefreshCharacter()
	return (not self.Solving) or (not LocalCharacter) or (not GetValue("AutoGeneratorPuzzle"))
end

function AutoGens:IsProgressUiName(name)
	if type(name) ~= "string" then return false end
	local n = name:lower()
	return n:find("progress", 1, true)
		or n:find("fill", 1, true)
		or n:find("bar", 1, true)
		or n:find("percent", 1, true)
		or n:find("meter", 1, true)
		or n == "size"
end

function AutoGens:ReadUiSizeProgress(gui)
	if not gui or not gui:IsA("GuiObject") then
		return nil
	end
	if not self:IsProgressUiName(gui.Name) then
		return nil
	end
	local sx = gui.Size and gui.Size.X and gui.Size.X.Scale
	local sy = gui.Size and gui.Size.Y and gui.Size.Y.Scale
	if typeof(sx) == "number" and sx >= 0 and sx <= 1.05 then
		return math.clamp(sx, 0, 1)
	end
	if typeof(sy) == "number" and sy >= 0 and sy <= 1.05 then
		return math.clamp(sy, 0, 1)
	end
	if gui.Parent and gui.Parent:IsA("GuiObject") then
		local pw = gui.Parent.AbsoluteSize.X
		if pw and pw > 1 then
			local ratio = gui.AbsoluteSize.X / pw
			if ratio >= 0 and ratio <= 1.05 then
				return math.clamp(ratio, 0, 1)
			end
		end
	end
	return nil
end

function AutoGens:FindProgressUi(root)
	if not root then return nil end
	local best, bestScore = nil, -1
	local function score(obj)
		if not obj or not obj:IsA("GuiObject") then return -1 end
		if not self:IsProgressUiName(obj.Name) then return -1 end
		local n = obj.Name:lower()
		local s = 0
		if n:find("progress", 1, true) then s = s + 5 end
		if n:find("fill", 1, true) then s = s + 4 end
		if n:find("bar", 1, true) then s = s + 3 end
		if n:find("percent", 1, true) then s = s + 3 end
		if n:find("meter", 1, true) then s = s + 3 end
		if n == "size" then s = s + 2 end
		return s
	end

	local function consider(obj)
		local s = score(obj)
		if s > bestScore then
			bestScore = s
			best = obj
		end
	end
	if root:IsA("GuiObject") then consider(root) end
	for _, d in ipairs(root:GetDescendants()) do
		consider(d)
	end
	if bestScore < 2 then
		return nil
	end
	return best
end
AutoGens.CompletedGens = AutoGens.CompletedGens or setmetatable({}, { __mode = "k" })
function AutoGens:MarkGeneratorComplete(object)
	if not object then return end
	if self.CompletedGens[object] then return end
	self.CompletedGens[object] = true
	if _G.EspGenerator and type(UpdateGeneratorEsp) == "function" then
		pcall(function()
			UpdateGeneratorEsp(object, true)
		end)
	end
end

function AutoGens:IsGeneratorMarkedComplete(object)
	return object and self.CompletedGens and self.CompletedGens[object] == true
end

function AutoGens:GetUiProgressFromRoot(root)
	if not root then return nil, nil end
	local ui = self:FindProgressUi(root)
	if not ui then return nil, nil end
	local p = self:ReadUiSizeProgress(ui)
	if p then return p, ui end
	return nil, nil
end

function AutoGens:GetGeneratorProgress(object)
	if not object then return nil end
	if self:IsGeneratorMarkedComplete(object) then
		return 1, object
	end
	local puzzle = PlayerGui and PlayerGui:FindFirstChild("PuzzleUI")
	if puzzle then
		local p, ui = self:GetUiProgressFromRoot(puzzle)
		if p ~= nil then return p, ui end
	end
	for _, d in ipairs(object:GetDescendants()) do
		if d:IsA("BillboardGui") or d:IsA("SurfaceGui") then
			local p, ui = self:GetUiProgressFromRoot(d)
			if p ~= nil then return p, ui end
		end
	end
	return nil, nil
end

function AutoGens:IsGeneratorComplete(object)
	if self:IsGeneratorMarkedComplete(object) then
		return true
	end
	local p = self:GetGeneratorProgress(object)
	if p == nil then
		return false
	end
	return p >= 0.99
end

function AutoGens:WatchProgressUi(object, onComplete)
	if self._ProgressWatch then
		for _, c in ipairs(self._ProgressWatch) do
			pcall(function() c:Disconnect() end)
		end
	end
	self._ProgressWatch = {}
	local fired = false
	local seenProgress = false
	local minSeen = 1
	local lastUiProgress = 0
	local function tryComplete(reason)
		if fired then return end
		if not seenProgress then return end
		if lastUiProgress < 0.95 and reason ~= "scale1" then return end
		fired = true
		onComplete()
	end

	local function onProgressValue(p)
		if p == nil then return end
		seenProgress = true
		if p < minSeen then minSeen = p end
		lastUiProgress = p
		if p >= 0.99 and minSeen < 0.98 then
			tryComplete("scale1")
		elseif p >= 0.99 and minSeen >= 0.98 then
			return
		end
	end

	local function hookGui(inst)
		if not inst or not inst:IsA("GuiObject") then return end
		if not self:IsProgressUiName(inst.Name) then return end
		local c = inst:GetPropertyChangedSignal("Size"):Connect(function()
			onProgressValue(self:ReadUiSizeProgress(inst))
		end)

		table.insert(self._ProgressWatch, c)
		onProgressValue(self:ReadUiSizeProgress(inst))
	end

	local function hookRoot(root)
		if not root then return end
		local ui = self:FindProgressUi(root)
		if ui then hookGui(ui) end
		for _, d in ipairs(root:GetDescendants()) do
			if d:IsA("GuiObject") and self:IsProgressUiName(d.Name) then
				hookGui(d)
			end
		end
		local c = root.DescendantAdded:Connect(function(d)
			if d:IsA("GuiObject") and self:IsProgressUiName(d.Name) then
				hookGui(d)
			end
		end)

		table.insert(self._ProgressWatch, c)
	end
	local puzzle = PlayerGui and PlayerGui:FindFirstChild("PuzzleUI")
	if puzzle then
		hookRoot(puzzle)
	end
	local cPuzzle = PlayerGui.ChildAdded:Connect(function(ch)
		if ch.Name == "PuzzleUI" then
			task.defer(function() hookRoot(ch) end)
		end
	end)

	table.insert(self._ProgressWatch, cPuzzle)
	local cRem = PlayerGui.ChildRemoved:Connect(function(ch)
		if ch.Name == "PuzzleUI" and object and object.Parent then
			task.defer(function()
				if seenProgress and lastUiProgress >= 0.95 and minSeen < 0.9 then
					tryComplete("ui_close")
				end
			end)

		end
	end)

	table.insert(self._ProgressWatch, cRem)
	task.spawn(function()
		while object and object.Parent and self._ProgressWatch and not fired do
			local p = select(1, self:GetGeneratorProgress(object))
			if p ~= nil then
				onProgressValue(p)
			end
			task.wait(0.2)
		end
	end)

	if object then
		for _, d in ipairs(object:GetDescendants()) do
			if d:IsA("BillboardGui") or d:IsA("SurfaceGui") then
				hookRoot(d)
			end
		end
		local cDesc = object.DescendantAdded:Connect(function(d)
			if d:IsA("BillboardGui") or d:IsA("SurfaceGui") then
				task.defer(function() hookRoot(d) end)
			elseif d:IsA("GuiObject") and self:IsProgressUiName(d.Name) then
				hookGui(d)
			end
		end)

		table.insert(self._ProgressWatch, cDesc)
	end
end

function AutoGens:GetDelay()
    local Cooldown = tonumber(GetValue("GeneratorCooldown")) or 2
    local CooldownInstance = GetValue("GeneratorCooldown",true)
    local IsNear = self:IsPlayersNear(32)
    local GenCD = (not IsNear and GetValue("SpeedUpCooldown") and Cooldown > 2 and CooldownInstance and CooldownInstance:GetAttribute("MinValue")) or Cooldown
    GenCD = math.max(tonumber(GenCD) or Cooldown,0.25)
    return self.RNG:NextNumber(GenCD - 0.1 * GenCD,GenCD + 0.1 * GenCD)
end

function AutoGens:GetStepDelay()
    local CooldownInstance = GetValue("GeneratorCooldown",true)
    local Step = CooldownInstance and CooldownInstance:GetAttribute("CurrentSpeed")
    return math.max(tonumber(Step) or 0.05,0.01)
end

function AutoGens:IsAlive(Key)
    return self.Sessions ~= nil and self.Sessions[Key] ~= nil
end

function AutoGens:BlockInputObject(Input)
    if not Input or Input.__Blocked then
        return
    end
    Input.__Blocked = true
    if typeof(Input.__disableConsole) == "function" then
        Input:__disableConsole()
    end
    local Connections = Input.__connections
    if typeof(Connections) == "table" then
        for i,Connection in Connections do
            if typeof(Connection) == "RBXScriptConnection" then
                Connection:Disconnect()
            end
        end
        table.clear(Connections)
    end
end

function AutoGens:GetGearsCount()
    if not self.GearsHandler then
        local Module = ReplicatedStorage:FindFirstChild("GearsClientHandler", true)
        if not Module then
            return nil
        end
        self.GearsHandler = require(Module)
    end
    return self.GearsHandler:Get()
end

function AutoGens:LegacyLoop()
    if GetValue("require") then
        return
    end
    if self.Solving or not GameMap then
        return
    end
    if not LocalRoot or LocalRoot.Anchored == true then
        return
    end
    for i,Object in GameMap:QueryDescendants("Model#Generator:has(#Main)") do
        local Main = Object:FindFirstChild("Main")
        if Main and (Main.Position - LocalRoot.Position).Magnitude < 6.7 then
            local Remotes = Object:FindFirstChild("Remotes")
            local Progress = Remotes and Object:FindFirstChild("Progress")
            local RemoteEvent = Progress and Remotes:FindFirstChildOfClass("RemoteEvent")
            if RemoteEvent and PlayerGui:FindFirstChild("PuzzleUI") then
                task.spawn(function()
                    self.Solving = true
                    local done = false
                    local function markComplete()
                        if done then return end
                        done = true
                        self:MarkGeneratorComplete(Object)
                        self.Solving = false
                    end
                    self:WatchProgressUi(Object, markComplete)
                    if self:IsGeneratorComplete(Object) then
                        markComplete()
                        return
                    end
                    while PlayerGui:FindFirstChild("PuzzleUI") and not self:GenCheck() and not done do
                        if self:IsGeneratorComplete(Object) then
                            markComplete()
                            break
                        end
                        local IsNear = self:IsPlayersNear(32)
                        local GenCD = (not IsNear and GetValue("SpeedUpCooldown") and GetValue("GeneratorCooldown") > 2 and (GetValue("GeneratorCooldown",true):GetAttribute("MinValue"))) or GetValue("GeneratorCooldown")
                        task.wait(self.RNG:NextNumber(GenCD - 0.1 * GenCD,GenCD + 0.1 * GenCD))
                        if self:GenCheck() or not PlayerGui:FindFirstChild("PuzzleUI") or done then
                            break
                        end
                        if self:IsGeneratorComplete(Object) then
                            markComplete()
                            break
                        end
                        if not GetValue("require") then
                            RemoteEvent:FireServer()
                        end
                    end
                    if not done and self:IsGeneratorComplete(Object) then
                        markComplete()
                    end
                    self.Solving = false
                    if self._ProgressWatch then
                        for _, c in ipairs(self._ProgressWatch) do
                            pcall(function() c:Disconnect() end)
                        end
                        self._ProgressWatch = nil
                    end
                end)
            end
            break
        end
    end
end

function AutoGens:FindSession(Name,SessionId)
    local Module = self.Controller:GetMinigame(Name)
    if not Module then
        return nil
    end
    return Module:FromSessionId(SessionId)
end

function AutoGens:WaitSession(Name,SessionId,Timeout)
    local WaitUntil = os.clock() + (Timeout or 2)
    local Session = self:FindSession(Name,SessionId)
    while (not Session or not Session.__input) and os.clock() < WaitUntil do
        task.wait(0.05)
        Session = self:FindSession(Name,SessionId)
    end
    return Session
end

function AutoGens:BuildFlowSolution(Size,Pairs)
    if #Pairs == 0 then
        return nil
    end
    local Rows,Cols = {},{}
    for Cell = 1,Size * Size do
        Rows[Cell] = (Cell - 1) // Size + 1
        Cols[Cell] = (Cell - 1) % Size + 1
    end
    local Dots = {}
    for i,Pair in Pairs do
        Dots[Pair[1]] = true
        Dots[Pair[2]] = true
    end

    local function FindPath(From,To,Blocked,WantPath)
        local Queue = {From}
        local Head = 1
        local Seen = {[From] = true}
        local Parent
        local Depth
        if WantPath then
            Parent = {}
        else
            Depth = {[From] = 0}
        end
        while Head <= #Queue do
            local Cell = Queue[Head]
            Head = Head + 1
            if Cell == To then
                if not WantPath then
                    return Depth[Cell]
                end
                local Path = {}
                local Current = To
                while Current do
                    table.insert(Path,1,Current)
                    Current = Parent[Current]
                end
                for i,PathCell in Path do
                    Blocked[PathCell] = true
                end
                return Path
            end
            local Neighbors = {}
            if Rows[Cell] > 1 then
                table.insert(Neighbors,Cell - Size)
            end
            if Rows[Cell] < Size then
                table.insert(Neighbors,Cell + Size)
            end
            if Cols[Cell] > 1 then
                table.insert(Neighbors,Cell - 1)
            end
            if Cols[Cell] < Size then
                table.insert(Neighbors,Cell + 1)
            end
            for i = #Neighbors,2,-1 do
                local Swap = self.RNG:NextInteger(1,i)
                Neighbors[i],Neighbors[Swap] = Neighbors[Swap],Neighbors[i]
            end
            for i,Next in Neighbors do
                if not Seen[Next] and not Blocked[Next] and (not Dots[Next] or Next == To) then
                    Seen[Next] = true
                    if WantPath then
                        Parent[Next] = Cell
                    else
                        Depth[Next] = Depth[Cell] + 1
                    end
                    table.insert(Queue,Next)
                end
            end
        end
        return nil
    end
    local Order = {}
    for i = 1,#Pairs do
        Order[i] = i
    end
    table.sort(Order,function(a,b)
        local A = Pairs[a]
        local B = Pairs[b]
        return (math.abs(Rows[A[1]] - Rows[A[2]]) + math.abs(Cols[A[1]] - Cols[A[2]])) < (math.abs(Rows[B[1]] - Rows[B[2]]) + math.abs(Cols[B[1]] - Cols[B[2]]))
    end)

    for Try = 1,400 do
        local Blocked = {}
        local Solution = {}
        local Solved = true
        if Try <= 60 then
            local Work = {}
            for i,Index in Order do
                Work[i] = Index
            end
            for i = #Work,2,-1 do
                local Swap = self.RNG:NextInteger(1,i)
                Work[i],Work[Swap] = Work[Swap],Work[i]
            end
            for i,Index in Work do
                local Pair = Pairs[Index]
                local Path = FindPath(Pair[1],Pair[2],Blocked,true)
                if not Path then
                    Solved = false
                    break
                end
                Solution[Index] = Path
            end
        else
            local Remaining = {}
            for i = 1,#Pairs do
                Remaining[i] = i
            end
            while #Remaining > 0 do
                local BestDist
                local Ties = {}
                for k,Index in Remaining do
                    local Pair = Pairs[Index]
                    local Dist = FindPath(Pair[1],Pair[2],Blocked,false)
                    if Dist then
                        if not BestDist or Dist < BestDist then
                            BestDist = Dist
                            Ties = {k}
                        elseif Dist == BestDist then
                            table.insert(Ties,k)
                        end
                    end
                end
                if #Ties == 0 then
                    Solved = false
                    break
                end
                local Pick = Ties[self.RNG:NextInteger(1,#Ties)]
                local Index = Remaining[Pick]
                table.remove(Remaining,Pick)
                local Pair = Pairs[Index]
                local Path = FindPath(Pair[1],Pair[2],Blocked,true)
                if not Path then
                    Solved = false
                    break
                end
                Solution[Index] = Path
            end
        end
        if Solved then
            return Solution
        end
    end
    return nil
end

function AutoGens:BuildConnectSolution(Blobs)
    local Groups = {}
    for Blob,Color in Blobs do
        if typeof(Blob) ~= "number" or typeof(Color) ~= "number" then
            return nil
        end
        Groups[Color] = Groups[Color] or {}
        table.insert(Groups[Color],Blob)
    end
    local Solution = {}
    local Total = 0
    for i,Group in Groups do
        if #Group % 2 ~= 0 then
            return nil
        end
        for i2 = 1,#Group,2 do
            table.insert(Solution,{math.min(Group[i2],Group[i2 + 1]),math.max(Group[i2],Group[i2 + 1])})
            Total = Total + 2
        end
    end
    return Total > 0 and Solution or nil
end

function AutoGens:DrawFlow(Key,Input,Solution)
    local Board = Input.Board
    local Renderer = Input.Renderer
    local Sounds = self.SoundsModule
    if not Board or typeof(Board.Paths) ~= "table" then
        return false
    end
    local Order = {}
    for i = 1,#Solution do
        Order[i] = i
    end
    for i = #Order,2,-1 do
        local Swap = self.RNG:NextInteger(1,i)
        Order[i],Order[Swap] = Order[Swap],Order[i]
    end
    for i,Index in Order do
        local Path = Solution[Index]
        if Path and not Input.Ended then
            Board.Paths[Index] = {}
            if Sounds then
                Sounds:Play("dragBegin")
            end
            for i2,Cell in Path do
                if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
                    return false
                end
                table.insert(Board.Paths[Index],Cell)
                if typeof(Board.__rebuild) == "function" then
                    Board:__rebuild()
                end
                if Renderer and typeof(Renderer.Render) == "function" then
                    Renderer.Render(Renderer)
                end
                if Sounds then
                    if i2 >= #Path then
                        Sounds:Play("lineConnect")
                    else
                        Sounds:Play("lineDraw")
                    end
                end
                task.wait(self:GetStepDelay())
            end
            if Sounds then
                Sounds:Play("dragEnd")
            end
            task.wait(0.15)
        end
    end
    return true
end

function AutoGens:DrawConnect(Key,Input,Solution)
    local Board = Input.Board
    local Renderer = Input.Renderer
    local Sounds = self.SoundsModule
    if not Board or typeof(Board.Connect) ~= "function" then
        return false
    end
    local Cooldown = tonumber(GetValue("GeneratorCooldown")) or 4
    local CooldownInstance = GetValue("GeneratorCooldown",true)
    local IsNear = self:IsPlayersNear(32)
    local GenCD = (not IsNear and GetValue("SpeedUpCooldown") and Cooldown > 2 and CooldownInstance and CooldownInstance:GetAttribute("MinValue")) or Cooldown
    GenCD = math.max(tonumber(GenCD) or Cooldown,0.25)
    local PairDelay = math.max(GenCD / math.max(#Solution,1),0.1)
    for i,Pair in Solution do
        if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
            return false
        end
        task.wait(PairDelay * 0.8)
        if typeof(Board.GetLink) ~= "function" or not Board:GetLink(Pair[1]) then
            if Sounds then
                Sounds:Play("lineConnect")
            end
            Board:Connect(Pair[1],Pair[2])
        end
        if Renderer and typeof(Renderer.Render) == "function" then
            Renderer.Render(Renderer)
        end
        task.wait(PairDelay * 0.2)
    end
    return true
end

function AutoGens:SolveFlow(Key,Index,SessionId,Properties)
    local Size = Properties:Get("GridSize")
    local Pairs = Properties:Get("Pairs")
    if typeof(Size) ~= "number" or typeof(Pairs) ~= "table" then
        return
    end
    local Solution = self:BuildFlowSolution(Size,Pairs)
    local Round = 1
    while not Solution and Round < 3 do
        Round = Round + 1
        task.wait(0.25)
        if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
            return
        end
        Solution = self:BuildFlowSolution(Size,Pairs)
    end
    if not Solution then
        self.Controller:FireServer(Index,SessionId,"Leave")
        return
    end
    for Attempt = 1,10 do
        if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
            return
        end
        local Session = self:WaitSession("FlowClientMinigame",SessionId,4)
        local Input = Session and Session.__input
        self:BlockInputObject(Input)
        local Board = Input and Input.Board
        local CanDraw = Input and Board and Board.Size == Size and not Input.Ended and typeof(Board.Paths) == "table"
        if CanDraw then
            self:DrawFlow(Key,Input,Solution)
            task.wait(0.2)
            if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
                return
            end
            Session = self:FindSession("FlowClientMinigame",SessionId)
            Input = Session and Session.__input
            Board = Input and Input.Board
            local Solved = Board and typeof(Board.IsSolved) == "function" and Board:IsSolved()
            if Solved then
                if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
                    return
                end
                local Export
                if typeof(Board.Export) == "function" then
                    Export = Board:Export()
                end
                self.Controller:FireServer(Index,SessionId,"Submit",Export or Solution)
                task.wait(0.4)
            end
        else
            self.Controller:FireServer(Index,SessionId,"Submit",Solution)
            task.wait(0.4)
        end
        if Attempt == 10 and self:IsAlive(Key) then
            self.Controller:FireServer(Index,SessionId,"Submit",Solution)
            task.wait(0.4)
        end
    end
end

function AutoGens:SolveConnect(Key,Index,SessionId,Properties)
    local Blobs = Properties:Get("Blobs")
    if typeof(Blobs) ~= "table" then
        return
    end
    local Solution = self:BuildConnectSolution(Blobs)
    if not Solution then
        return
    end
    for Attempt = 1,10 do
        if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
            return
        end
        local Session = self:WaitSession("ConnectClientMinigame",SessionId,2)
        local Input = Session and Session.__input
        self:BlockInputObject(Input)
        local Board = Input and Input.Board
        if Input and Board and not Input.Ended and typeof(Board.Connect) == "function" then
            self:DrawConnect(Key,Input,Solution)
        end
        if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
            return
        end
        Session = self:FindSession("ConnectClientMinigame",SessionId)
        Input = Session and Session.__input
        Board = Input and Input.Board
        local Solved = Board and typeof(Board.IsSolved) == "function" and Board:IsSolved()
        local Export
        if Board and Solved and typeof(Board.Export) == "function" then
            Export = Board:Export()
        end
        self.Controller:FireServer(Index,SessionId,"Submit",Export or Solution)
        task.wait(0.4)
    end
end

function AutoGens:SolveLock(Key,Index,SessionId,Properties)
    local LockBoardModule = self.LockBoardModule
    if not LockBoardModule then
        return
    end
    local Config = Properties:Get("Config")
    if typeof(Config) ~= "table" or typeof(Config.Seed) ~= "number" or typeof(Config.Speed) ~= "number" or typeof(Config.TargetSize) ~= "number" or typeof(Config.Hits) ~= "number" or typeof(Config.StartTime) ~= "number" then
        return
    end
    local Session = self:WaitSession("LockClientMinigame",SessionId,2)
    local Input = Session and Session.__input
    self:BlockInputObject(Input)
    local OnPress
    local Callbacks = Input and Input.Callbacks
    if typeof(Callbacks) == "table" and typeof(Callbacks.OnPress) == "function" then
        OnPress = Callbacks.OnPress
    end
    local Board = LockBoardModule.new(Config)
    local function ApplyState(State)
        if typeof(State) == "table" and typeof(State.Presses) == "number" and State.Presses >= Board.State.Presses then
            Board:Apply(State)
        end
    end
    local Connection
    if typeof(Properties.Connect) == "function" then
        Connection = Properties:Connect("State", ApplyState)
    end
    ApplyState(Properties:Get("State"))
    local PressedTarget
    local Attempts = 0
    local MaxAttempts = math.max(Config.Hits * 8,16)
    while self:IsAlive(Key) and Attempts < MaxAttempts do
        ApplyState(Properties:Get("State"))
        if GetValue("AutoGeneratorPuzzle") and not Board:IsBroken() then
            local Now = workspace:GetServerTimeNow()
            local Angle = Board:AngleAt(Now)
            local State = Board.State
            local Target = State.Target
            local OnTarget = Board:IsOnTarget(Angle)
            if not OnTarget then
                PressedTarget = nil
            elseif PressedTarget ~= Target then
                PressedTarget = Target
                Attempts += 1
                local Diff = (Angle - Target) % 360
                if Diff > 180 then
                    Diff = Diff - 360
                end
                local Tau = 0
                if State.Direction ~= 0 and Config.Speed > 0 then
                    Tau = -Diff / (State.Direction * Config.Speed)
                end
                local HalfTol = 0
                if Config.Speed > 0 then
                    HalfTol = (Config.TargetSize / 2) / Config.Speed
                end
                local PressAfter = Tau + self.RNG:NextNumber(-0.95,0.3) * HalfTol
                if PressAfter < 0 or PressAfter > 1.4 then
                    PressAfter = 0
                end
                local PressesBefore = Board.State.Presses
                if typeof(OnPress) == "function" then
                    if PressAfter > 0 and PressAfter < 1.5 then
                        task.wait(PressAfter)
                    end
                    OnPress()
                else
                    local PressTime = Now + PressAfter
                    if PressAfter > 0 and PressAfter < 1.5 then
                        task.wait(PressAfter)
                    end
                    if Board:IsOnTarget(Board:AngleAt(PressTime)) then
                        if Board:Press(PressTime) then
                            self.Controller:FireServer(Index,SessionId,"Press",PressTime)
                        end
                    end
                end
                local Timeout = os.clock() + 1
                while os.clock() < Timeout and self:IsAlive(Key) do
                    local ServerState = Properties:Get("State")
                    if typeof(ServerState) == "table" and typeof(ServerState.Presses) == "number" and ServerState.Presses > PressesBefore then
                        break
                    end
                    task.wait()
                end
                local ServerState = Properties:Get("State")
                if typeof(ServerState) == "table" and typeof(ServerState.Presses) == "number" then
                    Board:Apply(ServerState)
                end
            end
        end
        task.wait()
    end
    if Connection and typeof(Connection.Disconnect) == "function" then
        Connection:Disconnect()
    end
end

function AutoGens:SolveGear(Key,Index,SessionId,Properties)
    local Session = self:WaitSession("GearClientMinigame",SessionId,2)
    local Renderer = Session and Session.__renderer
    if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
        return
    end
    local Count = self:GetGearsCount()
    if Count and Count < 1 then return end
    local WaitUntil = os.clock() + 2
    while Renderer and os.clock() < WaitUntil do
        if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
            return
        end
        if Renderer.__flying and not Renderer.__flight then
            break
        end
        task.wait(0.05)
    end
    if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
        return
    end
    self:BlockInputObject(Session and Session.__input)
    local Sounds = self.SoundsModule
    local Turns = math.max(tonumber(Properties:Get("Turns")) or 1,1) * 360
    if Renderer and typeof(Renderer.SetProgress) == "function" then
        local Duration = math.clamp(Turns / 1080,1.2,3)
        local ProgressValue = Instance.new("NumberValue")
        if Renderer.UI then
            ProgressValue.Parent = Renderer.UI
        end
        local LastProgress = 0
        local Spun = 0
        local LastTick = 0
        local Connection = ProgressValue:GetPropertyChangedSignal("Value"):Connect(function()
            local Current = ProgressValue.Value
            local DeltaProgress = Current - LastProgress
            LastProgress = Current
            Renderer.SetProgress(Renderer,Current,DeltaProgress * Turns)
            Spun = Spun + DeltaProgress * Turns
            if Sounds and math.floor(Spun / 45) > math.floor(LastTick / 45) then
                LastTick = Spun
                Sounds:Play("tick")
            end
        end)

        local Tween = TweenService:Create(ProgressValue,TweenInfo.new(Duration,Enum.EasingStyle.Linear),{Value = 1})
        Tween:Play()
        while Tween.PlaybackState == Enum.PlaybackState.Playing do
            if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
                Tween:Cancel()
                break
            end
            task.wait()
        end
        Connection:Disconnect()
        ProgressValue:Destroy()
        if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
            return
        end
        if typeof(Renderer.Spin) == "function" then
            Renderer.Spin(Renderer)
        end
        if Sounds then
            Sounds:Play("lineConnect")
        end
        self.Controller:FireServer(Index,SessionId,"Screwed")
    else
        task.wait(self:GetDelay())
        if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
            return
        end
        self.Controller:FireServer(Index,SessionId,"Screwed")
    end
end

function AutoGens:HandleSession(Index,SessionId,Properties)
    if typeof(Properties) ~= "table" then
        return
    end
    if Properties:Get("FixerUserId") ~= LocalPlayer.UserId then
        return
    end
    if self.Sessions == nil then
        return
    end
    local Key = tostring(Index) .. "-" .. tostring(SessionId)
    if self.Sessions[Key] ~= nil then
        return
    end
    self.Sessions[Key] = os.clock()
    task.spawn(function()
        while self:IsAlive(Key) and not GetValue("AutoGeneratorPuzzle") do
            task.wait(0.1)
        end
        if not self:IsAlive(Key) then
            return
        end
        local Solver
        local WaitUntil = os.clock() + 5
        while not Solver and os.clock() < WaitUntil do
            local Name
            if typeof(self.Controller.GetMinigameIndex) == "function" then
                for i,Value in {"FlowClientMinigame","ConnectClientMinigame","LockClientMinigame","GearClientMinigame"} do
                    if self.Controller:GetMinigameIndex(Value) == Index then
                        Name = Value
                        break
                    end
                end
            end
            if Name == "FlowClientMinigame" then
                Solver = self.SolveFlow
            elseif Name == "ConnectClientMinigame" then
                Solver = self.SolveConnect
            elseif Name == "LockClientMinigame" then
                Solver = self.SolveLock
            elseif Name == "GearClientMinigame" then
                Solver = self.SolveGear
            end
            if not Solver then
                local Pairs = Properties:Get("Pairs")
                local Blobs = Properties:Get("Blobs")
                local Config = Properties:Get("Config")
                local MaxGears = Properties:Get("MaxGears")
                if typeof(Config) == "table" and typeof(Config.Seed) == "number" then
                    Solver = self.SolveLock
                elseif typeof(Pairs) == "table" and #Pairs > 0 then
                    Solver = self.SolveFlow
                elseif typeof(Blobs) == "table" and #Blobs > 0 then
                    Solver = self.SolveConnect
                elseif typeof(MaxGears) == "number" and MaxGears > 0 then
                    Solver = self.SolveGear
                end
            end
            if not Solver then
                task.wait(0.05)
            end
        end
        if not Solver or not self:IsAlive(Key) then
            return
        end
        self.Solving = true
        task.wait(0.35)
        if not self:IsAlive(Key) or not GetValue("AutoGeneratorPuzzle") then
            self.Solving = false
            return
        end
        Solver(self,Key,Index,SessionId,Properties)
        self.Solving = false
    end)

end

function AutoGens:Install()
    if self.Controller or self.Installing then
        return false
    end
    if not GetValue("require") then
        return false
    end
    self.Installing = true
    local ControllerInstance = ReplicatedStorage:FindFirstChild("MinigameController", true)
    if typeof(ControllerInstance) == "Instance" then
        local Controller = require(ControllerInstance)
        if typeof(Controller) == "table" and typeof(Controller.RegisterProperties) == "function" and typeof(Controller.UnregisterProperties) == "function" then
            local LockBoardInstance = ReplicatedStorage:FindFirstChild("LockBoard", true)
            self.LockBoardModule = LockBoardInstance and require(LockBoardInstance)
            local SoundsInstance = ReplicatedStorage:FindFirstChild("Rendering", true)
            SoundsInstance = SoundsInstance and SoundsInstance:FindFirstChild("Sounds")
            if not (typeof(SoundsInstance) == "Instance" and SoundsInstance:IsA("ModuleScript")) then
                SoundsInstance = ReplicatedStorage:FindFirstChild("Sounds", true)
            end
            if typeof(SoundsInstance) == "Instance" and SoundsInstance:IsA("ModuleScript") then
                self.SoundsModule = require(SoundsInstance)
            end
            self.Sessions = {}
            local OriginalRegister = Controller.RegisterProperties
            Controller.RegisterProperties = function(ControllerSelf,Index,SessionId,Properties)
                OriginalRegister(ControllerSelf,Index,SessionId,Properties)
                self:HandleSession(Index,SessionId,Properties)
            end
            local OriginalUnregister = Controller.UnregisterProperties
            Controller.UnregisterProperties = function(ControllerSelf,Index,SessionId)
                if self.Sessions then
                    self.Sessions[tostring(Index) .. "-" .. tostring(SessionId)] = nil
                end
                return OriginalUnregister(ControllerSelf,Index,SessionId)
            end
            self.Controller = Controller
            task.spawn(function()
                task.wait(2)
                for i,Name in {"FlowClientMinigame","ConnectClientMinigame","LockClientMinigame","GearClientMinigame"} do
                    if typeof(self.Controller.GetMinigame) == "function" then
                        local Module = self.Controller:GetMinigame(Name)
                        if Module and typeof(Module.FromSessionId) == "function" then
                            for SessionId = 1,500 do
                                if Module:FromSessionId(SessionId) then
                                    local Index
                                    if typeof(self.Controller.GetMinigameIndex) == "function" then
                                        Index = self.Controller:GetMinigameIndex(Name)
                                    end
                                    if typeof(Index) ~= "number" and typeof(self.Controller.GetSession) == "function" then
                                        for CheckIndex = 0,40 do
                                            if self.Controller:GetSession(CheckIndex,SessionId) == Module then
                                                Index = CheckIndex
                                                break
                                            end
                                        end
                                    end
                                    if typeof(Index) == "number" then
                                        local Session = Module:FromSessionId(SessionId)
                                        local Network = Session and Session.Network
                                        local Properties = Network and Network.Properties
                                        if Properties then
                                            self:HandleSession(Index,SessionId,Properties)
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end)
        end
    end
    self.Installing = false
    return self.Controller ~= nil
end

function AutoGens:ScriptFunction(Value)
    if Value then
        task.spawn(function()
            self:Install()
        end)
    end
end

function AutoGens:IsPlayersNear(Distance)
    if LocalCharacter and LocalRoot then
        for i,v in Players:GetPlayers() do
            if v ~= LocalPlayer and v.Character and v.Character:FindFirstChild("HumanoidRootPart") and (v.Character:FindFirstChild("HumanoidRootPart").Position-LocalRoot.Position).Magnitude < Distance  then
                return true
            end
        end
    end
    return false
end

function AutoGens:OnLoop()
    if not GetValue("AutoGeneratorPuzzle") then
        return
    end
    if self.Controller then
        local Now = os.clock()
        if self.Sessions then
            for Key,At in self.Sessions do
                if typeof(At) == "number" and Now - At > 600 then
                    self.Sessions[Key] = nil
                end
            end
        end
        local Active = self.Solving or (self.Sessions ~= nil and next(self.Sessions) ~= nil)
        if Active then
            self.OrphanPuzzleAt = nil
            if Now - (self.ExtraUiAt or 0) > 2 then
                self.ExtraUiAt = Now
                local LastPuzzle
                for i,Ui in PlayerGui:GetChildren() do
                    if Ui.Name == "PuzzleUI" then
                        LastPuzzle = Ui
                    end
                end
                if LastPuzzle then
                    for i,Ui in PlayerGui:GetChildren() do
                        if Ui.Name == "PuzzleUI" and Ui ~= LastPuzzle then
                            Ui:Destroy()
                        end
                    end
                end
            end
        elseif PlayerGui:FindFirstChild("PuzzleUI") then
            self.OrphanPuzzleAt = self.OrphanPuzzleAt or os.clock()
            if os.clock() - self.OrphanPuzzleAt > 4 then
                local AnyLive = true
                if typeof(self.Controller.GetSession) == "function" then
                    AnyLive = false
                    for CheckIndex = 0,40 do
                        for CheckId = 1,80 do
                            if self.Controller:GetSession(CheckIndex,CheckId) then
                                AnyLive = true
                                break
                            end
                        end
                        if AnyLive then
                            break
                        end
                    end
                end
                if AnyLive then
                    self.OrphanPuzzleAt = os.clock()
                else
                    self.OrphanPuzzleAt = nil
                    for i,Orphan in PlayerGui:GetChildren() do
                        if Orphan.Name == "PuzzleUI" then
                            Orphan:Destroy()
                        end
                    end
                end
            end
        else
            self.OrphanPuzzleAt = nil
        end
        return
    end
    if not self.Installing and os.clock() - (self.InstallAt or 0) >= 3 then
        self.InstallAt = os.clock()
        task.spawn(function()
            self:Install()
        end)

    end
    if self.UsesNewSystem == nil then
        self.UsesNewSystem = ReplicatedStorage:FindFirstChild("MinigameController", true) ~= nil
    end
    if not self.UsesNewSystem then
        self:LegacyLoop()
    end
end

function AutoGens:Toggle(state)
	if state == nil then
		self.Enabled = not self.Enabled
	else
		self.Enabled = state == true
	end
	self:ScriptFunction(self.Enabled)
	return self.Enabled
end
LocalPlayer.CharacterAdded:Connect(function()
	task.wait(0.4)
	RefreshCharacter()
end)

RefreshCharacter()
RefreshMap()
task.spawn(function()
	while true do
		task.wait(1)
		RefreshCharacter()
		RefreshMap()
	end
end)

AutoGens:Install()
local internalData = {}
local listeners = {}
setmetatable(_G, {
    ["__newindex"] = function(tbl, key, value)
        local oldValue = internalData[key]
        internalData[key] = value
        if oldValue ~= value then
            if listeners[key] then
                listeners[key](value, oldValue)
            end
            if value == nil then
                listeners[key] = nil
            end
        end
    end,
    ["__index"] = function(tbl, key)
        return internalData[key]
    end
})
function ConnectChangedG(varName, callback)
    listeners[varName] = callback
end

function AddHookObject(object, method, newcclosure_func)
    if typeof(hookmetamethod) == "function" then
        local oldHook; oldHook = hookmetamethod(object, method, newcclosure(function(...)
            return newcclosure_func(oldHook, ...)
        end))
        table.insert(_G.Hookmetamethods, oldHook)
        return oldHook
    end
    return nil
end

function AddHookFunc(targetFunc, newcclosure_func)
    if typeof(hookfunction) == "function" then
        local oldHook; oldHook = hookfunction(targetFunc, newcclosure(function(...)
            return newcclosure_func(oldHook, ...)
        end))
        table.insert(_G.Hookfunction, {
            target = targetFunc,
            original = oldHook
        })
        return oldHook
    end
    return nil
end

local RangesEsp = {}
function CreateRangeCircle(Object, RangeX, RangeZ)
	if not Object or not Object.Parent then
		for i = #RangesEsp, 1, -1 do
			if RangesEsp[i].Object == Object then
				if RangesEsp[i].Circle then
					RangesEsp[i].Circle:Destroy()
				end
				table.remove(RangesEsp, i)
				break
			end
		end
		return
	end
	RangeZ = RangeZ or RangeX
	local partName = "RangePart_" .. Object.Name
	local Circle = Object:FindFirstChild(partName)
	if not Circle then
		Circle = Create("Part", {
			Name = partName,
			Shape = Enum.PartType.Cylinder,
			Anchored = true,
			CanCollide = false,
			CanQuery = false,
			CanTouch = false,
			Material = Enum.Material.Neon,
			Transparency = 0.7,
			Color = Color3.fromRGB(255, 0, 0),
			Parent = Object
		})
	end
	Circle.Size = Vector3.new(0.2, RangeX * 2, RangeZ * 2)
	Circle.CFrame = CFrame.new(Object.Position.X, Object.Position.Y + 0.2, Object.Position.Z) * CFrame.Angles(0, 0, math.rad(90))
	local foundEntry = nil
	for _, item in ipairs(RangesEsp) do
		if item.Object == Object then
			foundEntry = item
			break
		end
	end
	if foundEntry then
		foundEntry.Circle = Circle
		foundEntry.RangeX = RangeX
		foundEntry.RangeZ = RangeZ
	else
		table.insert(RangesEsp, {
			Object = Object,
			Circle = Circle,
			RangeX = RangeX,
			RangeZ = RangeZ
		})
	end
	return Circle
end

function CheckList(list1, list2)
	if #list1 ~= #list2 then return false end
	for i = 1, #list1 do
		if list1[i] ~= list2[i] then
			return false
		end
	end
	return true
end

function GetPosition(target, findKey)
	if not target then return nil end
	local tType = typeof(target)
	if tType == "Vector3" then
		return target
	elseif tType == "CFrame" then
		return target.Position
	elseif tType == "number" then
		return Vector3.new(target, target, target)
	elseif tType == "Instance" then
		if target:IsA("BasePart") then
			return target.Position
		elseif target:IsA("Model") then
			local primary = target.PrimaryPart or target:FindFirstChildWhichIsA("BasePart", true)
			return primary and primary.Position or target:GetPivot().Position
		end
	elseif tType == "function" then
		local success, result = pcall(target)
		if success and result then
			return GetPosition(result, findKey)
		end
	elseif tType == "table" then
		local keyToFind = findKey or target.Find
		if keyToFind and target[keyToFind] ~= nil then
			local val = target[keyToFind]
			if type(val) == "function" then
				local success, res = pcall(val, target)
				if success and res then return GetPosition(res, keyToFind) end
			else
				return GetPosition(val, keyToFind)
			end
		end
		local searchTable = target.List or target
		for _, item in pairs(searchTable) do
			local pos = GetPosition(item, keyToFind)
			if pos then return pos end
		end
	end
	return nil
end

function GetTargetPosition(target, predictionTime, sideOffset, findKey)
	local basePos = GetPosition(target, findKey)
	if not basePos then return nil end
	predictionTime = predictionTime or 0
	sideOffset = sideOffset or 1
	local part = nil
	if typeof(target) == "Instance" then
		if target:IsA("BasePart") then
			part = target
		elseif target:IsA("Model") then
			part = target.PrimaryPart or target:FindFirstChildWhichIsA("BasePart", true)
		end
	elseif type(target) == "table" then
		local found = GetPosition(target, findKey)
		if typeof(found) == "Instance" then part = found end
	end
	if part then
		local velocity = part.AssemblyLinearVelocity
		local pos = basePos + (velocity * predictionTime)
		local localVel = part.CFrame:VectorToObjectSpace(velocity)
		local side = math.clamp(localVel.X / 16, -1, 1)
		if math.abs(side) > 0.15 then
			pos = pos + (part.CFrame.RightVector * (side * sideOffset))
		end
		return pos
	end
	return basePos
end

function Aimbot(target, prediction, mode)
	if not RootPart then return end
	local findKey = (type(target) == "table" and target.Find) or nil
	local finalPosition = nil
	if type(prediction) == "number" then
		finalPosition = GetTargetPosition(target, prediction, 1, findKey)
	elseif type(prediction) == "table" then
		local pTime = prediction.Prediction or prediction[1] or 0
		local sOffset = prediction.SideOffset or prediction[2] or 1
		finalPosition = GetTargetPosition(target, pTime, sOffset, findKey)
	elseif typeof(prediction) == "Vector3" then
		local basePos = GetPosition(target, findKey)
		finalPosition = basePos and (basePos + prediction)
	elseif typeof(prediction) == "CFrame" then
		local basePos = GetPosition(target, findKey)
		finalPosition = basePos and (CFrame.new(basePos) * prediction).Position
	else
		finalPosition = GetTargetPosition(target, 0, 0, findKey)
	end
	if not finalPosition then return end
	local Mode = mode or _G.AimbotCharacter or "Character"
	local originPos = Mode == "Camera" and Camera.CFrame.Position or RootPart.Position
	local direction = finalPosition - originPos
	if direction.Magnitude < 0.05 then return end
	local dirUnit = direction.Unit
	local angleY = math.atan2(-dirUnit.X, -dirUnit.Z)
	local rootCF = CFrame.new(RootPart.Position) * CFrame.Angles(0, angleY, 0)
	local camPos = Camera.CFrame.Position
	if Mode == "Camera" then
		Camera.CFrame = CFrame.new(camPos, camPos + dirUnit)
	elseif Mode == "Camera + Character" then
		Camera.CFrame = CFrame.new(camPos, camPos + dirUnit)
		RootPart.CFrame = rootCF
	else
		RootPart.CFrame = rootCF
	end
end

function DotPlr(hrp, targetHRP, mode)
	if not hrp or not targetHRP then return false end
	local diff = hrp.Position - targetHRP.Position
	if diff.Magnitude == 0 then return false end
	local toPlayer = diff.Unit
	local look = targetHRP.CFrame.LookVector
	local dot = look:Dot(toPlayer)
	if mode == "Front" then
		return dot > 0.3
	elseif mode == "Behind" then
		return dot < -0.3
	end
	return false
end

local cachedClosestKiller, cachedClosestSurvivor, targetPizza
function TargetPizzaNpc()
	local closest
	for _, v in ipairs(workspace.Map.Lobby:GetChildren()) do
		if v:IsA("Folder") and v.Name:lower():find("npc") then
			for _, i in pairs(v:GetChildren()) do
				if i:IsA("Model") and i.Name:lower():find("pizza") then
					closest = i
					break
				end
			end
		end
    end
    return closest
end

function ClosestSurvivor()
    local closest
    local targetPizza = TargetPizzaNpc()
    local shortestDist = math.huge
    for _, v in ipairs(workspace.Players.Survivors:GetChildren()) do
	    if v:GetAttribute("Username") ~= LocalPlayer.Name and Players:GetPlayerFromCharacter(v) then
	        local sRoot = v:FindFirstChild("HumanoidRootPart")
	        if sRoot and RootPart then
	            local dist = (RootPart.Position - sRoot.Position).Magnitude
	            if dist < shortestDist then
	                closest = v
	                shortestDist = dist
	            end
	        end
		end
    end
    if not closest and targetPizza then
	    return targetPizza
	end
    return closest
end

function ClosestKiller()
    local closest
    local targetPizza = TargetPizzaNpc()
    local shortestDist = math.huge
    for _, v in ipairs(workspace.Players.Killers:GetChildren()) do
	    if v:GetAttribute("Username") ~= LocalPlayer.Name and Players:GetPlayerFromCharacter(v) then
	        local sRoot = v:FindFirstChild("HumanoidRootPart")
	        if sRoot and RootPart then
	            local dist = (RootPart.Position - sRoot.Position).Magnitude
	            if dist < shortestDist then
	                closest = v
	                shortestDist = dist
	            end
	        end
		end
    end
    if not closest and targetPizza then
	    return targetPizza
	end
    return closest
end

function getPing()
	local success, val = pcall(function()
		return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
	end)

	if success and val then return val end
	local success2, val2 = pcall(function()
		return LocalPlayer:GetNetworkPing() * 1000
	end)

	if success2 and val2 then return val2 end
	return 20
end
if staminaModule and staminaModule.DefaultConfig then
	defaultSprint = {
	    MaxStamina = staminaModule.DefaultConfig.MaxStamina or 100,
	    MinStamina = staminaModule.DefaultConfig.MinStamina or 0,
	    FOVMultiplier = 1.125
	}
end

function SetSprintDefault()
	if staminaModule and staminaModule.DefaultConfig and defaultSprint then
		staminaModule.MaxStamina = defaultSprint.MaxStamina
	    staminaModule.MinStamina = defaultSprint.MinStamina
	    if staminaModule.__FOVMultiplier then
	        staminaModule.__FOVMultiplier.Value = defaultSprint.FOVMultiplier
	    end
    end
end
local ESPLibrary = loadstring(game:HttpGet("https://raw.githubusercontent.com/mstudio45/MSESP/refs/heads/main/source.luau"))()
local tanhoangviet = "https://raw.githubusercontent.com/tanhoangviet/ToolForLua/refs/heads/main/"
local tpx = loadstring(game:HttpGet(tanhoangviet.."TopbarPlus_Extended.lua"))()
local Ex = tpx.Ex
local Icon = tpx.Icon
local Pre = tpx.Presets
local wminfo = Ex.watermark({
    realtime = true,
    interval = 1,
    color = Color3.fromRGB(180, 220, 255),
})
dusekkarTarget = Icon.new():setLabel("Dusekkar"):setWidth(70):autoDeselect(false):bindToggleKey(Enum.KeyCode.G):setEnabled(false)
dusekkarTarget.toggled:Connect(function(on)
    if Elements["Target Plasma"] then
	    dusekkarTarget:setTextColor(on and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(200, 0, 0))
	    SetElementValue("Target Plasma", on and "Survivor" or "Killers")
    end
end)

ConnectChangedG("ButtonTargetPlasma", function(value)
	if dusekkarTarget then
		dusekkarTarget:setEnabled(value)
	end
end)

local lastJump = 0
local start
local FrameTimer = tick()
local listTool = {}
local FrameCounter = 0
local FPS = 60
local playerChances = {}
local SpectateState = {}
local lastKillerModel = nil
local lastKillerPos = nil
local smoothedSpeed = 0
local EmotesSave = nil
local CorruptEnergyLoading = false
Connect(RunService.Heartbeat, function()
FrameCounter = FrameCounter + 1
if (tick() - FrameTimer) >= 1 then
    FPS = FrameCounter
    FrameTimer = tick()
    FrameCounter = 0
end
local Killer, ModelKiller
local ClosestDistance
local chanceKiller
local targetKiller
local targetSurvivor
local playerChances = {}
local QTE
targetKiller = ClosestKiller()
for i, v in pairs(PlayerGui.TemporaryUI:GetChildren()) do
	if v.Name:lower():find("qte") then
		QTE = v
		break
	end
end
for i, v in pairs(game.Workspace.Players.Killers:GetChildren()) do
	if v:IsA("Model") and v:GetAttribute("Username") ~= LocalPlayer.Name then
		Killer, ModelKiller = v.Name, v
		ClosestDistance = Distance(v:GetPivot().Position)
	end
end
if Humanoid then SpeedUp = Humanoid.WalkSpeed else SpeedUp = 0 end
for _, v in pairs(Players:GetPlayers()) do
	if v and v:IsDescendantOf(Players) then
		local dataplr = v:FindFirstChild("PlayerData")
		local stats = dataplr and dataplr:FindFirstChild("Stats")
		local general = stats and stats:FindFirstChild("General")
		local chancekiller = general and general:FindFirstChild("KillerChance")
		local settingplr = dataplr and dataplr:FindFirstChild("Settings")
		local equippedKiller = dataplr and dataplr:FindFirstChild("Equipped") and dataplr.Equipped:FindFirstChild("Killer")
		local gameplr = settingplr and settingplr:FindFirstChild("Game")
		local Afkplr = gameplr and gameplr:FindFirstChild("AFK")
		if chancekiller and Afkplr and not Afkplr.Value then
			local chanceValue = tonumber(chancekiller.Value) or 0
			table.insert(playerChances, {
				player = v,
				name = v.Name,
				killer = equippedKiller and equippedKiller.Value or "Unknown",
				displayName = v.DisplayName,
				chance = chanceValue,
			})
		end
	end
end

table.sort(playerChances, function(a, b)
	return a.chance > b.chance
end)

if #playerChances > 0 then
	local highest = playerChances[1]
	if highest.player == LocalPlayer then
		chanceKiller = "Yourself"
	else
		chanceKiller = highest.displayName.." ("..highest.killer..")"
	end
end
local t = os.date("*t", os.time())
local h = t.hour % 12
wminfo.setText(("[%s] | Killer: %s (%s m) | %s Speed | %s FPS | %s MS"):format(
	string.format("%02d:%02d:%02d PM", h == 0 and 12 or h, t.min, t.sec),
	Killer or chanceKiller or "N/A",
	math.floor(ClosestDistance or 0),
	math.floor(SpeedUp or 0),
    math.floor(FPS),
    math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue())
))
for i, v in pairs(_G.GetOldBright.New) do
	if _G.FullBright then
		Lighting[i] = v
	end
end
if _G.Nofog then
	for i, v in pairs(Lighting:GetChildren()) do
		if v:IsA("Atmosphere") or v:IsA("BloomEffect") or v:IsA("ColorCorrectionEffect") or v:IsA("BlurEffect") or v:IsA("SunRaysEffect") or v:IsA("DepthOfFieldEffect") then
			v:Destroy()
		end
	end
end
if staminaModule then
	if _G.InfStamina then
		staminaModule.Stamina = staminaModule.MaxStamina
		staminaModule.__staminaChangedEvent:Fire(staminaModule.Stamina)
	end
	if _G.AlwaysWalk then
		if not staminaModule.IsSprinting then
	        staminaModule.IsSprinting = true
	        staminaModule.__sprintedEvent:Fire(true)
	    end
	end
	if _G.FastSprintSpeed then
	    local isKiller = false
		if Character and Character.Parent and Character.Parent.Name:lower():find("killers") then
			isKiller = true
		end
		local fastSprint = isKiller and (_G.FastSprintKiller or 29) or (_G.FastSprintSurvivors or 27)
		staminaModule.CurrentSprintSpeed = fastSprint
		staminaModule.SprintSpeed = fastSprint
	end
	if _G.CustomStamina then
		if staminaModule.DefaultConfig then
			if staminaModule.MaxStamina and _G.CustomMaxStamina then
				staminaModule.MaxStamina = _G.MaxStamina or 100
			end
			if staminaModule.MinStamina and _G.CustomMinStamina then
				local Minsprint = tonumber(_G.MinStamina or 100)
				staminaModule.MinStamina = Minsprint
		        if staminaModule.Stamina < Minsprint then
		            staminaModule.Stamina = Minsprint
		        end
			end
		end
		if _G.CustomFOVStamina then
			staminaModule.__FOVMultiplier.Value = _G.FovStamina or 1.125
		end
	end
end
if _G.NotificationSpectating then
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer then
			local char = plr.Character
			if char and char.Parent then
				local targetId = plr:GetAttribute("SpectateTargetUserId") or 0
				local isSpec = targetId == LocalPlayer.UserId
				if isSpec and not SpectateState[plr] then
					SpectateState[plr] = true
					pcall(function()
						WindUI:Notify({
							Title = "Notification Spectating!",
							Content = plr.Name .. " is spectating you",
							Duration = 1.7
						})
					end)
				elseif not isSpec and SpectateState[plr] then
					SpectateState[plr] = nil
					pcall(function()
						WindUI:Notify({
							Title = "Notification Spectating!",
							Content = plr.Name .. " stopped spectating you",
							Duration = 1.7
						})
					end)
				end
			elseif SpectateState[plr] then
				SpectateState[plr] = nil
			end
		end
	end
else
	table.clear(SpectateState)
end
if Character and Character.Name:gsub("0", "o"):lower():find("coolkid") then
	if getgenv().Toggle["Aimbot Corrupt Nature"] then
		if not hookfunction then
			local AnimationCorrupt = HasAnimation(Humanoid, "Corrupt Nature", true)
			if AnimationCorrupt then
				isCorruptNature = true
				local listSurvivors = {}
			    for _, v in ipairs(workspace.Players.Survivors:GetChildren()) do
			        if v:FindFirstChild("HumanoidRootPart") and v:FindFirstChild("Humanoid") and v.Humanoid.Health > 0 then
			            table.insert(listSurvivors, {v.HumanoidRootPart, v.Humanoid.Health})
			        end
			    end
				if #listSurvivors > 0 then
					table.sort(listSurvivors, function(a, b)
						return a[2] > b[2]
					end)

					local startCorruptNature = tick()
					while tick() - startCorruptNature <= 0.23 and task.wait() do
						local target = listSurvivors[1][1]
						if not target then break end
						if target then
				            Aimbot(target, 1, "Camera")
						end
					end
				end
			end
		end
	end
	if _G.ControllDash then
		local lv = RootPart and RootPart:FindFirstChildOfClass("LinearVelocity")
		if lv then
			if SpeedMultipliers then
				for _, v in SpeedMultipliers:GetChildren() do
					if v.Name:lower():find("hinderedmovement") and v.Value <= 0 then
						v.Value = 0.005
					end
				end
			end
			local Look = RootPart.CFrame.LookVector
			local originalMag = lv.LineDirection.Magnitude
			if originalMag == 0 then originalMag = 1 end
			if Humanoid and Humanoid.MoveDirection ~= Vector3.zero then
				lv.LineDirection = Humanoid.MoveDirection * originalMag
			else
				local camera = workspace.CurrentCamera
				local cameraDir = Vector3.new(camera.CFrame.LookVector.X, 0, camera.CFrame.LookVector.Z)
				if cameraDir.Magnitude > 0 then
					cameraDir = cameraDir.Unit
					lv.LineDirection = cameraDir * originalMag
					if lv.LineVelocity > 0 then
						RootPart.CFrame = RootPart.CFrame:Lerp(CFrame.lookAt(RootPart.Position, RootPart.Position + cameraDir), 0.15)
					end
				end
			end
		end
	end
end
if _G.AntiHealthGlitch then
	local TemporaryUI = MainUI:FindFirstChild("TemporaryUI")
	if TemporaryUI then
	    for i, v in pairs(TemporaryUI:GetChildren()) do
	        if v.Name == "Frame" and v:FindFirstChild("Glitched") then
	            v:Destroy()
	        end
	    end
	end
end
for _, v in ipairs(workspace.Map.Ingame:GetChildren()) do
	if v:IsA("Folder") then
		local name = v.Name:lower()
		local isAntiActive = nil
		if name:find("shadows") then
			isAntiActive = (_G.AntiShadow == true)
		elseif name:find("johndoetrail") then
			isAntiActive = (_G.AntiToxicTrails == true)
		end
		if isAntiActive ~= nil then
			local canTouch = not isAntiActive
			local targetTrans = isAntiActive and 0.5 or 1
			for _, part in ipairs(v:GetChildren()) do
				if part:IsA("BasePart") then
					part.CanTouch = canTouch
					part.Transparency = targetTrans
				end
			end
		end
	end
end
if _G.InstantPlayMinigameAzure then
	if QTE and QTE.Parent then
		local FoundQTEAzure
		for _, v in ipairs(QTE:GetChildren()) do
			if v.Name:lower():find("zone") and v.Visible then
				FoundQTEAzure = v
				break
			end
		end
		if FoundQTEAzure and FoundQTEAzure.Parent and RootPart and ModelKiller then
			for i, v in pairs(workspace.Map.Ingame:GetChildren()) do
				if v.Name:lower():find("vine") or v.Name:lower():find("groundbulb") then
					local partQTE = v:FindFirstChildWhichIsA("BasePart")
					if partQTE and Distance(partQTE.Position) <= 6 then
						if networkModule then
							networkModule:FireServerConnection(("%*EndAzureQTE"):format(getAttributes(ModelKiller, "Username")), "REMOTE_EVENT", partQTE, true)
						else
							Remote:FireServer(("%*EndAzureQTE"):format(getAttributes(ModelKiller, "Username")), {partQTE, buffer.fromstring(stringBool(true))})
						end
					end
				end
			end
		end
	end
end
if _G.AutoPlayMinigame then
	if QTE and QTE.Parent then
		if firesignal then
			if not isClickTap then
				isClickTap = true
			    for _, child in ipairs(QTE:GetChildren()) do
			        if child:IsA("ImageButton") and child.Visible then
			            local textLabel = child:FindFirstChildWhichIsA("TextLabel", true)
			            if textLabel and textLabel.Text:lower():find("tap") then
			                for _, eventName in ipairs({"MouseButton1Click", "MouseButton1Down", "MouseButton1Up", "Activated"}) do
			                    pcall(function()
					                firesignal(child[eventName])
			                    end)
			                end
			            end
			        end
			    end
				task.wait(_G.DelayPlayMinigame or 0)
				isClickTap = false
			end
		end
	end
end
for _, v in pairs(Players:GetPlayers()) do
	if v ~= LocalPlayer then
	    local Data = v:FindFirstChild("PlayerData")
	    local char = v.Character
	    if Data then
	        local PrivacySettings = Data:FindFirstChild("Privacy", true)
	        if PrivacySettings then
	            for _, v in pairs(PrivacySettings:GetChildren()) do
		            for _, k in pairs({"HideKillerWins", "HidePlaytime", "HideSurvivorWins"}) do
		                if v:IsA("BoolValue") and v.Name == k then
		                    if v:GetAttribute("OriginalValue") == nil then
		                        v:SetAttribute("OriginalValue", v.Value)
		                    end
		                    if _G.ShowPrivacy then
		                        v.Value = false
		                    else
		                        v.Value = v:GetAttribute("OriginalValue")
		                    end
		                end
					end
	            end
	        end
	    end
	    if char and _G.ShowGhost then
		    for _, d in pairs(char:GetDescendants()) do
				if d:IsA("BasePart") or d:IsA("Decal") or d:IsA("Texture") then
					if d.Transparency < 1 then
						if d:IsA("BasePart") then
							d.CastShadow = true
						end
						d.Transparency = 0
					end
				elseif d:IsA("ParticleEmitter") then
					d.Transparency = NumberSequence.new(0)
				elseif d:IsA("Trail") and d.Enabled == false then
					d.Enabled = true
				end
			end
		end
	end
end
if Character then
	local GroupChar = Character.Parent and Character.Parent.Name or "Killers"
	for i, v in pairs(Character:GetChildren()) do
	    if v:IsA("BasePart") then
	        v.CollisionGroup = _G.BypassKillerWalls and GroupChar:lower():find("survivors") and "Killers" or (not GroupChar:lower():find("killer") and "Survivors" or "Killers")
	    end
	end
end
if Character and Character.Name:lower():find("1x1x1x1") and RootPart then
	if _G.AimbotAbility then
		local isPlaying, isTrack
		for i, v in pairs(_G.ModeAimbotAbility) do
			isPlaying = HasAnimation(Humanoid, v, true)
			if isPlaying then break end
		end
		if isPlaying then
			local listSurvivors = {}
			local myPos = RootPart.Position
			local survivorsFolder = workspace:FindFirstChild("Players") and workspace.Players:FindFirstChild("Survivors")
			if survivorsFolder then
				for _, v in ipairs(survivorsFolder:GetChildren()) do
					local hrp = v:FindFirstChild("HumanoidRootPart")
					local hum = v:FindFirstChildOfClass("Humanoid")
					if hrp and hum and hum.Health > 0 then
						if not _G.CheckLanding or hrp.Position.Y <= (myPos.Y + 3) then
							table.insert(listSurvivors, {
								Part = hrp,
								Health = hum.Health,
								Dist = (hrp.Position - myPos).Magnitude
							})
						end
					end
				end
			end
			if #listSurvivors > 0 then
				table.sort(listSurvivors, function(a, b)
					if _G.AimbotAbilityLowHealth and a.Health ~= b.Health then
						return a.Health < b.Health
					end
					return a.Dist < b.Dist
				end)
				Aimbot(listSurvivors[1].Part, _G.SharpnessAbility or 0)
			end
		end
	end
end
if Character and Character.Name:lower():find("johndoe") then
	if _G.AimbotCorruptEnergy then
		local targetSurvivor = ClosestSurvivor()
		if targetSurvivor and targetSurvivor:FindFirstChild("HumanoidRootPart") then
			local AnimationEnergy, TrackAnimationEnergy = HasAnimation(Humanoid, "Corrupt Energy", true)
			if AnimationEnergy and TrackAnimationEnergy then
				if TrackAnimationEnergy.TimePosition > (_G.DelayAimbotJohnDoe or 1) then
					if not CorruptEnergyLoading then
						CorruptEnergyLoading = true
						while Humanoid and Humanoid.WalkSpeed < 0.05 and task.wait() do
							if targetSurvivor:FindFirstChild("HumanoidRootPart") then
					            Aimbot(targetSurvivor.HumanoidRootPart, _G.SharpnessCorruptEnergy or 1)
							else
								break
							end
						end
						CorruptEnergyLoading = false
					end
				end
				if TrackAnimationEnergy.TimePosition <= (_G.DelayAimbotJohnDoe or 1) then
					if _G.SpinCorruptEnergy and not CorruptEnergyLoading then
						RootPart.CFrame = RootPart.CFrame * CFrame.Angles(0, math.rad(_G.SpeedSpinCorruptEnergy or 20), 0)
					end
				end
			end
		end
	end
end
if Character and Character.Name:lower():find("veeronica") then
    if _G.ControllSkateboard and Humanoid then
        local AnimationSk8 = HasAnimation(Humanoid, "Skateboard", true)
        if AnimationSk8 then
            RootPartLock(true)
            AutoRotate = true
            pcall(function()
	            Humanoid.AutoRotate = false
			end)

            local Look = RootPart.CFrame.LookVector
            local Horizontal = Vector3.new(Look.X, 0, Look.Z)
            if Horizontal.Magnitude > 0 then
                Humanoid:Move(Horizontal.Unit)
            end
	    else
            if Humanoid and not AutoRotate then
                Humanoid.AutoRotate = true
                AutoRotate = nil
                RootPartLock(false)
            end
        end
    end
end
if Character and Character.Name:lower():find("shedletsky") then
	if targetKiller and targetKiller:FindFirstChild("HumanoidRootPart") then
		if Distance(targetKiller.HumanoidRootPart.Position) <= (_G.DetectionRangeSlash or 5) then
			if _G.AutoSlash and CooldownReady({Name = "Slash"}) then
				local wall = Wallcheck(RootPart, targetKiller.HumanoidRootPart)
				if not _G.WallcheckSword or wall then
					TryAbility("Slash")
					if not isSlashPending and _G.PlayEmotesSlash and _G.EmotesSlash ~= "" then
						isSlashPending = true
						if networkModule then
							networkModule:FireServerConnection("PlayEmote", "REMOTE_EVENT", "Animations", _G.EmotesSlash)
							task.delay(1.45, function()
								networkModule:FireServerConnection("StopEmote", "REMOTE_EVENT", "Animations", _G.EmotesSlash)
								task.wait(0.2)
								isSlashPending = false
							end)
						end
					end
				end
			end
			if _G.AimbotSlash then
				local AnimationSlash = HasAnimation(Humanoid, "Sword", true)
				if AnimationSlash then
		            Aimbot(targetKiller.HumanoidRootPart, 0.5)
				end
			end
		end
	end
end
if Character and Character.Name:lower():find("elliot") then
	if _G.AimbotPizza then
		local AnimationPizza = HasAnimation(Humanoid, "Pizza", true)
		if AnimationPizza then
			local listSurvivors = {}
			local survivorsFolder = workspace:FindFirstChild("Players") and workspace.Players:FindFirstChild("Survivors")
			if survivorsFolder then
				for _, v in ipairs(survivorsFolder:GetChildren()) do
					if v:GetAttribute("Username") ~= LocalPlayer.Name then
						local hrp = v:FindFirstChild("HumanoidRootPart")
						local hum = v:FindFirstChildOfClass("Humanoid")
						if hrp and hum and hum.Health > 0 then
							table.insert(listSurvivors, {
								Part = hrp,
								Health = hum.Health,
								Dist = (hrp.Position - myPos).Magnitude
							})
						end
					end
				end
			end
			if #listSurvivors > 0 then
				table.sort(listSurvivors, function(a, b)
					if _G.AimbotLowHealth and a.Health ~= b.Health then
						return a.Health < b.Health
					end
					return a.Dist < b.Dist
				end)
				Aimbot(listSurvivors[1].Part, _G.SharpnessPizza or 0)
			end
		end
	end
end
if Character and Character.Name:lower():find("janedoe") then
	if targetKiller and targetKiller:FindFirstChild("HumanoidRootPart") and targetKiller:FindFirstChild("Head") then
		local TemporaryUI = MainUI:FindFirstChild("TemporaryUI")
		if _G.AimbotAxe then
			if Humanoid then
				local AnimationAxe, TrackAnimationAxe = HasAnimation(Humanoid, "Axe", true)
				if AnimationAxe and TrackAnimationAxe and TrackAnimationAxe.TimePosition > (_G.DelayAimbot or 0.27) and TrackAnimationAxe.TimePosition < 0.86 then
					if _G.PowerAxeAimbot and targetKiller and targetKiller:FindFirstChild("HumanoidRootPart") then
						local dir = (targetKiller.HumanoidRootPart.Position - RootPart.Position).Unit
						RootPart.AssemblyLinearVelocity = dir * (_G.AxePowerAimbot or 100)
					end
					Aimbot(targetKiller.HumanoidRootPart, _G.SharpnessAxe or 1)
				end
			end
		end
		if Distance(targetKiller.HumanoidRootPart.Position) <= (_G.DetectionRangeAxe or 15) then
			if _G.AutoAxe then
				local ButtonAxe = GetButtonAbility({Name = "Axe"})
				local foundLabel
				if ButtonAxe then
					for i, v in pairs(ButtonAxe:GetChildren()) do
						if v:IsA("TextLabel") and v.Text:lower():find("lv.") then
							foundLabel = v
							break
						end
					end
				end
				if CooldownReady({Name = "Axe"}) then
					if not _G.ChangeingAxe or foundLabel then
						TryAbility("Axe")
					end
				end
			end
		end
		if _G.InstantChargeCrystalPitch and networkModule then
			if TemporaryUI then
				for _, v in ipairs(TemporaryUI:GetChildren()) do
					local bar = v:FindFirstChild("Bar")
					if bar then
						local Ratio = math.clamp(_G.InstantCrystalPitchCharge or 60, 0, 100) / 100
						networkModule:FireServerConnection(("%*CrystalInput"):format(LocalPlayer.Name), "REMOTE_EVENT", Ratio)
						break
					end
				end
			end
		end
	end
end
if Character and Character.Name:lower():find("chance") then
	local AnimationGun, TrackAnimationGun
	if Humanoid then
		AnimationGun, TrackAnimationGun = HasAnimation(Humanoid, "Gun", true)
	end
	if _G.AimbotShot then
		if Humanoid then
			if AnimationGun and TrackAnimationGun then
		        if targetKiller and targetKiller:FindFirstChild("HumanoidRootPart") then
			        local ChanceMode = _G.ModeChance or "Normal"
					if ChanceMode == "Spin 360" and not isChanceSpin and TrackAnimationGun.TimePosition <= 0.6 then
						isChanceSpin = true
						task.spawn(function() 
							while TrackAnimationGun.IsPlaying and TrackAnimationGun.TimePosition <= 0.58 do
								dt = task.wait()
								if TrackAnimationGun.Length > 0 then
									local Progress = math.clamp(TrackAnimationGun.TimePosition / TrackAnimationGun.Length, 0, 1)
									local TargetAngle = 360 * Progress
									RootPart.CFrame = RootPart.CFrame * CFrame.Angles(0, math.rad(TargetAngle - (PreviousAngle or 0)), 0)
									PreviousAngle = TargetAngle
								end
							end
							PreviousAngle = nil
							isChanceSpin = false
						end)
					end
					if (ChanceMode ~= "Delay" and ChanceMode ~= "Spin 360") or TrackAnimationGun.TimePosition > (_G.DelayAim or 0.62) then
						if not isAimbotShoot then
							isAimbotShoot = true
							local isClockAimbot = os.clock()
							while os.clock() - isClockAimbot < (ChanceMode == "Delay" or ChanceMode == "Spin 360") and 0.56 or 0.7 do
								if targetKiller and targetKiller:FindFirstChild("HumanoidRootPart") then
									Aimbot(targetKiller.HumanoidRootPart, _G.SharpnessChance or 1)
								end
								task.wait()
							end
							task.delay(1, function()
								isAimbotShoot = false
							end)
						end
					end
		        end
			end
		end
	end
	if _G.ShowHBShot and targetKiller and targetKiller:FindFirstChild("HumanoidRootPart") then
		local hb = workspace:FindFirstChild("HBShot") or Create("Part", {
			Name = "HBShot",
			Size = Vector3.new(2.5, 2.5, 90),
			Anchored = true,
			CanCollide = false,
			CanQuery = false,
			CanTouch = false,
			Material = Enum.Material.Neon,
			Transparency = 1,
			Color = Color3.fromRGB(255,0,0),
			Parent = workspace
		})
		if workspace:FindFirstChild("HBShot") then
			if AnimationGun and TrackAnimationGun and TrackAnimationGun.TimePosition > 0.5 then
				workspace["HBShot"].Transparency = 0.8
			else
				workspace["HBShot"].Transparency = 1
			end
		end
		if hb and (not AnimationGun or not TrackAnimationGun or TrackAnimationGun.TimePosition < 0.57) then
			local dir = (targetKiller.HumanoidRootPart.Position - RootPart.Position).Unit
			hb.CFrame = CFrame.new(RootPart.Position, RootPart.Position + dir) * CFrame.new(0, 0, -hb.Size.Z / 2) * CFrame.Angles(0, 0, math.rad(90))
			local ignore = {}
			for _, v in ipairs(workspace.Players:GetChildren()) do
				if not v.Name:lower():find("killers") then
					for i, k in pairs(v:GetChildren()) do
					    if k:IsA("Model") and k:FindFirstChild("HumanoidRootPart") and Players:GetPlayerFromCharacter(k) then
					        table.insert(ignore, k)
					    end
					end
				end
			end
			local overlap = OverlapParams.new()
			overlap.FilterType = Enum.RaycastFilterType.Exclude
			overlap.FilterDescendantsInstances = ignore
			local FoundSuccess
			for _, part in ipairs(workspace:GetPartBoundsInBox(hb.CFrame, hb.Size, overlap)) do
			    local model = part:FindFirstAncestorOfClass("Model")
			    if model and Players:GetPlayerFromCharacter(model) then
			        if Wallcheck(RootPart, targetKiller.HumanoidRootPart) then
						FoundSuccess = true
						break
					end
			    end
			end
			hb.Color = FoundSuccess and Color3.fromRGB(0,255,0) or Color3.fromRGB(255,0,0)
		end
	else
		if workspace:FindFirstChild("HBShot") then
			workspace["HBShot"].Transparency = 1
		end
	end
else
	if workspace:FindFirstChild("HBShot") then
		workspace["HBShot"].Transparency = 1
	end
end
if Character and Character.Name:lower():find("guest") then
	if _G.AimbotPunch then
		if Humanoid then
			local AnimationPunch, TrackAnimationPunch = HasAnimation(Humanoid, "Punch", true)
			if AnimationPunch and TrackAnimationPunch and not isPunchAimbot then
				isPunchAimbot, isPunchTick = true, tick()
				while tick() - isPunchTick <= 1.45 do
					if targetKiller and targetKiller:FindFirstChild("HumanoidRootPart") then
						Aimbot(targetKiller.HumanoidRootPart, _G.SharpnessPunch or 1)
						if _G.PowerAimbotPunch and TrackAnimationPunch and TrackAnimationPunch.TimePosition > 0.45 and TrackAnimationPunch.TimePosition < 0.65 then
							local dir = (targetKiller.HumanoidRootPart.Position - RootPart.Position).Unit
							RootPart.AssemblyLinearVelocity = dir * (_G.PowerAimPunch or 10) + (isBlockSuccess and 30 or 0)
						end
						task.wait()
					end
				end
				task.delay(0.25, function()
					isPunchAimbot = false
				end)
			end
		end
	end
	if _G.AutoPunch and not isPunchPending then
	    if CooldownReady({Name = "Punch"}) then
	        if MainUI and MainUI:FindFirstChild("AbilityContainer") and MainUI.AbilityContainer:FindFirstChild("Punch") then
	            local punchUI = MainUI.AbilityContainer.Punch:FindFirstChild("AbilityName")
	            if punchUI and (not _G.PunchChange or punchUI.TextColor3 ~= Color3.fromRGB(255, 255, 255)) then
	                local targetHrp = targetKiller and targetKiller:FindFirstChild("HumanoidRootPart")
	                if targetHrp and Distance(targetHrp.Position) <= (_G.DetectionRangePunch or 15) then
	                    isPunchPending = true
	                    task.delay(_G.DelayPunch or 0.3, function()
	                        TryAbility("Punch")
							if _G.PlayEmotesPunch and _G.EmotesPunch ~= "" then
								if networkModule then
									networkModule:FireServerConnection("PlayEmote", "REMOTE_EVENT", "Animations", _G.EmotesPunch)
									task.delay(_G.DelayOffEmotes or 1, function()
										networkModule:FireServerConnection("StopEmote", "REMOTE_EVENT", "Animations", _G.EmotesPunch)
									end)
								end
							end
							task.wait(1)
	                        isPunchPending = false
	                    end)
	                end
	            end
	        end
	    end
	end
	if not isBlockSuccess then
		if CooldownReady({Name = "Punch"}) then
	        if MainUI and MainUI:FindFirstChild("AbilityContainer") and MainUI.AbilityContainer:FindFirstChild("Punch") then
	            local punchUI = MainUI.AbilityContainer.Punch:FindFirstChild("AbilityName")
	            if punchUI and punchUI.TextColor3 ~= Color3.fromRGB(255, 255, 255) then
					isBlockSuccess = true
					task.delay(0.8, function()
						isBlockSuccess = false
					end)
				end
			end
		end
	end
end
if Character and _G.AutoTypeBlock and Elements["Type Block"] then
	if Character.Name:lower():find("guest") then
		SetElementValue("Type Block", "Block")
	elseif Character.Name:lower():find("007n7") then
		SetElementValue("Type Block", "Clone - 007n7")
	end
end
if Character and (Character.Name:lower():find("guest") or Character.Name:lower():find("007n7")) then
	if _G.ShowHBRange and (_G.AutoBlockAnimation or _G.AutoBlockSound) then
		for _, v in ipairs(workspace.Players.Killers:GetChildren()) do
		    if v:GetAttribute("Username") ~= LocalPlayer.Name and v:FindFirstChild("HumanoidRootPart") and Players:GetPlayerFromCharacter(v) then
				local rangeHB = Character.Name:lower():find("guest") and tonumber(_G.DetectionRangeGuest or 18) or tonumber(_G.DetectionRange007n7 or 18)
				if not workspace:FindFirstChild("RangeHB (Block_"..v:GetAttribute("Username")..")") then
					Create("Part", {
						Name = "RangeHB (Block_"..v:GetAttribute("Username")..")",
						Shape = Enum.PartType.Cylinder,
						Size = Vector3.new(0.2, rangeHB * 2, rangeHB * 2),
						Anchored = true,
						CanCollide = false,
						CanQuery = false,
						CanTouch = false,
						Material = Enum.Material.Neon,
						Transparency = _G.ShowHBRange and 0.7 or 1,
						Color = Color3.fromRGB(255,0,0),
						Parent = workspace
					})
				end
				if workspace:FindFirstChild("RangeHB (Block_"..v:GetAttribute("Username")..")") then
					local position
					local currentRange = rangeHB
					if _G.FacingDirection then
					    local hrp = v.HumanoidRootPart
					    local hrpSize = hrp.Size.Z / 2
					    local offset = rangeHB * 0.5 + hrpSize
					    currentRange = math.max(rangeHB - offset, 0)
					    position = hrp.Position + hrp.CFrame.LookVector * offset
					else
					    position = v.HumanoidRootPart.Position
					end
					local ignore = {}
					for _, h in ipairs(workspace.Players:GetChildren()) do
						for _, l in pairs(h:GetChildren()) do
						    if l:IsA("Model") and l:FindFirstChild("HumanoidRootPart") and Players:GetPlayerFromCharacter(l) then
						        table.insert(ignore, l)
						    end
						end
					end
				    local paramsPlayers = RaycastParams.new()
				    paramsPlayers.FilterType = Enum.RaycastFilterType.Exclude
				    paramsPlayers.FilterDescendantsInstances = ignore
				    local result = workspace:Raycast(position + Vector3.new(0, 5, 0), Vector3.new(0, -50, 0), paramsPlayers)
				    if result then
				        workspace["RangeHB (Block_"..v:GetAttribute("Username")..")"].CFrame = CFrame.new(result.Position + Vector3.new(0, 0.03, 0)) * CFrame.Angles(0, 0, math.rad(90))
				    else
				        workspace["RangeHB (Block_"..v:GetAttribute("Username")..")"].CFrame = CFrame.new(position - Vector3.new(0, 3, 0)) * CFrame.Angles(0, 0, math.rad(90))
				    end
					workspace["RangeHB (Block_"..v:GetAttribute("Username")..")"].Size = Vector3.new(0.2, currentRange * 2, currentRange * 2)
					local distance = (v.HumanoidRootPart.Position - RootPart.Position).Magnitude
			        local wall = Wallcheck(RootPart, v.HumanoidRootPart)
					local facing = not _G.FacingDirection or DotPlr(RootPart, v.HumanoidRootPart, "Front")
			        if distance <= rangeHB and wall and facing then
			            workspace["RangeHB (Block_"..v:GetAttribute("Username")..")"].Color = Color3.fromRGB(0,255,0)
			        else
			            workspace["RangeHB (Block_"..v:GetAttribute("Username")..")"].Color = Color3.fromRGB(255,0,0)
			        end
				end
			end
		end
	else
		for i, v in pairs(workspace:GetChildren()) do
			if v:IsA("BasePart") and v.Name:find("RangeHB") then
				v:Destroy()
			end
		end
	end
end
if Character and Character.Name:lower():find("twotime") then
	local targetHrp = targetKiller and targetKiller:FindFirstChild("HumanoidRootPart")
	local wall = targetHrp and Wallcheck(RootPart, targetHrp)
	local StabAnimation, TrackAnimationStab = HasAnimation(Humanoid, "Stab", true)
	if _G.AutoBackstab then
		if StabAnimation and TrackAnimationStab then
			if TrackAnimationStab.TimePosition >= 0.05 and TrackAnimationStab.TimePosition <= 0.67 then
	            if targetHrp and Distance(targetHrp.Position) <= _G.DetectionRangeTwotime then
					if Character then
						local behindPos = targetHrp.CFrame.Position - (targetHrp.CFrame.LookVector.Unit * _G.StudsBackStab)
                        behindPos = Vector3.new(behindPos.X, targetHrp.Position.Y, behindPos.Z)
						Character:PivotTo(CFrame.new(behindPos, behindPos + targetHrp.CFrame.LookVector.Unit))
					end
				end
			end
		end
	end
	if _G.AutoAbilityStab then
		if wall and targetHrp and Distance(targetHrp.Position) <= _G.DetectionRangeTwotime then
			if CooldownReady({Name = "Stab"}) then
				TryAbility("Stab")
			end
		end
	end
end
end)

Connect(RunService.RenderStepped, function(dt)
	if _G.AutoStubStab then
		local killerModel = ClosestKiller()
		if killerModel then
			local killerHrp = killerModel:FindFirstChild("HumanoidRootPart")
			if killerHrp then
				local currentPos = killerHrp.Position
				local rawSpeed = 0
				if lastKillerModel == killerModel and lastKillerPos then
					local horizontalDelta = Vector3.new(currentPos.X, 0, currentPos.Z) - Vector3.new(lastKillerPos.X, 0, lastKillerPos.Z)
					rawSpeed = horizontalDelta.Magnitude / dt
				end
				lastKillerModel = killerModel
				lastKillerPos = currentPos
				smoothedSpeed = smoothedSpeed + (rawSpeed - smoothedSpeed) * math.min(dt * 15, 1)
				local studsAtRun = _G.RunStubs or 3.5
				local stubsAtStands = _G.StandStuds or 5.5
				local finalSpeed = math.clamp(smoothedSpeed, 0, 30)
				if _G.CheckPing then
					local ping = getPing()
					local clampedPing = math.max(ping, 20)
					studsAtRun = studsAtRun - ((clampedPing - 20) / 100) * 1.5
					studsAtRun = math.max(studsAtRun, 1.0)
				end
				local slope = (stubsAtStands - studsAtRun) / 26.0
				local calculatedStuds = stubsAtStands - (finalSpeed * slope)
				if Elements["Studs Backstab"] then
					Elements["Studs Backstab"]:Set(string.format("%.1f", calculatedStuds))
				end
			else
				lastKillerModel = nil
			end
		else
			lastKillerModel = nil
			smoothedSpeed = 0
		end
	else
		lastKillerModel = nil
		smoothedSpeed = 0
	end
end)

local SmartPath = {
    Path = PathfindingService:CreatePath({
        AgentRadius = 2.5,
        AgentHeight = 5.0,
        AgentCanJump = false,
        AgentCanClimb = false,
        AgentMaxSlope = 45,
        WaypointSpacing = 4.0,
        Costs = {
            Water = 100,
            Danger = math.huge
        }
    }),
    Waypoints = {},
    CurrentIndex = 1,
    LastCompute = 0,
    LastTargetPos = Vector3.zero,
    IsStuck = false,
    LastPosition = Vector3.zero,
    LastProgressTime = tick(),
    BlockedConn = nil
}
function SmartPath:Stop()
    self.Waypoints = {}
    self.CurrentIndex = 1
    if Humanoid then
        Humanoid:Move(Vector3.zero)
    end
end

function SmartPath:Compute(destination)
    if not RootPart or not destination then return false end
    local success, errorMessage = pcall(function()
        self.Path:ComputeAsync(RootPart.Position, destination)
    end)

    if success and self.Path.Status == Enum.PathStatus.Success then
        self.Waypoints = self.Path:GetWaypoints()
        self.CurrentIndex = 2
        self.LastTargetPos = destination
        self.LastCompute = tick()
        return true
    end
    return false
end
SmartPath.BlockedConn = SmartPath.Path.Blocked:Connect(function(blockedIdx)
    if blockedIdx >= SmartPath.CurrentIndex and (tick() - SmartPath.LastCompute > 0.4) then
        if SmartPath.LastTargetPos ~= Vector3.zero then
            SmartPath:Compute(SmartPath.LastTargetPos)
        end
    end
end)

local smartRayParams = RaycastParams.new()
smartRayParams.FilterType = Enum.RaycastFilterType.Exclude
Connect(RunService.Heartbeat, function()
    if not _G.AutoMove or _G.NoFindPath or Nopath or not Humanoid or not RootPart or Humanoid.Health <= 0 then
        return
    end
    local targetModel = (_G.AutoMoveChoose == "Survivors" and ClosestSurvivor() or ClosestKiller())
    local targetRoot = targetModel and targetModel:FindFirstChild("HumanoidRootPart")
    if not targetRoot then
        SmartPath:Stop()
        return
    end
    local currentPos = RootPart.Position
    local targetPos = targetRoot.Position
    local distToTarget = (targetPos - currentPos).Magnitude
    if distToTarget <= 4 then
        SmartPath:Stop()
        return
    end
    smartRayParams.FilterDescendantsInstances = {Character, targetModel}
    local directRay = workspace:Raycast(currentPos, targetPos - currentPos, smartRayParams)
    if not directRay then
        Humanoid:MoveTo(targetPos)
        SmartPath.Waypoints = {}
        return
    end
    local now = tick()
    local targetMoved = (targetPos - SmartPath.LastTargetPos).Magnitude > 6
    if (now - SmartPath.LastCompute > 0.7) or (targetMoved and (now - SmartPath.LastCompute > 0.3)) then
        SmartPath:Compute(targetPos)
    end
    if (currentPos - SmartPath.LastPosition).Magnitude > 0.8 then
        SmartPath.LastPosition = currentPos
        SmartPath.LastProgressTime = now
        SmartPath.IsStuck = false
    elseif (now - SmartPath.LastProgressTime > 0.6) then
        SmartPath.IsStuck = true
        if Humanoid.FloorMaterial ~= Enum.Material.Air and (Humanoid:GetState() ~= Enum.HumanoidStateType.Jumping) then
            Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
        SmartPath:Compute(targetPos)
        SmartPath.LastProgressTime = now
    end
    if #SmartPath.Waypoints > 0 and SmartPath.CurrentIndex <= #SmartPath.Waypoints then
        local currentWP = SmartPath.Waypoints[SmartPath.CurrentIndex]
        if currentWP then
            local wpDist = (Vector3.new(currentWP.Position.X, 0, currentWP.Position.Z) - Vector3.new(currentPos.X, 0, currentPos.Z)).Magnitude
            if wpDist < 3.2 then
                SmartPath.CurrentIndex = SmartPath.CurrentIndex + 1
                if SmartPath.CurrentIndex <= #SmartPath.Waypoints then
                    currentWP = SmartPath.Waypoints[SmartPath.CurrentIndex]
                end
            end
            if currentWP then
                if currentWP.Action == Enum.PathWaypointAction.Jump and Humanoid.FloorMaterial ~= Enum.Material.Air then
                    Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                end
                Humanoid:MoveTo(currentWP.Position)
            end
        end
    else
        Humanoid:MoveTo(targetPos)
    end
end)

function TryAutoBlock(player, detectType)
    if not Character or not Character.Parent or not Character.Name then return end
    if player == LocalPlayer then return end
    local enemyCharacter = player.Character
    if not enemyCharacter then return end
    local rootPartPlayers = enemyCharacter:FindFirstChild("HumanoidRootPart")
    if not rootPartPlayers then return end
    local wall = Wallcheck(RootPart, rootPartPlayers)
    local charName = Character.Name:lower()
    local distanceChar = Distance(rootPartPlayers.Position)
    if detectType == "Parry" then
        if charName:find("slash") then
            if CooldownReady({Name = "RagingPace"}) then
                if _G.WallcheckSlash and not wall then return end
                if distanceChar > (_G.DetectionRangeSlasher or 18) then return end
                TryAbility("RagingPace")
            end
        elseif charName:find("johndoe") then
            if CooldownReady({Name = "404Error"}) then
                if _G.WallcheckJohndoe and not wall then return end
                if distanceChar > (_G.DetectionRangeJohnDoe or 18) then return end
                TryAbility("404Error")
            end
        end
    elseif (charName:find("guest") and detectType == "Slash") or (charName:find("007n7") and detectType == "Clone") then
	    local delayBlock = tonumber(_G.DelayBlock) or 0
		if delayBlock > 0 then task.wait(delayBlock - 0.05) end
	    if distanceChar > (Character.Name:lower():find("guest") and tonumber(_G.DetectionRangeGuest or 18) or tonumber(_G.DetectionRange007n7 or 18)) then return end
        if _G.FacingDirection and not DotPlr(RootPart, rootPartPlayers, "Front") then return end
        if _G.WallcheckGuest and not wall then return end
        local checkBlock = CooldownReady({Name = "Block"})
        local checkCharge = CooldownReady({Name = "Charge"})
        local checkClone = CooldownReady({Name = "Clone"})
        if checkBlock or checkCharge or checkClone then
	        if _G.TypeBlock == "Block" and checkBlock then
		        TryAbility("Block")
	        elseif _G.TypeBlock == "Charge" and checkCharge then
		        TryAbility("Charge")
	        elseif _G.TypeBlock == "Clone - 007n7" and checkClone then
		        TryAbility("Clone")
			end
            if _G.AntiBaitBlock and not charName:find("007n7") and _G.TypeBlock ~= "Charge" and not antiBaitBlock then
	            antiBaitBlock = true
				task.spawn(function()
					local AntiBaitBlockTick = tick()
					local OldVelocity
		            while tick() - AntiBaitBlockTick <= 0.45 do
						if isBlockSuccess then break end
						if rootPartPlayers and RootPart then
							OldVelocity = RootPart.Velocity
							local NeededVelocity = (rootPartPlayers.Position + Vector3.new(Random.new():NextNumber(-1.5, 1.5), 0, Random.new():NextNumber(-1.5, 1.5)) + (rootPartPlayers.Velocity * (LocalPlayer:GetNetworkPing() * 1.25)) - RootPart.Position) / (LocalPlayer:GetNetworkPing() * 2)
							if NeededVelocity then
								RootPart.Velocity = NeededVelocity
								RunService.RenderStepped:Wait()
								RootPart.Velocity = OldVelocity
							end
						end
						task.wait(0.08)
					end
					task.wait()
					if OldVelocity then
						RootPart.Velocity = OldVelocity
					end
					antiBaitBlock = false
				end)
			end
	    end
	end
end

function SetupPlayer(player)
	if _G.NotificationModerator then
		pcall(function()
			local Rank = player:GetRoleInGroupAsync(game.CreatorId)
			if Rank and (Rank:lower():find("mod") or Rank:lower():find("admin")) and not workspace:GetAttribute("ModeratorsFound") then
				workspace:SetAttribute("ModeratorsFound", true)
				WindUI:Notify({Title = "Notification Moderator!", Content = "Moderator on this server ["..player.Name.."]", Duration = 5})
			end
		end)
	end

    local function SetupCharacter(character)
        local humanoid = character:WaitForChild("Humanoid", 10)
        local humanoidRootPart = character:WaitForChild("HumanoidRootPart", 10)
        if not humanoid or not humanoidRootPart then return end
        local function RunLoop(detectType, isEnabled, isTrack)
			if not isEnabled then return end
			local startTimer = tick()
			local isClone = detectType == "Clone"
			while true do
				local elapsed = tick() - startTimer
				local keepRunning = (isTrack and isTrack.IsPlaying and elapsed < 2) or ((not isClone or not isTrack) and elapsed < 0.25)
				if not keepRunning then break end
				TryAutoBlock(player, detectType)
				task.wait()
			end
		end
        if player ~= LocalPlayer then
	        for v, reqName in pairs({ Slash = "guest", Clone = "007n7" }) do
				if character.Parent and character.Parent.Name:lower():find("killers") then 
					local checkRole = Character and Character.Name:lower():find(reqName, 1, true)
					AddedSound(humanoidRootPart, v, true, function()
						if checkRole and character.Parent and character.Parent.Name:lower():find("killers") then
							RunLoop(v, _G.AutoBlockSound)
						end
					end)
				
					AddedAnimation(humanoid, v, true, function()
						if checkRole and character.Parent and character.Parent.Name:lower():find("killers") then
							RunLoop(v, _G.AutoBlockAnimation)
						end
					end)
				end
			end

	        AddedSound(character, "Parry", true, function()
	            if character.Parent and character.Parent.Name:lower():find("survivors") then
	                local charName = Character and Character.Name:lower() or ""
	                if charName:find("johndoe") then
	                    RunLoop("Parry", _G.AutoParryJohnSound)
	                else
	                    RunLoop("Parry", _G.AutoParrySound)
	                end
	            end
	        end)

	        AddedAnimation(humanoid, "Parry", true, function()
	            if character.Parent and character.Parent.Name:lower():find("survivors") then
	                local charName = Character and Character.Name:lower() or ""
	                if charName:find("johndoe") then
	                    RunLoop("Parry", _G.AutoParryJohnAnimation)
	                else
	                    RunLoop("Parry", _G.AutoParryAnimation)
	                end
	            end
	        end)
		elseif player == LocalPlayer then
	        AddedAnimation(humanoid, "Block", true, function(track)
				task.spawn(function()
					if _G.PlayEmotesBlock and _G.EmotesBlock ~= "" then
						if networkModule then
							networkModule:FireServerConnection("PlayEmote", "REMOTE_EVENT", "Animations", _G.EmotesBlock)
							if not isPlayBlockEmotes then
								isPlayBlockEmotes, isPlayBlockEmotesTick = true, tick()
								while tick() - isPlayBlockEmotesTick <= 1.65 and task.wait() do
									if MainUI and MainUI:FindFirstChild("AbilityContainer") and MainUI.AbilityContainer:FindFirstChild("Punch") then
							            local punchUI = MainUI.AbilityContainer.Punch:FindFirstChild("AbilityName")
							            if punchUI and punchUI.TextColor3 ~= Color3.fromRGB(255, 255, 255) then
											networkModule:FireServerConnection("StopEmote", "REMOTE_EVENT", "Animations", _G.EmotesBlock)
											break
										end
									end
								end
								isPlayBlockEmotes = false
								networkModule:FireServerConnection("StopEmote", "REMOTE_EVENT", "Animations", _G.EmotesBlock)
							end
						end
					end
				end)

				task.spawn(function()
					if _G.AnimationBlockCustom and not _G.PlayEmotesBlock then
						if track and track.Animation and track.Animation.IsPlaying and not isBlocking then
							track.Animation:Stop()
							local animId = tostring(_G.CustomAnimationBlock)
							if animId and animId ~= "" then
								local animator = Humanoid:FindFirstChildOfClass("Animator") or Humanoid:WaitForChild("Animator", 1)
								if animator then
									local animObj = Instance.new("Animation")
									animObj.AnimationId = "rbxassetid://" .. animId
									local success, loadedTrack = pcall(function()
										return animator:LoadAnimation(animObj)
									end)

									if success and loadedTrack then
										isBlocking = true
										if currentCustomBlockTrack then
											currentCustomBlockTrack:Stop()
										end
										currentCustomBlockTrack = loadedTrack
										currentCustomBlockTrack.Priority = Enum.AnimationPriority.Action4
										currentCustomBlockTrack:Play()
										task.delay(1.7, function()
								            pcall(function()
								                if currentCustomBlockTrack and currentCustomBlockTrack.IsPlaying then
								                    currentCustomBlockTrack:Stop()
								                end
								            end)
								        end)
									end
									animObj:Destroy()
								end
							end
						end
					end
				end)

		        if _G.HitboxDraggingTech then
		            if character.Parent and character.Parent.Name:lower():find("survivors") then
		                if character.Name:lower():find("guest") then
			                local hitboxDraggingTech = tick()
							local connectDrag; connectDrag = RunService.RenderStepped:Connect(function()
								if tick() - hitboxDraggingTech >= 0.5 or isBlockSuccess then
									if connectDrag and connectDrag.Connected then
										connectDrag:Disconnect()
										connectDrag = nil
									end
									isHitboxDraggingTech = false
								end
								local targetKiller = ClosestKiller()
								local rootKiller = targetKiller and targetKiller:FindFirstChild("HumanoidRootPart")
								if rootKiller and rootKiller.Parent then
									local wall = Wallcheck(RootPart, rootKiller)
									if Distance(rootKiller.Position) <= (_G.DetectionRangeGuest or 18) then
								        if not _G.WallcheckGuest or wall then
											if Humanoid then
												Humanoid:MoveTo(rootKiller.Position)
											end
										end
									end
								end
							end)
		                end
		            end
				end
	        end)
		end
    end

    Connect(player.CharacterAdded, SetupCharacter)
    if player.Character then
        task.spawn(SetupCharacter, player.Character)
    end
end

Connect(Players.PlayerAdded, SetupPlayer)
for _, p in ipairs(Players:GetPlayers()) do
    SetupPlayer(p)
end
task.spawn(function()
	task.wait(1.6)
	repeat task.wait(0.5) until Emotes
	if Emotes then
		function UpdateEmotes()
			local EmotesList = string.split(Emotes.Value, "|")
			local cleanedList = {}
			for _, emote in ipairs(EmotesList) do
			    if emote and emote ~= "" and emote ~= "nil" then
			        table.insert(cleanedList, emote)
			    end
			end
			if Elements["Emotes Punch"] then pcall(function() Elements["Emotes Punch"]:Refresh(cleanedList) end) end
			if Elements["Emotes Slash"] then pcall(function() Elements["Emotes Slash"]:Refresh(cleanedList) end) end
			if Elements["Emotes Block"] then pcall(function() Elements["Emotes Block"]:Refresh(cleanedList) end) end
		end
		UpdateEmotes()
		ConnectPropertyChanged(Emotes, "Value", UpdateEmotes)
	end
end)

AddHookObject(game, "__namecall", function(oldHook, self, ...)
    local method = getnamecallmethod()
    local args = {...}
    local toggle = getgenv().Toggle or {}
    if method:lower():find("fireserver") then
	    if self == Remote then
	        if toggle["Block SkateRebound"] and tostring(args[1]) == LocalPlayer.Name .. "SkateRebound" then
	            return nil
	        end
	        if toggle["Block SkateRebound"] and tostring(args[1]) == LocalPlayer.Name .. "StopSkate" and typeof(args[2]) == "table" then
	            for _, v in ipairs(args[2]) do
	                if typeof(v) == "Instance" then
	                    if Remote then
	                        oldHook(Remote, LocalPlayer.Name .. "StopSkate", { buffer.fromstring("Manual") })
	                    end
	                    return nil
	                end
	            end
	        end
		end
		if self == Unreliable then
			if toggle["CFrame Ghost"] and tonumber(args[1]) then
	            return
	        end
		end
    end
    return oldHook(self, ...)
end)

function getPredictedPos(target)
    if not target then return nil end
    local root = target:FindFirstChild("HumanoidRootPart")
    local hum = target:FindFirstChild("Humanoid")
    if root and hum then
        return root.Position + (hum.MoveDirection * root.Velocity / 20)
    end
    return nil
end

function IsOnScreen(position)
    local screenPos, onScreen = Camera:WorldToViewportPoint(position)
    return onScreen, screenPos
end
spawn(function()
	if utilModule then
		AddHookFunc(utilModule.IsOnScreen, newcclosure(function(oldHook, ...)
			if not Character or not Character:FindFirstChild("HumanoidRootPart") then
		        return oldHook(...)
		    end
			local charName = Character.Name:lower()
	        if charName:find("dusekkar") and getgenv().ProtectionBreakWall then
	            return true
	        end
	        return oldHook(...)
	    end))
	end
	if getmouseposModule then
		AddHookFunc(getmouseposModule, function(oldHook, self, ...)
		    if not Character or not Character:FindFirstChild("HumanoidRootPart") then
		        return oldHook(self, ...)
		    end
		    local toggle = getgenv().Toggle or {}
		    local charName = Character.Name:lower()
		    if charName:find("dusekkar") then
			    if toggle["Aimbot Plasma"] then
			        local targetMode = (_G.TargetAimbotDusekkar or ""):lower()
			        local target = nil
			        if targetMode == "survivor" then
			            local listSurvivors = {}
			            local survivorsFolder = workspace.Players:FindFirstChild("Survivors")
			            if survivorsFolder then
			                for _, v in ipairs(survivorsFolder:GetChildren()) do
								if v:GetAttribute("Username") ~= LocalPlayer.Name then
				                    local root = v:FindFirstChild("HumanoidRootPart")
				                    local hum = v:FindFirstChild("Humanoid")
				                    if root and hum and hum.Health ~= hum.MaxHealth and hum.Health > 0 then
				                        if Distance(root.Position) <= (_G.DetectionRangePlasma or 25) then
			                                local onScreen = IsOnScreen(root.Position)
			                                if onScreen then
			                                    table.insert(listSurvivors, {
			                                        character = v,
			                                        health = hum.Health
			                                    })
			                                end
				                        end
				                    end
								end
			                end
			            end
			            if #listSurvivors > 0 then
			                table.sort(listSurvivors, function(a, b)
			                    return a.health < b.health
			                end)

			                target = listSurvivors[1].character
			            end
			        else
			            target = ClosestKiller()
			        end
			        if target and target:FindFirstChild("HumanoidRootPart") then
			            local predictedPos = getPredictedPos(target)
			            if predictedPos then return predictedPos end
			        end
			    end
		    elseif charName:find("noli") then
			    if toggle["Aimbot Nova"] or true then
			        local target = ClosestSurvivor()
			        local targetRoot = target and target:FindFirstChild("HumanoidRootPart")
			        if targetRoot then
						local predictedPos = getPredictedPos(target)
			            local hit = workspace:Raycast(targetRoot.Position, Vector3.new(0, -1000, 0))
			            return hit and hit.Position or predictedPos
			        end
				end
		    elseif charName:gsub("0", "o"):find("coolkid") then
			    if toggle["Aimbot Corrupt Nature"] then
					local listSurvivors = {}
				    for _, v in ipairs(workspace.Players.Survivors:GetChildren()) do
				        if v:FindFirstChild("HumanoidRootPart") and v:FindFirstChild("Humanoid") and v.Humanoid.Health > 0 then
				            table.insert(listSurvivors, {
								Part = v.HumanoidRootPart,
								Health = v.Humanoid.Health,
								Dist = Distance(v.HumanoidRootPart.Position)
							})
				        end
				    end
					if #listSurvivors > 0 then
						table.sort(listSurvivors, function(a, b)
							if a.Health ~= b.Health then
								return a.Health < b.Health
							end
							return a.Dist < b.Dist
						end)

						local target = listSurvivors[1].Part
						if target then
					        local predictedPos = getPredictedPos(target)
					        if predictedPos then return predictedPos end
						end
					end
				end
		    end
		    return oldHook(self, ...)
		end)
	end
end)

local Window = WindUI:CreateWindow({
	Title = "Azusa Article Hub",
    Author = "Super Skibidi",
	SubTitle = "Super HELLLLLL, Nah",
	Icon = "sfsymbols:sparkles",
	Folder = "AzusaArticleHub",
	Theme = "Dark",
	LayoutMode = "NewForm",
	ToggleKey = Enum.KeyCode.RightShift,
	HideSearchBar = false,
	Intro = false,
	NavBar = {
		LiquidOil = true,
		LiquidGlassLens = true,
		GlassTransparency = 0.72,
		OilIntensity = 1,
	},
	KeybindMenu = {
		Enabled = true,
		Visible = false,
		Title = "Active Keybinds",
	},
	Welcome = {
		Enabled = true,
		TabTitle = "Welcome to Article Hub",
		Icon = "sfsymbols:sparkles",
		Background = DEFAULT_WELCOME_BG,
		BackgroundTransparency = 0,
		Greeting = "hello",
		DrawDuration = 1.70,
		Title = "Forsaken",
		HideTopbar = true,
		ReplayOnSelect = true,
	},
})

WindUI:SetFont("rbxasset://fonts/families/AccanthisADFStd.json") 
Window:EditOpenButton({
    Title = "Open Here",
    Icon = "sparkles",
    CornerRadius = UDim.new(0, 16),
    Enabled = true,
    Draggable  = true,
})

Window:Tag({Title = "v0.0.5", Color = Color3.fromRGB(100, 200, 100)})
local MainTab = Window:Tab({Title = t"Main", Icon = "gauge"})
local EspTab = Window:Tab({Title = t"Esp", Icon = "eye"})
local MiscTab = Window:Tab({Title = t"Misc", Icon = "settings"})
local KillersTab = Window:Tab({Title = t"Killers", Icon = "skull"})
local SurvivorsTab = Window:Tab({Title = t"Survivors", Icon = "users"})
local UISettingsTab = Window:Tab({Title = t"UI Settings", Icon = "sliders-horizontal"})
local ConfigTab = Window:Tab({Title = "Configs", Icon = "save"})
local StaminaGroup = MainTab:Section({ Title = t"Stamina / Sprint", Icon = "zap" })
Elements["MinStamina"] = StaminaGroup:Slider({
    Title = t"Custom Min Stamina",
    Value = { Min = 100, Max = 1000, Default = 0 },
    Step = 1,
    Flag = "MinStamina",
    Callback = function(Value)
        _G.MinStamina = Value
    end
})

Elements["Custom Min Stamina"] = StaminaGroup:Toggle({
    Title = t"Custom Min Stamina",
    Value = false,
    Flag = "Custom Min Stamina",
    Callback = function(Value)
        _G.CustomMinStamina = Value
    end
})

Elements["MaxStamina"] = StaminaGroup:Slider({
    Title = t"Custom Max Stamina",
    Value = { Min = 100, Max = 1000, Default = 0 },
    Step = 1,
    Flag = "MaxStamina",
    Callback = function(Value)
        _G.MaxStamina = Value
    end
})

Elements["Custom Max Stamina"] = StaminaGroup:Toggle({
    Title = t"Custom Max Stamina",
    Value = false,
    Flag = "Custom Max Stamina",
    Callback = function(Value)
        _G.CustomMaxStamina = Value
        if not _G.CustomMaxStamina then
	        SetSprintDefault()
        end
    end
})

Elements["FovStamina"] = StaminaGroup:Slider({
    Title = t"Custom FOV Stamina",
    Value = { Min = 0.5, Max = 2, Default = 1.127 },
    Step = 0.001,
    Flag = "FovStamina",
    Callback = function(Value)
        _G.FovStamina = Value
    end
})

Elements["Custom FOV Stamina"] = StaminaGroup:Toggle({
    Title = t"Custom FOV Stamina",
    Value = false,
    Flag = "Custom FOV Stamina",
    Callback = function(Value)
        _G.CustomFOVStamina = Value
    end
})

Elements["Custom Speed Recovery"] = StaminaGroup:Slider({
    Title = t"Custom Stamina Speed Recovery",
    Value = { Min = 0, Max = 2, Default = 0.5 },
    Step = 0.1,
    Flag = "Custom Speed Recovery",
    Callback = function(Value)
        _G.CustomSpeedStamina = Value
    end
})

Elements["Custom Stamina Speed Recovery"] = StaminaGroup:Toggle({
    Title = t"Custom Speed Recovery",
    Value = false,
    Flag = "Custom Stamina Speed Recovery",
    Callback = function(Value)
        _G.CustomSpeedRecoveryStamina = Value
    end
})

Elements["Custom Stamina"] = StaminaGroup:Toggle({
    Title = t"Custom Stamina",
    Value = false,
    Flag = "Custom Stamina",
    Callback = function(Value)
        _G.CustomStamina = Value
    end
})

Elements["Inf Stamina"] = StaminaGroup:Toggle({
    Title = t"Inf Stamina",
    Value = false,
    Flag = "Inf Stamina",
    Callback = function(Value)
        _G.InfStamina = Value
    end
})

Elements["Always Stamina"] = StaminaGroup:Toggle({
    Title = t"Always Stamina",
    Value = false,
    Flag = "Always Stamina",
    Callback = function(Value)
        _G.AlwaysWalk = Value
    end
})

Elements["Fast Sprint Killer"] = StaminaGroup:Slider({
    Title = t"Fast Sprint Killer",
    Value = { Min = 26, Max = 100, Default = 28 },
    Step = 1,
    Flag = "Fast Sprint Killer",
    Callback = function(Value)
        _G.FastSprintKiller = Value
    end
})

Elements["Fast Sprint Survivors"] = StaminaGroup:Slider({
    Title = t"Fast Sprint Survivors",
    Value = { Min = 26, Max = 100, Default = 27 },
    Step = 1,
    Flag = "Fast Sprint Survivors",
    Callback = function(Value)
        _G.FastSprintSurvivors = Value
    end
})

Elements["Fast Sprint"] = StaminaGroup:Toggle({
    Title = t"Fast Sprint",
    Value = false,
    Flag = "Fast Sprint",
    Callback = function(Value)
        _G.FastSprintSpeed = Value
    end
})
local GeneratorGroup = MainTab:Section({ Title = t"Generator", Icon = "cpu" })
Elements["Auto Gens Enabled"] = GeneratorGroup:Toggle({
    Title = t"Auto Gens",
    Value = false,
    Flag = "Auto Gens Enabled",
    Callback = function(Value)
        if _G.AutoGens then
            _G.AutoGens.Enabled = Value == true
            if Value then
                pcall(function()
	                task.spawn(function()
	                    while _G.AutoGens.Enabled do
	                        task.wait(0.2)
	                        pcall(function()
	                            AutoGens:OnLoop()
	                        end)
	                    end
					end)
                end)
            end
            if type(_G.AutoGens.Toggle) == "function" then
                _G.AutoGens:Toggle(Value == true)
            elseif type(_G.AutoGens.ScriptFunction) == "function" then
                _G.AutoGens:ScriptFunction(Value == true)
            end
        end
    end
})

Elements["Auto Gens Cooldown"] = GeneratorGroup:Slider({
    Title = t"Auto Gens Cooldown",
    Value = { Min = 1.5, Max = 8, Default = 4 },
    Step = 0.1,
    Flag = "Auto Gens Cooldown",
    Callback = function(Value)
        if _G.AutoGens then
            _G.AutoGens.Cooldown = Value
        end
    end
})

Elements["Auto Gens SpeedUp"] = GeneratorGroup:Toggle({
    Title = t"Auto Gens SpeedUp",
    Value = true,
    Flag = "Auto Gens SpeedUp",
    Callback = function(Value)
        if _G.AutoGens then
            _G.AutoGens.SpeedUp = Value == true
        end
    end
})

Elements["Auto Gens UseLegacy"] = GeneratorGroup:Toggle({
    Title = t"Auto Gens UseLegacy",
    Value = false,
    Flag = "Auto Gens UseLegacy",
    Callback = function(Value)
        if _G.AutoGens then
            _G.AutoGens.UseLegacy = Value == true
            while _G.AutoGens.UseLegacy do
				task.wait(0.35)
				RefreshCharacter()
				pcall(function()
					AutoGens:LegacyLoop()
				end)
			end
        end
    end
})
local EspPlayersGroup = EspTab:Section({ Title = t"Esp Players", Icon = "users" })
local EspMapGroup = EspTab:Section({ Title = t"Esp Map", Icon = "map" })
local EspItemsGroup = EspTab:Section({ Title = t"Esp Items", Icon = "package" })
local EspKillerAbilityGroup = EspTab:Section({ Title = t"Esp Killer Ability", Icon = "swords" })
local SettingsEspGroup = EspTab:Section({ Title = t"Settings Esp", Icon = "sliders", Opened = false })
local EspCache = {}
local EspTracked = {}
local EspLastColor = setmetatable({}, {__mode = "k"})
function EspAdd(object, name, color, category, opts)
	if not object or not object.Parent then
		return
	end
	if not ESPLibrary then return end
	category = category or "misc"
	opts = opts or {}
	local forceRecreate = opts.forceRecreate == true
	if EspCache[object] and color and EspLastColor[object] and forceRecreate then
		pcall(function() EspCache[object]:Destroy() end)
		EspCache[object] = nil
		EspTracked[object] = nil
	end
	if not EspCache[object] then
		local HeadObject = object:FindFirstChild("Head") or object:FindFirstChild("HumanoidRootPart")
		local args = {
			Name = name,
			Model = object,
			Color = color,
		}
		if HeadObject then
			args.TextModel = HeadObject
		end
		local ok, espObj = pcall(function()
			return ESPLibrary:Add(args)
		end)

		if not ok or not espObj then
			task.delay(0.5, function()
				if EspCache[object] or not object.Parent then return end
				local ok2, esp2 = pcall(function()
					return ESPLibrary:Add(args)
				end)

				if ok2 and esp2 then
					EspCache[object] = esp2
					EspTracked[object] = category
					EspLastColor[object] = color
				end
			end)
			return
		end
		EspCache[object] = espObj
		EspTracked[object] = category
		EspLastColor[object] = color
		object.Destroying:Connect(function()
			if EspCache[object] then
				pcall(function() EspCache[object]:Destroy() end)
				EspCache[object] = nil
				EspTracked[object] = nil
				EspLastColor[object] = nil
			end
		end)
	end
	local esp = EspCache[object]
	if not esp then return end
	EspLastColor[object] = color
	pcall(function()
		if esp.SetEveryColor then
			esp:SetEveryColor(color, true)
		end
		local s = esp.CurrentSettings
		if not s then return end
		s.Name = name
		local fill = opts.fillTransparency
		if fill == nil then fill = _G.FillTransparency or 0.5 end
		local outline = opts.outlineTransparency
		if outline == nil then outline = _G.OutlineTransparency or 0.5 end
		s.FillTransparency = fill
		s.OutlineTransparency = outline
		s.MaxDistance = 2000
		s.TextSize = _G.TextSize or 18
		if s.Tracer then
			s.Tracer.Enabled = _G.EspTracers == true
			s.Tracer.From = _G.TracersOrigin or "Bottom"
		end
		if s.Arrow then
			s.Arrow.Enabled = _G.EspArrows == true
		end
		if s.Box2D then
			s.Box2D.Enabled = _G.EspBox == true
			s.Box2D.Thickness = _G.ThickBox2D or 2
			s.Box2D.Filled = _G.ThickFilled == true
		end
		if s.Box3D then
			s.Box3D.Enabled = _G.EspBoxV2 == true
			s.Box3D.Thickness = _G.ThickBox3D or 2
		end
	end)
end

function ClearEsp(object)
	if EspCache[object] then
		pcall(function() EspCache[object]:Destroy() end)
		EspCache[object] = nil
		EspTracked[object] = nil
	end
end

function ClearEspByCategory(category)
	local toClear = {}
	for obj, cat in pairs(EspTracked) do
		if cat == category then
			table.insert(toClear, obj)
		end
	end
	for _, obj in ipairs(toClear) do
		if category == "survivor" and EspHealthHooks and EspHealthHooks[obj] then
			pcall(function() EspHealthHooks[obj]:Disconnect() end)
			EspHealthHooks[obj] = nil
		end
		if category == "generator" and GenEspProgressHooks and GenEspProgressHooks[obj] then
			for _, c in ipairs(GenEspProgressHooks[obj]) do
				pcall(function() c:Disconnect() end)
			end
			GenEspProgressHooks[obj] = nil
		end
		ClearEsp(obj)
	end
end

local EspHealthHooks = {}
function SurvivorLabel(z, hum)
	local uname = z:GetAttribute("Username") or "?"
	local label = z.Name
	if _G.ShowHealth and hum then
		label = label .. " | Health: " .. math.floor((hum.Health / math.max(hum.MaxHealth, 1)) * 100) .. "%"
	end
	return label .. " (" .. uname .. ")"
end

function TryEspCharacter(z, attempt)
	if not z or not z.Parent then return end
	local uname = z:GetAttribute("Username")
	if uname == LocalPlayer.Name then return end
	local parentName = z.Parent and z.Parent.Name:lower() or ""
	local isKiller = parentName:find("killers")
	local isSurvivor = parentName:find("survivors")
	if not isKiller and not isSurvivor then return end
	local hum = z:FindFirstChildOfClass("Humanoid")
	local hrp = z:FindFirstChild("HumanoidRootPart") or z:FindFirstChild("Head")
	local plr = Players:GetPlayerFromCharacter(z)
	if not hum or not hrp then return end
	if not plr and not uname then return end
	if uname == LocalPlayer.Name then return end
	if _G.EspKiller and isKiller then
		local color = _G.EspKillerColor or Color3.fromRGB(255, 0, 0)
		local label = z.Name .. " (" .. (uname or (plr and plr.Name) or "?") .. ")"
		EspAdd(z, label, color, "killer")
	end
	if _G.EspSurvivors and isSurvivor then
		local color = _G.EspSurvivorsColor or Color3.fromRGB(0, 255, 0)
		EspAdd(z, SurvivorLabel(z, hum), color, "survivor")
		if _G.ShowHealth and not EspHealthHooks[z] then
			EspHealthHooks[z] = hum.HealthChanged:Connect(function()
				if not _G.EspSurvivors or not _G.ShowHealth or not z.Parent then
					if EspHealthHooks[z] then
						EspHealthHooks[z]:Disconnect()
						EspHealthHooks[z] = nil
					end
					return
				end
				EspAdd(z, SurvivorLabel(z, hum), color, "survivor")
			end)

			z.Destroying:Connect(function()
				if EspHealthHooks[z] then
					EspHealthHooks[z]:Disconnect()
					EspHealthHooks[z] = nil
				end
			end)
		end
	end
end

function ScanExistingPlayers()
	local playersFolder = workspace:FindFirstChild("Players")
	if not playersFolder then return end
	for _, team in ipairs(playersFolder:GetChildren()) do
		local n = team.Name:lower()
		if n:find("killers") or n:find("survivors") then
			for _, z in ipairs(team:GetChildren()) do
				TryEspCharacter(z)
			end
		end
	end
end

local EspChildHooked = setmetatable({}, { __mode = "k" })

function WatchChildren(parent, filterFn, onChild)
	if not parent or EspChildHooked[parent] then return end
	EspChildHooked[parent] = true

	local function try(child)
		if child and child.Parent and (not filterFn or filterFn(child)) then
			pcall(onChild, child)
		end
	end

	for _, child in ipairs(parent:GetChildren()) do
		task.spawn(try, child)
	end

	parent.ChildAdded:Connect(function(child)
		task.delay(0.5, function()
			try(child)
		end)
	end)
end

function MatchMapEsp(v)
	if not v or not v.Parent then return end
	local n = v.Name:lower()
	if _G.EspClone and (v:GetAttribute("Team") == "Killers" or n:find("1x1x1x1zombie")) then
		EspAdd(v, "Clone Killer", _G.EspCloneColor or Color3.fromRGB(255, 0, 0), "clone")
	end
	if _G.EspDispenser and n:find("dispenser") then
		EspAdd(v, "Dispenser", _G.ColorDispenser or Color3.fromRGB(0, 162, 255), "dispenser")
	end
	if _G.EspSentry and n:find("sentry") then
		EspAdd(v, "Sentry", _G.ColorSentry or Color3.fromRGB(128, 128, 128), "sentry")
	end
	if _G.EspTripmine and n:find("subspacetripmine") then
		local SubspaceRange = foundConfigList("Taph", "survivors") and foundConfigList("Taph", "survivors").SubspaceRange or 20
		EspAdd(v, "Tripmine", _G.ColorSubspace or Color3.fromRGB(160, 32, 240), "tripmine")
		if v:FindFirstChild("SubspaceBox") then
			pcall(CreateRangeCircle, v.SubspaceBox, SubspaceRange, SubspaceRange)
		end
	end
	if _G.EspTripwire and n:find("taphtripwire") then
		EspAdd(v, "Tripwire", _G.ColorTripwire or Color3.fromRGB(255, 85, 0), "tripwire")
	end
	if _G.EspPizza and n == "pizza" then
		EspAdd(v, "Pizza", _G.ColorPizza or Color3.fromRGB(0, 255, 0), "pizza")
	end
	if _G.EspGraffitiCL and n:find("spray") then
		WatchChildren(v,
			function(s) return s.Name:lower():find("hitbox") end,
			function(s) EspAdd(s, "Graffiti", _G.ColorGraffiti or Color3.fromRGB(242, 128, 242), "graffiti") end
		)
	end
	if _G.EspDigitalFootprint and v:IsA("Folder") and n:find("shadows") then
		WatchChildren(v,
			function(j) return j:IsA("BasePart") end,
			function(j) EspAdd(j, "Digital Footprint", _G.ColorDigitalFootprint or Color3.fromRGB(255, 0, 0), "footprint") end
		)
	end
	if _G.EspMassInfection and (n:find("shockwave") or n:find("swords")) then
		EspAdd(v, n:find("shockwave") and "Shock wave" or "Swords", _G.ColorMassInfection or Color3.fromRGB(255, 0, 0), "massinfection")
	end
	if _G.EspGroundBulb and n:find("groundbulb") then
		local RangeGroundbulb = foundConfigList("Azure", "killer") and foundConfigList("Azure", "killer").ConstructConfigs.GroundBulb.Radius or 31
		EspAdd(v, "Ground Bulb", _G.ColorGroundBulb or Color3.fromRGB(255, 200, 0), "groundbulb")
		if v:FindFirstChild("RootPart") then
			pcall(CreateRangeCircle, v.RootPart, RangeGroundbulb, RangeGroundbulb)
		end
	end
	if _G.EspVine and n:find("vine") then
		local RangeVine = foundConfigList("Azure", "killer") and foundConfigList("Azure", "killer").ConstructConfigs.Vine.Radius or 23
		EspAdd(v, "Vine", _G.ColorVine or Color3.fromRGB(196, 255, 196), "vine")
		if v:FindFirstChild("RootPart") then
			pcall(CreateRangeCircle, v.RootPart, RangeVine, RangeVine)
		end
	end
end

function TryQuestMeshPart(p)
	if not p or not p:IsA("MeshPart") then return end
	if p.MeshId:match("%d+") == "116433898437270" then
		EspAdd(p, "Quest Document", _G.ColorQuestDocument or Color3.fromRGB(255, 220, 80), "quest")
	elseif p.MeshId:match("%d+") == "81503280733693" then
		EspAdd(p, "Quest Ring", _G.ColorQuestRing or Color3.fromRGB(120, 200, 255), "quest")
	end
end

function MatchQuestEsp(root)
	if not root then return end
	if root:IsA("MeshPart") then
		TryQuestMeshPart(root)
		return
	end
	if root == workspace then
		for _, child in ipairs(workspace:GetChildren()) do
			local n = child.Name
			if not (n == "Players" or n == "Terrain" or child:IsA("Camera") or child:IsA("Terrain")) then
				pcall(function()
					if child:IsA("MeshPart") then
						TryQuestMeshPart(child)
					else
						for _, c in ipairs(child:GetChildren()) do
							if c:IsA("MeshPart") then
								TryQuestMeshPart(c)
							elseif c:IsA("Model") or c:IsA("Folder") then
								for _, m in ipairs(c:GetChildren()) do
									if m:IsA("MeshPart") then TryQuestMeshPart(m) end
								end
							end
						end
					end
				end)
			end
		end
		return
	end
	if root.Parent then
		if root:IsA("MeshPart") then
			TryQuestMeshPart(root)
		else
			for _, c in ipairs(root:GetChildren()) do
				if c:IsA("MeshPart") then TryQuestMeshPart(c) end
			end
		end
	end
end

function ScanQuestWorkspace()
	if not _G.EspQuest then return end
	MatchQuestEsp(workspace)
end

local GenEspProgressHooks = {}
local COMPLETE_GEN_COLOR = Color3.fromRGB(0, 255, 80)
local CompletedGenEsp = setmetatable({}, { __mode = "k" })
local GenProgressSeen = setmetatable({}, { __mode = "k" })
function IsProgressName(name)
	if type(name) ~= "string" then return false end
	local n = name:lower()
	return n:find("progress", 1, true)
		or n:find("fill", 1, true)
		or n:find("bar", 1, true)
		or n:find("percent", 1, true)
		or n:find("meter", 1, true)
end

function ReadNamedProgress(gui)
	if not gui or not gui:IsA("GuiObject") then return nil end
	if not IsProgressName(gui.Name) then return nil end
	local sx = gui.Size and gui.Size.X and gui.Size.X.Scale
	if typeof(sx) == "number" and sx >= 0 and sx <= 1.05 then
		return math.clamp(sx, 0, 1)
	end
	local sy = gui.Size and gui.Size.Y and gui.Size.Y.Scale
	if typeof(sy) == "number" and sy >= 0 and sy <= 1.05 then
		return math.clamp(sy, 0, 1)
	end
	return nil
end

function ScanRootProgress(root)
	if not root then return nil end
	local best = nil
	for _, d in ipairs(root:GetDescendants()) do
		if d:IsA("GuiObject") and IsProgressName(d.Name) then
			local p = ReadNamedProgress(d)
			if p ~= nil and (best == nil or p > best) then
				best = p
			end
		end
	end
	return best
end

function GetGenProgressFast(y)
	if not y then return nil end
	if CompletedGenEsp[y] or (AutoGens.CompletedGens and AutoGens.CompletedGens[y]) then
		return 1
	end
	local maxP = nil
	for _, d in ipairs(y:GetDescendants()) do
		if d:IsA("BillboardGui") or d:IsA("SurfaceGui") then
			local p = ScanRootProgress(d)
			if p ~= nil and (maxP == nil or p > maxP) then
				maxP = p
			end
		end
	end
	return maxP
end

function UpdateGeneratorEsp(y, forceComplete)
	if not y or not y.Parent then return end
	if not _G.EspGenerator then return end
	local nameLower = y.Name:lower()
	if not nameLower:find("generator") or not y:IsA("Model") then return end
	local TextGenerator, GeneratorColor
	local isDone = false
	if nameLower:find("fake") then
		TextGenerator = "Fake Generator"
		GeneratorColor = Color3.fromRGB(255, 0, 0)
	else
		local Puzzle = getAttributes(y, "Puzzle")
		local puzzleName = Puzzle and tostring(Puzzle):gsub("ServerMinigame", "") or "Unknown"
		if forceComplete then
			CompletedGenEsp[y] = true
			if AutoGens.CompletedGens then
				AutoGens.CompletedGens[y] = true
			end
		end
		local progress = nil
		if CompletedGenEsp[y] or forceComplete then
			progress = 1
		else
			progress = GetGenProgressFast(y)
			if progress ~= nil then
				local seen = GenProgressSeen[y]
				if not seen then
					seen = { min = progress, max = progress }
					GenProgressSeen[y] = seen
				else
					if progress < seen.min then seen.min = progress end
					if progress > seen.max then seen.max = progress end
				end
				if progress >= 0.99 and seen.min >= 0.98 then
					progress = nil
				end
			end
		end
		if progress and progress >= 0.99 then
			isDone = true
			CompletedGenEsp[y] = true
			TextGenerator = "Generator Done"
			GeneratorColor = _G.EspGeneratorCompleteColor or COMPLETE_GEN_COLOR
		else
			local pct = progress and math.floor(progress * 100) or nil
			TextGenerator = "Generator " .. puzzleName .. (pct and (" [" .. pct .. "%]") or "")
			GeneratorColor = _G.EspGeneratorColor or Color3.fromRGB(9, 123, 237)
		end
	end
	EspAdd(y, TextGenerator, GeneratorColor, "generator", {
		forceRecreate = isDone,
		fillTransparency = isDone and 0.15 or nil,
		outlineTransparency = isDone and 0.1 or nil,
	})
end

function HookGeneratorProgress(y)
	if not y or GenEspProgressHooks[y] then return end
	local connections = {}
	local function onChanged()
		if _G.EspGenerator then
			UpdateGeneratorEsp(y)
		end
	end

	local function hookGui(gui)
		if not gui or not gui:IsA("GuiObject") then return end
		if not IsProgressName(gui.Name) then return end
		table.insert(connections, gui:GetPropertyChangedSignal("Size"):Connect(onChanged))
	end

	local function hookRoot(root)
		if not root then return end
		for _, d in ipairs(root:GetDescendants()) do
			if d:IsA("GuiObject") and IsProgressName(d.Name) then
				hookGui(d)
			end
		end
		table.insert(connections, root.DescendantAdded:Connect(function(d)
			if d:IsA("GuiObject") and IsProgressName(d.Name) then
				hookGui(d)
				onChanged()
			end
		end))
	end
	for _, d in ipairs(y:GetDescendants()) do
		if d:IsA("BillboardGui") or d:IsA("SurfaceGui") then
			hookRoot(d)
		elseif d:IsA("GuiObject") and IsProgressName(d.Name) then
			hookGui(d)
		end
	end
	table.insert(connections, y.DescendantAdded:Connect(function(d)
		if d:IsA("BillboardGui") or d:IsA("SurfaceGui") then
			task.defer(function()
				hookRoot(d)
				onChanged()
			end)
		elseif d:IsA("GuiObject") and IsProgressName(d.Name) then
			hookGui(d)
			onChanged()
		end
	end))
	y.Destroying:Connect(function()
		if GenEspProgressHooks[y] then
			for _, c in ipairs(GenEspProgressHooks[y]) do
				pcall(function() c:Disconnect() end)
			end
			GenEspProgressHooks[y] = nil
		end
		CompletedGenEsp[y] = nil
		GenProgressSeen[y] = nil
	end)

	GenEspProgressHooks[y] = connections
	onChanged()
end

function MatchGeneratorEsp(y)
	if not y or not y.Parent then return end
	local n = y.Name:lower()
	if _G.EspGenerator and n:find("generator") and y:IsA("Model") then
		UpdateGeneratorEsp(y)
		HookGeneratorProgress(y)
	end
	if _G.EspGears and n:find("gearstest") then
		WatchChildren(y,
			function(g) return g:IsA("Model") and g.Name:lower():find("gear") end,
			function(g) EspAdd(g, "Gears", _G.EspGearsColor or Color3.fromRGB(0, 200, 0), "gears") end
		)
	end
end

function EspAfterReady(obj, applyFn, delaySec)
	if not obj then return end
	task.spawn(function()
		task.wait(delaySec or 1)
		if not obj.Parent then return end
		if obj:IsA("Model") then
			WaitUntil(function()
				return not obj.Parent or obj:FindFirstChildWhichIsA("BasePart") or obj:FindFirstChild("RootPart") or obj:FindFirstChild("HumanoidRootPart")
			end, 5.7, 0.1)
		end
		if obj.Parent then pcall(applyFn, obj) end
	end)
end

local WSO = { Part = nil, Frozen = false, CF = nil }
local MI = { Part = nil, Frozen = false, CF = nil, Model = nil }
local ENT = { Part = nil, Frozen = false, CF = nil, Model = nil }
_G.NamePhase = _G.NamePhase or {}
local function ClearHB(st)
	if st.Part then pcall(function() st.Part:Destroy() end) end
	st.Part, st.Frozen, st.CF, st.Model = nil, false, nil, nil
end

local function UpdateHB(st, name, col, trans, z, cf, freeze)
	if not (st.Part and st.Part.Parent) then
		st.Part = Create("Part", {
			Name = "HB_" .. name, Size = Vector3.new(5.5, 5.5, z),
			Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false, CastShadow = false,
			Material = Enum.Material.Neon, Transparency = trans, Color = col, Parent = workspace
		})
	end
	if not st.Frozen then
		st.Part.Size = Vector3.new(5.5, 5.5, z)
		if cf then st.Part.CFrame = cf end
		st.Part.Color = col
		st.Part.Transparency = trans
		if freeze then
			st.Frozen, st.CF = true, st.Part.CFrame
			if not st.Part:FindFirstChild("SelectionBox") then
				Create("SelectionBox", {Adornee = st.Part, Color3 = (name == "WalkspeedOverride" and Color3.fromRGB(255, 0, 0) or col), LineThickness = 0.1, Parent = st.Part})
			end
		else
			local sb = st.Part:FindFirstChild("SelectionBox")
			if sb then sb:Destroy() end
		end
	elseif st.CF then
		st.Part.CFrame = st.CF
	end
end

local function CheckPhase(id, npTable, listTable, currentPhase)
	if not id then return currentPhase end
	local p
	if npTable then
		for ph, ids in pairs(npTable) do
			if type(ids) == "table" and ids[id] then p = ph break end
		end
	end
	if not p and listTable and listTable[id] then p = "start" end
	if p == "miss" or p == "timeout" or p == "hit" or p == "collide" then return p, true
	elseif p == "loop" then return "loop", false
	elseif (p == "start" or p == "lunge") and currentPhase ~= "loop" then return p, false
	elseif p and not currentPhase then return p, false end
	return currentPhase, false
end

local Slots = {
	{ st = MI, list = "MassInfection", find = "shockwave", toggle = "EspMassInfectionHB", name = "MassInfection", defCol = Color3.fromRGB(0, 255, 80), colKey = "ColorMassInfection" },
	{ st = ENT, list = "Entanglement", find = "swords", toggle = "EspEntanglementHB", name = "Entanglement", defCol = Color3.fromRGB(0, 220, 100), colKey = "ColorEntanglement" },
}

Connect(RunService.Heartbeat, function()
	pcall(function()
		local mapFolder = workspace:FindFirstChild("Map")
		local ig = mapFolder and mapFolder:FindFirstChild("Ingame")
		if ig then
			for _, v in ipairs(ig:GetChildren()) do pcall(MatchMapEsp, v) end
			local mm = ig:FindFirstChild("Map")
			if mm then
				for _, y in ipairs(mm:GetChildren()) do pcall(MatchGeneratorEsp, y) end
			end
		end
		if _G.EspQuest then pcall(ScanQuestWorkspace) end
		pcall(ScanExistingPlayers)
		
		if not _G.EspWalkspeedOverride then
			ClearHB(WSO)
		elseif Character and RootPart then
			local team = Character.Parent and Character.Parent.Name:lower() or ""
			local bag = _G.NamePhase and _G.NamePhase.c00lkidd and _G.NamePhase.c00lkidd["Walkspeed Override"]
			local npA, npS = bag and bag.Animation, bag and bag.Sound
			local listA = _G.ListAsset["Walkspeed Override"] and _G.ListAsset["Walkspeed Override"].Animation
			local listS = _G.ListAsset["Walkspeed Override"] and _G.ListAsset["Walkspeed Override"].Sound
			local hum, fromPos, look, z, charObj

			if team:find("survivor") then
				local killer = ClosestKiller and ClosestKiller()
				local kRoot = killer and (killer:FindFirstChild("HumanoidRootPart") or killer.PrimaryPart)
				hum, charObj = killer and killer:FindFirstChildOfClass("Humanoid"), killer
				if kRoot and hum then
					fromPos, look, z = kRoot.Position, kRoot.CFrame.LookVector, (kRoot.Position - RootPart.Position).Magnitude + 20
				elseif not WSO.Frozen then
					ClearHB(WSO)
				end
			elseif team:find("killer") and Character.Name:lower():gsub("0", "o"):find("coolkid") then
				hum, charObj, fromPos, look, z = Humanoid, Character, RootPart.Position, RootPart.CFrame.LookVector, 90
			end

			if fromPos and look then
				local phase, stop
				local an = hum and hum:FindFirstChildOfClass("Animator")
				if an then
					for _, tr in ipairs(an:GetPlayingAnimationTracks()) do
						phase, stop = CheckPhase(tr.Animation and tostring(tr.Animation.AnimationId):match("%d+"), npA, listA, phase)
						if stop then break end
					end
				end
				if charObj and (npS or listS) then
					for _, s in ipairs(charObj:GetDescendants()) do
						if s:IsA("Sound") and s.IsPlaying then
							phase, stop = CheckPhase(tostring(s.SoundId):match("%d+"), npS, listS, phase)
							if stop then break end
						end
					end
				end

				if not phase or phase == "miss" or phase == "timeout" or phase == "hit" or phase == "collide" then
					if phase or not WSO.Frozen then ClearHB(WSO) end
				elseif phase == "loop" or phase == "start" then
					local dir = look.Magnitude > 0.01 and look.Unit or Vector3.new(0, 0, -1)
					z = math.max(10, z or 10)
					local cf = CFrame.new(fromPos, fromPos + dir) * CFrame.new(0, 0, -z / 2) * CFrame.Angles(0, 0, math.rad(90))
					UpdateHB(WSO, "WalkspeedOverride", Color3.fromRGB(255, 80, 0), 0.8, z, cf, phase == "loop")
				else
					WSO.Frozen, WSO.CF = false, nil
				end
			end
		end

		local killersFolder = workspace:FindFirstChild("Players") and workspace.Players:FindFirstChild("Killers")
		for _, slot in ipairs(Slots) do
			local st, col = slot.st, _G[slot.colKey] or slot.defCol
			if not _G[slot.toggle] then
				ClearHB(st)
			else
				local listA = _G.ListAsset[slot.list] and _G.ListAsset[slot.list].Animation
				local fromPos, look, playing, z = nil, nil, false, 12

				if killersFolder and RootPart then
					for _, killer in ipairs(killersFolder:GetChildren()) do
						local hum = killer:FindFirstChildOfClass("Humanoid")
						local root = killer:FindFirstChild("HumanoidRootPart") or killer.PrimaryPart
						local an = root and hum and hum:FindFirstChildOfClass("Animator")
						if an and listA then
							for _, tr in ipairs(an:GetPlayingAnimationTracks()) do
								local id = tr.Animation and tostring(tr.Animation.AnimationId):match("%d+")
								if id and listA[id] then
									fromPos, look, playing = root.Position, root.CFrame.LookVector, true
									z = (root.Position - RootPart.Position).Magnitude + 20
									break
								end
							end
						end
						if playing then break end
					end
				end

				local model
				if ig then
					for _, v in ipairs(ig:GetChildren()) do
						if v.Name:lower():find(slot.find, 1, true) and (v:IsA("Model") or v:IsA("BasePart") or v:IsA("Folder")) then
							model = v
							break
						end
					end
				end

				if model and model.Parent then
					if not st.Frozen then
						local dir = (look and look.Magnitude > 0.01) and look.Unit or Vector3.new(0, 0, -1)
						local base = fromPos or (st.Part and st.Part.Position) or Vector3.zero
						local cf = st.Part and st.Part.CFrame or (CFrame.new(base, base + dir) * CFrame.new(0, 0, -z / 2) * CFrame.Angles(0, 0, math.rad(90)))
						UpdateHB(st, slot.name, col, 0.75, st.Part and st.Part.Size.Z or z, cf, true)
						st.Model = model
					elseif st.Part and st.CF then
						st.Part.CFrame = st.CF
					end
				elseif playing and fromPos and look then
					st.Frozen, st.Model = false, nil
					local dir = look.Magnitude > 0.01 and look.Unit or Vector3.new(0, 0, -1)
					local cf = CFrame.new(fromPos, fromPos + dir) * CFrame.new(0, 0, -z / 2) * CFrame.Angles(0, 0, math.rad(90))
					UpdateHB(st, slot.name, col, 0.75, z, cf, false)
				else
					ClearHB(st)
				end
			end
		end
	end)
end)

function ScanExistingMap()
	local ig = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Ingame")
	if not ig then return end
	for _, v in ipairs(ig:GetChildren()) do
		EspAfterReady(v, function(obj)
			MatchMapEsp(obj)
			if obj.Name == "Map" then
				for _, y in ipairs(obj:GetChildren()) do
					MatchGeneratorEsp(y)
				end
			end
		end, 1)
	end
end

local t0 = tick()
Connect(RunService.Heartbeat, function()
	if #RangesEsp == 0 then return end
	if tick() - t0 <= 2.5 then return end
	t0 = tick()
	pcall(function()
		for i = #RangesEsp, 1, -1 do
			local item = RangesEsp[i]
			if item.Object and item.Object.Parent and item.Circle and item.Circle.Parent then
				item.Circle.Size = Vector3.new(0.2, item.RangeX * 2, item.RangeZ * 2)
				item.Circle.CFrame = CFrame.new(Object.Position.X, Object.Position.Y + 0.2, Object.Position.Z) * CFrame.Angles(0, 0, math.rad(90))
			else
				table.remove(RangesEsp, i)
			end
		end
	end)
end)

function IsItemOnGround(tool)
	if not tool or not tool.Parent then return false end
	if tool.Parent:IsA("Backpack") then return false end
	local character = tool:FindFirstAncestorOfClass("Model")
	if character and character:FindFirstChildOfClass("Humanoid") then
		return false
	end
	return true
end
local ESPConnections = {}
function HandleItemESP(tool, enable)
	if enable then
		task.spawn(function()
			local partItem = WaitUntil(function()
				return tool.Parent and tool:FindFirstChildWhichIsA("BasePart")
			end, 5.7, 0.12)
			if not tool.Parent or not partItem then return end
			if tool:GetAttribute("HasESP") then return end
			if not IsItemOnGround(tool) then return end
			EspAdd(partItem, tool.Name, _G.ColorItem or Color3.fromRGB(97, 242, 184), "item")
			tool:SetAttribute("HasESP", true)
		end)
	else
		local partItem = tool:FindFirstChildWhichIsA("BasePart")
		if partItem then ClearEsp(partItem) end
		tool:SetAttribute("HasESP", nil)
	end
end

function SetupTool(tool)
	if not tool:IsA("Tool") then return end
	if IsItemOnGround(tool) then
		HandleItemESP(tool, true)
	end
	if ESPConnections[tool] then
		ESPConnections[tool]:Disconnect()
	end
	ESPConnections[tool] = tool.AncestryChanged:Connect(function()
		if not tool.Parent then
			HandleItemESP(tool, false)
			if ESPConnections[tool] then
				ESPConnections[tool]:Disconnect()
				ESPConnections[tool] = nil
			end
			return
		end
		if IsItemOnGround(tool) then
			HandleItemESP(tool, true)
		else
			HandleItemESP(tool, false)
		end
	end)
end

function ScanExistingItems()
	local ingame = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Ingame")
	if not ingame then return end
	for _, v in ipairs(ingame:GetDescendants()) do
		if v:IsA("Tool") then
			SetupTool(v)
		end
	end
end
local itemEspHooked = false
function SetupItemEspHooks()
	if itemEspHooked then return end
	local ingame = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Ingame")
	if not ingame then return end
	itemEspHooked = true
	Connect(ingame.DescendantAdded, function(v)
		if _G.EspItem and v:IsA("Tool") then
			task.defer(function()
				SetupTool(v)
			end)
		end
	end)
end

local CdEspAnimMap = {
	WalkspeedOverrideStart = "WalkspeedOverride",
	WalkspeedOverrideLunge = "WalkspeedOverride",
	GashingWoundStart = "GashingWound",
	EnragedBehead = "Behead",
	EnragedStart = "RagingPace",
	BatsThrow = "Bats",
	SpireStart = "Spire",
	BatStart = "Ascent",
	NovaThrow = "Nova",
	DemonicPursuitStart = "DemonicPursuit",
	LungeStart = "Dagger",
	Stab = "Dagger",
	Axe = "Hatchet",
	CrystalThrow = "Crystal",
	EatChicken = "FriedChicken",
	Uppercut = "Bloodhook",
	Slash = "Slash",
	Punch = "Punch",
	Block = "Block",
	Parry = "Parry",
	Drinking2 = "Slateskin",
	Drinking1 = "BloxyCola",
	Eating = "Ghostburger",
	CorruptNature = "CorruptNature",
	CorruptEnergy = "CorruptEnergy",
	MassInfection = "MassInfection",
	Entanglement = "Entanglement",
	ThrowPizza = "ThrowPizza",
	Clone = "Clone",
	DigitalFootprint = "DigitalFootprint",
}
local CdEspDisplayNames = {
	WalkspeedOverride = "WS Override",
	GashingWound = "Gashing Wound",
	RagingPace = "Raging Pace",
	FriedChicken = "Chicken",
	DigitalFootprint = "Footprint",
	CorruptEnergy = "Corrupt Energy",
	MassInfection = "Mass Infection",
	Entanglement = "Entanglement",
	ThrowPizza = "Pizza",
	Bloodhook = "Bloodhook",
	Bats = "Hunter Feast",
	Spire = "Cataclysm",
	Ascent = "Ascension",
	DemonicPursuit = "Pursuit",
	CorruptNature = "Corrupt Nature",
	Slash = "Slash",
	Punch = "Punch",
	Block = "Block",
	Parry = "Parry",
	Behead = "Behead",
	Dagger = "Dagger",
	Hatchet = "Hatchet",
	Crystal = "Crystal",
	Nova = "Nova",
	Clone = "Clone",
}
local CdEspDefaultCd = {
	Slash = 1.5,
	Behead = 12,
	GashingWound = 18,
	RagingPace = 20,
	FriedChicken = 25,
	DigitalFootprint = 15,
	CorruptEnergy = 14,
	Nova = 20,
	MassInfection = 18,
	Entanglement = 16,
	ThrowPizza = 12,
	Dagger = 10,
	Hatchet = 12,
	Crystal = 14,
	WalkspeedOverride = 18,
	CorruptNature = 12,
	DemonicPursuit = 20,
	Bloodhook = 14,
	Bats = 16,
	Spire = 18,
	Ascent = 15,
	Clone = 27,
	Block = 12,
	Punch = 2,
	Parry = 8,
}
local CdEspSkip = {
	idle = true, walk = true, run = true, jump = true, fall = true, land = true,
	swim = true, climb = true, emote = true, loop = true, miss = true, hit = true,
	timeout = true, collide = true, ["end"] = true, stop = true,
}
local CdEspCache = setmetatable({}, { __mode = "k" })
local CdEspHooked = setmetatable({}, { __mode = "k" })

local function CdEspLoad(mod)
	if not mod then return nil end
	local ok, res = pcall(require, mod)
	if ok and res then return res end
	if typeof(decompile) == "function" then
		local okS, src = pcall(decompile, mod)
		if okS and type(src) == "string" and #src > 10 then
			local okL, fn = pcall(loadstring, src)
			if okL and fn then
				local okR, m = pcall(fn)
				if okR then return m end
			end
		end
	end
	return nil
end

local function CdEspData(char)
	local c = CdEspCache[char]
	if c then return c end
	if not char or not char.Parent then return nil end
	local assets = ReplicatedStorage:FindFirstChild("Assets")
	local teamFolder = assets and assets:FindFirstChild(char.Parent.Name)
	local charFolder = teamFolder and teamFolder:FindFirstChild(char.Name)
	local config = charFolder and CdEspLoad(charFolder:FindFirstChild("Config"))
	local behavior = charFolder and CdEspLoad(charFolder:FindFirstChild("Behavior"))
	local animMap = {}
	local function walk(node, pathName)
		if type(node) == "string" or type(node) == "number" then
			local id = type(node) == "number" and tostring(math.floor(node)) or tostring(node):match("%d+")
			if id and pathName then
				animMap[id] = pathName
			end
			return
		end
		if type(node) ~= "table" then return end
		for k, v in pairs(node) do
			local nextName = pathName
			if type(k) == "string" and not tonumber(k) and not pathName then
				nextName = CdEspAnimMap[k] or k
			end
			walk(v, nextName)
		end
	end
	if type(config) == "table" then
		local root = config.Animations or config.AnimationKey or config.Animation
		if type(root) == "table" then
			walk(root, nil)
		end
	end
	c = {
		config = config,
		abilities = behavior and (behavior.Abilities or behavior.abilities),
		animMap = animMap,
	}
	CdEspCache[char] = c
	return c
end

local function CdEspResolveAttack(char, track)
	if not track then return nil end
	local data = CdEspData(char)
	if not data then return nil end
	local anim = track.Animation
	local animId = anim and tostring(anim.AnimationId):match("%d+")
	local tName = type(track.Name) == "string" and track.Name or ""
	local aName = anim and type(anim.Name) == "string" and anim.Name or ""
	local lowT = tName:lower()
	local lowA = aName:lower()
	for skip in pairs(CdEspSkip) do
		if lowT:find(skip, 1, true) or lowA:find(skip, 1, true) then
			if skip == "idle" or skip == "walk" or skip == "run" or skip == "jump" or skip == "fall" or skip == "land" or skip == "swim" or skip == "climb" or skip == "emote" then
				if not CdEspAnimMap[tName] and not CdEspAnimMap[aName] then
					return nil
				end
			end
		end
	end
	local attack = animId and data.animMap[animId] or nil
	if not attack then
		if CdEspAnimMap[tName] then
			attack = CdEspAnimMap[tName]
		elseif CdEspAnimMap[aName] then
			attack = CdEspAnimMap[aName]
		end
	end
	if not attack and data.abilities then
		for _, n in ipairs({ tName, aName }) do
			if n ~= "" then
				local nl = n:lower():gsub("[%s_%-]+", "")
				for abName in pairs(data.abilities) do
					if type(abName) == "string" then
						local al = abName:lower():gsub("[%s_%-]+", "")
						if nl == al then
							attack = abName
							break
						end
					end
				end
				if attack then break end
			end
		end
	end
	if not attack then
		return nil
	end
	local hasCd = CdEspDefaultCd[attack] ~= nil
	if not hasCd and data.abilities then
		local ab = data.abilities[attack]
		if ab and (ab.Cooldown or ab.cooldown or ab.CD) then
			hasCd = true
		end
	end
	if not hasCd and data.config then
		if data.config[attack .. "Cooldown"] or data.config[attack .. "CD"] then
			hasCd = true
		end
	end
	if not hasCd then
		return nil
	end
	return attack, data
end

local function CdEspShow(char, attack, data)
	if not _G.CooldownEsp or not char or not attack then return end
	local parentPart = char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
	if not parentPart then return end
	local abilities = data and data.abilities
	local config = data and data.config
	local cd
	if abilities and abilities[attack] then
		cd = abilities[attack].Cooldown or abilities[attack].cooldown or abilities[attack].CD
		if type(cd) == "function" then
			local ok, res = pcall(cd)
			cd = ok and res or nil
		end
	end
	if type(cd) ~= "number" and config then
		cd = config[attack .. "Cooldown"] or config[attack .. "CD"]
	end
	if type(cd) ~= "number" then
		cd = CdEspDefaultCd[attack]
	end
	if type(cd) ~= "number" or cd <= 0 then
		return
	end
	local bb = parentPart:FindFirstChild("CdEspBillboard")
	local list
	if bb and bb:IsA("BillboardGui") then
		list = bb:FindFirstChild("List")
	else
		bb = Instance.new("BillboardGui")
		bb.Name = "CdEspBillboard"
		bb.Size = UDim2.new(0, 120, 0, 40)
		bb.StudsOffset = Vector3.new(0, 3.2, 0)
		bb.AlwaysOnTop = true
		bb.MaxDistance = 250
		bb.Adornee = parentPart
		bb.Parent = parentPart
		list = Instance.new("Frame")
		list.Name = "List"
		list.Size = UDim2.new(1, 0, 1, 0)
		list.BackgroundTransparency = 1
		list.Parent = bb
		local lay = Instance.new("UIListLayout")
		lay.FillDirection = Enum.FillDirection.Horizontal
		lay.HorizontalAlignment = Enum.HorizontalAlignment.Center
		lay.Padding = UDim.new(0, 4)
		lay.Parent = list
	end
	if not list then return end
	local img = ""
	local ab = abilities and abilities[attack]
	if ab then
		local icon = ab.Icon or ab.icon
		if type(icon) == "number" then
			img = "rbxassetid://" .. tostring(math.floor(icon))
		elseif type(icon) == "string" then
			if icon:find("rbxasset") then
				img = icon
			elseif icon:match("%d+") then
				img = "rbxassetid://" .. icon:match("%d+")
			end
		end
	end
	local display = CdEspDisplayNames[attack] or attack
	local key = "Cd_" .. tostring(display)
	local old = list:FindFirstChild(key)
	if old then old:Destroy() end
	local cell = Instance.new("Frame")
	cell.Name = key
	cell.Size = UDim2.new(0, 32, 0, 32)
	cell.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
	cell.BackgroundTransparency = 1
	cell.BorderSizePixel = 0
	cell.Parent = list
	Instance.new("UICorner", cell).CornerRadius = UDim.new(0, 5)
	local stroke = Instance.new("UIStroke")
	stroke.Thickness = 1.2
	stroke.Color = Color3.fromRGB(255, 220, 80)
	stroke.Parent = cell
	if img ~= "" then
		local ic = Instance.new("ImageLabel")
		ic.Size = UDim2.new(1, 0, 1, 0)
		ic.BackgroundTransparency = 1
		ic.Image = img
		ic.Parent = cell
	end
	local tl = Instance.new("TextLabel")
	tl.Size = UDim2.new(1, 0, 1, 0)
	tl.BackgroundTransparency = 1
	tl.TextSize = 12
	tl.Font = Enum.Font.GothamBold
	tl.TextColor3 = Color3.fromRGB(255, 255, 255)
	tl.TextStrokeTransparency = 0.15
	tl.Text = string.format("%.0f", cd)
	tl.ZIndex = 2
	tl.Parent = cell
	task.spawn(function()
		local t0 = tick()
		while tick() - t0 <= cd do
			if not _G.CooldownEsp or not cell.Parent then
				pcall(function() cell:Destroy() end)
				return
			end
			tl.Text = string.format("%.0f", math.max(0, cd - (tick() - t0)))
			task.wait(0.1)
		end
		pcall(function() cell:Destroy() end)
	end)
end

local function CdEspOnAnim(char, track)
	if not _G.CooldownEsp then return end
	local attack, data = CdEspResolveAttack(char, track)
	if attack and data then
		CdEspShow(char, attack, data)
	end
end

function SetupCooldownEspHooks()
	local function hookChar(char)
		if not char or CdEspHooked[char] then return end
		if not char:IsA("Model") then return end
		CdEspHooked[char] = true
		task.spawn(function()
			local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 12)
			if not hum then return end
			local animator = hum:FindFirstChildOfClass("Animator") or hum:WaitForChild("Animator", 10)
			if not animator then return end
			pcall(CdEspData, char)
			Connect(animator.AnimationPlayed, function(track)
				pcall(CdEspOnAnim, char, track)
			end)
			for _, tr in ipairs(animator:GetPlayingAnimationTracks()) do
				pcall(CdEspOnAnim, char, tr)
			end
		end)
	end
	local function hookFolder(folder)
		if not folder then return end
		for _, ch in ipairs(folder:GetChildren()) do hookChar(ch) end
		Connect(folder.ChildAdded, hookChar)
	end
	local function scanPlayers()
		local pf = workspace:FindFirstChild("Players")
		if not pf then return end
		for _, team in ipairs(pf:GetChildren()) do
			local n = team.Name:lower()
			if n:find("killer") or n:find("survivor") then
				hookFolder(team)
			end
		end
	end
	scanPlayers()
	local pf = workspace:FindFirstChild("Players") or workspace:WaitForChild("Players", 15)
	if pf then
		Connect(pf.ChildAdded, function(team)
			task.wait(0.1)
			local n = team.Name:lower()
			if n:find("killer") or n:find("survivor") then
				hookFolder(team)
			end
		end)
		scanPlayers()
	end
	task.spawn(function()
		while true do
			task.wait(4)
			if _G.CooldownEsp then
				pcall(scanPlayers)
			end
		end
	end)
end

task.spawn(function()
	task.wait(1)
	SetupItemEspHooks()
	SetupCooldownEspHooks()
end)

Elements["Esp Killer"] = EspPlayersGroup:Toggle({
	Title = t"Esp Killer",
	Value = false,
	Flag = "Esp Killer",
	Callback = function(Value)
		_G.EspKiller = Value
		if Value then
			ScanExistingPlayers()
		else
			ClearEspByCategory("killer")
		end
	end
})
EspPlayersGroup:Colorpicker({
	Title = "Color Killer",
	Default = Color3.fromRGB(255, 0, 0),
	Callback = function(color)
		_G.EspKillerColor = color
	end
})

Elements["Esp Survivors"] = EspPlayersGroup:Toggle({
	Title = t"Esp Survivors",
	Value = false,
	Flag = "Esp Survivors",
	Callback = function(Value)
		_G.EspSurvivors = Value
		if Value then
			ScanExistingPlayers()
		else
			ClearEspByCategory("survivor")
		end
	end
})
EspPlayersGroup:Colorpicker({
	Title = "Color Survivors",
	Default = Color3.fromRGB(0, 255, 0),
	Callback = function(color)
		_G.EspSurvivorsColor = color
	end
})

Elements["Esp Clone"] = EspPlayersGroup:Toggle({
	Title = t"Esp Clone",
	Value = false,
	Flag = "Esp Clone",
	Callback = function(Value)
		_G.EspClone = Value
		if Value then
			ScanExistingMap()
		else
			ClearEspByCategory("clone")
		end
	end
})
EspPlayersGroup:Colorpicker({
	Title = "Color Clone",
	Default = Color3.fromRGB(255, 0, 0),
	Callback = function(color)
		_G.EspCloneColor = color
	end
})

Elements["Cooldown Esp"] = EspPlayersGroup:Toggle({
	Title = t"Cooldown Esp",
	Value = false,
	Flag = "Cooldown Esp",
	Callback = function(Value)
		_G.CooldownEsp = Value
	end
})

Elements["Esp Generator"] = EspMapGroup:Toggle({
	Title = t"Esp Generator",
	Value = false,
	Flag = "Esp Generator",
	Callback = function(Value)
		_G.EspGenerator = Value
		if Value then
			ScanExistingMap()
		else
			ClearEspByCategory("generator")
		end
	end
})
EspMapGroup:Colorpicker({
	Title = "Color Generator",
	Default = Color3.fromRGB(9, 123, 237),
	Callback = function(color)
		_G.EspGeneratorColor = color
		if _G.EspGenerator and type(ScanExistingMap) == "function" then
			pcall(ScanExistingMap)
		end
	end
})
EspMapGroup:Colorpicker({
	Title = "Color Generator Done",
	Default = Color3.fromRGB(0, 255, 80),
	Callback = function(color)
		_G.EspGeneratorCompleteColor = color
		if _G.EspGenerator and type(ScanExistingMap) == "function" then
			pcall(ScanExistingMap)
		end
	end
})

Elements["Esp Gears"] = EspMapGroup:Toggle({
	Title = t"Esp Gears",
	Value = false,
	Flag = "Esp Gears",
	Callback = function(Value)
		_G.EspGears = Value
		if Value then
			ScanExistingMap()
		else
			ClearEspByCategory("gears")
		end
	end
})
EspMapGroup:Colorpicker({
	Title = "Color Gears",
	Default = Color3.fromRGB(0, 200, 0),
	Callback = function(color)
		_G.EspGearsColor = color
	end
})

Elements["Esp Dispenser"] = EspMapGroup:Toggle({
	Title = t"Esp Dispenser",
	Value = false,
	Flag = "Esp Dispenser",
	Callback = function(Value)
		_G.EspDispenser = Value
		if Value then
			ScanExistingMap()
		else
			ClearEspByCategory("dispenser")
		end
	end
})
EspMapGroup:Colorpicker({
	Title = "Color Dispenser",
	Default = Color3.fromRGB(0, 162, 255),
	Callback = function(color)
		_G.ColorDispenser = color
	end
})

Elements["Esp Sentry"] = EspMapGroup:Toggle({
	Title = t"Esp Sentry",
	Value = false,
	Flag = "Esp Sentry",
	Callback = function(Value)
		_G.EspSentry = Value
		if Value then
			ScanExistingMap()
		else
			ClearEspByCategory("sentry")
		end
	end
})
EspMapGroup:Colorpicker({
	Title = "Color Sentry",
	Default = Color3.fromRGB(128, 128, 128),
	Callback = function(color)
		_G.ColorSentry = color
	end
})

Elements["Esp Tripmine"] = EspMapGroup:Toggle({
	Title = t"Esp Tripmine",
	Value = false,
	Flag = "Esp Tripmine",
	Callback = function(Value)
		_G.EspTripmine = Value
		if Value then
			ScanExistingMap()
		else
			ClearEspByCategory("tripmine")
		end
	end
})
EspMapGroup:Colorpicker({
	Title = "Color Tripmine",
	Default = Color3.fromRGB(160, 32, 240),
	Callback = function(color)
		_G.ColorSubspace = color
	end
})

Elements["Esp Tripwire"] = EspMapGroup:Toggle({
	Title = t"Esp Tripwire",
	Value = false,
	Flag = "Esp Tripwire",
	Callback = function(Value)
		_G.EspTripwire = Value
		if Value then
			ScanExistingMap()
		else
			ClearEspByCategory("tripwire")
		end
	end
})
EspMapGroup:Colorpicker({
	Title = "Color Tripwire",
	Default = Color3.fromRGB(255, 85, 0),
	Callback = function(color)
		_G.ColorTripwire = color
	end
})

Elements["Esp Pizza"] = EspMapGroup:Toggle({
	Title = t"Esp Pizza",
	Value = false,
	Flag = "Esp Pizza",
	Callback = function(Value)
		_G.EspPizza = Value
		if Value then
			ScanExistingMap()
		else
			ClearEspByCategory("pizza")
		end
	end
})
EspMapGroup:Colorpicker({
	Title = "Color Pizza",
	Default = Color3.fromRGB(0, 255, 0),
	Callback = function(color)
		_G.ColorPizza = color
	end
})

Elements["Esp Digital Footprint"] = EspMapGroup:Toggle({
	Title = t"Esp Digital Footprint",
	Value = false,
	Flag = "Esp Digital Footprint",
	Callback = function(Value)
		_G.EspDigitalFootprint = Value
		if Value then
			ScanExistingMap()
		else
			ClearEspByCategory("footprint")
		end
	end
})
EspMapGroup:Colorpicker({
	Title = "Color Digital Footprint",
	Default = Color3.fromRGB(255, 0, 0),
	Callback = function(color)
		_G.ColorDigitalFootprint = color
	end
})

Elements["Esp Mass Infection"] = EspMapGroup:Toggle({
	Title = t"Esp Mass Infection",
	Value = false,
	Flag = "Esp Mass Infection",
	Callback = function(Value)
		_G.EspMassInfection = Value
		if Value then
			ScanExistingMap()
		else
			ClearEspByCategory("massinfection")
		end
	end
})
EspMapGroup:Colorpicker({
	Title = "Color Mass Infection",
	Default = Color3.fromRGB(255, 0, 0),
	Callback = function(color)
		_G.ColorMassInfection = color
	end
})

Elements["Esp Ground Bulb"] = EspMapGroup:Toggle({
	Title = t"Esp Ground Bulb",
	Value = false,
	Flag = "Esp Ground Bulb",
	Callback = function(Value)
		_G.EspGroundBulb = Value
		if Value then
			ScanExistingMap()
		else
			ClearEspByCategory("groundbulb")
		end
	end
})
EspMapGroup:Colorpicker({
	Title = "Color Ground Bulb",
	Default = Color3.fromRGB(237, 159, 114),
	Callback = function(color)
		_G.ColorGroundBulb = color
	end
})

Elements["Esp Vine"] = EspMapGroup:Toggle({
	Title = t"Esp Vine",
	Value = false,
	Flag = "Esp Vine",
	Callback = function(Value)
		_G.EspVine = Value
		if Value then
			ScanExistingMap()
		else
			ClearEspByCategory("vine")
		end
	end
})
EspMapGroup:Colorpicker({
	Title = "Color Vine",
	Default = Color3.fromRGB(196, 255, 196),
	Callback = function(color)
		_G.ColorVine = color
	end
})

Elements["Esp Quest"] = EspMapGroup:Toggle({
	Title = t"Esp Quest (Jane)",
	Value = false,
	Flag = "Esp Quest",
	Callback = function(Value)
		_G.EspQuest = Value
		if Value then
			pcall(ScanQuestWorkspace)
			if type(ScanExistingMap) == "function" then pcall(ScanExistingMap) end
		else
			pcall(function() ClearEspByCategory("quest") end)
		end
	end
})

Elements["Color Quest Document"] = EspMapGroup:Colorpicker({
	Title = t"Quest Document Color",
	Default = Color3.fromRGB(255, 220, 80),
	Flag = "Color Quest Document",
	Callback = function(color)
		_G.ColorQuestDocument = color
	end
})

Elements["Color Quest Ring"] = EspMapGroup:Colorpicker({
	Title = t"Quest Ring Color",
	Default = Color3.fromRGB(120, 200, 255),
	Flag = "Color Quest Ring",
	Callback = function(color)
		_G.ColorQuestRing = color
	end
})

Elements["Esp Graffiti"] = EspMapGroup:Toggle({
	Title = t"Esp Graffiti",
	Value = false,
	Flag = "Esp Graffiti",
	Callback = function(Value)
		_G.EspGraffitiCL = Value
		if Value then
			ScanExistingMap()
		else
			ClearEspByCategory("graffiti")
		end
	end
})
EspMapGroup:Colorpicker({
	Title = "Color Graffiti",
	Default = Color3.fromRGB(242, 128, 242),
	Callback = function(color)
		_G.ColorGraffiti = color
	end
})

Elements["Esp Item"] = EspItemsGroup:Toggle({
	Title = t"Esp Item",
	Value = false,
	Flag = "Esp Item",
	Callback = function(Value)
		_G.EspItem = Value
		if Value then
			SetupItemEspHooks()
			ScanExistingItems()
		else
			for tool, connection in pairs(ESPConnections) do
				if connection then
					connection:Disconnect()
				end
				HandleItemESP(tool, false)
			end
			table.clear(ESPConnections)
			ClearEspByCategory("item")
		end
	end
})
EspItemsGroup:Colorpicker({
	Title = "Color Item",
	Default = Color3.fromRGB(97, 242, 184),
	Callback = function(color)
		_G.ColorItem = color
	end
})

Elements["Esp Walkspeed Override"] = EspKillerAbilityGroup:Toggle({
	Title = t"Esp Walkspeed Override",
	Value = false,
	Flag = "Esp Walkspeed Override",
	Callback = function(Value)
		_G.EspWalkspeedOverride = Value
		if not Value and WSO and WSO.Part then
			pcall(function() WSO.Part:Destroy() end)
			WSO.Part, WSO.Frozen, WSO.CF = nil, false, nil
		end
	end
})

Elements["Esp Mass Infection"] = EspKillerAbilityGroup:Toggle({
	Title = t"Esp Mass Infection",
	Value = false,
	Flag = "Esp Mass Infection",
	Callback = function(Value)
		_G.EspMassInfectionHB = Value
		if MI and MI.Part then
			pcall(function() MI.Part:Destroy() end)
			MI.Part, MI.Frozen, MI.CF, MI.Model = nil, false, nil, nil
		end
	end
})

Elements["Esp Entanglement"] = EspKillerAbilityGroup:Toggle({
	Title = t"Esp Entanglement",
	Value = false,
	Flag = "Esp Entanglement",
	Callback = function(Value)
		_G.EspEntanglementHB = Value
		if ENT and ENT.Part then
			pcall(function() ENT.Part:Destroy() end)
			ENT.Part, ENT.Frozen, ENT.CF, ENT.Model = nil, false, nil, nil
		end
	end
})

local Font = {}
for _, v in ipairs(Enum.Font:GetEnumItems()) do
	table.insert(Font, v.Name)
end

Elements["Font Esp"] = SettingsEspGroup:Dropdown({
	Title = t"Font Esp",
	Values = Font,
	Value = "SourceSans",
	Flag = "Font Esp",
	Callback = function(Value)
		_G.FontEsp = Value
	end
})

Elements["Esp Distance"] = SettingsEspGroup:Toggle({
	Title = t"Esp Distance",
	Value = false,
	Flag = "Esp Distance",
	Callback = function(Value)
		_G.EspDistance = Value
	end
})

Elements["Esp Box 2D"] = SettingsEspGroup:Toggle({
	Title = t"Esp Box 2D",
	Value = false,
	Flag = "Esp Box 2D",
	Callback = function(Value)
		_G.EspBox = Value
		SetElementVisible("Thickness Box 2D", Value)
		SetElementVisible("Thickness Filled", Value)
		if Value and Elements["Esp Box 3D"] then
			SetElementValue("Esp Box 3D", false)
		end
	end
})

Elements["Thickness Box 2D"] = SettingsEspGroup:Slider({
	Title = t"Thickness Box 2D",
	Value = { Min = 1, Max = 5, Default = 2 },
	Step = 1,
	Locked = true,
	Flag = "Thickness Box 2D",
	Callback = function(Value)
		_G.ThickBox2D = Value
	end
})

Elements["Thickness Filled"] = SettingsEspGroup:Toggle({
	Title = t"Thickness Filled",
	Value = false,
	Locked = true,
	Flag = "Thickness Filled",
	Callback = function(Value)
		_G.ThickFilled = Value
	end
})

Elements["Esp Box 3D"] = SettingsEspGroup:Toggle({
	Title = t"Esp Box 3D",
	Value = false,
	Flag = "Esp Box 3D",
	Callback = function(Value)
		_G.EspBoxV2 = Value
		SetElementVisible("Thickness Box 3D", Value)
		if Value and Elements["Esp Box 2D"] then
			SetElementValue("Esp Box 2D", false)
		end
	end
})

Elements["Thickness Box 3D"] = SettingsEspGroup:Slider({
	Title = t"Thickness Box 3D",
	Value = { Min = 1, Max = 5, Default = 2 },
	Step = 1,
	Locked = true,
	Flag = "Thickness Box 3D",
	Callback = function(Value)
		_G.ThickBox3D = Value
	end
})

Elements["Esp Health"] = SettingsEspGroup:Toggle({
	Title = t"Show Health",
	Value = false,
	Flag = "Esp Health",
	Callback = function(Value)
		_G.ShowHealth = Value
		if _G.EspSurvivors or _G.EspKiller then
			ClearEspByCategory("survivor")
			ClearEspByCategory("killer")
			ScanExistingPlayers()
		end
	end
})

Elements["Esp Rainbow"] = SettingsEspGroup:Toggle({
	Title = t"Esp Rainbow",
	Value = false,
	Flag = "Esp Rainbow",
	Callback = function(Value)
		_G.EspRainbow = Value
	end
})

Elements["Esp Tracers"] = SettingsEspGroup:Toggle({
	Title = t"Esp Tracers",
	Value = false,
	Flag = "Esp Tracers",
	Callback = function(Value)
		_G.EspTracers = Value
	end
})

Elements["Tracers Origin"] = SettingsEspGroup:Dropdown({
	Title = t"Tracers Origin",
	Values = {"Bottom", "Top", "Center", "Mouse"},
	Value = "Bottom",
	Flag = "Tracers Origin",
	Callback = function(Value)
		_G.TracersOrigin = Value
	end
})

Elements["Esp Arrows"] = SettingsEspGroup:Toggle({
	Title = t"Esp Arrows",
	Value = false,
	Flag = "Esp Arrows",
	Callback = function(Value)
		_G.EspArrows = Value
	end
})

Elements["Set TextSize"] = SettingsEspGroup:Slider({
	Title = t"Text Size",
	Value = { Min = 10, Max = 30, Default = 18 },
	Step = 1,
	Flag = "Set TextSize",
	Callback = function(Value)
		_G.TextSize = Value
	end
})

Elements["Set Fill Transparency"] = SettingsEspGroup:Slider({
	Title = t"Fill Transparency",
	Value = { Min = 0, Max = 1, Default = 0.5 },
	Step = 0.05,
	Flag = "Set Fill Transparency",
	Callback = function(Value)
		_G.FillTransparency = Value
	end
})

Elements["Set OutLine Transparency"] = SettingsEspGroup:Slider({
	Title = t"Outline Transparency",
	Value = { Min = 0, Max = 1, Default = 0.5 },
	Step = 0.05,
	Flag = "Set OutLine Transparency",
	Callback = function(Value)
		_G.OutlineTransparency = Value
	end
})
local SettingsGroup = MiscTab:Section({ Title = t"Settings Function", Icon = "settings" })
Elements["Aimbot"] = SettingsGroup:Dropdown({
    Title = t"Aimbot",
    Values = {"Camera", "Character", "Camera + Character"},
    Default = "Camera",
    Flag = "Aimbot",
    Callback = function(Value)
		_G.AimbotCharacter = Value
    end
})

Elements["Lock Players"] = SettingsGroup:Dropdown({
    Title = t"Lock Players",
    Values = {"Camera", "Character", "Camera + Character"},
    Default = "Character",
    Flag = "Lock Players",
    Callback = function(Value)
		_G.LockCharacter = Value
    end
})

Elements["Set Device"] = SettingsGroup:Dropdown({
    Title = t"Set Device",
    Values = {"Mobile", "PC", "Console", "nil"},
    Default = "Mobile",
    Flag = "Set Device",
    Callback = function(Value)
	    if networkModule then
			networkModule:FireServerConnection("SetDevice", "REMOTE_EVENT", Value)
		end
    end
})
local AntiGroup = MiscTab:Section({ Title = t"Anti / Bypass", Icon = "shield" })
Elements["Anti Health Glitch"] = AntiGroup:Toggle({
    Title = t"Anti Health Glitch",
    Value = false,
    Flag = "Anti Health Glitch",
    Callback = function(Value)
        _G.AntiHealthGlitch = Value
    end
})

Elements["Anti Shadow (John Doe)"] = AntiGroup:Toggle({
    Title = t"Anti Shadow (John Doe)",
    Value = false,
    Flag = "Anti Shadow (John Doe)",
    Callback = function(Value)
        _G.AntiShadow = Value
    end
})

Elements["Anti Toxic Trails (John Doe)"] = AntiGroup:Toggle({
    Title = t"Anti Toxic Trails (John Doe)",
    Value = false,
    Flag = "Anti Toxic Trails (John Doe)",
    Callback = function(Value)
        _G.AntiToxicTrails = Value
    end
})

Elements["Anti Invisible"] = AntiGroup:Toggle({
    Title = t"Anti Invisible",
    Value = false,
    Flag = "Anti Invisible",
    Callback = function(Value)
_G.ShowGhost = Value
    end
})

Elements["Bypass Killer Walls"] = AntiGroup:Toggle({
    Title = t"Bypass Killer Walls",
    Value = false,
    Flag = "Bypass Killer Walls",
    Callback = function(Value)
        _G.BypassKillerWalls = Value
    end
})
local MiscGroup = MiscTab:Section({ Title = t"Function", Icon = "wrench" })
Elements["FOVCamera"] = MiscGroup:Slider({
    Title = t"Custom FOV Camera",
    Value = {
        Min = 30,
        Max = 180,
        Default = (LocalPlayer:FindFirstChild("PlayerData", true)
            and LocalPlayer:FindFirstChild("PlayerData", true):FindFirstChild("Game", true)
            and LocalPlayer:FindFirstChild("PlayerData", true):FindFirstChild("Game", true):FindFirstChild("FieldOfView", true)
            and LocalPlayer:FindFirstChild("PlayerData", true):FindFirstChild("Game", true):FindFirstChild("FieldOfView", true).Value) or 80
    },
    Step = 1,
    Flag = "FOVCamera",
    Callback = function(Value)
        local pov = LocalPlayer:FindFirstChild("PlayerData", true)
            and LocalPlayer:FindFirstChild("PlayerData", true):FindFirstChild("Game", true)
            and LocalPlayer:FindFirstChild("PlayerData", true):FindFirstChild("Game", true):FindFirstChild("FieldOfView", true)
        if pov then
            pov.Value = Value
        end
    end
})

Elements["ZoomCamera"] = MiscGroup:Slider({
    Title = t"Custom Zoom Camera",
    Value = { Min = 5, Max = 100, Default = 10 },
    Step = 1,
    Flag = "ZoomCamera",
    Callback = function(Value)
        LocalPlayer.CameraMaxZoomDistance = game.StarterPlayer.CameraMaxZoomDistance + (Value * 0.25)
    end
})

if hookmetamethod then
Elements["CFrame Ghost"] = MiscGroup:Toggle({
    Title = t"CFrame Ghost",
    Value = false,
    Flag = "CFrame Ghost",
    Callback = function(Value)
        getgenv().Toggle["CFrame Ghost"] = Value
    end
})
end

Elements["Show Privacy"] = MiscGroup:Toggle({
    Title = t"Show Privacy",
    Value = false,
    Flag = "Show Privacy",
    Callback = function(Value)
_G.ShowPrivacy = Value
    end
})

Elements["Notification Moderator"] = MiscGroup:Toggle({
    Title = t"Notification Moderator",
    Value = false,
    Flag = "Notification Moderator",
    Callback = function(Value)
_G.NotificationModerator = Value
    end
})

Elements["Notification Spectating"] = MiscGroup:Toggle({
    Title = t"Notification Spectating",
    Value = false,
    Flag = "Notification Spectating",
    Callback = function(Value)
        _G.NotificationSpectating = Value
        if not Value then
            table.clear(SpectateState)
        end
    end
})

Elements["Auto Play Minigame"] = MiscGroup:Toggle({
    Title = t"Auto Play Minigame",
    Value = false,
    Flag = "Auto Play Minigame",
    Callback = function(Value)
_G.AutoPlayMinigame = Value
    end
})

Elements["Delay Auto Minigame"] = MiscGroup:Slider({
    Title = t"Delay Auto Minigame",
    Value = { Min = 0, Max = 1, Default = 0 },
    Step = 0.01,
    Flag = "Delay Auto Minigame",
    Callback = function(Value)
        _G.DelayPlayMinigame = Value
    end
})

Elements["Instant Play Minigame Azure"] = MiscGroup:Toggle({
    Title = t"Instant Play Minigame (Azure)",
    Value = false,
    Flag = "Instant Play Minigame Azure",
    Callback = function(Value)
_G.InstantPlayMinigameAzure = Value
    end
})

Elements["Full Bright"] = MiscGroup:Toggle({
    Title = t"Full Bright",
    Value = false,
    Flag = "Full Bright",
    Callback = function(Value)
        _G.FullBright = Value
        if not _G.FullBright then
	        for i, v in pairs(_G.GetOldBright.Old) do
				Lighting[i] = v
			end
        end
    end
})

Elements["No Fog"] = MiscGroup:Toggle({
    Title = t"No Fog",
    Value = false,
    Flag = "No Fog",
    Callback = function(Value)
        _G.Nofog = Value
    end
})

Elements["Show Chat"] = MiscGroup:Toggle({
    Title = t"Show Chat",
    Value = false,
    Flag = "Show Chat",
    Callback = function(Value)
        _G.ShowChating = Value
		while _G.ShowChating do
			if TextChatService and TextChatService:FindFirstChild("ChatWindowConfiguration") and TextChatService.ChatWindowConfiguration.Enabled == false then
				TextChatService.ChatWindowConfiguration.Enabled = true
			end
			task.wait()
		end
    end
})

Elements["Anti Lag Mode"] = MiscGroup:Dropdown({
    Title = t"Anti Lag Mode",
    Values = {"Normal", "Whiten"},
    Default = "Normal",
    Flag = "Anti Lag Mode",
    Callback = function(Value)
        _G.AntiLagMode = Value
        if _G.AntiLag then
	        for i,v in pairs(workspace:GetDescendants()) do
				RemoveLagTo(v)
			end
		end
    end
})

Elements["Anti Lag"] = MiscGroup:Toggle({
    Title = t"Anti Lag",
    Value = false,
    Flag = "Anti Lag",
    Callback = function(Value)
        _G.AntiLag = Value
        SetTerrain()
		for i,v in pairs(workspace:GetDescendants()) do
			RemoveLagTo(v)
		end
    end
})

Elements["Choose Auto Move"] = MiscGroup:Dropdown({
    Title = t"Choose Auto Move",
    Values = {"Survivors", "Killers"},
    Default = "Survivors",
    Flag = "Choose Auto Move",
    Callback = function(Value)
		_G.AutoMoveChoose = Value
    end
})

Elements["No Findpath Move"] = MiscGroup:Toggle({
    Title = t"No Findpath Move",
    Value = false,
    Flag = "No Findpath Move",
    Callback = function(Value)
        _G.NoFindPath = Value
    end
})

Elements["Auto Move"] = MiscGroup:Toggle({
    Title = t"Auto Move",
    Value = false,
    Flag = "Auto Move",
    Callback = function(Value)
        _G.AutoMove = Value
        if not Value then
            SmartPath:Stop()
        end
		while _G.AutoMove do
			pcall(function()
				local Players = (_G.AutoMoveChoose == "Survivors" and ClosestSurvivor() or ClosestKiller())
				local Destination = Players and Players:FindFirstChild("HumanoidRootPart")
				if Destination and Humanoid then
					if Distance(Destination.Position) <= 20 then
						Nopath = true
					else
						Nopath = false
					end
					if Nopath and Destination and Humanoid then
						Humanoid:MoveTo(Destination.Position)
					end
				end
			end)
			task.wait()
		end
    end
})

Elements["Choose Lock"] = MiscGroup:Dropdown({
    Title = t"Choose Lock",
    Values = {"Survivors", "Killers"},
    Default = "Survivors",
    Flag = "Choose Lock",
    Callback = function(Value)
		_G.AutoLockChoose = Value
    end
})

Elements["Auto Lock"] = MiscGroup:Toggle({
    Title = t"Auto Lock",
    Value = false,
    Flag = "Auto Lock",
    Callback = function(Value)
        _G.AutoLock = Value
        if Elements["WallCheck Lock"] then
	        SetElementVisible("WallCheck Lock", Value)
        end
		while _G.AutoLock do
			pcall(function()
				local Players = (_G.AutoLockChoose == "Survivors" and ClosestSurvivor() or ClosestKiller())
				local Destination = Players and Players:FindFirstChild("HumanoidRootPart")
				if Destination and Humanoid then
					if not _G.WallCheckLock or Wallcheck(RootPart, Destination) then
						Aimbot(Destination, _G.SharpnessLock or 0.1, _G.LockCharacter)
					end
				end
			end)
			task.wait()
		end
    end
})

Elements["WallCheck Lock"] = MiscGroup:Toggle({
    Title = t"Wallcheck Lock",
    Value = false,
    Locked = true,
    Flag = "WallCheck Lock",
    Callback = function(Value)
        _G.WallCheckLock = Value
    end
})

Elements["Sharpness Lock"] = MiscGroup:Slider({
    Title = t"Sharpness Lock",
    Value = { Min = 0, Max = 5, Default = 1 },
    Step = 1,
    Flag = "Sharpness Lock",
    Callback = function(Value)
        _G.SharpnessLock = Value
    end
})
local ChanceGroup = SurvivorsTab:Section({ Title = t"Chance", Icon = "dices" })
Elements["Chance Mode"] = ChanceGroup:Dropdown({
    Title = t"Chance Mode",
    Values = {"Delay", "Normal", "Spin 360"},
    Default = "Normal",
    Flag = "Chance Mode",
    Callback = function(Value)
        _G.ModeChance = Value
        SetElementVisible("Delay Aimbot Chance", Value == "Delay" or Value == "Spin 360")
    end
})

Elements["Delay Aimbot Chance"] = ChanceGroup:Slider({
    Title = t"Delay Aimbot",
    Value = { Min = 0, Max = 0.62, Default = 0.62 },
    Step = 0.01,
    Flag = "Delay Aimbot Chance",
    Locked = true,
    Callback = function(Value)
        _G.DelayAim = Value
    end
})

Elements["Sharpness Shot"] = ChanceGroup:Slider({
    Title = t"Sharpness Shot",
    Value = { Min = 0, Max = 5, Default = 1 },
    Step = 1,
    Flag = "Sharpness Shot",
    Callback = function(Value)
        _G.SharpnessChance = Value
    end
})

Elements["Aimbot Shot"] = ChanceGroup:Toggle({
    Title = t"Aimbot Shot",
    Value = false,
    Flag = "Aimbot Shot",
    Callback = function(Value)
        _G.AimbotShot = Value
    end
})

Elements["Show Hitbox Shot"] = ChanceGroup:Toggle({
    Title = t"Show Hitbox Shot",
    Value = false,
    Flag = "Show Hitbox Shot",
    Callback = function(Value)
        _G.ShowHBShot = Value
    end
})
local TwoTimeGroup = SurvivorsTab:Section({ Title = t"Two Time", Icon = "clock" })

Elements["Detection Range Stab"] = TwoTimeGroup:Slider({
    Title = t"Detection Range Stab",
    Value = { Min = 0, Max = 25, Default = 10 },
    Step = 1,
    Flag = "Detection Range Stab",
    Callback = function(Value)
        _G.DetectionRangeTwotime = Value
    end
})

Elements["Studs Backstab"] = TwoTimeGroup:Slider({
    Title = t"Studs Backstab",
    Value = { Min = 0, Max = 10, Default = 3.5 },
    Step = 0.1,
    Flag = "Studs Backstab",
    Callback = function(Value)
        _G.StudsBackStab = Value
    end
})

Elements["Auto Stubs"] = TwoTimeGroup:Toggle({
    Title = t"Auto Stubs",
    Value = false,
    Flag = "Auto Stubs",
    Callback = function(Value)
        _G.AutoStubStab = Value
        if Elements["Studs Run"] then
	        SetElementVisible("Studs Run", Value)
        end
        if Elements["Studs Stand"] then
	        SetElementVisible("Studs Stand", Value)
        end
        if Elements["Check Ping Stubs"] then
	        SetElementVisible("Check Ping Stubs", Value)
        end
    end
})

Elements["Studs Run"] = TwoTimeGroup:Input({
    Title = t"Studs Run",
    Default = "3.5",
    Flag = "Studs Run",
    Finished = true,
    Numeric = true,
    Callback = function(Value)
		_G.RunStubs = tonumber(Value)
    end
})

Elements["Studs Stand"] = TwoTimeGroup:Input({
    Title = t"Studs Stand",
    Default = "5.5",
    Flag = "Studs Stand",
    Finished = true,
    Numeric = true,
    Callback = function(Value)
		_G.StandStuds = tonumber(Value)
    end
})

Elements["Check Ping Stubs"] = TwoTimeGroup:Toggle({
    Title = t"Check Ping Stubs",
    Value = false,
    Flag = "Check Ping Stubs",
    Callback = function(Value)
        _G.CheckPing = Value
    end
})

Elements["Auto Backstab"] = TwoTimeGroup:Toggle({
    Title = t"Auto Backstab",
    Value = false,
    Flag = "Auto Backstab",
    Callback = function(Value)
        _G.AutoBackstab = Value
    end
})

Elements["Auto Ability Stab"] = TwoTimeGroup:Toggle({
    Title = t"Auto Ability Stab",
    Value = false,
    Flag = "Auto Ability Stab",
    Callback = function(Value)
        _G.AutoAbilityStab = Value
    end
})
local Guest1337Group = SurvivorsTab:Section({ Title = t"Guest 1337", Icon = "shield" })
Elements["Detection Range Block"] = Guest1337Group:Slider({
    Title = t"Detection Range Block",
    Value = { Min = 0, Max = 30, Default = 13 },
    Step = 1,
    Flag = "Detection Range Block",
    Callback = function(Value)
        _G.DetectionRangeGuest = Value
    end
})

Elements["Detection Range Clone"] = Guest1337Group:Slider({
    Title = t"Detection Range Clone",
    Value = { Min = 0, Max = 50, Default = 13 },
    Step = 1,
    Locked = true,
    Flag = "Detection Range Clone",
    Callback = function(Value)
        _G.DetectionRange007n7 = Value
    end
})

Elements["Type Block"] = Guest1337Group:Dropdown({
    Title = t"Type Block",
    Values = {"Block", "Charge", "Clone - 007n7"},
    Default = "Block",
    Flag = "Type Block",
    Callback = function(Value)
	    _G.TypeBlock = Value
		for i, v in pairs({"Anti Bait Block", "Hitbox Dragging Tech", "Emotes Block", "Play Emotes Block", "Detection Punch", "Animation Block Custom", "Sharpness Punch", "Auto Punch", "Aimbot Punch", "Emotes Punch", "Delay Off Emotes Punch"}) do
			SetElementVisible(v, Value ~= "Clone - 007n7")
		end
		SetElementVisible("Detection Range Clone", Value == "Clone - 007n7")
    end
})

Elements["Auto Type Block"] = Guest1337Group:Toggle({
    Title = t"Auto Type Block",
    Value = false,
    Flag = "Auto Type Block",
    Callback = function(Value)
        _G.AutoTypeBlock = Value
    end
})

Elements["Auto Block (Sound)"] = Guest1337Group:Toggle({
    Title = t"Auto Block (Sound)",
    Value = false,
    Flag = "Auto Block (Sound)",
    Callback = function(Value)
        _G.AutoBlockSound = Value
    end
})

Elements["Auto Block (Animation)"] = Guest1337Group:Toggle({
    Title = t"Auto Block (Animation)",
    Value = false,
    Flag = "Auto Block (Animation)",
    Callback = function(Value)
        _G.AutoBlockAnimation = Value
    end
})

Elements["Auto Stop Emote"] = Guest1337Group:Toggle({
    Title = t"Auto Stop Emote",
    Value = false,
    Flag = "Auto Stop Emote",
    Callback = function(Value)
        _G.AutoStopEmote = Value
    end
})

Elements["Wallcheck Block"] = Guest1337Group:Toggle({
    Title = t"Wallcheck Block",
    Value = false,
    Flag = "Wallcheck Block",
    Callback = function(Value)
        _G.WallcheckGuest = Value
    end
})

Elements["Facing Direction"] = Guest1337Group:Toggle({
    Title = t"Facing Direction",
    Value = false,
    Flag = "Facing Direction",
    Callback = function(Value)
        _G.FacingDirection = Value
    end
})

Elements["Delay Block"] = Guest1337Group:Slider({
    Title = t"Delay Block",
    Value = { Min = 0, Max = 0.4, Default = 0 },
    Step = 0.01,
    Flag = "Delay Block",
    Callback = function(Value)
        _G.DelayBlock = Value
    end
})

Elements["Show Hitbox Range"] = Guest1337Group:Toggle({
    Title = t"Show Hitbox Range",
    Value = false,
    Flag = "Show Hitbox Range",
    Callback = function(Value)
        _G.ShowHBRange = Value
    end
})

Elements["Anti Bait Block"] = Guest1337Group:Toggle({
    Title = t"Anti Bait Block",
    Value = false,
    Flag = "Anti Bait Block",
    Callback = function(Value)
        _G.AntiBaitBlock = Value
    end
})

Elements["Hitbox Dragging Tech"] = Guest1337Group:Toggle({
    Title = t"Hitbox Dragging Tech",
    Value = false,
    Flag = "Hitbox Dragging Tech",
    Callback = function(Value)
        _G.HitboxDraggingTech = Value
    end
})

Elements["Emotes Block"] = Guest1337Group:Dropdown({
    Title = t"Emotes Block",
    Values = {},
    Default = "",
    Flag = "Emotes Block",
    Callback = function(Value)
        _G.EmotesBlock = Value
    end
})

Elements["Play Emotes Block"] = Guest1337Group:Toggle({
    Title = t"Play Emotes Block",
    Value = false,
    Flag = "Play Emotes Block",
    Callback = function(Value)
        _G.PlayEmotesBlock = Value
    end
})

Elements["Custom Animation Block"] = Guest1337Group:Input({
    Title = t"Custom Animation Block",
    Default = "0",
    Flag = "Custom Animation Block",
    Finished = true,
    Numeric = true,
    Callback = function(Value)
		_G.CustomAnimationBlock = Value
    end
})

Elements["Animation Block Custom"] = Guest1337Group:Toggle({
    Title = t"Animation Block Custom",
    Value = false,
    Flag = "Animation Block Custom",
    Callback = function(Value)
        _G.AnimationBlockCustom = Value
    end
})

Elements["Detection Punch"] = Guest1337Group:Slider({
    Title = t"Detection Range Punch",
    Value = { Min = 0, Max = 50, Default = 30 },
    Step = 1,
    Flag = "Detection Punch",
    Callback = function(Value)
        _G.DetectionRangePunch = Value
    end
})

Elements["Sharpness Punch"] = Guest1337Group:Slider({
    Title = t"Sharpness Punch",
    Value = { Min = 0, Max = 5, Default = 1 },
    Step = 1,
    Flag = "Sharpness Punch",
    Callback = function(Value)
        _G.SharpnessPunch = Value
    end
})

Elements["Auto Punch"] = Guest1337Group:Toggle({
    Title = t"Auto Punch",
    Value = false,
    Flag = "Auto Punch",
    Callback = function(Value)
        _G.AutoPunch = Value
        if Elements["Punch in block success"] then
	        SetElementVisible("Punch in block success", _G.AutoPunch)
        end
    end
})

Elements["Aimbot Punch"] = Guest1337Group:Toggle({
    Title = t"Aimbot Punch",
    Value = false,
    Flag = "Aimbot Punch",
    Callback = function(Value)
        _G.AimbotPunch = Value
        SetElementVisible("Power Aimbot Punch", _G.AimbotPunch)
        SetElementVisible("Power Aim Punch", _G.AimbotPunch)
    end
})

Elements["Power Aimbot Punch"] = Guest1337Group:Slider({
    Title = t"Power Aimbot Punch",
    Value = { Min = 10, Max = 50, Default = 10 },
    Step = 1,
    Locked = true,
    Flag = "Power Aimbot Punch",
    Callback = function(Value)
        _G.PowerAimPunch = Value
    end
})

Elements["Power Aim Punch"] = Guest1337Group:Toggle({
    Title = t"Power Aimbot Punch",
    Value = false,
    Locked = true,
    Flag = "Power Aim Punch",
    Callback = function(Value)
        _G.PowerAimbotPunch = Value
    end
})

Elements["Emotes Punch"] = Guest1337Group:Dropdown({
    Title = t"Emotes Punch",
    Values = {},
    Default = "",
    Flag = "Emotes Punch",
    Callback = function(Value)
        _G.EmotesPunch = Value
    end
})

Elements["Delay Off Emotes Punch"] = Guest1337Group:Slider({
    Title = t"Delay Off Emotes Punch",
    Value = { Min = 0.2, Max = 1.6, Default = 1 },
    Step = 0.01,
    Flag = "Delay Off Emotes Punch",
    Callback = function(Value)
        _G.DelayOffEmotes = Value
    end
})

Elements["Play Emotes Punch"] = Guest1337Group:Toggle({
    Title = t"Play Emotes Punch",
    Value = false,
    Flag = "Play Emotes Punch",
    Callback = function(Value)
        _G.PlayEmotesPunch = Value
    end
})

Elements["Punch in block success"] = Guest1337Group:Toggle({
    Title = t"Punch in block success",
    Value = false,
    Locked = true,
    Flag = "Punch in block success",
    Callback = function(Value)
        _G.PunchChange = Value
        if Elements["Delay Punch"] then
	        SetElementVisible("Delay Punch", Value)
        end
    end
})

Elements["Delay Punch"] = Guest1337Group:Slider({
    Title = t"Delay Punch",
    Value = { Min = 0, Max = 0.5, Default = 0.15 },
    Step = 0.01,
    Flag = "Delay Punch",
    Locked = true,
    Callback = function(Value)
        _G.DelayPunch = Value
    end
})
local JaneDoeGroup = SurvivorsTab:Section({ Title = t"Jane Doe", Icon = "axe" })
Elements["Mode Jane Doe"] = JaneDoeGroup:Dropdown({
    Title = t"Mode Jane Doe",
    Values = {"Logic", "Teleport", "Normal"},
    Default = "Logic",
    Flag = "Mode Jane Doe",
    Callback = function(Value)
        _G.ModeJaneDoe = Value
    end
})

Elements["Auto Axe"] = JaneDoeGroup:Toggle({
    Title = t"Auto Axe",
    Value = false,
    Flag = "Auto Axe",
    Callback = function(Value)
        _G.AutoAxe = Value
        if Elements["Axe in change"] then
	        SetElementVisible("Axe in change", Value)
        end
    end
})

Elements["Axe in change"] = JaneDoeGroup:Toggle({
    Title = t"Axe in change",
    Value = false,
    Locked = true,
    Flag = "Axe in change",
    Callback = function(Value)
        _G.ChangeingAxe = Value
    end
})

Elements["Detection Range Axe"] = JaneDoeGroup:Slider({
    Title = t"Detection Range Axe",
    Value = { Min = 5, Max = 20, Default = 18 },
    Step = 1,
    Flag = "Detection Range Axe",
    Callback = function(Value)
        _G.DetectionRangeAxe = Value
    end
})

Elements["Sharpness Axe"] = JaneDoeGroup:Slider({
    Title = t"Sharpness Axe",
    Value = { Min = 0, Max = 5, Default = 1 },
    Step = 1,
    Flag = "Sharpness Axe",
    Callback = function(Value)
        _G.SharpnessAxe = Value
    end
})

Elements["Delay Crystal Charge"] = JaneDoeGroup:Slider({
    Title = t"Delay Crystal Charge",
    Value = { Min = 1, Max = 100, Default = 100 },
    Step = 1,
    Flag = "Delay Crystal Charge",
    Callback = function(Value)
        _G.DelayCrystalPitchCharge = Value
    end
})

Elements["Delay Crystal Charge"] = JaneDoeGroup:Toggle({
    Title = t"Delay Crystal Charge",
    Value = false,
    Flag = "Delay Crystal Charge",
    Locked = true,
    Callback = function(Value)
        _G.DelayCrystalCharge = Value
    end
})

Elements["Instant Crystal Charge"] = JaneDoeGroup:Slider({
    Title = t"Instant Crystal Charge",
    Value = { Min = 1, Max = 100, Default = 100 },
    Step = 1,
    Flag = "Instant Crystal Charge",
    Callback = function(Value)
        _G.InstantCrystalPitchCharge = Value
    end
})

Elements["Instant Charge Crystal Pitch"] = JaneDoeGroup:Toggle({
    Title = t"Instant Charge Crystal Pitch",
    Value = false,
    Flag = "Instant Charge Crystal Pitch",
    Callback = function(Value)
        _G.InstantChargeCrystalPitch = Value
    end
})

Elements["Delay Aimbot Jane Doe"] = JaneDoeGroup:Slider({
    Title = t"Delay Aimbot",
    Value = { Min = 0, Max = 0.4, Default = 0.27 },
    Step = 0.01,
    Flag = "Delay Aimbot Jane Doe",
    Callback = function(Value)
        _G.DelayAimbot = Value
    end
})

Elements["Aimbot Axe"] = JaneDoeGroup:Toggle({
    Title = t"Aimbot Axe",
    Value = false,
    Flag = "Aimbot Axe",
    Callback = function(Value)
        _G.AimbotAxe = Value
		if Elements["Power Axe Aimbot"] then
	        SetElementVisible("Power Axe Aimbot", Value)
		end
		if Elements["Power Aimbot"] then
	        SetElementVisible("Power Aimbot", Value)
		end
    end
})

Elements["Power Axe Aimbot"] = JaneDoeGroup:Slider({
    Title = t"Power Axe Aimbot",
    Value = { Min = 10, Max = 50, Default = 10 },
    Step = 1,
    Locked = true,
    Flag = "Power Axe Aimbot",
    Callback = function(Value)
        _G.AxePowerAimbot = Value
    end
})

Elements["Power Aimbot"] = JaneDoeGroup:Toggle({
    Title = t"Power Axe Aimbot",
    Value = false,
    Locked = true,
    Flag = "Power Aimbot",
    Callback = function(Value)
        _G.PowerAxeAimbot = Value
    end
})
local VeeronicaGroup = SurvivorsTab:Section({ Title = t"Veeronica", Icon = "skateboard" })
Elements["Auto Skateboard"] = VeeronicaGroup:Toggle({
    Title = t"Auto Skateboard",
    Value = false,
    Flag = "Auto Skateboard",
    Callback = function(Value)
        _G.AutoSkateboard = Value
        autoVeeronica(Value)
    end
})

Elements["Controll Skateboard"] = VeeronicaGroup:Toggle({
    Title = t"Controll Skateboard",
    Value = false,
    Flag = "Controll Skateboard",
    Callback = function(Value)
        _G.ControllSkateboard = Value
    end
})
if hookmetamethod then
Elements["Anti Objects"] = VeeronicaGroup:Toggle({
    Title = t"Anti Objects",
    Value = false,
    Flag = "Anti Objects",
    Callback = function(Value)
        getgenv().Toggle["Block SkateRebound"] = Value
    end
})
end
local ShedletskyGroup = SurvivorsTab:Section({ Title = t"Shedletsky", Icon = "sword" })
Elements["Detection Range Slash"] = ShedletskyGroup:Slider({
    Title = t"Detection Range Slash",
    Value = { Min = 3, Max = 15, Default = 5 },
    Step = 1,
    Flag = "Detection Range Slash",
    Callback = function(Value)
        _G.DetectionRangeSlash = Value
    end
})

Elements["Auto Slash"] = ShedletskyGroup:Toggle({
    Title = t"Auto Slash",
    Value = false,
    Flag = "Auto Slash",
    Callback = function(Value)
        _G.AutoSlash = Value
    end
})

Elements["Emotes Slash"] = ShedletskyGroup:Dropdown({
    Title = t"Emotes Slash",
    Values = {},
    Default = "",
    Flag = "Emotes Slash",
    Callback = function(Value)
        _G.EmotesSlash = Value
    end
})

Elements["Play Emotes Punch"] = ShedletskyGroup:Toggle({
    Title = t"Play Emotes Slash",
    Value = false,
    Flag = "Play Emotes Punch",
    Callback = function(Value)
        _G.PlayEmotesSlash = Value
    end
})

Elements["Aimbot Slash"] = ShedletskyGroup:Toggle({
    Title = t"Aimbot Slash",
    Value = false,
    Flag = "Aimbot Slash",
    Callback = function(Value)
        _G.AimbotSlash = Value
    end
})

Elements["Wallcheck Slash"] = ShedletskyGroup:Toggle({
    Title = t"Wallcheck Slash",
    Value = false,
    Flag = "Wallcheck Slash",
    Callback = function(Value)
        _G.WallcheckSword = Value
    end
})
local ElliotGroup = SurvivorsTab:Section({ Title = t"Elliot", Icon = "pizza" })
Elements["Detection Range Pizza"] = ElliotGroup:Slider({
    Title = t"Detection Range Pizza",
    Value = { Min = 5, Max = 50, Default = 15 },
    Step = 1,
    Flag = "Detection Range Pizza",
    Callback = function(Value)
        _G.DetectionRangePizza = Value
    end
})

Elements["Aimbot Pizza"] = ElliotGroup:Toggle({
    Title = t"Aimbot Pizza",
    Value = false,
    Flag = "Aimbot Pizza",
    Callback = function(Value)
        _G.AimbotPizza = Value
    end
})

Elements["Sharpness Aimbot Pizza"] = ElliotGroup:Slider({
    Title = t"Sharpness Aimbot Pizza",
    Value = { Min = 0, Max = 5, Default = 1 },
    Step = 1,
    Flag = "Sharpness Aimbot Pizza",
    Callback = function(Value)
        _G.SharpnessPizza = Value
    end
})

Elements["Aimbot Low Health"] = ElliotGroup:Toggle({
    Title = t"Aimbot Low Health",
    Value = false,
    Flag = "Aimbot Low Health",
    Callback = function(Value)
        _G.AimbotLowHealth = Value
    end
})
if hookfunction then
local DusekkarGroup = SurvivorsTab:Section({ Title = t"Dusekkar", Icon = "sparkles" })
Elements["Target Plasma"] = DusekkarGroup:Dropdown({
    Title = t"Target Plasma",
    Values = {"Killers", "Survivor"},
    Default = "Survivor",
    Flag = "Target Plasma",
    Callback = function(Value)
        _G.TargetAimbotDusekkar = Value
        if dusekkarTarget then
	        dusekkarTarget:setTextColor(Value == "Survivor" and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(200, 0, 0))
        end
        if Elements["Health Players Plasma"] then
	        SetElementVisible("Health Players Plasma", Value == "Survivor")
        end
    end
})

Elements["Button Target Plasma"] = DusekkarGroup:Toggle({
    Title = t"Button Target Plasma",
    Value = false,
    Flag = "Button Target Plasma",
    Callback = function(Value)
        _G.ButtonTargetPlasma = Value
    end
})

Elements["Detection Range Plasma"] = DusekkarGroup:Slider({
    Title = t"Detection Range Plasma",
    Value = { Min = 5, Max = 100, Default = 25 },
    Step = 1,
    Flag = "Detection Range Plasma",
    Callback = function(Value)
        _G.DetectionRangePlasma = Value
    end
})

Elements["Aimbot Plasma"] = DusekkarGroup:Toggle({
    Title = t"Aimbot Plasma",
    Value = false,
    Flag = "Aimbot Plasma",
    Callback = function(Value)
        getgenv().Toggle["Aimbot Plasma"] = Value
    end
})

Elements["Bypass Protection Wall"] = DusekkarGroup:Toggle({
    Title = t"Bypass Protection Wall",
    Value = false,
    Flag = "Bypass Protection Wall",
    Callback = function(Value)
        getgenv().ProtectionBreakWall = Value
    end
})
end
local SlasherGroup = KillersTab:Section({ Title = t"Slasher", Icon = "swords" })
Elements["Detection Range Parry"] = SlasherGroup:Slider({
    Title = t"Detection Range Parry",
    Value = { Min = 10, Max = 30, Default = 18 },
    Step = 1,
    Flag = "Detection Range Parry",
    Callback = function(Value)
        _G.DetectionRangeSlasher = Value
    end
})

Elements["Auto Parry (Animation)"] = SlasherGroup:Toggle({
    Title = t"Auto Parry (Animation)",
    Value = false,
    Flag = "Auto Parry (Animation)",
    Callback = function(Value)
        _G.AutoParryAnimation = Value
    end
})

Elements["Auto Parry (Sound)"] = SlasherGroup:Toggle({
    Title = t"Auto Parry (Sound)",
    Value = false,
    Flag = "Auto Parry (Sound)",
    Callback = function(Value)
        _G.AutoParrySound = Value
    end
})

Elements["Wallcheck Parry"] = SlasherGroup:Toggle({
    Title = t"Wallcheck Parry",
    Value = false,
    Flag = "Wallcheck Parry",
    Callback = function(Value)
        _G.WallcheckSlash = Value
    end
})
local JohnDoeGroup = KillersTab:Section({ Title = t"John Doe", Icon = "user-x" })
Elements["Detection Range 404Error"] = JohnDoeGroup:Slider({
    Title = t"Detection Range 404Error",
    Value = { Min = 10, Max = 30, Default = 18 },
    Step = 1,
    Flag = "Detection Range 404Error",
    Callback = function(Value)
        _G.DetectionRangeJohnDoe = Value
    end
})

Elements["Auto 404Error (Animation)"] = JohnDoeGroup:Toggle({
    Title = t"Auto 404Error (Animation)",
    Value = false,
    Flag = "Auto 404Error (Animation)",
    Callback = function(Value)
        _G.AutoParryJohnAnimation = Value
    end
})

Elements["Auto 404Error (Sound)"] = JohnDoeGroup:Toggle({
    Title = t"Auto 404Error (Sound)",
    Value = false,
    Flag = "Auto 404Error (Sound)",
    Callback = function(Value)
        _G.AutoParryJohnSound = Value
    end
})

Elements["Wallcheck 404Error"] = JohnDoeGroup:Toggle({
    Title = t"Wallcheck 404Error",
    Value = false,
    Flag = "Wallcheck 404Error",
    Callback = function(Value)
        _G.WallcheckJohndoe = Value
    end
})

Elements["Aimbot Corrupt Energy"] = JohnDoeGroup:Toggle({
    Title = t"Aimbot Corrupt Energy",
    Value = false,
    Flag = "Aimbot Corrupt Energy",
    Callback = function(Value)
        _G.AimbotCorruptEnergy = Value
        if Elements["Spin Corrupt Energy"] then
	        SetElementVisible("Spin Corrupt Energy", Value)
        end
    end
})

Elements["Delay Aimbot Corrupt Energy"] = JohnDoeGroup:Slider({
    Title = t"Delay Aimbot",
    Value = { Min = 0, Max = 2.3, Default = 0.65 },
    Step = 0.01,
    Flag = "Delay Aimbot Corrupt Energy",
    Callback = function(Value)
        _G.DelayAimbotJohnDoe = Value
    end
})

Elements["Sharpness Corrupt Energy"] = JohnDoeGroup:Slider({
    Title = t"Sharpness Corrupt Energy",
    Value = { Min = 0, Max = 5, Default = 1 },
    Step = 1,
    Flag = "Sharpness Corrupt Energy",
    Callback = function(Value)
        _G.SharpnessCorruptEnergy = Value
    end
})

Elements["Spin Corrupt Energy"] = JohnDoeGroup:Toggle({
    Title = t"Spin Corrupt Energy",
    Value = false,
    Locked = true,
    Flag = "Spin Corrupt Energy",
    Callback = function(Value)
        _G.SpinCorruptEnergy = Value
        if Elements["Speed Spin Corrupt Energy"] then
	        SetElementVisible("Speed Spin Corrupt Energy", Value)
        end
    end
})

Elements["Speed Spin Corrupt Energy"] = JohnDoeGroup:Slider({
    Title = t"Speed Spin Corrupt Energy",
    Value = { Min = 5, Max = 45, Default = 30 },
    Step = 0.1,
    Locked = true,
    Flag = "Speed Spin Corrupt Energy",
    Callback = function(Value)
        _G.SpeedSpinCorruptEnergy = Value
    end
})
local CoolkiddGroup = KillersTab:Section({ Title = t"C00LKIDD", Icon = "flame" })
Elements["Control Dash (WalkSpeed)"] = CoolkiddGroup:Toggle({
    Title = t"Control Dash (WalkSpeed)",
    Value = false,
    Flag = "Control Dash (WalkSpeed)",
    Callback = function(Value)
        _G.ControllDash = Value
    end
})

Elements["Aimbot Dash (WalkSpeed)"] = CoolkiddGroup:Toggle({
    Title = t"Aimbot Dash (WalkSpeed)",
    Value = false,
    Flag = "Aimbot Dash (WalkSpeed)",
    Callback = function(Value)
        _G.AimbotDash = Value
    end
})

Elements["Aimbot Corrupt Nature"] = CoolkiddGroup:Toggle({
    Title = t"Aimbot Corrupt Nature",
    Value = false,
    Flag = "Aimbot Corrupt Nature",
    Callback = function(Value)
        getgenv().Toggle["Aimbot Corrupt Nature"] = Value
    end
})

local onex1Group = KillersTab:Section({ Title = t"1x1x1x1", Icon = "flame" })
Elements["Aimbot Ability 1x1"] = onex1Group:Dropdown({
    Title = t"Mode Aimbot Ability",
    Values = {"Entanglement", "MassInfection"},
    Default = {"Entanglement"},
    Multi = true,
    Flag = "Mode Aimbot Ability",
    Callback = function(Value)
        _G.ModeAimbotAbility = Value
    end
})

Elements["Aimbot Ability"] = onex1Group:Toggle({
    Title = t"Aimbot Ability",
    Value = false,
    Flag = "Aimbot Ability",
    Callback = function(Value)
        _G.AimbotAbility = Value
    end
})

Elements["Check Landing"] = onex1Group:Toggle({
    Title = t"Check Landing",
    Value = false,
    Flag = "Check Landing",
    Callback = function(Value)
        _G.CheckLanding = Value
    end
})

Elements["Sharpness Ability"] = onex1Group:Slider({
    Title = t"Sharpness Ability",
    Value = { Min = 0, Max = 3, Default = 1 },
    Step = 0.1,
    Flag = "Sharpness Ability",
    Callback = function(Value)
        _G.SharpnessAbility = Value
    end
})

Elements["Aimbot Low Health"] = onex1Group:Toggle({
    Title = t"Aimbot Low Health",
    Value = false,
    Flag = "Aimbot Low Health",
    Callback = function(Value)
        _G.AimbotAbilityLowHealth = Value
    end
})

local themeValues = {}
for name,_ in pairs(WindUI:GetThemes()) do
    themeValues[#themeValues+1] = name
end
local UISettingsGroup = UISettingsTab:Section({ Title = "UI Settings" })
UISettingsGroup:Keybind({
    Title = "Keybind",
    Desc = "Keybind to open ui",
    Value = "G",
    Callback = function(v)
        Window:SetToggleKey(Enum.KeyCode[v])
    end
})

UISettingsGroup:Divider()

local ThemeSelect
ThemeSelect = UISettingsGroup:Dropdown({
    Title = "Select Theme",
    Values = themeValues,
    Value = themeValues[1],
    Callback = function(option)
        _G.ThemeSelect = option
    end
})

UISettingsGroup:Button({
    Title = "Apply Theme",
    Desc = "Apply Theme Selected",
    Locked = false,
    Callback = function()
        if _G.ThemeSelect then
            Window:SetTheme(_G.ThemeSelect)
        end
    end
})

UISettingsGroup:Section({ Title = "Background" })
_G.BVaildSelect = {
    {"Miyako Winter L2d", "rbxassetid://135163165559760"},
    {"Hoshino L2d", "rbxassetid://103851438259846"},
    {"Hoshino Battle L2d", "rbxassetid://75926776642023"},
    {"Hoshino Swimsuit", "rbxassetid://74106641546392"},
    {"Koyuki L2d", "rbxassetid://103762147211543"},
    {"Nozomi L2d", "rbxassetid://85859359097457"},
    {"Hikari L2d", "rbxassetid://119414088930558"},
    {"Hina L2d", "rbxassetid://112066327222887"},
    {"Hina Swimsuit L2d", "rbxassetid://132997118288263"},
    {"Hina Dress L2d", "rbxassetid://87969100647163"},
    {"Iroha L2d", "rbxassetid://108978317263049"},
    {"Ibuki L2d", "rbxassetid://93610279036015"},
    {"Kuroko L2d", "rbxassetid://83965863962182"},
    {"Shiroko L2d", "rbxassetid://112249533991911"},
    {"Mika L2d", "rbxassetid://103641747937298"},
    {"Momoi L2d", "rbxassetid://92208907380304"},
    {"Midori L2d", "rbxassetid://96245685520202"},
    {"Nonomi L2d", "rbxassetid://121480067706078"},
    {"Hoshino Frist Year L2d", "rbxassetid://110606960925136"},
    {"Yume L2d", "rbxassetid://115200865502040"},
    {"No Background", "rbxassetid://0"},
}

_G.ImageGet = {}
for i, v in ipairs(_G.BVaildSelect) do
    table.insert(_G.ImageGet, v[1])
end
local SBA = UISettingsGroup:Dropdown({
    Title = "Select Available Background",
    Values = _G.ImageGet,
    Value = "No Background",
    Callback = function(option)
for _, v in ipairs(_G.BVaildSelect) do
    if v[1] == option then
        Setbackground = v[2]
        break
    end
end
if Setbackground then
	Window:SetBackgroundImage(Setbackground)
end
    end
})

local CustomBackground = UISettingsGroup:Input({
    Title = "Put You Background ID Here",
    Desc = "Dont Try Put Link Image Is Doesn't, Use Id instant",
    Value = "",
    Type = "Input",
    Placeholder = "135163165559760",
    Callback = function(input)
	    if not input == "" then
		    _G.BackgroundImage = "rbxassetid://" ..input
		    Window:SetBackgroundImage(_G.BackgroundImage)
	    end
    end
})

local UISettingsGroup = UISettingsTab:Section({ Title = "Translate", Icon = "languages" })
function getConfigFile()
	if readfile and isfile and isfile(Translate) then
		local success, result = pcall(function()
			return HttpService:JSONDecode(readfile(Translate))
		end)

		if success and type(result) == "table" then return result end
	end
	return {}
end

UISettingsGroup:Toggle({
    Title = "Translate Country",
    Value = _G.TranslateCountry ~= false,
    Callback = function(Value)
        _G.TranslateCountry = Value
		if makefolder then makefolder("Translate") end
		if writefile then
			local TranslateFile = getConfigFile()
			TranslateFile.AutoTranslate = Value
			local encodeSuccess, encodedStr = pcall(function()
				return HttpService:JSONEncode(TranslateFile)
			end)

			if encodeSuccess then
				writefile(Translate, encodedStr)
			end
		end
    end
})

UISettingsGroup:Dropdown({
    Title = "Translate",
    Values = {"Default", "Việt Nam"},
    Default = config.Translate,
    Callback = function(Value)
		_G.TranslateScript = Value
    end
})

UISettingsGroup:Button({
    Title = "Set config translate",
    Callback = function()
		if makefolder then makefolder("Translate") end
		if writefile then
			local TranslateFileH = getConfigFile()
			TranslateFileH.Translate = _G.TranslateScript
			local encodeSuccess, encodedStr = pcall(function()
				return HttpService:JSONEncode(TranslateFileH)
			end)

			if encodeSuccess then
				writefile(Translate, encodedStr)
				local TranslateFileH = getConfigFile()
				if TranslateFileH and TranslateFileH.Translate and TranslateFileH.Translate:lower() == Value:lower() then
					WindUI:Notify({Title = "[Set config translate]", Content = "Set config success", Duration = 5})
				end
			end
		else
			WindUI:Notify({Title = "[Set config translate]", Content = "Executor not supported writefile", Duration = 5})
		end
    end
})

UISettingsGroup:Button({
    Title = "Copy miss translate",
    Callback = function()
if setclipboard then
	setclipboard(ExportMissingTranslations())
end
    end
})

Window:OnDestroy(function()
	_G.AntiLag = nil
	_G.GetOldBright = nil
	for i,v in pairs(workspace:GetDescendants()) do
		RemoveLagTo(v)
	end

	if _G.Connect then
		for i, v in pairs(_G.Connect) do
			if v.Connected then
				v:Disconnect()
			end
		end
	_G.Connect = nil
	end

	if _G.Hookmetamethods then
		for i, v in pairs(_G.Hookmetamethods) do
			if typeof(v) == "function" then
				hookmetamethod(game, "__namecall", v)
			end
		end
	_G.Hookmetamethods = nil
	end

	if _G.Hookfunction then
	    for _, v in ipairs(_G.Hookfunction) do
	        if v.target and v.original then
	            if typeof(restorefunction) == "function" then
	                restorefunction(v.target)
	            elseif typeof(hookfunction) == "function" then
	                hookfunction(v.target, v.original)
	            end
	        end
	    end
	_G.Hookfunction = nil
	end

	if Animations then
		Animations = nil
	end
	SetSprintDefault()
end)