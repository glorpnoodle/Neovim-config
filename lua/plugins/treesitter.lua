-- Auto update
vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    if ev.data.spec.name == "nvim-treesitter"
      and (ev.data.kind == "install" or ev.data.kind == "update")
    then
      vim.schedule(function()
        if vim.fn.exists(":TSUpdate") == 2 then
          vim.cmd("TSUpdate")
        end
      end)
    end
  end,
})

-- Treesitter plugin
vim.pack.add({
    'https://github.com/nvim-treesitter/nvim-treesitter.git'
})

-- Configs
require("nvim-treesitter").install({
  "vim", "c", "cpp", "html", "css", "lua", "python", "rust",
})

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("TreeSitterConfig", { clear = true }),
  callback = function(ev)
    if pcall(vim.treesitter.start, ev.buf) then
      vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})
