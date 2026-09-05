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

return {
    enable = function(client, args)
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
}
