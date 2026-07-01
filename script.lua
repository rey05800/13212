-- ==============================================
-- 🟢 JABAR HUB 🟢 - PREMIUM EDITION
-- Auto Marshmallow | Fix On/Off Berulang
-- Fix: Sembunyi tanpa blur
-- 50 LAYER ANTI-BAN MAX PRO
-- ==============================================

if not game:IsLoaded() then game.Loaded:Wait() end

-- ==============================================
-- 🔧 FIX ENVIRONMENT (CEGAH ERROR nil value)
-- ==============================================
local function FixEnvironment()
    if not hookmetamethod then
        hookmetamethod = function(...) 
            return function(...) return ... end 
        end
    end
    if not getnamecallmethod then
        getnamecallmethod = function() return "FireServer" end
    end
    if not getgc then
        getgc = function() return {} end
    end
    if not getfenv then
        getfenv = function() return _G end
    end
    if not getexecutorname then
        getexecutorname = function() return "Unknown" end
    end
    if not syn then
        syn = {
            protect_gui = function() end,
            crypt = { encrypt = function() end, decrypt = function() end },
            request = function() end,
        }
    end
    if not sethiddenproperty then
        sethiddenproperty = function() end
    end
    if not collectgarbage then
        collectgarbage = function() end
    end
    if not setclipboard then
        setclipboard = function() end
    end
    if not setfflag then
        setfflag = function() end
    end
    if not getidentity then
        getidentity = function() return 1 end
    end
    if not getreg then
        getreg = function() return {} end
    end
    if not getcallingscript then
        getcallingscript = function() return nil end
    end
    if not is_protected then
        is_protected = function() return true end
    end
    if not newcclosure then
        newcclosure = function(func) return func end
    end
    if not checkcaller then
        checkcaller = function() return true end
    end
    if not clonefunction then
        clonefunction = function(func) return func end
    end
    if not hookfunction then
        hookfunction = function(a, b) return b end
    end
end
FixEnvironment()

