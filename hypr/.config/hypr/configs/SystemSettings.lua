local scriptsDir = os.getenv("HOME") .. "/.config/hypr/scripts"

local function adjust_zoom(multiplier)
	local factor = tonumber(hl.get_config("cursor.zoom_factor")) or 1.0
	if factor < 1.0 then
		factor = 1.0
	end
	hl.config({ cursor = { zoom_factor = math.max(1.0, factor * multiplier) } })
end

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

hl.gesture({
	fingers = 4,
	direction = "up",
	action = function()
		adjust_zoom(1.5)
	end,
})

hl.gesture({
	fingers = 4,
	direction = "down",
	action = function()
		adjust_zoom(1 / 1.5)
	end,
})

hl.gesture({
	fingers = 3,
	direction = "up",
	action = function()
		hl.exec_cmd(scriptsDir .. "/OverviewToggle.sh")
	end,
})

hl.config({
	master = {
		allow_small_split = true,
		new_status = "slave",
		new_on_top = false,
		mfact = 0.6,
		smart_resizing = true,
	},
	general = {
		resize_on_border = true,
		layout = "master",
	},
	input = {
		kb_layout = "us, il",
		kb_variant = ",",
		kb_model = "",
		kb_options = "caps:swapescape,grp:alt_shift_toggle",
		kb_rules = "",
		repeat_rate = 50,
		repeat_delay = 300,
		sensitivity = 0, --mouse sensitivity
		--accel_profile =     # flat or adaptive or blank or EMPTY means libinput’s default mode
		numlock_by_default = true,
		left_handed = false,
		follow_mouse = 1,
		touchpad = {
			disable_while_typing = true,
			natural_scroll = true,
			clickfinger_behavior = false,
			middle_button_emulation = true,
			tap_to_click = true,
			drag_lock = false,
		},
		tablet = {
			transform = 0,
			left_handed = false,
		},
	},
	gestures = {
		workspace_swipe_distance = 500,
		workspace_swipe_invert = true,
		workspace_swipe_min_speed_to_force = 30,
		workspace_swipe_cancel_ratio = 0.5,
		workspace_swipe_create_new = true,
		workspace_swipe_forever = true,
		--workspace_swipe_use_r = true #uncomment if wanted a forever create a new workspace with swipe right
	},
	misc = {
		disable_hyprland_logo = true,
		-- debug.vfr defaults to true in Hyprland 0.57
		vrr = 0,
		mouse_move_enables_dpms = false,
		enable_swallow = false,
		swallow_regex = "^(kitty)$",
		focus_on_activate = false,
		initial_workspace_tracking = 0,
		middle_click_paste = false,
		enable_anr_dialog = true,
		anr_missed_pings = 15,
		allow_session_lock_restore = true,
	},
	--opengl {
	--  nvidia_anti_flicker = true
	--}
	binds = {
		workspace_back_and_forth = true,
		allow_workspace_cycles = true,
		pass_mouse_when_bound = false,
	},
	--Could help when scaling and not pixelating
	xwayland = {
		enabled = true,
		force_zero_scaling = true,
	},
	render = {
		direct_scanout = 1,
		cm_auto_hdr = 0,
	},
	cursor = {
		sync_gsettings_theme = true,
		no_hardware_cursors = 2, -- 2 = fallback/auto, 1 = force off, 0 = enabled
		enable_hyprcursor = true,
		warp_on_change_workspace = 2,
		no_warps = false,
	},
})
