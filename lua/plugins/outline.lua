-- 1. Register and install outline.nvim via vim.pack
vim.pack.add({
  "https://github.com/hedyhli/outline.nvim",
})

-- 2. Basic setup
require("outline").setup({
  outline_window = {
    position = "left",
    width = 14,
    auto_close = false,
  },
})

-- 3. LazyVim-style toggle keymap (<leader>cs = Code Symbols)
vim.keymap.set("n", "<leader>cs", "<cmd>Outline<cr>", { desc = "Toggle Outline" })
