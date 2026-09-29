vim.pack.add({
    { src = 'https://github.com/jacoborus/tender.vim' },
    { src = 'https://github.com/imsizon/wombat.vim' },
    { src = 'https://github.com/tobi-wan-kenobi/zengarden' },
    { src = 'https://github.com/zefei/simple-dark' },
    { src = 'https://github.com/dikiaap/minimalist' },
    { src = 'https://github.com/gryf/wombat256grf' }
})

vim.cmd.colorscheme("tender")
-- vim.api.nvim_set_hl(0, "CursorLine", { bg = "#323232", fg = "NONE" })
vim.api.nvim_set_hl(0, "Operator", { fg = "#c694f7", bold = true })
