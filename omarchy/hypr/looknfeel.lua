-- Change the default Omarchy look'n'feel.

-- https://wiki.hypr.land/Configuring/Basics/Variables/#general
hl.config({
	general = {
		-- No gaps between windows or borders.
		gaps_in = 0,
		gaps_out = 0,
		border_size = 2,

		-- Change to niri-like side-scrolling layout.
		-- layout = "scrolling",
	},
})

-- https://wiki.hypr.land/Configuring/Basics/Variables/#decoration
-- hl.config({
--   decoration = {
--     -- Use round window corners.
--     rounding = 8,
--
--     -- Dim unfocused windows (0.0 = no dim, 1.0 = fully dimmed).
--     dim_inactive = true,
--     dim_strength = 0.15,
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#animations
hl.config({
	animations = {
		-- Disable all animations.
		enabled = false,
	},
})

-- Improve Laptop Battery Life
hl.config({ decoration = { blur = { enabled = false } } })
hl.config({ decoration = { shadow = { enabled = false } } })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#layout
-- hl.config({
--   layout = {
--     -- Avoid overly wide single-window layouts on wide screens.
--     single_window_aspect_ratio = { 1, 1 },
--   },
-- })

-- https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/
-- hl.config({
--   scrolling = {
--     -- See only one column per screen instead of two.
--     column_width = 0.97,
--   },
-- })
--
-- Popup Bitwarden Extension Windows on Chromium Browsers
hl.window_rule({
	name = "bitwarden-popout-chromium",
	match = { class = "^(brave|chromium|chrome)-nngceckbapebfimnlniiiahkandclblb-.*$" },
	float = true,
	size = "400 600",
	center = true,
})
-- Firefox: Bitwarden Extension Float
hl.on("window.title", function(w)
	if w ~= nil and w.class == "firefox" and w.title:match("^Extension: %(Bitwarden") then
		hl.dispatch(hl.dsp.window.float({ action = "enable", window = w }))
		hl.dispatch(hl.dsp.window.resize({ x = 400, y = 600, relative = false, window = w }))
		hl.dispatch(hl.dsp.window.center({ window = w }))
	end
end)

-- Float Megasync Windows
hl.window_rule({
	name = "float-megasync",
	match = { class = "^(megasync)$" },
	float = true,
	center = true,
	size = "398 564",
})

-- Opt another application in to Omarchy's standard transparency.
-- Find its class with: hyprctl clients
-- o.transparent_window("my-app")
-- o.transparent_window("my-app", "0.9 0.85") -- Custom active/inactive opacity.
