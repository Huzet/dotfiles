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

-- Rounded corners
opt.winborder = "rounded"
opt.pumblend = 10

-- On Yank highlight 
vim.api.nvim_create_autocmd("TextYankPost", {
    callback = function()
        vim.hl.on_yank({
            timeout = 150,
        })
    end,
})
