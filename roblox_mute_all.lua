-- 100% Roblox Sound Mute
-- Executor compatible

local SoundService = game:GetService("SoundService")

-- Mute toàn bộ âm thanh hiện tại
for _, v in ipairs(game:GetDescendants()) do
    if v:IsA("Sound") then
        v.Volume = 0
    end
end

-- Mute cả âm thanh được tạo sau này
game.DescendantAdded:Connect(function(v)
    if v:IsA("Sound") then
        v.Volume = 0
    end
end)

-- Mute SoundGroup
for _, v in ipairs(SoundService:GetDescendants()) do
    if v:IsA("SoundGroup") then
        v.Volume = 0
    end
end

print("100% GAME SOUND MUTED")
