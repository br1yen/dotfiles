--- Options
vim.loader.enable()

vim.g.mapleader = " "

vim.o.mouse = "a"
vim.o.termguicolors = true
vim.o.number = true
vim.o.relativenumber = true
vim.o.signcolumn = "no"
vim.o.showmode = false
vim.o.cursorline = true
vim.o.winborder = "none"
vim.o.colorcolumn = "0"
vim.o.laststatus = 3
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.softtabstop = 4
vim.o.expandtab = true
vim.o.wrap = true
vim.o.spell = true
vim.o.autoindent = true
vim.o.smartindent = true
vim.o.linebreak = true

vim.o.statuscolumn = "%=%{v:virtnum > 0 ? '↳ ' : (v:relnum == 0 ? v:lnum : v:relnum) .. ' '}"
vim.opt.fillchars = {
    fold = " ",
    foldopen = "-",
    foldclose = "+",
    foldinner = " ",
    foldsep = " ",
}

vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.undofile = true
vim.o.swapfile = false

vim.o.updatetime = 250

vim.o.splitright = true
vim.o.splitbelow = true

vim.o.scrolloff = 999
vim.o.sidescrolloff = 10
vim.o.smoothscroll = true
vim.o.confirm = true
vim.o.completeopt = "menuone,noselect,fuzzy"
vim.o.pumheight = 10

vim.api.nvim_create_autocmd("UIEnter", {
    callback = function()
        vim.o.clipboard = "unnamedplus"
    end,
})

--- Colors
vim.pack.add({ "https://github.com/ramojus/mellifluous.nvim" })
require("mellifluous").setup({
    styles = {
        comments = { italic = true },
    },
    flat_background = {
        line_numbers = true,
    },
    highlight_overrides = {
        dark = function(highlighter, colors)
            highlighter.set("@org.agenda.scheduled", { fg = colors.green:lightened(10) })
            highlighter.set("@org.checkbox.org", { fg = colors.green })
            highlighter.set("@org.agenda.scheduled_past", { fg = highlighter.get("LineNr").fg })
            highlighter.set("Folded", { fg = colors.green:lightened(10) })

            highlighter.set("@markup.list.unchecked.markdown", { fg = colors.green })
            highlighter.set("@markup.list.unchecked", { fg = colors.green })
            highlighter.set("@markup.list.checked.markdown", { fg = colors.green })
            highlighter.set("@markup.list.checked", { fg = colors.green })
        end,
    },
})
vim.api.nvim_create_autocmd("ColorScheme", {
    pattern = "mellifluous",
    callback = function()
        local groups = { "@markup.heading", "markdownHeadingDelimiter" }
        for i = 1, 6 do
            table.insert(groups, "@markup.heading." .. i .. ".markdown")
            table.insert(groups, "markdownH" .. i)
        end
        for _, name in ipairs(groups) do
            local hl = vim.api.nvim_get_hl(0, { name = name, link = false })
            hl.bg = nil
            vim.api.nvim_set_hl(0, name, hl --[[@as vim.api.keyset.highlight]])
        end
    end,
})

vim.api.nvim_create_autocmd("ColorScheme", {
    callback = function()
        local red = vim.api.nvim_get_hl(0, { name = "DiagnosticError", link = false }).fg
        vim.api.nvim_set_hl(0, "SpellBad", { undercurl = true, sp = red })
    end,
})

vim.opt.background = "dark"
vim.cmd.colorscheme("mellifluous")

--- Mini Icons
vim.pack.add({ "https://github.com/nvim-mini/mini.icons" })
require('mini.icons').setup()

--- Auto-pair
vim.pack.add({
    "https://github.com/windwp/nvim-autopairs",
})
require("nvim-autopairs").setup({
    enable_check_bracket_line = false,
})

--- Autocmds
vim.api.nvim_create_autocmd({ "TextYankPost", "TextPutPost" }, {
    pattern = "*",
    callback = function()
        vim.hl.hl_op({
            higroup = "Visual",
            timeout = 150,
        })
    end,
})

vim.api.nvim_create_autocmd("TermOpen", {
    pattern = "*",
    callback = function()
        vim.opt_local.spell = false
        vim.opt_local.cursorline = false
    end,
})

vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
        local name = ev.data.spec.name
        local kind = ev.data.kind

        if kind ~= "install" and kind ~= "update" then
            return
        end

        if name == "nvim-treesitter" then
            if not ev.data.active then
                vim.cmd.packadd("nvim-treesitter")
            end
            vim.cmd("TSUpdate")
            return
        end

        if name == "firenvim" and (kind == "install" or kind == "update") then
            if not ev.data.active then
                vim.cmd.packadd("firenvim")
            end
            vim.fn["firenvim#install"](0)
        end
    end,
})

--- Firenvim
vim.pack.add({ "https://github.com/glacambre/firenvim" })

vim.g.firenvim_config = {
    localSettings = {
        [".*"] = {
            takeover = "never",
        },
    },
}

