-- // Notification khi load
pcall(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "Script Loaded",
        Text = "Loading...",
        Duration = 5
    })
end)

-- // Nút mở menu (ImageButton)
local ScreenGui = Instance.new("ScreenGui")
local ImageButton = Instance.new("ImageButton")
local UICorner = Instance.new("UICorner")

ScreenGui.Name = "CathubGUI"
if syn and syn.protect_gui then
    syn.protect_gui(ScreenGui)
end
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

ImageButton.Parent = ScreenGui
ImageButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
ImageButton.BorderSizePixel = 0
ImageButton.Position = UDim2.new(0.1, 0, 0.16, 0)
ImageButton.Size = UDim2.new(0, 70, 0, 70)
ImageButton.Draggable = true
ImageButton.Image = "http://www.roblox.com/asset/?id=140376029820360"

UICorner.CornerRadius = UDim.new(1, 10)
UICorner.Parent = ImageButton

ImageButton.MouseButton1Down:Connect(function()
    game:GetService("VirtualInputManager"):SendKeyEvent(true, Enum.KeyCode.End, false, game)
end)

-- // Load Fluent UI
local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()

-- // Window chính
local Window = Fluent:CreateWindow({
    Title = "Grow a Garden Hub",
    SubTitle = "By Sungjinbao",
    TabWidth = 160,
    Size = UDim2.fromOffset(500, 350),
    Acrylic = true,
    Theme = "Dark",
    MinimizeKey = Enum.KeyCode.End
})

-- // Danh sách seeds
local seedList = {
    "Carrot","Strawberry","Blueberry","Orange Tulip","Tomato","Corn","Daffodil","Watermelon",
    "Pumpkin","Apple","Bamboo","Coconut","Cactus","Dragon Fruit","Mango","Grape","Mushroom",
    "Pepper","Cacao","Beanstalk","Ember Lily","Sugar Apple","Burning Bud","Giant Pinecone","Elder Strawberry"
}

local gearList = {
    "Watering Can", "Trading Ticket", "Trowel", "Racall Wrench", "Basic Sprinkler", "Advanced Sprinkler",
    "Medium Treat", "Medium Toy", "Godly Sprinkler", "Magnifying Glass","Master Sprinkler", "Cleaning Spray", 
    "Favorite Tool", "Harvest Tool","Friendship Pot", "Grandmaster Sprinkler","Level Up Lollipop",
}

-- Danh sách PetEggs (bạn thay tên trong game thực tế)
local petEggList = {
    "Common Egg",
    "Common Summer Egg",
    "Rare Summer Egg",
    "Mythical Egg",
    "Paradise Egg",
    "Bug Egg",
}

-- // Tabs
local Tabs = {
    Info = Window:AddTab({ Title = "Thông Tin" }),
    Main1 = Window:AddTab({ Title = "Auto buy" }),
    Main2 = Window:AddTab({ Title = "Setting" }),
}

-- Biến
local selectedSeeds = {}
local autoBuyEnabled = false
local autoBuyAllSeedEnabled = false

local selectedGears = {}
local autoBuyGearsEnabled = false
local autoBuyAllGearsEnabled = false

local selectedEggs = {}
local autoBuyEggsEnabled = false

Tabs.Info:AddButton({
    Title = "Youtuber",
    Description = "Sungjinbao",
    Callback = function()
       setclipboard("https://www.youtube.com/@SungJinBaos")
    end
})

Tabs.Info:AddButton({
    Title = "Discord Server",
    Description = "De dep thoi ",
    Callback = function()
       setclipboard("")
    end
})

Tabs.Info:AddButton({
    Title = "Gun.lol",
    Description = "Sungjinbao",
    Callback = function()
       setclipboard("https://gun.lol/sungjinbao")
    end
})

-- Dropdown chọn seeds
Tabs.Main1:AddDropdown("SelectSeeds", {
    Title = "Select Seeds",
    Values = seedList,
    Multi = true,
    Default = {},
    Callback = function(values)
        selectedSeeds = values
    end
})

-- Toggle auto buy seeds chọn
Tabs.Main1:AddToggle("AutoBuyToggle", {
    Title = "Enable Auto Buy (Selected Seeds)",
    Default = false,
    Callback = function(state)
        autoBuyEnabled = state
    end
})


-- Dropdown chọn gears
Tabs.Main1:AddDropdown("SelectGears", {
    Title = "Select Gears",
    Values = gearList,
    Multi = true,
    Default = {},
    Callback = function(values)
        selectedGears = values
    end
})

