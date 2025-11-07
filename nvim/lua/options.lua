vim.opt.number = true
vim.opt.relativenumber = false
vim.keymap.set("n", "<F5>", ":w<CR>:!python3 %<CR>", { noremap = true })
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
vim.opt.scrolloff = 8
