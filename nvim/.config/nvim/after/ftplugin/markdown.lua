vim.opt_local.conceallevel = 0
vim.opt_local.softtabstop = 2
vim.opt_local.shiftwidth = 2

-- Wrapping
vim.opt_local.wrap = true
vim.opt_local.linebreak = true
vim.opt_local.breakindent = true

-- Movement by screen row
local expr = { buffer = true, expr = true, silent = true }
local opts = { buffer = true, silent = true }
vim.keymap.set({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", expr)
vim.keymap.set({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", expr)
vim.keymap.set({ "n", "x" }, "0", "g0", opts)
vim.keymap.set({ "n", "x" }, "$", "g$", opts)
vim.keymap.set({ "n", "x" }, "^", "g^", opts)

-- Insert at screen row
vim.keymap.set("n", "I", "g^i", opts)
vim.keymap.set("n", "A", "g$a", opts)

-- Your insert mapping
vim.keymap.set("i", "<A-'>", "`", { buffer = true })
