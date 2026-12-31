vim.pack.add({
	"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/ibhagwan/fzf-lua",
	"https://github.com/mikavilpas/yazi.nvim",
})

-- Optional: disable netrw if you want yazi to take over opening directories
vim.g.loaded_netrwPlugin = 1

-- Configure yazi.nvim
require("yazi").setup({
	-- Open yazi instead of netrw when launching `nvim .` or opening a folder
	open_for_directories = true,
	floating_window_scaling_factor = 0.85,
	-- yazi_floating_window_border = "rounded",
	keymaps = {
		show_help = "<f1>",
	},
})

-- LazyVim-style keybindings
vim.keymap.set({ "n", "v" }, "<leader>e", "<cmd>Yazi<cr>", { desc = "Open Yazi at current file" })
vim.keymap.set("n", "<leader>E", "<cmd>Yazi cwd<cr>", { desc = "Open Yazi in cwd" })
vim.keymap.set("n", "<c-up>", "<cmd>Yazi toggle<cr>", { desc = "Resume last Yazi session" })

local map = vim.keymap.set
local fzf = require("fzf-lua")

map("n", "<leader>ff", fzf.files, { desc = "Find Files (fzf-lua)" })
map("n", "<leader>fg", fzf.live_grep, { desc = "Live Grep (fzf-lua)" })
map("n", "<leader>fb", fzf.buffers, { desc = "Buffers (fzf-lua)" })
