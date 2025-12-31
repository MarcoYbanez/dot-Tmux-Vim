-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
--
-- Add any additional options here
vim.g.maplocalleader = ","

vim.opt.colorcolumn = "100"
vim.g.autoformat = true

local opt = vim.opt

opt.tabstop = 2        -- A tab character looks like 4 spaces
opt.shiftwidth = 4     -- Indents are 4 spaces wide
opt.softtabstop = 2    -- Pressing <Tab> inserts a tab that looks like 4 spaces
opt.expandtab = false  -- Use actual tab characters, not spaces

vim.g.lazyvim_picker = "fzf"