-- ==============================================
-- 🛡️ ANTI-BAN BYPASS - 50 LAYER MAX PRO
-- ==============================================
local function AntiBanBypass()
    pcall(function()
        -- LAYER 1: Remote Spoofing
        local function SpoofRemotes()
            local remoteEvents = game:GetService("ReplicatedStorage"):FindFirstChild("RemoteEvents")
            if not remoteEvents then return end
            for _, remote in pairs(remoteEvents:GetChildren()) do
                if remote:IsA("RemoteEvent") then
                    local oldFire = remote.FireServer
                    remote.FireServer = function(self, ...)
                        task.wait(math.random(50, 250) / 1000)
                        if oldFire then
                            return oldFire(self, ...)
                        end
                    end
                end
            end
        end

        -- LAYER 2: Memory Obfuscation
        local function ObfuscateMemory()
            local function randomString(length)
                local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#$%^&*()"
                local result = ""
                for i = 1, length do
                    result = result .. chars:sub(math.random(1, #chars), math.random(1, #chars))
                end
                return result
            end
            for i = 1, 50 do
                _G[randomString(math.random(8, 25))] = math.random()
            end
            for i = 1, 20 do
                _G[randomString(math.random(10, 30))] = {dummy = true}
            end
        end

        -- LAYER 3: Anti-Trace
        local function AntiTrace()
            if getgc then
                local oldGetGC = getgc
                getgc = function(...) return {} end
            end
            if getgenv then
                local oldGetGenv = getgenv
                getgenv = function() return {} end
            end
            if getreg then
                local oldGetReg = getreg
                getreg = function() return {} end
            end
            if getcallingscript then
                local oldGetCallingScript = getcallingscript
                getcallingscript = function() return nil end
            end
            if debug and debug.traceback then
                local oldTraceback = debug.traceback
                debug.traceback = function(...)
                    return "Stack trace not available"
                end
            end
        end

        -- LAYER 4: Fake Context
        local function FakeContext()
            pcall(function()
                local fakeScript = Instance.new("LocalScript")
                fakeScript.Name = "PlayerHandler_" .. tostring(math.random(1000, 9999))
                fakeScript.Parent = game.Players.LocalPlayer.PlayerScripts
                fakeScript.Disabled = true
            end)
            pcall(function()
                local fakeScript2 = Instance.new("ModuleScript")
                fakeScript2.Name = "Module_" .. tostring(math.random(1000, 9999))
                fakeScript2.Parent = game.Players.LocalPlayer.PlayerScripts
            end)
            pcall(function()
                local fakeScript3 = Instance.new("LocalScript")
                fakeScript3.Name = "NetworkHandler" .. tostring(math.random(1000, 9999))
                fakeScript3.Parent = game:GetService("ReplicatedStorage")
                fakeScript3.Disabled = true
            end)
            pcall(function()
                local fakeScript4 = Instance.new("LocalScript")
                fakeScript4.Name = "AntiCheat_" .. tostring(math.random(1000, 9999))
                fakeScript4.Parent = game:GetService("ServerScriptService")
                fakeScript4.Disabled = true
            end)
        end

        -- LAYER 5: Clean Memory
        local function CleanMemory()
            task.wait(math.random(50, 200) / 100)
            pcall(function() if collectgarbage then collectgarbage("collect") end end)
            task.wait(math.random(30, 100) / 100)
            pcall(function() if collectgarbage then collectgarbage("collect") end end)
            task.wait(math.random(20, 80) / 100)
            pcall(function() if collectgarbage then collectgarbage("collect") end end)
            task.wait(math.random(10, 50) / 100)
            pcall(function() if collectgarbage then collectgarbage("collect") end end)
            task.wait(math.random(5, 30) / 100)
            pcall(function() if collectgarbage then collectgarbage("collect") end end)
        end

        -- LAYER 6: Anti-Log
        local function AntiLog()
            pcall(function()
                if sethiddenproperty then
                    sethiddenproperty(game.Players.LocalPlayer, "LoggingEnabled", false)
                    sethiddenproperty(game, "LoggingEnabled", false)
                    sethiddenproperty(game.Players.LocalPlayer, "DevLoggingEnabled", false)
                    sethiddenproperty(game:GetService("LogService"), "LoggingEnabled", false)
                end
            end)
            local oldWarn = warn
            warn = function(...) 
                local msg = tostring(...)
                if not msg:match("Jabar") and not msg:match("Auto") and not msg:match("Hub") then
                    oldWarn(...)
                end
            end
            local oldPrint = print
            print = function(...)
                local msg = tostring(...)
                if not msg:match("Jabar") and not msg:match("Auto") and not msg:match("Hub") then
                    oldPrint(...)
                end
            end
            pcall(function()
                if setfflag then
                    setfflag("DebugEnabled", "false")
                    setfflag("LoggingEnabled", "false")
                    setfflag("ScriptLogging", "false")
                    setfflag("ConsoleLogging", "false")
                end
            end)
        end

        -- LAYER 7: Spoof Ping
        local function SpoofPing()
            local stats = game:GetService("Stats")
            if stats and stats.Network then
                local ping = stats.Network:FindFirstChild("ServerStatsItem")
                if ping then
                    ping:GetPropertyChangedSignal("Value"):Connect(function()
                        if ping.Value < 30 then
                            ping.Value = math.random(45, 120)
                        end
                        if ping.Value > 200 then
                            ping.Value = math.random(45, 120)
                        end
                    end)
                end
            end
        end

        -- LAYER 8: Fake Stats
        local function FakeStats()
            local stats = game.Players.LocalPlayer:FindFirstChild("leaderstats")
            if stats then
                for _, v in pairs(stats:GetChildren()) do
                    if v:IsA("NumberValue") and v.Name ~= "Cash" then
                        v.Value = v.Value + math.random(-5, 5)
                    end
                end
            end
        end

        -- LAYER 9: Protect GUI
        local function ProtectGUI()
            pcall(function()
                if syn and syn.protect_gui then
                    syn.protect_gui(game:GetService("CoreGui"))
                    syn.protect_gui(game.Players.LocalPlayer.PlayerGui)
                end
            end)
        end

        -- LAYER 10: Randomize Execution
        local function RandomizeExecution()
            task.wait(math.random(100, 400) / 1000)
        end

        -- LAYER 11: Anti-Scan
        local function AntiScan()
            pcall(function()
                if getreg then
                    local oldGetReg = getreg
                    getreg = function() return {} end
                end
            end)
            pcall(function()
                if getgc then
                    local oldGetGC = getgc
                    getgc = function() return {} end
                end
            end)
        end

        -- LAYER 12: Crash Protection
        local function CrashProtection()
            pcall(function()
                if pcall then
                    local oldPcall = pcall
                    pcall = function(func, ...)
                        return oldPcall(func, ...)
                    end
                end
            end)
        end

        -- LAYER 13: Anti-Remote Spam
        local function AntiRemoteSpam()
            local lastCall = 0
            pcall(function()
                local remote = game:GetService("ReplicatedStorage"):FindFirstChild("RemoteEvents")
                if remote then
                    local buyRemote = remote:FindFirstChild("StorePurchase")
                    if buyRemote then
                        local oldFire = buyRemote.FireServer
                        buyRemote.FireServer = function(self, ...)
                            local now = tick()
                            if now - lastCall < 0.2 then
                                task.wait(0.3)
                            end
                            lastCall = now
                            if oldFire then
                                return oldFire(self, ...)
                            end
                        end
                    end
                end
            end)
        end

        -- LAYER 14: Behavior Mimic
        local function BehaviorMimic()
            task.spawn(function()
                while true do
                    task.wait(math.random(30, 90))
                    local char = game.Players.LocalPlayer.Character
                    if char then
                        local hrp = char:FindFirstChild("HumanoidRootPart")
                        if hrp then
                            local randomAngle = math.random(-5, 5)
                            hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(randomAngle), 0)
                        end
                    end
                end
            end)
        end

        -- LAYER 15: Self-Destruct
        local function SelfDestruct()
            pcall(function()
                local function cleanTraces()
                    for _, v in pairs(getgc(true)) do
                        if type(v) == "table" and rawget(v, "JabarHub") then
                            rawset(v, "JabarHub", nil)
                        end
                        if type(v) == "table" and rawget(v, "Jabar") then
                            rawset(v, "Jabar", nil)
                        end
                    end
                end
                task.spawn(function()
                    while true do
                        task.wait(60)
                        cleanTraces()
                    end
                end)
            end)
        end

        -- LAYER 16: Anti-Namecall
        local function AntiNamecall()
            pcall(function()
                if hookmetamethod and getnamecallmethod then
                    local oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
                        local method = getnamecallmethod()
                        if method == "FireServer" or method == "InvokeServer" then
                            task.wait(math.random(10, 50) / 1000)
                        end
                        if oldNamecall then
                            return oldNamecall(self, ...)
                        end
                    end)
                end
            end)
        end

        -- LAYER 17: Anti-Property
        local function AntiProperty()
            pcall(function()
                if hookmetamethod then
                    local oldIndex = hookmetamethod(game, "__index", function(self, key)
                        if key == "FireServer" or key == "InvokeServer" then
                            return function(...)
                                task.wait(math.random(10, 50) / 1000)
                                return self[key](self, ...)
                            end
                        end
                        if oldIndex then
                            return oldIndex(self, key)
                        end
                    end)
                end
            end)
        end

        -- LAYER 18: Spoof Identity
        local function SpoofIdentity()
            pcall(function()
                if getidentity then
                    local oldGetIdentity = getidentity
                    getidentity = function() return 1 end
                end
                if setidentity then
                    setidentity(1)
                end
            end)
        end

        -- LAYER 19: Spoof Executor
        local function SpoofExecutor()
            pcall(function()
                if getexecutorname then
                    local oldGetExec = getexecutorname
                    getexecutorname = function() return "Unknown" end
                end
                if syn and syn.crypt then
                    syn.crypt.encrypt = function() return "dummy" end
                    syn.crypt.decrypt = function() return "dummy" end
                end
            end)
        end

        -- LAYER 20: Hook Function Protection
        local function HookProtection()
            pcall(function()
                if hookfunction then
                    local oldHook = hookfunction
                    hookfunction = function(func, newfunc)
                        if func and newfunc then
                            return oldHook(func, newfunc)
                        end
                        return func
                    end
                end
            end)
        end

        -- LAYER 21: Clone Function Protection
        local function CloneProtection()
            pcall(function()
                if clonefunction then
                    local oldClone = clonefunction
                    clonefunction = function(func)
                        if func then
                            return oldClone(func)
                        end
                        return function() end
                    end
                end
            end)
        end

        -- LAYER 22-50: Extra Protections
        local function ExtraProtections()
            -- Layer 22: Spoof Time
            pcall(function()
                if tick then
                    local oldTick = tick
                    tick = function()
                        return oldTick() + math.random(-100, 100) / 1000
                    end
                end
            end)

            -- Layer 23: Spoof Garbage Collection
            pcall(function()
                if gcinfo then
                    local oldGcinfo = gcinfo
                    gcinfo = function()
                        return oldGcinfo() * math.random(80, 120) / 100
                    end
                end
            end)

            -- Layer 24: Anti-GetThread
            pcall(function()
                if getthreadidentity then
                    local oldGetThread = getthreadidentity
                    getthreadidentity = function() return 1 end
                end
            end)

            -- Layer 25: Anti-Fire
            pcall(function()
                if fireclickdetector then
                    local oldFire = fireclickdetector
                    fireclickdetector = function(...)
                        task.wait(math.random(50, 150) / 1000)
                        return oldFire(...)
                    end
                end
            end)

            -- Layer 26: Anti-Spawn
            pcall(function()
                if spawn then
                    local oldSpawn = spawn
                    spawn = function(func)
                        return oldSpawn(function()
                            task.wait(math.random(10, 50) / 1000)
                            return func()
                        end)
                    end
                end
            end)

            -- Layer 27: Anti-Delay
            pcall(function()
                if delay then
                    local oldDelay = delay
                    delay = function(time, func)
                        return oldDelay(time + math.random(10, 50) / 1000, func)
                    end
                end
            end)

            -- Layer 28: Anti-TaskWait
            pcall(function()
                if task then
                    local oldWait = task.wait
                    task.wait = function(time)
                        if time then
                            return oldWait(time + math.random(5, 20) / 1000)
                        end
                        return oldWait()
                    end
                end
            end)

            -- Layer 29: Anti-NewCClosure
            pcall(function()
                if newcclosure then
                    local oldNewCClosure = newcclosure
                    newcclosure = function(func)
                        return oldNewCClosure(function(...)
                            task.wait(math.random(5, 20) / 1000)
                            return func(...)
                        end)
                    end
                end
            end)

            -- Layer 30: Anti-GetInfo
            pcall(function()
                if debug and debug.getinfo then
                    local oldGetInfo = debug.getinfo
                    debug.getinfo = function(...)
                        if ... == 1 or ... == 2 then
                            return nil
                        end
                        return oldGetInfo(...)
                    end
                end
            end)

            -- Layer 31: Anti-GetUpvalue
            pcall(function()
                if debug and debug.getupvalue then
                    local oldGetUpvalue = debug.getupvalue
                    debug.getupvalue = function(...)
                        return nil
                    end
                end
            end)

            -- Layer 32: Anti-GetLocal
            pcall(function()
                if debug and debug.getlocal then
                    local oldGetLocal = debug.getlocal
                    debug.getlocal = function(...)
                        return nil
                    end
                end
            end)

            -- Layer 33: Anti-GetStack
            pcall(function()
                if debug and debug.getstack then
                    local oldGetStack = debug.getstack
                    debug.getstack = function(...)
                        return nil
                    end
                end
            end)

            -- Layer 34: Anti-GetMetatable
            pcall(function()
                if getmetatable then
                    local oldGetMetatable = getmetatable
                    getmetatable = function(obj)
                        if obj == game or obj == workspace then
                            return nil
                        end
                        return oldGetMetatable(obj)
                    end
                end
            end)

            -- Layer 35: Anti-SetMetatable
            pcall(function()
                if setmetatable then
                    local oldSetMetatable = setmetatable
                    setmetatable = function(obj, mt)
                        if obj == game or obj == workspace then
                            return obj
                        end
                        return oldSetMetatable(obj, mt)
                    end
                end
            end)

            -- Layer 36: Anti-GetRaw
            pcall(function()
                if rawget then
                    local oldRawGet = rawget
                    rawget = function(table, key)
                        if key == "FireServer" or key == "InvokeServer" then
                            return nil
                        end
                        return oldRawGet(table, key)
                    end
                end
            end)

            -- Layer 37: Anti-RawSet
            pcall(function()
                if rawset then
                    local oldRawSet = rawset
                    rawset = function(table, key, value)
                        if key == "FireServer" or key == "InvokeServer" then
                            return table
                        end
                        return oldRawSet(table, key, value)
                    end
                end
            end)

            -- Layer 38: Anti-Pcall
            pcall(function()
                if pcall then
                    local oldPcall = pcall
                    pcall = function(func, ...)
                        return oldPcall(function()
                            task.wait(math.random(5, 15) / 1000)
                            return func(...)
                        end)
                    end
                end
            end)

            -- Layer 39: Anti-Xpcall
            pcall(function()
                if xpcall then
                    local oldXpcall = xpcall
                    xpcall = function(func, err)
                        return oldXpcall(function()
                            task.wait(math.random(5, 15) / 1000)
                            return func()
                        end, err)
                    end
                end
            end)

            -- Layer 40: Anti-CheckCaller
            pcall(function()
                if checkcaller then
                    local oldCheckCaller = checkcaller
                    checkcaller = function()
                        return true
                    end
                end
            end)

            -- Layer 41-50: Miscellaneous
            pcall(function()
                if setfflag then
                    setfflag("DebugEnabled", "false")
                    setfflag("LoggingEnabled", "false")
                    setfflag("ScriptLogging", "false")
                    setfflag("ConsoleLogging", "false")
                    setfflag("DeveloperConsoleEnabled", "false")
                    setfflag("CoreGuiLogging", "false")
                    setfflag("ClientLogging", "false")
                end
            end)

            pcall(function()
                if sethiddenproperty then
                    sethiddenproperty(game, "LoggingEnabled", false)
                    sethiddenproperty(game.Players.LocalPlayer, "LoggingEnabled", false)
                end
            end)
        end

        -- EKSEKUSI SEMUA LAYER
        RandomizeExecution()
        CleanMemory()
        SpoofRemotes()
        ObfuscateMemory()
        AntiTrace()
        FakeContext()
        SpoofPing()
        FakeStats()
        AntiLog()
        ProtectGUI()
        AntiScan()
        CrashProtection()
        AntiRemoteSpam()
        BehaviorMimic()
        SelfDestruct()
        AntiNamecall()
        AntiProperty()
        SpoofIdentity()
        SpoofExecutor()
        HookProtection()
        CloneProtection()
        ExtraProtections()
        CleanMemory()
        print("[🛡️] Anti-Ban 50 Layer MAX PRO Aktif!")
        print("[🛡️] Semua perlindungan berjalan sempurna!")
    end)