--- Local functions
local function pack_clean()
    local unused_plugins = {}

    for _, plugin in ipairs(vim.pack.get()) do
        if not plugin.active then
            table.insert(unused_plugins, plugin.spec.name)
        end
    end

    if #unused_plugins == 0 then
        print("No unused plugins.")
        return
    end

    local choice = vim.fn.confirm("Remove unused plugins?\n" .. table.concat(unused_plugins, "\n"), "&Yes\n&No", 2)
    if choice == 1 then
        vim.pack.del(unused_plugins)
    end
end

--- Debug
-- vim.pack.add({
--     "https://github.com/mfussenegger/nvim-dap",
--     {
--         src = "https://github.com/igorlfs/nvim-dap-view",
--         version = vim.version.range("1.*"),
--     },
--     "https://github.com/theHamsta/nvim-dap-virtual-text",
-- })
-- require("dap-view").setup()
-- require("nvim-dap-virtual-text").setup({
--     commented = true,
--     highlight_changed_variables = true,
-- })

--- Mason
vim.pack.add({
    "https://github.com/mason-org/mason.nvim",
    "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
})

require("mason").setup()

require("mason-tool-installer").setup({
    ensure_installed = {
        -- LSP servers
        "lua-language-server",
        -- "jdtls",
        "tinymist",
        "markdown-oxide",

        -- Debug
        -- "java-debug-adapter",
    },
})
--- LSP
vim.pack.add({ "https://github.com/neovim/nvim-lspconfig" })

-- Markdown
vim.lsp.config("markdown_oxide", {
    cmd = { "markdown-oxide" },
    filetypes = { "markdown" },
    root_markers = { ".stfolder" },
    capabilities = {
        workspace = {
            didChangeWatchedFiles = { dynamicRegistration = true },
        },
    },
})
vim.lsp.enable("markdown_oxide")

-- Lua
vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            runtime = { version = "LuaJIT" },
            workspace = {
                checkThirdParty = false,
                library = { vim.env.VIMRUNTIME },
            },
        },
    },
})
vim.lsp.enable({ "lua_ls" })

-- Java
-- vim.pack.add({ "https://github.com/mfussenegger/nvim-jdtls" })

-- Typst
vim.lsp.config("tinymist", {
    settings = {
        formatterMode = "typstyle",
        formatterProseWrap = true,
        formatterPrintWidth = 80,
    },
})
vim.lsp.enable({ "tinymist" })

-- Configuration
vim.diagnostic.config({
    update_in_insert = false,
    severity_sort = true,
    virtual_text = true,
    underline = { severity = { min = vim.diagnostic.severity.WARN } },
    jump = {
        on_jump = function(_, bufnr)
            vim.diagnostic.open_float({
                bufnr = bufnr,
                scope = "cursor",
                focus = false,
            })
        end,
    },
})

-- Format on save
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if not client or not client:supports_method("textDocument/formatting", args.buf) then
            return
        end
        local lsp_group = vim.api.nvim_create_augroup("lsp-format-" .. args.buf, { clear = true })
        vim.api.nvim_create_autocmd("BufWritePre", {
            group = lsp_group,
            buffer = args.buf,
            callback = function()
                vim.lsp.buf.format({ bufnr = args.buf, timeout_ms = 500 })
            end,
        })
    end,
})

--- Completion
vim.pack.add({
    "https://github.com/saghen/blink.lib",
    "https://github.com/saghen/blink.cmp",
})

require("blink.cmp").build():wait()

require("blink.cmp").setup({
    keymap = {
        preset = "default",
    },

    completion = {
        documentation = {
            auto_show = true,
        },
    },

    sources = {
        default = {
            "lsp",
            "path",
            "snippets",
            "buffer",
        },
    },

    cmdline = {
        enabled = true,
        completion = {
            menu = {
                auto_show = true,
            },
        },
        keymap = {
            preset = "inherit",
            ["<C-n>"] = { "select_next", "fallback" },
            ["<C-p>"] = { "select_prev", "fallback" },
            ["<C-y>"] = { "accept", "fallback" },
            ["<C-e>"] = { "cancel", "fallback" },
        },
    },

    fuzzy = {
        implementation = "rust",
    },
})

--- Treesitter
vim.pack.add({ { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" } })
local parsers = { "lua", "typst", "latex" }
require("nvim-treesitter").install(parsers)
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "lua", "java", "typst", "markdown" },
    callback = function()
        pcall(vim.treesitter.start)
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end,
})
vim.o.foldenable = true
vim.o.foldmethod = "expr"
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.o.foldtext = ""
vim.o.foldlevelstart = 99
vim.wo.foldcolumn = "0"

