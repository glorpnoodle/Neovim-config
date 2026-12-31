vim.pack.add({
  "https://github.com/windwp/nvim-ts-autotag",
})

require("nvim-ts-autotag").setup({
  opts = {
    enable_close = true,          -- auto-close tags like <div> -> <div></div>
    enable_rename = true,         -- auto-rename matching tag pairs
    enable_close_on_slash = false, -- set true to auto-close on </
  },
})
