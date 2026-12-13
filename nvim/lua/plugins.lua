vim.pack.add({
    "https://github.com/folke/which-key.nvim",
    "https://github.com/nvim-lua/plenary.nvim",
    "https://github.com/nvim-telescope/telescope.nvim",
    "https://github.com/nvim-tree/nvim-web-devicons",
    "https://github.com/nvim-tree/nvim-tree.lua",
    "https://github.com/stevearc/oil.nvim",
    "https://github.com/neovim/nvim-lspconfig",
    "https://github.com/mason-org/mason.nvim",
    "https://github.com/mason-org/mason-lspconfig.nvim",
    "https://github.com/folke/lazydev.nvim",
    "https://github.com/lewis6991/gitsigns.nvim",
    "https://github.com/folke/tokyonight.nvim",
    "https://github.com/rebelot/kanagawa.nvim",
    {
    src = "https://github.com/saghen/blink.cmp",
    version = vim.version.range("1.*"),
    },
    {
    src = "https://github.com/nvim-treesitter/nvim-treesitter",
    version = "main",
    },
})

require("which-key").setup({})
require("gitsigns").setup({})
require("lazydev").setup({})
require("telescope").setup({})
require("nvim-tree").setup({})
require("oil").setup({keymaps = {
    ["<C-d>"] = "actions.preview_scroll_down",
    ["<C-u>"] = "actions.preview_scroll_up",
}})
require("blink.cmp").setup({
    keymap = { preset = "default" },
    fuzzy = { implementation = "lua" },
    signature = { enabled = true },
})

-- Enable Tree-sitter highlighting when a parser is available
vim.api.nvim_create_autocmd("FileType", {
    callback = function(event)
        local lang = vim.treesitter.language.get_lang(event.match)

        if lang and vim.treesitter.language.add(lang) then
            vim.treesitter.start(event.buf, lang)
        end
    end,
})

require("nvim-treesitter").install({
    "c",
    "cpp",
    "rust",
    "python",
    "lua",
    "json",
    "jsonc",
    "yaml",
    "bash",
    "toml",
    "java",
    "kotlin",
    "javascript",
    "typescript",
    "tsx",
    "markdown",
    "markdown_inline",
})

-- color scheme
vim.cmd.colorscheme("tokyonight-night")
-- vim.cmd.colorscheme("tokyonight-moon")
-- vim.cmd.colorscheme("kanagawa-dragon")
-- vim.cmd.colorscheme("kanagawa-wave")

