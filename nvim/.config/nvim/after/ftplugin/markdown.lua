vim.opt_local.conceallevel = 0
vim.opt_local.softtabstop = 2
vim.opt_local.shiftwidth = 2
vim.opt_local.spell = true
vim.opt_local.wrap = true
vim.opt_local.linebreak = true
vim.opt_local.breakindent = true

local expr = { buffer = true, expr = true, silent = true }
local opts = { buffer = true, silent = true }
vim.keymap.set({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", expr)
vim.keymap.set({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", expr)
vim.keymap.set({ "n", "x" }, "0", "g0", opts)
vim.keymap.set({ "n", "x" }, "$", "g$", opts)
vim.keymap.set({ "n", "x" }, "^", "g^", opts)
vim.keymap.set("n", "I", "g^i", opts)
vim.keymap.set("n", "A", "g$a", opts)

vim.keymap.set("i", "<A-'>", "`", { buffer = true })
vim.keymap.set("n", "<C-l>", function()
    local line = vim.api.nvim_get_current_line()
    local new
    if line:find("%- %[ %]") then
        new = line:gsub("%- %[ %]", "- [x]", 1)
    elseif line:find("%- %[[xX]%]") then
        new = line:gsub("%- %[[xX]%]", "- [ ]", 1)
    else
        return
    end
    vim.api.nvim_set_current_line(new)
end, { buffer = true, desc = "Toggle checkbox" })
