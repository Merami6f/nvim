vim.pack.add({
    { src = 'https://github.com/neovim/nvim-lspconfig' },
    { src = 'https://github.com/mason-org/mason.nvim' }
})
require('mason').setup()

vim.lsp.enable('lua_ls')

vim.o.autocomplete = true

vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('my.lsp', {}),
    callback = function(ev)
        local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
        if client:supports_method('textDocument/completion') then
            vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
        end
        if not client:supports_method('textDocument/willSaveWaitUntil')
            and client:supports_method('textDocument/formatting') then
            vim.api.nvim_create_autocmd('BufWritePre', {
                group = vim.api.nvim_create_augroup('my.lsp', { clear = false }),
                buffer = ev.buf,
                callback = function()
                    vim.lsp.buf.format({ bufnr = ev.buf, id = client.id, timeout_ms = 1000 })
                end,
            })
        end
    end,
})

vim.o.pumheight = 5
vim.opt.completeopt = { 'noselect', 'menuone' }

vim.keymap.set('i', '<Tab>', function()
    if vim.fn.pumvisible() ~= 0 then
        return '<C-n>'
    else
        return '<Tab>'
    end
end, { expr = true })

vim.keymap.set('i', '<S-Tab>', function()
    if vim.fn.pumvisible() ~= 0 then
        return '<C-p>'
    else
        return '<S-Tab>'
    end
end, { expr = true })
-- vim.keymap.set('i', '<CR>', function()
--     if vim.fn.complete_info()['selected'] ~= -1 then
--         return '<C-y>'
--     end
--     if vim.fn.pumvisible() ~= 0 then
--         return '<C-e>'
--     end
-- end, { expr = true })
