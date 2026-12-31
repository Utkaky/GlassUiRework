local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/Utkaky/GlassUiRework/refs/heads/main/src/Main.luau"))()

local Window = Library:CreateWindow({
	Title = "Glass",
	Navigation = "TabBar",
	Icon = "lcd-apple",
	TabBar = { Position = "Bottom", Floating = false },
})

local Main = Window:AddTab({ Title = "Main", Icon = "home" })
local Player = Main:AddSection("Player")

Player:AddToggle({ Title = "Infinite jump", Flag = "infJump", Callback = function(on)
	print("infinite jump", on)
end })

Player:AddSlider({ Title = "Walk speed", Min = 16, Max = 200, Default = 16, Callback = function(v)
	local h = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	if h then h.WalkSpeed = v end
end })

Player:AddButton({ Title = "Reset character", Style = "Primary", Callback = function()
	game.Players.LocalPlayer.Character:BreakJoints()
end })

Window:AddSettingsTab() -- theme, accent, blur, scale, sounds, keybind, configs

Library:Notify({ Title = "Loaded", Content = "Press Right Ctrl to hide the window.", Type = "Success" })
