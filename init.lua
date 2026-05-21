-- vim settings
vim.opt.swapfile = false
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.breakindent = true
vim.opt.signcolumn = "yes"
vim.opt.splitright = true
vim.opt.list = true
vim.opt.listchars = { tab = "  ", trail = "·", nbsp = "␣" }
vim.opt.inccommand = "split"
vim.opt.cursorline = true
vim.opt.scrolloff = 999
vim.opt.wrap = true
vim.opt.linebreak = true

vim.g.mapleader = " "

vim.pack.add({
    { src = "https://github.com/vague2k/vague.nvim" },
    { src = "https://github.com/nvim-mini/mini.pick" },
    { src = "https://github.com/stevearc/oil.nvim" },
    { src = "https://github.com/neovim/nvim-lspconfig" },
    { src = "https://github.com/nvim-mini/mini.diff" },
    { src = "https://github.com/iamcco/markdown-preview.nvim" },
    { src = "https://github.com/chomosuke/typst-preview.nvim" },
})

require("mini.pick").setup()
require("oil").setup()

require("typst-preview").setup({
    open_cmd = "open -na Firefox --args --new-window %s --class typst-preview"
})

require "mini.diff".setup({
    view = {
        style = 'sign',
        signs = { add = '+', change = '~', delete = '-' },
    }
})

vim.api.nvim_set_keymap("n", "gD", "<cmd>lua vim.lsp.buf.declaration()<CR>", { noremap = true, silent = true })

vim.api.nvim_set_keymap("n", "gd", "<cmd>lua vim.lsp.buf.definition()<CR>", { noremap = true, silent = true })

-- remove highlights with the escape key
vim.keymap.set("n", "<esc>", "<cmd>noh<CR>")

-- mini diff keybind
vim.keymap.set("n", "<leader>md", "<cmd>lua MiniDiff.toggle_overlay()<CR>")

vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float)

-- mini pick keybinds
vim.keymap.set("n", "<leader><leader>", "<cmd>Pick files<CR>")
vim.keymap.set("n", "<leader>g", "<cmd>Pick grep_live<CR>");
vim.keymap.set("n", "<leader>h", "<cmd> Pick help<CR>");

-- oil keybinds
vim.keymap.set("n", "<leader>e", "<cmd>Oil<CR>")

-- set color scheme
vim.cmd.colorscheme("vague")

vim.lsp.enable({
    "lua_ls",
    "clangd",
    "rust_analyzer",
    "sourcekit",
    "jdtls",
    "tinymist",
    "tsserver",
})

vim.lsp.config('tsserver', {
    cmd = { 'typescript-language-server', '--stdio' },
    filetypes = { 'typescript' },
    root_dir = vim.fs.root(0, { 'package.json', '.git' }),
})


vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            workspace = {
                library = vim.api.nvim_get_runtime_file("", true),
            }
        },
    },
})

vim.lsp.config("sourcekit", {
    filetypes = { "swift" }
})

vim.lsp.config("jdtls", {
    settings = {
        java = {
            format = {
                enabled = true,
                settings = {
                    url = "https://github.com/google/styleguide/blob/gh-pages/eclipse-java-google-style.xml",
                    profile = "GoogleStyle",
                },
            }
        }
    }
})

-- diagnostic settings
vim.diagnostic.config({
    virtual_text = true,
    signs = true,
    underline = true,
})

-- lsp completion
vim.cmd([[set completeopt+=menuone,noinsert,popup]])
vim.cmd([[set shortmess+=c]])

-- disable enter to accept completion
vim.keymap.set("i", "<CR>", function()
    if vim.fn.pumvisible() == 1 then
        return "<C-e><CR>"
    else
        return "<CR>"
    end
end, { expr = true })

local function enableLspCompletion(client, args)
    -- extend trigger characters
    local chars = {}
    for i = 32, 126 do
        table.insert(chars, string.char(i))
    end
    client.server_capabilities.completionProvider.triggerCharacters = chars

    -- enable lsp completion
    vim.lsp.completion.enable(true, client.id, args.bufnr, {
        autotrigger = true,
    })
end

-- auto formatting on save
local function enableFormatting(client, args)
    vim.api.nvim_create_autocmd("BufWritePre", {
        buffer = args.buf,
        callback = function()
            vim.lsp.buf.format({ bufnr = args.buf, id = client.id, timeout_ms = 1000 })
        end,
    })
end

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
        if client:supports_method("textDocument/completion") then
            enableLspCompletion(client, args)
        end

        if client:supports_method("textDocument/formatting") or client.name == "jdtls" then
            enableFormatting(client, args)
        end

        if client.name == "tinymist" then
            vim.cmd("TypstPreview")
        end
    end,
})

vim.api.nvim_create_autocmd("PackChanged", {
    callback = function()
        vim.fn["mkdp#util#install"]()
    end,
})
