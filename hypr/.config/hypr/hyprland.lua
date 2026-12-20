local config_dir = os.getenv("HOME") .. "/.config/hypr"
package.path = package.path .. ";" .. config_dir .. "/?.lua;" .. config_dir .. "/?/init.lua"

require("configs.ENVariables")
require("configs.Keybinds")

-- Load defaults, then user additions/overrides
require("configs.Startup_Apps")

-- For laptop related
require("configs.Laptops")

-- Load defaults, then user additions
require("configs.WindowRules")
require("configs.SystemSettings")
require("configs.Animations")
require("configs.Borders")

-- nwg-displays
require("monitors")
require("workspaces")

hl.on("hyprland.start", function()
	local marker = io.open(config_dir .. "/.initial_startup_done", "r")
	if marker then
		marker:close()
		return
	end
	hl.exec_cmd("$HOME/.config/hypr/initial-boot.sh")
end)
