-- ~/.config/nvim/core/keymaps.lua

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Example keymap

vim.keymap.set("n", "<leader>w", ":w<CR>", { desc = "Save file" })
vim.keymap.set("n", "<leader>n", ":Neotree toggle<CR>", { desc = "Toggle file tree" })
vim.keymap.set("n","K",vim.lsp.buf.hover,{desc="<Temporary> language context on hover"})
vim.keymap.set("n","<leader>ca", vim.lsp.buf.code_action,{desc="<Temporary> language code actions"})
vim.keymap.set("n", "<leader>km", "<cmd>Telescope keymaps<CR>", { desc = "Show keymaps" })


