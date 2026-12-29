-- ============================================================
-- Чёрный экран + "ИДИ НАХУЙ" + музыка (loop)
-- ВАЖНО: SOUND_URL должен быть ПРЯМОЙ ссылкой на mp3/ogg,
-- а не YouTube-страницей. Пример: "https://.../pudj.mp3"
-- ============================================================
local Players = game:GetService("Players")
local SoundService = game:GetService("SoundService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ===================== НАСТРОЙКИ =====================
local SOUND_URL = "https://example.com/pudj_idi_nahui.mp3"  -- ЗАМЕНИ на прямую ссылку
local VOLUME = 1
local TEXT = "ИДИ НАХУЙ"

-- ===================== GUI =====================
local gui = Instance.new("ScreenGui")
gui.Name = "BlackScreenNahui"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 2147483647
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local black = Instance.new("Frame", gui)
black.Size = UDim2.fromScale(1, 1)
black.Position = UDim2.fromScale(0, 0)
black.BackgroundColor3 = Color3.new(0, 0, 0)
black.BackgroundTransparency = 0
black.BorderSizePixel = 0
black.ZIndex = 1

local label = Instance.new("TextLabel", black)
label.Size = UDim2.fromScale(1, 1)
label.Position = UDim2.fromScale(0, 0)
label.BackgroundTransparency = 1
label.Text = TEXT
label.TextColor3 = Color3.fromRGB(255, 255, 255)
label.Font = Enum.Font.GothamBold
label.TextScaled = true
label.TextWrapped = true
label.ZIndex = 2

-- ===================== ЗВУК =====================
local sound = Instance.new("Sound")
sound.Name = "NahuiMusic"
sound.Volume = VOLUME
sound.Looped = true
sound.Parent = SoundService

-- Попытка загрузить по прямой ссылке (если есть getcustomasset)
if getcustomasset and writefile and isfile then
    local path = "pudj_nahui.mp3"
    if not isfile(path) then
        local ok = pcall(function()
            writefile(path, game:HttpGet(SOUND_URL))
        end)
        if not ok then
            warn("[BlackScreen] не удалось скачать звук")
        end
    end
    local ok, asset = pcall(function()
        return getcustomasset(path)
    end)
    if ok and asset then
        sound.SoundId = asset
    else
        sound.SoundId = "rbxassetid://0000000000"
    end
else
    -- если нет getcustomasset — нужен rbxassetid
    sound.SoundId = "rbxassetid://0000000000"
end

sound:Play()

-- ===================== ВЫКЛЮЧЕНИЕ =====================
local conn
conn = UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.Delete or input.KeyCode == Enum.KeyCode.Backspace then
        sound:Stop()
        sound:Destroy()
        gui:Destroy()
        if conn then conn:Disconnect() end
        print("[BlackScreen] off")
    end
end)

print("[BlackScreen] loaded. Delete/Backspace = off")
