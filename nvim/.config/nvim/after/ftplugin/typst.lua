vim.opt_local.formatoptions = "tcqjn"
vim.opt_local.textwidth = 80
vim.opt_local.formatlistpat = [[^\s*\%(\d\+\.\|[-+/]\)\s\+]]

local expr = { buffer = true, expr = true, silent = true }
local opts = { buffer = true, silent = true }
vim.keymap.set({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", expr)
vim.keymap.set({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", expr)
vim.keymap.set({ "n", "x" }, "0", "g0", opts)
vim.keymap.set({ "n", "x" }, "$", "g$", opts)
vim.keymap.set({ "n", "x" }, "^", "g^", opts)
vim.keymap.set("n", "I", "g^i", opts)
vim.keymap.set("n", "A", "g$a", opts)

local function compile()
    vim.cmd("silent update")
    local file = vim.fn.expand("%:p")
    vim.system(
        { "typst", "compile", file },
        { text = true },
        vim.schedule_wrap(function(res)
            if res.code ~= 0 then
                vim.notify(res.stderr, vim.log.levels.ERROR)
            else
                vim.notify("Compiled " .. vim.fn.fnamemodify(file, ":t"))
            end
        end)
    )
end
vim.keymap.set("n", "<leader>c", compile, { buffer = true, desc = "Compile to PDF" })

vim.keymap.set("n", "<leader>o", function()
    vim.system({ "zathura", vim.fn.expand("%:p:r") .. ".pdf" }, { detach = true })
end, { buffer = true, desc = "Open in Zathura" })
