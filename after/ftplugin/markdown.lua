--SOFT WRAPPING
vim.opt_local.wrap = true
vim.opt_local.linebreak = true
vim.opt_local.textwidth = 0
vim.opt_local.wrapmargin = 0
vim.opt_local.showbreak = "↳ "

vim.keymap.set("n", "<leader>uw", function()
    vim.opt_local.wrap = not vim.wo.wrap
end, { buffer = true, desc = "Toggle wrap" })

-- Move by visual lines instead of physical lines
vim.keymap.set("n", "j", "gj", { buffer = true, silent = true })
vim.keymap.set("n", "k", "gk", { buffer = true, silent = true })
