vim.keymap.set("n", "gd", "<cmd>lua vim.lsp.buf.definition()<CR>")
vim.keymap.set("n", "gD", "<cmd>lua vim.lsp.buf.declaration()<CR>")

vim.keymap.set("n", "<leader>w", "<cmd>vsplit | Oil<CR>")

-- remove highlights with the escape key
vim.keymap.set("n", "<esc>", "<cmd>noh<CR>", { silent = true })

-- mini diff keybind
vim.keymap.set("n", "<leader>md", "<cmd>lua MiniDiff.toggle_overlay()<CR>")

vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float)

-- mini pick keybinds
vim.keymap.set("n", "<leader><leader>", "<cmd>Pick files<CR>")
vim.keymap.set("n", "<leader>g", "<cmd>Pick grep_live<CR>");
vim.keymap.set("n", "<leader>h", "<cmd> Pick help<CR>");

-- oil keybinds
vim.keymap.set("n", "<leader>e", "<cmd>Oil<CR>")

-- terminal
vim.keymap.set("n", "<leader>t", "<cmd>botright split | resize 13 | terminal<CR>A", { silent = true })
vim.keymap.set("t", "<esc>", "<C-\\><C-n>", { silent = true })