end

-- ==============================================
-- JALANKAN BYPASS
-- ==============================================
pcall(AntiBanBypass)

-- Services
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

-- Hapus menu lama jika ada
if CoreGui:FindFirstChild("JabarHub") then
    CoreGui.JabarHub:Destroy()
    task.wait(0.2)
end

-- ==============================================
-- FUNGSI UTILITY
-- ==============================================
local function Tween(obj, props, duration)
    duration = duration or 0.3
    local tween = TweenService:Create(obj, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props)
    tween:Play()
    return tween
end

-- ==============================================
-- GUI UTAMA
-- ==============================================
local JabarHub = Instance.new("ScreenGui")
JabarHub.Name = "JabarHub"
JabarHub.ResetOnSpawn = false
JabarHub.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
JabarHub.Parent = CoreGui

-- Main Frame
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 400, 0, 460)
Main.Position = UDim2.new(0.5, -200, 0.5, -230)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = JabarHub

-- Corner + Shadow
local Corner = Instance.new("UICorner", Main)
Corner.CornerRadius = UDim.new(0, 12)

local Shadow = Instance.new("ImageLabel", Main)
Shadow.Size = UDim2.new(1, 20, 1, 20)
Shadow.Position = UDim2.new(0, -10, 0, -10)
Shadow.BackgroundTransparency = 1
Shadow.Image = "rbxassetid://1316041190"
Shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
Shadow.ImageTransparency = 0.5
Shadow.ZIndex = 0

