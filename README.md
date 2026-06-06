# ardent.nvim

Neovim plugin that integrates [ardent](https://github.com/idleberg/ardent) (an opinionated NSIS formatter) with [conform.nvim](https://github.com/stevearc/conform.nvim).

## Requirements

- Neovim >= 0.9
- [conform.nvim](https://github.com/stevearc/conform.nvim)
- [ardent](https://github.com/idleberg/ardent) >= 0.9.1

## Installation

### LazyVim

```lua
{
	"idleberg/ardent.nvim",
	ft = "nsis",
	dependencies = { "stevearc/conform.nvim" },
	opts = {},
	config = function(_, opts)
		require("ardent").setup(opts)
		local conform = require("conform")
		conform.formatters_by_ft.nsis = { "ardent" }
		conform.formatters.ardent = vim.tbl_deep_extend(
			"force",
			conform.formatters.ardent or {},
			{ options = opts }
		)
	end,
}
```

### Neovim

If you're not using `lazy.nvim`, install this plugin with your preferred package manager and add ardent to your `conform.nvim` setup:

```lua
require("conform").setup({
	formatters_by_ft = {
		nsis = { "ardent" },
	},
	format_on_save = {
		timeout_ms = 3000,
		lsp_format = "fallback",
	},
})
```

The formatter definition at `lua/conform/formatters/ardent.lua` is auto-discovered by `conform.nvim` from the runtimepath. To pass options, override the formatter config:

```lua
require("conform").formatters.ardent = {
	options = {
		indent_size = 4,
		use_spaces = true,
	},
}
```

## Options

All options are optional and match the ardent CLI flags:

```lua
opts = {
	-- Line ending style: "crlf" or "lf" (default: auto-detect)
	eol = nil,

	-- Number of units per indentation level (default: 2)
	indent_size = nil,

	-- Use spaces instead of tabs (default: false)
	use_spaces = false,

	-- Prefer single quotes over double quotes (default: false)
	single_quote = false,

	-- Do not trim empty lines (default: false)
	no_trim = false,

	-- Maximum line width before wrapping, 0 to disable (default: 120)
	print_width = nil,
}
```

## Usage

With LazyVim, formatting works automatically:

- **Format on save** — enabled by default
- **Manual format** — `<leader>cf`
- **Check active formatters** — `:ConformInfo`

## License

This work is licensed under [The MIT License](LICENSE).
