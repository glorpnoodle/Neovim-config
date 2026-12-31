vim.pack.add({
	"https://github.com/MunifTanjim/nui.nvim",
	"https://github.com/rcarriga/nvim-notify",
	"https://github.com/folke/noice.nvim",
})

require("noice").setup({
	lsp = {
		-- Override markdown rendering so LSP hover/signature use Treesitter
		override = {
			["vim.lsp.util.convert_input_to_markdown_lines"] = true,
			["vim.lsp.util.stylize_markdown"] = true,
			["cmp.entry.get_documentation"] = true,
		},
	},
	cmdline = {
		enabled = true,
		view = "cmdline_popup",
	},
	messages = {
		enabled = false,
	},
	popupmenu = {
		enabled = true,
		-- Use "nui" for Noice's built-in popup menu (no cmp needed),
		-- or "cmp" if you have nvim-cmp installed.
		backend = "nui",
	},
	-- LazyVim-style presets
	presets = {
		bottom_search = true, -- keep / and ? search at the bottom
		command_palette = true, -- position the cmdline and popupmenu together
		long_message_to_split = true, -- send long messages to a split
		lsp_doc_border = true, -- add rounded border to hover & signature help
	},
})

local map = vim.keymap.set
map("n", "<leader>nl", "<cmd>Noice last<cr>", { desc = "Noice Last Message" })
map("n", "<leader>nh", "<cmd>Noice history<cr>", { desc = "Noice History" })
map("n", "<leader>nd", "<cmd>Noice dismiss<cr>", { desc = "Dismiss All Notifications" })