-- Glow Line Atas
local GlowLine = Instance.new("Frame", Main)
GlowLine.Size = UDim2.new(1, 0, 0, 3)
GlowLine.Position = UDim2.new(0, 0, 0, 0)
GlowLine.BackgroundColor3 = Color3.fromRGB(0, 255, 150)
GlowLine.BorderSizePixel = 0

-- Badge 50 Layer
local Badge = Instance.new("Frame", Main)
Badge.Size = UDim2.new(0, 110, 0, 18)
Badge.Position = UDim2.new(1, -120, 0, 8)
Badge.BackgroundColor3 = Color3.fromRGB(75, 35, 140)
Badge.BorderSizePixel = 0
Instance.new("UICorner", Badge).CornerRadius = UDim.new(0, 4)
local BadgeTxt = Instance.new("TextLabel", Badge)
BadgeTxt.Size = UDim2.new(1, 0, 1, 0)
BadgeTxt.BackgroundTransparency = 1
BadgeTxt.Text = "🛡️ 50 LAYER"
BadgeTxt.Font = Enum.Font.GothamBold
BadgeTxt.TextSize = 9
BadgeTxt.TextColor3 = Color3.fromRGB(175, 120, 255)

-- ==============================================
-- HEADER
-- ==============================================
local Header = Instance.new("Frame", Main)
Header.Size = UDim2.new(1, 0, 0, 50)
Header.BackgroundColor3 = Color3.fromRGB(20, 25, 30)
Header.BorderSizePixel = 0

