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

require("typst-preview").setup({
    open_cmd = "open -na Firefox --args --new-window %s --class typst-preview"
})

require "mini.diff".setup({
    view = {
        style = 'sign',
        signs = { add = '+', change = '~', delete = '-' },
    }
})
