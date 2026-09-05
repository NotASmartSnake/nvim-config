vim.pack.add({
    { src = "https://github.com/vague2k/vague.nvim" },
    { src = "https://github.com/nvim-mini/mini.pick" },
    { src = "https://github.com/stevearc/oil.nvim" },
    { src = "https://github.com/neovim/nvim-lspconfig" },
    { src = "https://github.com/nvim-mini/mini.diff" },
    { src = "https://github.com/iamcco/markdown-preview.nvim" },
    { src = "https://github.com/chomosuke/typst-preview.nvim" },
    { src = "https://github.com/mfussenegger/nvim-jdtls" },
    { src = "https://github.com/nvim-mini/mini.surround" },
})

require("mini.pick").setup()
require("mini.surround").setup()
require("oil").setup()

local mac_open_cmd = "open -na Firefox --args --new-window %s --class typst-preview"
local linux_open_cmd = "firefox --new-window %s --class typst-preview"
local typst_open_cmd = (vim.uv.os_uname().sysname == "Darwin") and mac_open_cmd or linux_open_cmd

require("typst-preview").setup({
    open_cmd = typst_open_cmd
})

require "mini.diff".setup({
    view = {
        style = 'sign',
        signs = { add = '+', change = '~', delete = '-' },
    }
})
