-- Roblox Mute All Sound (Delta) - tat toan bo am thanh trong game
-- Chi tat am luong, khong xoa hay pha gi trong game.
-- Dung duoc cho ca am thanh co san luc chay script LAN cac am thanh duoc tao moi sau do.

local SoundService = game:GetService("SoundService")
local RunService = game:GetService("RunService")

local MUTE = true -- doi thanh false de bat lai am thanh

-- 1) Tat am luong tong cua toan bo game (cach nhanh nhat, hieu qua nhat)
pcall(function()
    SoundService.Volume = MUTE and 0 or 1
end)

-- 2) Phong truong hop mot so Sound tu dat Volume rieng, bo qua SoundService.Volume
--    => duyet toan bo Sound hien co va ep Volume = 0 (hoac ve lai gia tri goc)
local original = {}

local function muteSound(s)
    if not s:IsA("Sound") then return end
    if MUTE then
        if original[s] == nil then
            original[s] = s.Volume
        end
        s.Volume = 0
    else
        if original[s] ~= nil then
            s.Volume = original[s]
            original[s] = nil
        end
    end
end

for _, obj in ipairs(game:GetDescendants()) do
    pcall(muteSound, obj)
end

-- 3) Bat moi am thanh duoc tao moi trong luc script dang chay (vd game spawn Sound moi)
local addedConn = game.DescendantAdded:Connect(function(obj)
    if obj:IsA("Sound") then
        pcall(muteSound, obj)
        -- phong khi game set Volume cho sound nay sau khi no duoc tao
        task.delay(0.05, function()
            pcall(muteSound, obj)
        end)
    end
end)

-- 4) Khoa lai: neu game co script khac tu doi SoundService.Volume ve 1, tu dong ep lai ve 0
local lockConn
if MUTE then
    lockConn = RunService.Heartbeat:Connect(function()
        pcall(function()
            if SoundService.Volume ~= 0 then
                SoundService.Volume = 0
            end
        end)
    end)
end

print("[Mute] " .. (MUTE and "Da tat toan bo am thanh." or "Da bat lai am thanh.") .. " Chay lai script voi MUTE=false de huy.")

-- Goi y: neu muon dung han va tra lai binh thuong ma khong chay lai script,
-- goi 2 dong duoi day truoc khi roi game:
--   if addedConn then addedConn:Disconnect() end
--   if lockConn then lockConn:Disconnect() end
