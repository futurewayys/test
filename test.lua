-- simple-test.lua
print("🎉 GitHub LoadString is working!")
print("✅ Script executed successfully")

local Players = game:GetService("Players")
print("👥 Current players:", #Players:GetPlayers())

-- Test return value
return {
    status = "success",
    message = "Script loaded from GitHub!",
    timestamp = tick()
}
