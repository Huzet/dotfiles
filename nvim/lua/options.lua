local opt = vim.opt

-- Line numbers
opt.number = true
opt.relativenumber = true

-- Indentation
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true

-- Search
opt.ignorecase = true
opt.smartcase = true

-- Appearance
opt.termguicolors = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.scrolloff = 8

-- Windows
opt.splitright = true
opt.splitbelow = true

-- Editing
opt.clipboard = "unnamedplus"
opt.undofile = true
opt.mouse = "a"
opt.updatetime = 250
