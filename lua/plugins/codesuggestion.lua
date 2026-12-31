vim.pack.add({
	{
		src = "https://github.com/saghen/blink.cmp",
		version = vim.version.range("^1"),
	},
	"https://github.com/rafamadriz/friendly-snippets",
})

require("blink.cmp").setup({
	keymap = {
		preset = "enter",
		["<C-j>"] = { "select_next", "fallback" },
		["<C-k>"] = { "select_prev", "fallback" },
	},
	sources = {
		default = { "lsp", "path", "snippets", "buffer" },
	},
	completion = {
		-- Show docs automatically next to the selected item (instead of pressing Ctrl+Space)
		documentation = {
			auto_show = true,
		},
		-- Prevent Enter from accidentally accepting the first item while you're just typing a newline
		list = {
			selection = { preselect = false, auto_insert = true },
		},
	},
	cmdline = {
		enabled = true,
		keymap = { preset = "cmdline" },
		completion = {
			menu = { auto_show = true },
		},
	},
})
