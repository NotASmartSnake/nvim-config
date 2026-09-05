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
vim.opt.termguicolors = true
vim.g.mapleader = " "

require("plugins.init")
require("keymaps")
local completion = require("completion")

vim.cmd.colorscheme("vague")

vim.lsp.enable({
    "lua_ls",
    "clangd",
    "rust_analyzer",
    "tinymist",
    "tsserver",
})

vim.diagnostic.config({
    virtual_text = true,
    signs = true,
    underline = true,
})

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
            completion.enable(client, args)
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
