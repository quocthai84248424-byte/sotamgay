-- Script đặt trong ServerScriptService hoặc Model của NPC
local QuestModule = {
    ["Quest1"] = {
        Target = "Bandit",
        Amount = 5,
        Reward = 500
    }
}

local function AssignQuest(player, questName)
    local stats = player:FindFirstChild("leaderstats")
    if not stats then return end
    
    -- Kiểm tra xem người chơi đã có nhiệm vụ chưa
    if player:FindFirstChild("CurrentQuest") then
        print("Bạn đang thực hiện một nhiệm vụ khác rồi!")
        return
    end

    -- Tạo một Folder để lưu trạng thái nhiệm vụ hiện tại
    local questFolder = Instance.new("Configuration")
    questFolder.Name = "CurrentQuest"
    
    local targetValue = Instance.new("StringValue")
    targetValue.Name = "TargetName"
    targetValue.Value = QuestModule[questName].Target
    targetValue.Parent = questFolder
    
    local progressValue = Instance.new("IntValue")
    progressValue.Name = "Progress"
    progressValue.Value = 0
    progressValue.Parent = questFolder

    questFolder.Parent = player
    print("Đã nhận nhiệm vụ: Tiêu diệt " .. QuestModule[questName].Target)
end

-- Ví dụ: Khi người chơi chạm vào NPC để lấy nhiệm vụ
-- script.Parent.Touched:Connect(function(hit) ... end)
