-- Set <space> as the leader and import keymaps
vim.g.mapleader = " "
vim.g.maplocalleader = " "
require("config.keymaps")

-- Load Lazy.nvim configs
require("config.lazy")

local set = vim.opt

-- Tab & Shift Options
-- tabstop: a tab character displays as 4 spaces
-- shiftwidth: indentation commands use 4 spaces
-- softtabstop: pressing tab inserts 4 spaces
-- expandtab: convert tab presses into spaces
set.tabstop = 4
set.shiftwidth = 4
set.softtabstop = 4
set.expandtab = true

-- Allow paste from clipboard buffer with p
set.clipboard = "unnamedplus"

-- numbering options
set.number = true
set.relativenumber = true