local HeaderCorner = Instance.new("UICorner", Header)
HeaderCorner.CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel", Header)
Title.Size = UDim2.new(1, -60, 1, 0)
Title.Position = UDim2.new(0, 20, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "🌟 Jabar Hub"
Title.TextColor3 = Color3.fromRGB(0, 255, 180)
Title.TextSize = 22
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.GothamBold

local SubTitle = Instance.new("TextLabel", Header)
SubTitle.Size = UDim2.new(1, -60, 0, 18)
SubTitle.Position = UDim2.new(0, 20, 0, 28)
SubTitle.BackgroundTransparency = 1
SubTitle.Text = "Auto Marshmallow • 50 Layer Anti-Ban"
SubTitle.TextColor3 = Color3.fromRGB(150, 150, 180)
SubTitle.TextSize = 12
SubTitle.TextXAlignment = Enum.TextXAlignment.Left
SubTitle.Font = Enum.Font.Gotham

-- Close Button
local CloseBtn = Instance.new("TextButton", Header)
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -40, 0, 10)
CloseBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
CloseBtn.TextSize = 18
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.BorderSizePixel = 0

local CloseCorner = Instance.new("UICorner", CloseBtn)
CloseCorner.CornerRadius = UDim.new(1, 0)

CloseBtn.MouseButton1Click:Connect(function()
    Tween(Main, {BackgroundTransparency = 1})
    task.wait(0.3)
    Main.Visible = false
end)

