local telescope = require("telescope.builtin")

local map = vim.keymap.set

-- which key groups
require("which-key").add({
    { "<leader>s", group = "Search" },
    { "<leader>c", group = "Code" },
    { "<leader>t", group = "Toggle" },
    { "<leader>g", group = "Git" },
})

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
    desc = "Toggle file [e]xplorer",
})

map("n", "-", "<cmd>Oil<CR>", {
    desc = "Open parent directory",
})

map("n", "<leader>o", function()
    require("oil").open(vim.fn.getcwd())
end, { desc = "Open workspace directory oil" })

-- Language servers
map("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
map("n", "grr", telescope.lsp_references, { desc = "Go to references" })
map("n", "<leader>cr", vim.lsp.buf.rename, { desc = "Code Rename symbol" })
map("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code action" })
map("n", "<leader>cf", vim.lsp.buf.format, { desc = "code format" })
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "code diagnostic" })
map("n", "<leader>th", function()
    vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = "Toggle inlay hints" })


-- Git
local gs = require("gitsigns")
map("n", "<leader>gp", gs.preview_hunk, { desc = "Preview change" })
map("n", "<leader>gs", gs.stage_hunk, { desc = "Stage change" })
map("n", "<leader>gr", gs.reset_hunk, { desc = "Reset change" })
map("n", "<leader>gb", gs.blame_line, { desc = "Blame line" })
map("n", "<leader>gd", gs.diffthis, { desc = "Git diff" })
map("n", "<leader>gt", gs.toggle_current_line_blame, { desc = "Toggle blame" })

