-- Run from the repository root with nvim --headless -u NONE -i NONE -l tests/windows.lua
vim.opt.runtimepath:prepend(vim.fn.getcwd())
vim.cmd("runtime plugin/focus.lua")
local focus = require("focus")
local api = vim.api

api.nvim_set_hl(0, "Normal", { bg = "#6080a0" })
api.nvim_set_hl(0, "NormalNC", { bg = "#204060" })
vim.cmd("vsplit")
local left = api.nvim_get_current_win()
local right = vim.fn.win_getid(2)
local layout = vim.fn.winlayout()

local function check(opts, expected)
	focus.setup(opts)
	vim.cmd("FocusEnable")
	local mapped = vim.wo[right].winhighlight:find("Normal:FocusDimNormal", 1, true)
	if expected then
		assert(mapped, "Inactive window did not receive the dim highlight")
		local actual = api.nvim_get_hl(0, { name = "FocusDimNormal" }).bg
		assert(actual == expected, vim.inspect({ expected = expected, actual = actual }))
	else
		assert(not mapped, "Inactive window kept a stale highlight")
	end
	vim.cmd("FocusDisable")
	assert(vim.wo[right].winhighlight == "")
end

check({}, 0x1c1c1c)
check({ dim_bg = "#abcdef" }, 0xabcdef)
check({ inactive_bg = false, dim_amount = 0.25 }, 0x507090)
check({ inactive_bg = false, dim_amount = 0 }, 0x6080a0)
check({ inactive_bg = false, dim_amount = 1 }, 0x204060)
check({ inactive_bg = false, dim_amount = false }, nil)
check({ inactive_bg = false, active_bg = "NONE" }, nil)

api.nvim_set_hl(0, "NormalNC", {})
check({ inactive_bg = false, dim_amount = 0.5 }, 0x304050)
api.nvim_set_hl(0, "Normal", {})
check({ inactive_bg = false, dim_amount = 0.5 }, nil)

api.nvim_set_hl(0, "DimSplit", { bg = "#101522" })
focus.setup({ auto_enable = true, inactive_bg = "DimSplit", active_bg = "#22344e" })
assert(api.nvim_get_hl(0, { name = "FocusActiveNormal" }).bg == 0x22344e)
assert(api.nvim_get_hl(0, { name = "FocusDimNormal" }).bg == 0x101522)
vim.cmd("wincmd w")
assert(vim.wo[left].winhighlight:find("Normal:FocusDimNormal", 1, true))
assert(vim.wo[right].winhighlight == "Normal:FocusActiveNormal")
vim.cmd("Focus")
assert(vim.wo[left].winhighlight == "" and vim.wo[right].winhighlight == "")
assert(vim.deep_equal(layout, vim.fn.winlayout()))
