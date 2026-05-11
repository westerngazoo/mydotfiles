local map = vim.keymap.set

map("n", "<leader>h", ":%s///<Left><Left>", { desc = "Project-wide replace prompt" })
map("n", "<leader>/", ":nohlsearch<CR>", { silent = true, desc = "Clear search highlight" })

map("n", "<leader>w", ":w<CR>", { desc = "Quick save" })

map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })

map("n", "<C-Left>", ":tabprevious<CR>", { silent = true, desc = "Prev tab" })
map("n", "<C-Right>", ":tabnext<CR>", { silent = true, desc = "Next tab" })
map("n", "<A-Left>", ":tabm -1<CR>", { silent = true, desc = "Move tab left" })
map("n", "<A-Right>", ":tabm +1<CR>", { silent = true, desc = "Move tab right" })

map("n", "<leader>e", vim.diagnostic.open_float, { desc = "Line diagnostics" })
map("n", "[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, { desc = "Prev diagnostic" })
map("n", "]d", function() vim.diagnostic.jump({ count = 1, float = true }) end, { desc = "Next diagnostic" })
map("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Diagnostics to loclist" })
