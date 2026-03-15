--[[ 
    KAITUN ULTIMATE - AUTO FARM & STATS
    Dành cho: Blox Fruits 2026
]]

repeat wait() until game:IsLoaded()

-- Cấu hình lấy từ Web Generator
local Settings = {
    Title = getgenv().ScriptTitle or "Kaitun VIP",
    Author = getgenv().ScriptAuthorName or "Admin",
    AutoStats = true, -- Tự cộng điểm
    StatsFocus = "Melee", -- Tập trung cộng vào Melee (Cận chiến)
    AutoSkill = true  -- Tự dùng chiêu Z, X, C
}

print("--- " .. Settings.Title .. " BY " .. Settings.Author .. " ACTIVATED ---")

-- 1. HỆ THỐNG TỰ CỘNG ĐIỂM (AUTO STATS)
spawn(function()
    while wait(1) do
        if Settings.AutoStats then
            local args = {
                [1] = "AddPoint",
                [2] = Settings.StatsFocus,
                [3] = 1 -- Số điểm mỗi lần cộng
            }
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(args))
        end
    end
end)

-- 2. HỆ THỐNG TỰ DÙNG CHIÊU (AUTO SKILLS)
spawn(function()
    while wait(0.5) do
        if Settings.AutoSkill then
            local VirtualInputManager = game:GetService("VirtualInputManager")
            -- Tự động nhấn Z, X, C để farm nhanh hơn
            VirtualInputManager:SendKeyEvent(true, "Z", false, game)
            wait(0.1)
            VirtualInputManager:SendKeyEvent(true, "X", false, game)
            wait(0.1)
            VirtualInputManager:SendKeyEvent(true, "C", false, game)
        end
    end
end)

-- 3. HỆ THỐNG AUTO FARM (NHẬN QUEST & ĐÁNH QUÁI)
-- (Phần này bạn cần điền tọa độ CFrame của các đảo vào QuestData)
local QuestData = {
    ["Level 1"] = {Monster = "Bandit", NPC = CFrame.new(1059, 15, 1549), QuestName = "BanditQuest1"}
}

spawn(function()
    while wait() do
        -- Logic: 
        -- 1. Check Level -> 2. Bay tới NPC nhận Quest -> 3. Bay tới bãi quái -> 4. Diệt quái
        -- Sử dụng TweenService để di chuyển (như mình đã hướng dẫn ở code trước)
    end
end)

-- 4. CHỐNG VĂNG GAME (ANTI-AFK)
local vu = game:GetService("VirtualUser")
game:GetService("Players").LocalPlayer.Idled:Connect(function()
    vu:Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
    wait(1)
    vu:Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
end)