-- Toggle auto buy gears
Tabs.Main1:AddToggle("AutoBuyGears", {
    Title = "Auto Buy (Selected Gears)",
    Default = false,
    Callback = function(state)
        autoBuyGearsEnabled = state
    end
})

-- Dropdown chọn PetEggs
Tabs.Main1:AddDropdown("SelectEggs", {
    Title = "Select Pet Eggs",
    Values = petEggList,
    Multi = true,
    Default = {},
    Callback = function(values) selectedEggs = values end
})

-- Toggle auto buy PetEggs
Tabs.Main1:AddToggle("AutoBuyEggs", {
    Title = "Auto Buy (Selected Pet Eggs)",
    Default = false,
    Callback = function(state) autoBuyEggsEnabled = state end
})

-- Toggle auto buy toàn bộ seeds
Tabs.Main1:AddToggle("AutoBuyAllSeedToggle", {
    Title = "Enable Auto Buy (All Seeds)",
    Default = false,
    Callback = function(state)
        autoBuyAllEnabled = state
    end
})

-- Toggle auto buy toàn bộ seeds
Tabs.Main1:AddToggle("AutoBuyAllGearToggle", {
    Title = "Enable Auto Buy (All Gears)",
    Default = false,
    Callback = function(state)
        autoBuyAllEnabled = state
    end
})

-- Hàm mua seed
local function buySeed(seedName)
    local args = { seedName }
    game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("BuySeedStock"):FireServer(unpack(args))
end

-- Hàm mua gear
local function buyGear(gearName)
    local args = { gearName }
    game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("BuyGearStock"):FireServer(unpack(args))
end

local function buyEgg(eggName)
    local args = { eggName }
    game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("BuyPetEgg"):FireServer(unpack(args))
end


-- Loop auto-buy
task.spawn(function()
    while true do
        task.wait(0.15)
        
        -- Auto buy seeds chọn
        if autoBuySeedsEnabled then
            for seed, chosen in pairs(selectedSeeds) do
                if chosen then
                    buySeed(seed)
                end
            end
        end

        -- Auto buy tất cả seeds
        if autoBuyAllSeedsEnabled then
            for _, seed in ipairs(seedList) do
                buySeed(seed)
            end
        end

        -- Auto buy gears chọn
        if autoBuyGearsEnabled then
            for gear, chosen in pairs(selectedGears) do
                if chosen then
                    buyGear(gear)
                end
            end
        end
        -- Auto buy tất cả gears
        if autoBuyAllGearsEnabled then
            for _, gear in ipairs(gearList) do
                buyGear(gear)
            end
        end

        -- Auto buy PetEggs chọn
        if autoBuyEggsEnabled then  
            for egg, chosen in pairs(selectedEggs) do
                if chosen then
                    buyEgg(egg)
                end
            end
        end
    end
end)

-- Boost FPS Button
Tabs.Main2:AddButton({
    Title = "Boost FPS",
    Description = "Tăng FPS bằng cách giảm chất lượng đồ họa",
    Callback = function()
        -- Giảm chất lượng render
        sethiddenproperty(game:GetService("Lighting"), "Technology", Enum.Technology.Compatibility)
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01

        -- Xóa hiệu ứng không cần thiết
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("BasePart") then
                v.Material = Enum.Material.Plastic
                v.Reflectance = 0
            elseif v:IsA("Decal") or v:IsA("Texture") then
                v:Destroy()
            elseif v:IsA("ParticleEmitter") or v:IsA("Trail") then
                v:Destroy()
            elseif v:IsA("Explosion") then
                v.Visible = false
            end
        end

        -- Giảm Shadow
        game.Lighting.GlobalShadows = false
        game.Lighting.FogEnd = 9e9
        sethiddenproperty(game.Lighting, "Technology", Enum.Technology.Compatibility)

        -- Xóa Terrain chi tiết
        workspace:FindFirstChildOfClass("Terrain").WaterWaveSize = 0
        workspace:FindFirstChildOfClass("Terrain").WaterWaveSpeed = 0
        workspace:FindFirstChildOfClass("Terrain").WaterReflectance = 0
        workspace:FindFirstChildOfClass("Terrain").WaterTransparency = 0

        -- Hạn chế FPS (nếu muốn)
        if setfpscap then
            setfpscap(240) -- Giới hạn FPS cao hơn
        end

        Fluent:Notify({
            Title = "Boost FPS",
            Content = "Đã bật chế độ tối ưu FPS!",
            Duration = 5
        })
    end
})



-- Thông báo sau khi load xong
pcall(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "Cam on vi da den voi Cathub",
        Text = "Đã tải xong script!",
        Duration = 3
    })
end)
