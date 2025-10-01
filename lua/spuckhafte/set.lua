vim.g.mapleader = " "
vim.opt.softtabstop = 4
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.wo.number = true
vim.opt.smartindent = true
vim.api.nvim_set_option("clipboard","unnamedplus")

--prev buffer
vim.keymap.set("n", "<leader>b", ":b#<CR>")


