local map = vim.keymap.set

-- VS Code-ish basics
map("n", "<C-s>", "<cmd>w<cr>", { desc = "Save" })
map("i", "<C-s>", "<esc><cmd>w<cr>a", { desc = "Save" })
-- map("n", "<A-p>", "<cmd>Telescope find_files<cr>", { desc = "Quick open file" })
-- map("n", "<A-S-f>", "<cmd>Telescope live_grep<cr>", { desc = "Search workspace" })
map("n", "<C-`>", "<cmd>ToggleTerm<cr>", { desc = "Toggle terminal" })
map("n", "<C-b>", "<cmd>Neotree toggle<cr>", { desc = "Toggle sidebar" })

map("n", "K", vim.lsp.buf.hover, { desc = "Hover docs" })
map("n", "<F2>", vim.lsp.buf.rename, { desc = "Rename symbol" })
map("n", "<C-.", vim.lsp.buf.code_action, { desc = "Code action" })

-- Diagnostics
map("n", "<F8>", vim.diagnostic.open_float, { desc = "Show diagnostic" })
map("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })
map("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })

-- Buffers, roughly like tabs
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next buffer" })
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Previous buffer" })
map("n", "<C-w>", "<cmd>bdelete<cr>", { desc = "Close buffer" })

-- Codex terminal
map("n", "<leader>ac", "<cmd>ToggleTerm direction=float cmd='codex'<cr>", { desc = "Open Codex" })
