vim.pack.add({
	"https://github.com/tpope/vim-fugitive.git",
	"https://github.com/brenoprata10/nvim-highlight-colors.git",
	"https://github.com/windwp/nvim-autopairs",
	"https://github.com/lewis6991/gitsigns.nvim",
	"https://github.com/folke/flash.nvim",
	"https://github.com/folke/trouble.nvim",
	"https://github.com/echasnovski/mini.ai",
	"https://github.com/akinsho/bufferline.nvim",
	"https://github.com/folke/persistence.nvim",
	"https://github.com/folke/todo-comments.nvim",
})

-- nvim-highlight-colors
require("nvim-highlight-colors").setup({
	render = "virtual", -- "background" | "foreground" | "virtual"
})

-- nvim-autopairs
require("nvim-autopairs").setup({
	check_ts = true,
})

-- gitsigns.nvim
require("gitsigns").setup({
	current_line_blame = false, -- toggle on demand with :Gitsigns toggle_current_line_blame
	on_attach = function(bufnr)
		local gs = require("gitsigns")
		local map = function(mode, l, r, desc)
			vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
		end

		map("n", "]h", function()
			gs.nav_hunk("next")
		end, "Next Git Hunk")
		map("n", "[h", function()
			gs.nav_hunk("prev")
		end, "Prev Git Hunk")
		map("n", "<leader>hp", gs.preview_hunk, "Preview Git Hunk")
		map("n", "<leader>hs", gs.stage_hunk, "Stage Git Hunk")
		map("n", "<leader>hr", gs.reset_hunk, "Reset Git Hunk")
		map("n", "<leader>hb", gs.toggle_current_line_blame, "Toggle Line Blame")
	end,
})

-- mini-ai
require("mini.ai").setup()

-- flash.nvim
require("flash").setup({
	modes = {
		search = { enabled = true },
		char = { jump_labels = true }, -- adds jump labels to f, t, F, T
	},
})
vim.keymap.set({ "n", "x", "o" }, "s", function()
	require("flash").jump()
end, { desc = "Flash", silent = true })

-- trouble.nvim
require("trouble").setup({})

vim.keymap.set("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", { desc = "Diagnostics (Trouble)" })
vim.keymap.set(
	"n",
	"<leader>xX",
	"<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
	{ desc = "Buffer Diagnostics (Trouble)" }
)
vim.keymap.set("n", "<leader>xQ", "<cmd>Trouble qflist toggle<cr>", { desc = "Quickfix List (Trouble)" })

-- bufferline
require("bufferline").setup({
	options = {
		mode = "buffers", -- change to "tabs" if you only want Neovim tabpages
		diagnostics = "nvim_lsp",
		separator_style = "thin", -- "slant" | "slope" | "thick" | "thin"
		show_buffer_close_icons = true,
		show_close_icon = false,
		always_show_bufferline = true,
		diagnostics_indicator = function(count, level)
			local icon = level:match("error") and " " or " "
			return " " .. icon .. count
		end,
		hover = {
			enabled = true,
			delay = 200,
			reveal = { "close" },
		},
	},
})

local map = vim.keymap.set
map("n", "<leader>bh", "<cmd>BufferLineCyclePrev<cr>", { desc = "Prev Buffer" })
map("n", "<leader>bl", "<cmd>BufferLineCycleNext<cr>", { desc = "Next Buffer" })
map("n", "<leader>bp", "<cmd>BufferLineTogglePin<cr>", { desc = "Toggle Pin" })
map("n", "<leader>bP", "<cmd>BufferLineGroupClose ungrouped<cr>", { desc = "Delete Non-Pinned Buffers" })
map("n", "<leader>bo", "<cmd>BufferLineCloseOthers<cr>", { desc = "Delete Other Buffers" })
map("n", "<leader>bc", "<cmd>bdelete<cr>", { desc = "Delete Buffer" })

-- Persistence
require("persistence").setup({})

local map = vim.keymap.set
-- Restore the session for the current directory
map("n", "<leader>qs", function()
	require("persistence").load()
end, { desc = "Restore Session" })
-- Select a session to load
map("n", "<leader>qS", function()
	require("persistence").select()
end, { desc = "Select Session" })
-- Restore the last session (regardless of directory)
map("n", "<leader>ql", function()
	require("persistence").load({ last = true })
end, { desc = "Restore Last Session" })
-- Don't save current session on exit
map("n", "<leader>qd", function()
	require("persistence").stop()
end, { desc = "Don't Save Current Session" })

-- Todo-comment
require("todo-comments").setup({})

local map = vim.keymap.set
map("n", "]t", function()
	require("todo-comments").jump_next()
end, { desc = "Next Todo Comment" })
map("n", "[t", function()
	require("todo-comments").jump_prev()
end, { desc = "Previous Todo Comment" })
map("n", "<leader>xt", "<cmd>TodoQuickFix<cr>", { desc = "Todo (Quickfix)" })
