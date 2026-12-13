-- Line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- Indentation
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Appearance
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.cursorline = true
vim.opt.scrolloff = 8

-- Windows
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Editing
vim.opt.clipboard = "unnamedplus"
vim.opt.undofile = true
vim.opt.mouse = "a"
vim.opt.updatetime = 250

-- Rounded corners
vim.opt.winborder = "rounded"
vim.opt.pumblend = 10

vim.opt.wildoptions = "pum"
vim.opt.wildmenu = true

-- On Yank highlight 
vim.api.nvim_create_autocmd("TextYankPost", {
    callback = function()
        vim.hl.hl_op({
            timeout = 150,
        })
    end,
})