--- Fzf-lua
vim.pack.add({ "https://github.com/ibhagwan/fzf-lua" })
require("fzf-lua").setup({
    fzf_colors = {
        ["fg"] = { "fg", "Normal" },
        ["bg"] = { "bg", "Normal" },
        ["fg+"] = { "fg", "CursorLine" },
        ["bg+"] = { "bg", "CursorLine" },
        ["hl"] = { "fg", "Comment" },
        ["hl+"] = { "fg", "Statement" },
        ["border"] = { "fg", "FloatBorder" },
        ["prompt"] = { "fg", "Special" },
        ["pointer"] = { "fg", "Special" },
        ["marker"] = { "fg", "Keyword" },
    },
    fzf_opts = {
        ["--no-scrollbar"] = true,
    },
    winopts = {
        fullscreen = true,
        border = "none",
        on_create = function()
            vim.keymap.set("t", "<C-[>", "<M-Esc>", {
                buffer = true,
                nowait = true,
                silent = true,
            })
        end,
    },
})

--- Stay-centered
vim.pack.add({ "https://github.com/arnamak/stay-centered.nvim" })
require("stay-centered").setup({
    enabled = true,
    allow_scroll_move = true,
    disable_on_mouse = true,
})

--- Images
vim.pack.add({
    "https://github.com/folke/snacks.nvim",
    "https://github.com/HakonHarnes/img-clip.nvim",
})

require("snacks").setup({
    image = {
        enabled = true,
        icons = {
            image = "",
        },
    },
})

require("img-clip").setup({
    default = {
        dir_path = "assets",
        relative_to_current_file = true,
        use_absolute_path = false,
        prompt_for_file_name = false,
    },
})

vim.pack.add({
    'https://github.com/MeanderingProgrammer/render-markdown.nvim',
})
require('render-markdown').setup({
    bullet = { enabled = false },
    checkbox = { enabled = false },
    heading = { enabled = false },
    link = {
        hyperlink = "",
        wiki = { icon = "" },
        image = "",
    },
    latex = { enabled = false },
    code = {
        width = "block",
        left_pad = 2,
        right_pad = 2,
        min_width = 80,
    },
})



--- Keybinds / keymaps
for i = 1, 9 do
    vim.keymap.set("n", "<leader>" .. i, i .. "gt", { desc = "Go to tab " .. i })
end
vim.keymap.set('n', '-', '<Plug>(nvim-dir-up)')
vim.keymap.set("n", "<C-[>", "<cmd>nohlsearch<CR>", { desc = "Remove highlights" })
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Remove highlights" })
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
vim.keymap.set("t", "<C-[>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
vim.keymap.set("n", "<leader>pc", pack_clean, { desc = "Pack: clean unused" })
vim.keymap.set("n", "<leader>d", vim.diagnostic.setloclist, { desc = "Diagnostics (loclist)" })
vim.keymap.set("n", "<leader>D", vim.diagnostic.setqflist, { desc = "Diagnostics (quickfix)" })
-- vim.keymap.set("n", "gbb", require("dap").toggle_breakpoint, { desc = "Debug: Toggle breakpoint" })
-- vim.keymap.set("n", "gbc", require("dap").continue, { desc = "Debug: Continue" })
-- vim.keymap.set("n", "gbn", require("dap").step_over, { desc = "Debug: Step over" })
-- vim.keymap.set("n", "gbi", require("dap").step_into, { desc = "Debug: Step into" })
-- vim.keymap.set("n", "gbo", require("dap").step_out, { desc = "Debug: Step out" })
-- vim.keymap.set("n", "gbt", require("dap").terminate, { desc = "Debug: Terminate" })
-- vim.keymap.set("n", "<leader>br", require("dap").repl.open, { desc = "Debug: Open REPL" })
-- vim.keymap.set("n", "<leader>bl", require("dap").run_last, { desc = "Debug: Run last configuration" })
-- vim.keymap.set("n", "<leader>bv", "<cmd>DapViewToggle<CR>", { desc = "Debug: Toggle view" })
vim.keymap.set("n", "<leader>f", "<cmd>FzfLua files<cr>", { desc = "Find files" })
vim.keymap.set("n", "<leader>g", "<cmd>FzfLua live_grep<cr>", { desc = "Live grep" })
vim.keymap.set("n", "<leader>l", "<cmd>FzfLua buffers<cr>", { desc = "Buffers" })
vim.keymap.set("n", "<leader>h", "<cmd>FzfLua helptags<cr>", { desc = "Help tags" })
vim.keymap.set("n", "<leader>r", "<cmd>FzfLua oldfiles<cr>", { desc = "Recent files" })
vim.keymap.set("n", "<leader>s", "<cmd>FzfLua lsp_document_symbols<cr>", { desc = "Document symbols" })
vim.keymap.set("n", "<leader>nf", function()
    require("fzf-lua").files({ cwd = "~/Syncthing/notes" })
end, { desc = "Find notes" })
vim.keymap.set("n", "<leader>ng", function()
    require("fzf-lua").live_grep({ cwd = "~/Syncthing/notes" })
end, { desc = "Search notes" })
vim.keymap.set("n", "<leader>p", "<cmd>PasteImage<cr>", { desc = "Paste image" })
