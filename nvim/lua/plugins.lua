vim.pack.add({
    "https://github.com/folke/which-key.nvim",
    "https://github.com/nvim-lua/plenary.nvim",
    "https://github.com/nvim-telescope/telescope.nvim",
    "https://github.com/nvim-tree/nvim-web-devicons",
    "https://github.com/nvim-tree/nvim-tree.lua",
    "https://github.com/stevearc/oil.nvim",
})

require("which-key").setup({})
require("telescope").setup({})
require("nvim-tree").setup({})
require("oil").setup({})
