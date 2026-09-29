local M = {}

local modes = {
    ["n"] = "NORMAL",
    ["no"] = "NORMAL",
    ["v"] = "VISUAL",
    ["V"] = "VISUAL LINE",
    [""] = "VISUAL BLOCK",
    ["s"] = "SELECT",
    ["S"] = "SELECT LINE",
    [""] = "SELECT BLOCK",
    ["i"] = "INSERT",
    ["ic"] = "INSERT",
    ["R"] = "REPLACE",
    ["Rv"] = "VISUAL REPLACE",
    ["c"] = "COMMAND",
    ["cv"] = "VIM EX",
    ["ce"] = "EX",
    ["r"] = "PROMPT",
    ["rm"] = "MOAR",
    ["r?"] = "CONFIRM",
    ["!"] = "SHELL",
    ["t"] = "TERMINAL",
}


function mode()
    local current_mode = vim.api.nvim_get_mode().mode
    return string.format(" %s ", modes[current_mode]):upper()
end

-- local normal_hl = vim.api.nvim_get_hl(0, { name = 'Pmenu', link = false, create = false })
--
-- print(string.format("#%x ", normal_hl.fg))
-- print(string.format("#%x ", normal_hl.bg))

vim.api.nvim_set_hl(0, 'StatusMode', { fg = '#282828', bg = '#73cef4', bold = true })
-- vim.cmd('highlight StatusMode guibg=#9faa00 guifg=#282828')
-- vim.cmd('highlight StatusMode guibg=#ffc34b guifg=#282828')
function M.build()
    local statusline = ""
    local current = mode()
    statusline = statusline .. "%#StatusMode#" .. (current) .. "%#StatusModeToNorm#"
    statusline = statusline
    return statusline
end

vim.opt.laststatus = 3
vim.o.statusline = "%!v:lua.require('plugins.statusline').build()"
return M
