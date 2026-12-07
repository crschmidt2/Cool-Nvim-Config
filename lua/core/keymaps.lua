local utils = require("lib.utils")

--LEADER
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

--SAVE & QUIT
vim.keymap.set('', '<C-s>', '<cmd>w<CR>')
vim.keymap.set('', '<C-q>', '<cmd>q<CR>')
vim.keymap.set('', '<C-x>', '<cmd>qa<CR>')

--TABS
-- vim.keymap.set({ 'n', 'v', 'i' }, '<C-t>', '<cmd>tabnew<CR>')

--SPLIT PANES
vim.keymap.set('', '<C-h>', function() vim.cmd.wincmd('h') end)
vim.keymap.set('', '<C-j>', function() vim.cmd.wincmd('j') end)
vim.keymap.set('', '<C-k>', function() vim.cmd.wincmd('k') end)
vim.keymap.set('', '<C-l>', function() vim.cmd.wincmd('l') end)

vim.keymap.set('', '<A-y>', '<C-w>v')
vim.keymap.set('', '<A-x>', '<C-w>s')

vim.keymap.set('', '<A-h>', '5<C-w><S-<>')
vim.keymap.set('', '<A-j>', '5<C-w><S-->')
vim.keymap.set('', '<A-k>', '5<C-w><S-+>')
vim.keymap.set('', '<A-l>', '5<C-w><S->>')
vim.keymap.set('', '<A-=>', '<C-w>=')

--YANKING + PASTING
vim.keymap.set({ 'n', 'v' }, '<C-p>', '"0p')

vim.keymap.set('n', '<leader>yp', function()
  local p = vim.fn.expand('%:p'):gsub('\\', '/')
  vim.fn.setreg('+', p)
  vim.notify(p)
end, { desc = 'Yank path (unix style)' })

vim.keymap.set('n', '<leader>yP', function()
  local p = vim.fn.expand('%:p'):gsub('/', '\\')
  vim.fn.setreg('+', p)
  vim.notify(p)
end, { desc = 'Yank path (windows style)' })

--TOGGLE LINE NUMBERS
vim.keymap.set('', '<leader>rn', function()
    local lineNumbers = vim.opt.relativenumber:get()
    vim.opt.relativenumber = not lineNumbers
end)

-- TERMINAL
-- The terminal emulator uses the shell in your $SHELL
-- environment variable. On windows, you probably want to set this
-- to powershell.
local termNormalMode = [[<C-\\><C-n>]]
local termWinCmd = function(wincmd)
    vim.api.nvim_input(termNormalMode)
    vim.cmd.wincmd(wincmd)
end

vim.keymap.set('t', '<C-n>', '<C-\\><C-n>')
vim.keymap.set('t', '<C-h>', function() termWinCmd('h') end)
vim.keymap.set('t', '<C-j>', function() termWinCmd('j') end)
vim.keymap.set('t', '<C-k>', function() termWinCmd('k') end)
vim.keymap.set('t', '<C-l>', function() termWinCmd('l') end)

vim.keymap.set('n', '<leader>y', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

--DIAGNOSTICS
-- the default ]d/[d are remapped to the diff jumps below
vim.keymap.set('n', ']e', function()
    vim.diagnostic.jump { count = vim.v.count1 }
end, { desc = 'Jump to next diagnostic' })

vim.keymap.set('n', '[e', function()
    vim.diagnostic.jump { count = -vim.v.count1 }
end, { desc = 'Jump to previous diagnostic' })

vim.keymap.set("n", "<leader>yd", function()
    local line = vim.api.nvim_win_get_cursor(0)[1]
    local diagnostics = vim.diagnostic.get(0, { lnum = line - 1 })

    vim.fn.setreg('+', {}, 'V')

    for _, diagnostic in ipairs(diagnostics) do
        vim.fn.setreg(
            '+',
            vim.fn.getreg('+') .. diagnostic["message"],
            'V'
        )
    end
end, { desc = "Copy current line diagnostics" })

vim.keymap.set('n', '<leader>td', function()
  local enabled = vim.diagnostic.is_enabled()
  vim.diagnostic.enable(not enabled)
  print("Diagnostics " .. (not enabled and "Enabled" or "Disabled"))
end, { desc = "Toggle diagnostics" })

--DIFF JUMPS
-- ]c/[c are taken by the treesitter @class textobject (see plugins/treesitter.lua)
vim.keymap.set({ 'n', 'x', 'o' }, ']d', ']c', { desc = 'Jump to next diff' })
vim.keymap.set({ 'n', 'x', 'o' }, '[d', '[c', { desc = 'Jump to previous diff' })

--SEMICOLONS
vim.keymap.set({ 'n', 'i' }, '<A-;>', function()
    utils.place_at_end_of_line(';')
end, { desc = "Place semicolon at end of line" })

vim.keymap.set({ 'n', 'i' }, '<A-,>', function()
    utils.place_at_end_of_line(',')
end, { desc = "Place comma at end of line" })

--WORD WRAP
vim.keymap.set('', '<leader>wr', function()
    local wrap = vim.opt.wrap:get()
    vim.opt.wrap = not wrap
end)
