-- Script mô phỏng Rapid Tap phím WASD để kiểm tra lỗ hổng
local VIM = game:GetService("VirtualInputManager")
local RunService = game:GetService("RunService")

local keys = {"W", "A", "S", "D"}
local active = true -- Chỉnh thành false để dừng

task.spawn(function()
    while active do
        for _, key in ipairs(keys) do
            -- Mô phỏng nhấn phím
            VIM:SendKeyEvent(true, Enum.KeyCode[key], false, game)
            task.wait(0.01) -- Tốc độ cực nhanh (100 lần/giây)
            -- Mô phỏng nhả phím
            VIM:SendKeyEvent(false, Enum.KeyCode[key], false, game)
        end
        RunService.Heartbeat:Wait()
    end
end)
