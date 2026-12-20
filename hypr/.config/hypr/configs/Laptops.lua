local mainMod = "SUPER"
local scriptsDir = os.getenv("HOME") .. "/.config/hypr/scripts"
local Touchpad_Device = "ascp1a01:00-093a:3014-touchpad"
local Touchscreen_Device = "wdht1f01:00-2575:0926"
local Stylus_Device = "wdht1f01:00-2575:0926-stylus"
local TOUCHPAD_ENABLED = true

-- for disabling Touchpad. hyprctl devices to get device name.

hl.bind("XF86KbdLightOnOff", hl.dsp.exec_cmd(scriptsDir .. "/BrightnessKbd.sh --inc"), { locked = true })
hl.bind("xf86KbdBrightnessDown", hl.dsp.exec_cmd(scriptsDir .. "/BrightnessKbd.sh --dec"), { locked = true, repeating = true })
hl.bind("xf86KbdBrightnessUp", hl.dsp.exec_cmd(scriptsDir .. "/BrightnessKbd.sh --inc"), { locked = true, repeating = true })
hl.bind("xf86Launch1", hl.dsp.exec_cmd("rog-control-center"))
hl.bind("xf86Launch3", hl.dsp.exec_cmd("asusctl leds next"))
hl.bind("xf86Launch4", hl.dsp.exec_cmd("asusctl profile next"))
hl.bind("xf86MonBrightnessDown", hl.dsp.exec_cmd(scriptsDir .. "/Brightness.sh --dec"), { locked = true, repeating = true })
hl.bind("xf86MonBrightnessUp", hl.dsp.exec_cmd(scriptsDir .. "/Brightness.sh --inc"), { locked = true, repeating = true })
local function toggle_touchpad()
	TOUCHPAD_ENABLED = not TOUCHPAD_ENABLED
	hl.device({ name = Touchpad_Device, enabled = TOUCHPAD_ENABLED })
	local state = TOUCHPAD_ENABLED and "Enabled" or "Disabled"
	hl.exec_cmd("notify-send -u low -i ~/.config/hypr/swaync/images/ja.png ' Touchpad' ' " .. state .. "'")
end

hl.bind("xf86TouchpadToggle", toggle_touchpad, { description = "toggle touchpad" })

-- Screenshot keybindings using F6 (no PrinSrc button)
hl.bind(mainMod .. " + F6", hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --now"))
hl.bind(mainMod .. " + SHIFT + F6", hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --area"))
hl.bind(mainMod .. " + CTRL + F6", hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --in5"))
hl.bind(mainMod .. " + ALT + F6", hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --in10"))
hl.bind("ALT + F6", hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --active"))

hl.device({
	name = Touchpad_Device,
	enabled = TOUCHPAD_ENABLED,
})

hl.device({
	name = Touchscreen_Device,
	output = "eDP-1",
	enabled = true,
})

hl.device({
	name = Stylus_Device,
	output = "eDP-1",
})
