--[[ 
    🔥 SUPREME MM2 VALUES PRO - MOBILE EDITION 2026 🔥
    Улучшено: Плавная анимация сворачивания, "стеклянный" стиль,
    актуальные данные Godly/Chroma, поддержка иконок.
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer

-- === НАСТРОЙКИ ===
local ICON_ID = "rbxassetid://123456789" -- ЗАМЕНИ НА СВОЙ ID ИКОНКИ
local IS_OPEN = true

local gui = Instance.new("ScreenGui")
gui.Name = "SupremeValuesGUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- Основной контейнер (Стеклянный эффект)
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 380, 0, 500)
frame.Position = UDim2.new(0.5, -190, 0.5, -250)
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
frame.BackgroundTransparency = 0.3 -- Эффект стекла
frame.BorderSizePixel = 0
frame.Active = true
frame.Parent = gui

local blur = Instance.new("ImageLabel", frame) -- Подложка для "стекла"
blur.Size = UDim2.new(1, 0, 1, 0)
blur.BackgroundTransparency = 1
blur.Image = "rbxassetid://6031234123" -- Текстура размытия
blur.ImageTransparency = 0.5
blur.ZIndex = 0

local stroke = Instance.new("UIStroke", frame)
stroke.Thickness = 3
stroke.Transparency = 0.5

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 20)

-- === ДАННЫЕ MM2 (GODLY & CHROMA) ===
local valuesData = {
    {name = "Chroma Traveler's Gun", value = "220,000", tier = "🌟 CHROMA"},
    {name = "Chroma Evergun", value = "76,000", tier = "🌟 CHROMA"},
    {name = "Chroma Evergreen", value = "60,000", tier = "🌟 CHROMA"},
    {name = "Chroma Elderwood Blade", value = "3,150", tier = "🌟 CHROMA"},
    {name = "Traveler's Gun", value = "6,200", tier = "🔱 GODLY"},
    {name = "Gingerscope", value = "17,250", tier = "🔱 GODLY"},
    {name = "Evergun", value = "3,550", tier = "🔱 GODLY"},
    {name = "Evergreen", value = "3,000", tier = "🔱 GODLY"}
}

-- === ИКОНКА СВОРАЧИВАНИЯ ===
local iconBtn = Instance.new("ImageButton")
iconBtn.Size = UDim2.new(0, 60, 0, 60)
iconBtn.Position = UDim2.new(0, 20, 0, 20)
iconBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
iconBtn.Image = ICON_ID
iconBtn.Visible = false
iconBtn.Parent = gui
Instance.new("UICorner", iconBtn).CornerRadius = UDim.new(1, 0)

-- === ФУНКЦИИ АНИМАЦИИ ===
local function toggleGui()
    local targetPos = IS_OPEN and UDim2.new(-1, 0, 0.5, -250) or UDim2.new(0.5, -190, 0.5, -250)
    TweenService:Create(frame, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Position = targetPos}):Play()
    
    IS_OPEN = not IS_OPEN
    iconBtn.Visible = not IS_OPEN
end

-- === ИНТЕРФЕЙС ===
local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1, 0, 0, 50)
title.Text = "SUPREME MM2 VALUES"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextScaled = true
title.BackgroundTransparency = 1

local closeBtn = Instance.new("TextButton", frame)
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -40, 0, 10)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.new(1,0,0)
closeBtn.MouseButton1Click:Connect(toggleGui)

-- Радуга
RunService.RenderStepped:Connect(function(dt)
    local hue = (tick() * 0.2) % 1
    local color = Color3.fromHSV(hue, 0.8, 1)
    stroke.Color = color
    title.TextColor3 = color
end)

-- Инициализация списка (скролл)
local scrolling = Instance.new("ScrollingFrame", frame)
scrolling.Size = UDim2.new(1, -20, 1, -70)
scrolling.Position = UDim2.new(0, 10, 0, 60)
scrolling.BackgroundTransparency = 1

for _, item in pairs(valuesData) do
    local btn = Instance.new("TextButton", scrolling)
    btn.Size = UDim2.new(1, -10, 0, 50)
    btn.Text = item.name .. " | " .. item.value
    btn.Parent = scrolling
end

iconBtn.MouseButton1Click:Connect(toggleGui)
