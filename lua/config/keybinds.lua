vim.g.mapleader = " "
--vim.keymap.set("n", "<leader>cd", vim.cmd.Ex)
local map = vim.keymap.set

-- Terminal
local term_buf = nil
local term_win = nil

local function toggle_terminal()
	if term_win and vim.api.nvim_win_is_valid(term_win) then
		vim.api.nvim_win_hide(term_win)
		term_win = nill
	else
		vim.cmd("botright 15split")
		term_win = vim.api.nvim_get_current_win()

		if term_buf and vim.api.nvim_buf_is_valid(term_buf) then
			vim.api.nvim_win_set_buf(term_win, term_buf)
		else
			vim.cmd("terminal")
			term_buf = vim.api.nvim_get_current_buf()
		end
		vim.cmd("startinsert")
	end
end

local modes = { "n", "t", "i", "v" }
vim.keymap.set(modes, "<C-/>", toggle_terminal, { desc = "Toggle Terminal" })
vim.keymap.set(modes, "<C-_>", toggle_terminal, { desc = "Toggle Terminal" })

-- PackList / list plugin
vim.api.nvim_create_user_command("PackList", function()
	local packs = vim.pack.get()
	table.sort(packs, function(a, b)
		return a.spec.name < b.spec.name
	end)

	local lines = {}
	for _, p in ipairs(packs) do
		local status = p.active and "active" or "inactive"
		table.insert(lines, string.format("%-26s %s", p.spec.name, status))
	end

	if #lines == 0 then
		vim.notify("No vim.pack plugins found", vim.log.levels.INFO)
		return
	end

	vim.notify(table.concat(lines, "\n"), vim.log.levels.INFO, { title = "vim.pack" })
end, { desc = "List vim.pack plugins and status" })

-- Optional shortcut (e.g., <leader>pp)
vim.keymap.set("n", "<leader>pp", "<cmd>PackList<cr>", { desc = "List vim.pack plugins" })

-- Tabs
map("n", "<leader><tab>l", "<cmd>tablast<cr>", { desc = "Last Tab" })
map("n", "<leader><tab>o", "<cmd>tabonly<cr>", { desc = "Close Other Tabs" })
map("n", "<leader><tab>f", "<cmd>tabfirst<cr>", { desc = "First Tab" })
map("n", "<leader><tab><tab>", "<cmd>tabnew<cr>", { desc = "New Tab" })
map("n", "<leader><tab>]", "<cmd>tabnext<cr>", { desc = "Next Tab" })
map("n", "<leader><tab>c", "<cmd>tabclose<cr>", { desc = "Close Tab" })
map("n", "<leader><tab>[", "<cmd>tabprevious<cr>", { desc = "Previous Tab" })

-- Quick cycle left/right with Shift + H / L
map("n", "<S-h>", "<cmd>tabprevious<cr>", { desc = "Prev Tab" })
map("n", "<S-l>", "<cmd>tabnext<cr>", { desc = "Next Tab" })

-- Or, if you prefer LazyVim's default (cycling open *buffers* instead of tabs), swap the two lines above with:
-- map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Prev Buffer" })
-- map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next Buffer" })

-- Move current tab left / right
map("n", "<A-h>", "<cmd>-tabmove<cr>", { desc = "Move Tab Left" })
map("n", "<A-l>", "<cmd>+tabmove<cr>", { desc = "Move Tab Right" })

-- Jump directly to tab 1–5 (optional)
for i = 1, 5 do
	map("n", "<leader><tab>" .. i, i .. "gt", { desc = "Go to Tab " .. i })
end

-- remove highlighting after search
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })

-- Window
-- Move between windows using Ctrl + h/j/k/l
map("n", "<C-h>", "<C-w>h", { desc = "Go to Left Window", remap = true })
map("n", "<C-j>", "<C-w>j", { desc = "Go to Lower Window", remap = true })
map("n", "<C-k>", "<C-w>k", { desc = "Go to Upper Window", remap = true })
map("n", "<C-l>", "<C-w>l", { desc = "Go to Right Window", remap = true })

-- Split & manage windows (matches LazyVim's <leader>w / <leader>- / <leader>|)
map("n", "<leader>-", "<C-w>s", { desc = "Split Window Below", remap = true })
map("n", "<leader>|", "<C-w>v", { desc = "Split Window Right", remap = true })
map("n", "<leader>wc", "<C-w>c", { desc = "Close Window", remap = true })
map("n", "<leader>wo", "<C-w>o", { desc = "Close Other Windows", remap = true })
map("n", "<leader>w=", "<C-w>=", { desc = "Equalize Window Sizes", remap = true })

-- Move the current window itself (Shift + Arrow keys or <leader>w + H/J/K/L)
map("n", "<leader>wH", "<C-w>H", { desc = "Move Window Left" })
map("n", "<leader>wJ", "<C-w>J", { desc = "Move Window Down" })
map("n", "<leader>wK", "<C-w>K", { desc = "Move Window Up" })
map("n", "<leader>wL", "<C-w>L", { desc = "Move Window Right" })
