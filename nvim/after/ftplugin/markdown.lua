-- gj and gk do visual lines, not actual lines
-- vim.keymap.set("n", "j", "gj")
-- vim.keymap.set("n", "k", "gk")

-- vim.keymap.set("n", "$", "g$")

-- force line break
-- vim.opt.linebreak = true
-- vim.opt.wrap = true

-- spellcheck
vim.opt.spell = true
vim.opt.spelllang = "en_us"

-- Tabs
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.smartindent = true

vim.api.nvim_create_user_command("W",
  function(args)
    vim.cmd("Burrito");
  end, {}
)
