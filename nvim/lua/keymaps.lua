local telescope = require("telescope.builtin")

local map = vim.keymap.set

-- Window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Window Move left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window Move down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window Move up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window Move right" })

-- Search
map("n", "<Esc>", "<cmd>nohlsearch<CR>", {
    desc = "Clear search highlighting",
})

-- leader key
map("n", "<leader>w", "<cmd>write<CR>", {
    desc = "Save file",
})


-- Telescope
map("n", "<leader>sf", telescope.find_files, { desc = "Search files" })
map("n", "<leader>sg", telescope.live_grep, { desc = "Search grep_file"})
map("n", "<leader>sc", telescope.commands, { desc = "Search commands" })
map("n", "<leader>sk", telescope.keymaps, { desc = "Search keymaps" })
map("n", "<leader>sh", telescope.help_tags, { desc = "Search help" })
map("n", "<leader>sb", telescope.buffers, { desc = "Search buffers" })
map("n", "<leader>sr", telescope.resume, { desc = "Resume search" })
map("n", "<leader>sd", telescope.diagnostics, { desc = "Search diagnostics" })

-- File navigation
map("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", {
    desc = "Toggle file explorer",
})

map("n", "-", "<cmd>Oil<CR>", {
    desc = "Open parent directory",
})