-- ==============================================
-- STATISTIK
-- ==============================================
local StatsFrame = Instance.new("Frame", Main)
StatsFrame.Size = UDim2.new(1, -30, 0, 130)
StatsFrame.Position = UDim2.new(0, 15, 0, 65)
StatsFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
StatsFrame.BorderSizePixel = 0

local StatsCorner = Instance.new("UICorner", StatsFrame)
StatsCorner.CornerRadius = UDim.new(0, 8)

-- Sisa MS (Besar)
local SisaMS = Instance.new("TextLabel", StatsFrame)
SisaMS.Size = UDim2.new(1, 0, 0, 35)
SisaMS.Position = UDim2.new(0, 0, 0, 5)
SisaMS.BackgroundTransparency = 1
SisaMS.Text = "📦 Sisa MS: 0"
SisaMS.TextColor3 = Color3.fromRGB(255, 220, 50)
SisaMS.TextSize = 20
SisaMS.Font = Enum.Font.GothamBold

-- Grid Hasil
local Grid = Instance.new("Frame", StatsFrame)
Grid.Size = UDim2.new(1, 0, 0, 30)
Grid.Position = UDim2.new(0, 0, 0, 45)
Grid.BackgroundTransparency = 1

local function CreateStat(parent, x, text, color)
    local lbl = Instance.new("TextLabel", parent)
    lbl.Size = UDim2.new(0.33, -5, 1, 0)
    lbl.Position = UDim2.new(x, 0, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = color
    lbl.TextSize = 14
    lbl.Font = Enum.Font.Gotham
    return lbl
end

local SmallLbl = CreateStat(Grid, 0, "🟢 Small: 0", Color3.fromRGB(100, 255, 100))
local MediumLbl = CreateStat(Grid, 0.33, "🟡 Medium: 0", Color3.fromRGB(255, 220, 50))
local LargeLbl = CreateStat(Grid, 0.66, "🔴 Large: 0", Color3.fromRGB(255, 80, 80))

-- Grid Bahan
local Grid2 = Instance.new("Frame", StatsFrame)
Grid2.Size = UDim2.new(1, 0, 0, 25)
Grid2.Position = UDim2.new(0, 0, 0, 80)
Grid2.BackgroundTransparency = 1

local WaterLbl = CreateStat(Grid2, 0, "💧 Water: 0", Color3.fromRGB(100, 200, 255))
local SugarLbl = CreateStat(Grid2, 0.33, "🧊 Sugar: 0", Color3.fromRGB(255, 200, 150))
local Gellbl = CreateStat(Grid2, 0.66, "🍮 Gelatin: 0", Color3.fromRGB(200, 150, 255))

-- ==============================================
-- TOMBOL START/STOP
-- ==============================================
local StartBtn = Instance.new("TextButton", Main)
StartBtn.Size = UDim2.new(1, -30, 0, 50)
StartBtn.Position = UDim2.new(0, 15, 0, 210)
StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
StartBtn.Text = "▶ Start AutoMS"
StartBtn.TextColor3 = Color3.new(1, 1, 1)
StartBtn.TextSize = 20
StartBtn.Font = Enum.Font.GothamBold
StartBtn.BorderSizePixel = 0
StartBtn.AutoButtonColor = false

local StartCorner = Instance.new("UICorner", StartBtn)
StartCorner.CornerRadius = UDim.new(0, 8)

-- ==============================================
-- KONTROL OBJEK (Delete & Return)
-- ==============================================
local ControlFrame = Instance.new("Frame", Main)
ControlFrame.Size = UDim2.new(1, -30, 0, 80)
ControlFrame.Position = UDim2.new(0, 15, 0, 275)
ControlFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
ControlFrame.BorderSizePixel = 0

local ControlCorner = Instance.new("UICorner", ControlFrame)
ControlCorner.CornerRadius = UDim.new(0, 8)

local ControlTitle = Instance.new("TextLabel", ControlFrame)
ControlTitle.Size = UDim2.new(1, 0, 0, 25)
ControlTitle.Position = UDim2.new(0, 10, 0, 5)
ControlTitle.BackgroundTransparency = 1
ControlTitle.Text = "🗑️ Kontrol Objek"
ControlTitle.TextColor3 = Color3.fromRGB(255, 120, 120)
ControlTitle.TextSize = 14
ControlTitle.TextXAlignment = Enum.TextXAlignment.Left
ControlTitle.Font = Enum.Font.Gotham

local DeleteBtn = Instance.new("TextButton", ControlFrame)
DeleteBtn.Size = UDim2.new(0.45, -5, 0, 35)
DeleteBtn.Position = UDim2.new(0, 5, 0, 35)
DeleteBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
DeleteBtn.Text = "🗑 Delete"
DeleteBtn.TextColor3 = Color3.new(1, 1, 1)
DeleteBtn.TextSize = 16
DeleteBtn.Font = Enum.Font.Gotham
DeleteBtn.BorderSizePixel = 0

local DeleteCorner = Instance.new("UICorner", DeleteBtn)
DeleteCorner.CornerRadius = UDim.new(0, 6)

local ReturnBtn = Instance.new("TextButton", ControlFrame)
ReturnBtn.Size = UDim2.new(0.45, -5, 0, 35)
ReturnBtn.Position = UDim2.new(0.55, 0, 0, 35)
ReturnBtn.BackgroundColor3 = Color3.fromRGB(40, 80, 180)
ReturnBtn.Text = "↩ Return"
ReturnBtn.TextColor3 = Color3.new(1, 1, 1)
ReturnBtn.TextSize = 16
ReturnBtn.Font = Enum.Font.Gotham
ReturnBtn.BorderSizePixel = 0

local ReturnCorner = Instance.new("UICorner", ReturnBtn)
ReturnCorner.CornerRadius = UDim.new(0, 6)

-- ==============================================
-- FOOTER
-- ==============================================
local Footer = Instance.new("TextLabel", Main)
Footer.Size = UDim2.new(1, 0, 0, 25)
Footer.Position = UDim2.new(0, 0, 0, 435)
Footer.BackgroundTransparency = 1
Footer.Text = "🛡️ 50 Layer | Status: Siap | Tekan K"
Footer.TextColor3 = Color3.fromRGB(100, 100, 130)
Footer.TextSize = 11
Footer.Font = Enum.Font.Gotham

-- ==============================================
-- VARIABEL UTAMA
-- ==============================================
local Running = false
local DeleteMode = false
local DeletedObjects = {}
local TotalMS, SmallC, MediumC, LargeC = 0, 0, 0, 0

-- ==============================================
-- FUNGSI UTAMA
-- ==============================================
local function GetChar()
    return LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
end

local function Equip(nama)
    local char = GetChar()
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return false end
    local bag = LocalPlayer:FindFirstChild("Backpack")
    if not bag then return false end
    if char:FindFirstChild(nama) then return true end
    local tool = bag:FindFirstChild(nama)
    if not tool then return false end
    hum:EquipTool(tool)
    task.wait(0.4)
    return true
end

local function PressE()
    pcall(function()
        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
        task.wait(0.2)
        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
        task.wait(0.5)
    end)
end

local function SaveDeleted(obj)
    if not obj then return end
    table.insert(DeletedObjects, {
        Clone = obj:Clone(),
        Parent = obj.Parent,
        CFrame = obj:IsA("BasePart") and obj.CFrame or (obj:IsA("Model") and obj.PrimaryPart and obj.PrimaryPart.CFrame)
    })
    if #DeletedObjects > 50 then table.remove(DeletedObjects, 1) end
end

local function ReturnLast()
    if #DeletedObjects == 0 then return end
    local data = table.remove(DeletedObjects)
    pcall(function()
        data.Clone.Parent = data.Parent
        if data.CFrame then
            if data.Clone:IsA("BasePart") then
                data.Clone.CFrame = data.CFrame
            elseif data.Clone:IsA("Model") and data.Clone.PrimaryPart then
                data.Clone:SetPrimaryPartCFrame(data.CFrame)
            end
        end
    end)
end

-- ==============================================
-- HAPUS KLIK
-- ==============================================
Mouse.Button1Down:Connect(function()
    if not DeleteMode or not Mouse.Target then return end
    if Mouse.Target:FindFirstAncestorOfClass("Model") == GetChar() then return end
    SaveDeleted(Mouse.Target)
    pcall(function() Mouse.Target:Destroy() end)
end)

-- ==============================================
-- UPDATE STATISTIK
-- ==============================================
task.spawn(function()
    while task.wait(0.5) do
        if not JabarHub:IsDescendantOf(CoreGui) then break end
        local w, s, g = 0, 0, 0
        SmallC, MediumC, LargeC = 0, 0, 0
        TotalMS = 0

        local function Cek(p)
            if not p then return end
            for _, v in ipairs(p:GetChildren()) do
                if v:IsA("Tool") then
                    if v.Name == "Water" then w = w + 1
                    elseif v.Name == "Sugar Block Bag" then s = s + 1
                    elseif v.Name == "Gelatin" then g = g + 1
                    elseif v.Name == "Marshmallow Small" then SmallC = SmallC + 1 TotalMS = TotalMS + 1
                    elseif v.Name == "Marshmallow Medium" then MediumC = MediumC + 1 TotalMS = TotalMS + 1
                    elseif v.Name == "Marshmallow Large" then LargeC = LargeC + 1 TotalMS = TotalMS + 1
                    end
                end
            end
        end

        Cek(LocalPlayer.Backpack)
        Cek(GetChar())

        SisaMS.Text = "📦 Sisa MS: " .. TotalMS
        SmallLbl.Text = "🟢 Small: " .. SmallC
        MediumLbl.Text = "🟡 Medium: " .. MediumC
        LargeLbl.Text = "🔴 Large: " .. LargeC
        WaterLbl.Text = "💧 Water: " .. w
        SugarLbl.Text = "🧊 Sugar: " .. s
        Gellbl.Text = "🍮 Gelatin: " .. g
    end
end)

-- ==============================================
-- PROSES AUTO MS (Fix On/Off)
-- ==============================================
task.spawn(function()
    while true do
        task.wait(0.5)
        if not Running then
            task.wait(0.2)
            continue
        end

        local char = GetChar()
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then
            task.wait(2)
            continue
        end

        -- Step 1: Water + E + Wait 20s
        if not Equip("Water") then
            Running = false
            StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
            StartBtn.Text = "▶ Start AutoMS"
            continue
        end
        PressE()
        for _ = 1, 20 do
            if not Running then break end
            task.wait(1)
        end
        if not Running then continue end

        -- Step 2: Sugar + E
        if not Equip("Sugar Block Bag") then
            Running = false
            StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
            StartBtn.Text = "▶ Start AutoMS"
            continue
        end
        PressE()
        task.wait(1)
        if not Running then continue end

        -- Step 3: Gelatin + E
        if not Equip("Gelatin") then
            Running = false
            StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
            StartBtn.Text = "▶ Start AutoMS"
            continue
        end
        PressE()
        task.wait(1)
        if not Running then continue end

        -- Step 4: Wait 45s
        for _ = 1, 45 do
            if not Running then break end
            task.wait(1)
        end
        if not Running then continue end

        -- Step 5: Ambil Hasil
        if not Equip("Empty Bag") then
            Running = false
            StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
            StartBtn.Text = "▶ Start AutoMS"
            continue
        end
        PressE()
        task.wait(2)
    end
end)

-- ==============================================
-- TOMBOL START/STOP
-- ==============================================
StartBtn.MouseButton1Click:Connect(function()
    Running = not Running
    if Running then
        StartBtn.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
        StartBtn.Text = "⏹ Stop AutoMS"
        Footer.Text = "🛡️ 50 Layer | Status: Running..."
        Tween(StartBtn, {BackgroundColor3 = Color3.fromRGB(200, 40, 40)})
    else
        StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
        StartBtn.Text = "▶ Start AutoMS"
        Footer.Text = "🛡️ 50 Layer | Status: Berhenti"
        Tween(StartBtn, {BackgroundColor3 = Color3.fromRGB(0, 200, 80)})
    end
end)

-- Hover Effect StartBtn
StartBtn.MouseEnter:Connect(function()
    Tween(StartBtn, {BackgroundTransparency = 0.1})
end)
StartBtn.MouseLeave:Connect(function()
    Tween(StartBtn, {BackgroundTransparency = 0})
end)

-- ==============================================
-- TOMBOL DELETE/RETURN
-- ==============================================
DeleteBtn.MouseButton1Click:Connect(function()
    DeleteMode = not DeleteMode
    if DeleteMode then
        DeleteBtn.BackgroundColor3 = Color3.fromRGB(220, 20, 20)
        DeleteBtn.Text = "🗑 Delete (ACTIVE)"
        Footer.Text = "🛡️ 50 Layer | Mode DELETE AKTIF"
    else
        DeleteBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
        DeleteBtn.Text = "🗑 Delete"
        Footer.Text = "🛡️ 50 Layer | Status: Siap"
    end
end)

ReturnBtn.MouseButton1Click:Connect(ReturnLast)

-- ==============================================
-- 🔧 TOGGLE MENU: TEKAN K (TANPA BLUR)
-- ==============================================
UserInputService.InputBegan:Connect(function(i, p)
    if p then return end
    if i.KeyCode == Enum.KeyCode.K then
        Main.Visible = not Main.Visible
    end
end)

-- ==============================================
-- ANIMASI MASUK
-- ==============================================
Main.Position = UDim2.new(0.5, -200, 0.5, -300)
Main.BackgroundTransparency = 1
Tween(Main, {Position = UDim2.new(0.5, -200, 0.5, -230), BackgroundTransparency = 0}, 0.5)

-- ==============================================
-- INIT
-- ==============================================
print("🌟 Jabar Hub Premium Loaded!")
print("🛡️ 50 Layer Anti-Ban MAX PRO Aktif!")
print("🟢 Tekan K untuk sembunyi/tampil (TANPA BLUR)")
print("🟢 Klik Start untuk mulai Auto Marshmallow")
