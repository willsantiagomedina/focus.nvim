<h1 align="center"><img src="docs/images/focus.svg" width="100%" alt="focus.nvim"></h1>

<p align="center">
  Dim inactive splits. Keep your layout.<br>
  The highlight follows you between windows.
</p>

<p align="center">
  <a href="#install">Install</a> &nbsp;·&nbsp;
  <a href="#try-it">Try it</a> &nbsp;·&nbsp;
  <a href="#configure">Configure</a> &nbsp;·&nbsp;
  <a href="#colors">Colors</a>
</p>

<p align="center">
  <img src="docs/images/splits.svg" width="100%" alt="Two Lua files side by side. The active split is blue and the other has a darker background.">
  <br>
  <sub>Custom backgrounds with syntax colors intact.</sub>
</p>

## Install

Add this spec to [lazy.nvim](https://github.com/folke/lazy.nvim) on Neovim 0.9 or newer.

```lua
return {
	"willsantiagomedina/focus.nvim",
	main = "focus",
	lazy = false,
	opts = {},
	keys = {
		{ "<leader>uf", "<cmd>Focus<cr>", desc = "Toggle focus" },
	},
}
```

If you manage plugins yourself, call `require("focus").setup()` after loading the plugin.

## Try it

1. Run `:vsplit` to open a second window.
2. Run `:Focus` to dim the other window.
3. Press <kbd>Ctrl</kbd> + <kbd>w</kbd>, then <kbd>w</kbd> to switch windows.
4. Run `:Focus` again to restore your previous window highlights.

The example maps `<leader>uf` to the same toggle. For a script, use an explicit command to set the state.

| Command | Lua equivalent |
| --- | --- |
| `:Focus` | `require("focus").toggle()` |
| `:FocusEnable` | `require("focus").enable()` |
| `:FocusDisable` | `require("focus").disable()` |

## Configure

By default, you turn on focus mode with `:Focus`. To turn it on when you open a second split, replace `opts = {}` in the spec with this table.

```lua
opts = {
	auto_enable = true,
},
```

Automatic mode counts regular windows in the current tab. Floating windows do not count. When you switch windows or tabs, the split count can override a manual toggle.

| Option | Default | Effect |
| --- | --- | --- |
| `enable_on_startup` | `false` | Turn on focus mode during setup. |
| `auto_enable` | `false` | Turn focus mode on for multiple splits and off for one. |
| `inactive_bg` | `"#1c1c1c"` | Set the background of inactive windows. |
| `active_bg` | `false` | Keep the active window's theme background. |
| `dim_amount` | `0.25` | Set the blend ratio when `inactive_bg` is `false`. |

## Colors

To match the preview, use these colors in your plugin spec.

```lua
opts = {
	active_bg = "#22344e",
	inactive_bg = "#101522",
},
```

Set `active_bg = false` to keep your theme's background or `active_bg = "NONE"` for transparency.
You can also use the name of a highlight group that defines a background.

### Blend theme colors

Set `inactive_bg = false` to blend the active background toward your theme's `NormalNC` background. If `NormalNC` has no background, the plugin blends toward black.

```lua
opts = {
	inactive_bg = false,
	dim_amount = 0.35,
},
```

Use `0` for the active color or `1` for the target color. If both colors match, use a fixed `inactive_bg` instead. A transparent base has no color to blend.

<details>
<summary>Use a named highlight group</summary>

```lua
vim.api.nvim_set_hl(0, "DimSplit", { bg = "#101522" })
require("focus").setup({ inactive_bg = "DimSplit" })
```

Older configs can still use `dim_bg` as an alias for `inactive_bg`.

</details>

[Default settings](lua/focus/config.lua) · [Window highlights](lua/focus/windows.lua) · MIT
