# learing 

## array of table 

```lua
-- Array of Tables
-- An array containing three dictionary-style tables
local users = {
    { id = 101, name = "Alice", role = "Admin" },
    { id = 102, name = "Bob", role = "User" },
    { id = 103, name = "Charlie", role = "User" }
}

print(users[1].name)  

for index, user in ipairs(users) do
    print(string.format("Index: %d | ID: %d | Name: %s", index, user.id, user.name))
end
```
# List of fails 

## setting dynamic background mode

```` lua 

-- reff = https://jacobnscott.com/posts/nvim-statusline/
local hl = function(group)
	return vim.api.nvim_get_hl(0, {
		name = group,
		link = false,
		create = false,
	})
end

local set_hl_groups = function()
	local base = hl("StatusLine")

	for group, opts in pairs({
		ModeNormal = { fg = base.bg, bg = hl("StatusLine").fg },
		ModePending = { fg = base.bg, bg = hl("Comment").fg },
		ModeVisual = { fg = base.bg, bg = hl("SpecialKey").fg },
		ModeInsert = { fg = base.bg, bg = hl("DiffAdded").fg },
		ModeCommand = { fg = base.bg, bg = hl("Number").fg },
		ModeReplace = { fg = base.bg, bg = hl("Constant").fg },
		Bold = { fg = base.fg, bg = base.bg, bold = true },
		Dim = { fg = hl("LineNr").fg, bg = base.bg },
	}) do
		group = "StatusLine" .. group
		vim.api.nvim_set_hl(0, group, opts)
		opts.fg, opts.bg = opts.bg, opts.fg
		vim.api.nvim_set_hl(0, group .. "Inverted", opts)
	end
end

-- Compile and apply our custom highlights
set_hl_groups()

````

## not valid array variable 
```lua
     local hl_group = {
          nor = { fg = hl("StatusLine").fg, bg = hl("StatusLine").bg},
          vis = { fg = hl("Pmenu").fg, bg = hl("Pmenu").bg},
          ins = { fg = hl("PmenuSel").fg, bg = hl("PmenuSel").bg},
          cmd = { fg = hl("StatusLineNC").fg, bg = hl("StatusLineNC").bg}
     }
     -- maybe the right way is 
     -- [ nor ] = {  fg = hl("StatusLine").fg, bg = hl("StatusLine").bg }
```

## cant print each table
```lua

local hl = function(group)
    return vim.api.nvim_get_hl(0, { name = group, link = false, create = false })
end

local set_hl_gruop = function()
    for group, opts in pairs({
        nor = { fg = hl("StatusLine").fg, bg = hl("StatusLine").bg },
        vis = { fg = hl("Pmenu").fg, bg = hl("Pmenu").bg },
        ins = { fg = hl("PmenuSel").fg, bg = hl("PmenuSel").bg },
        cmd = { fg = hl("StatusLineNC").fg, bg = hl("StatusLineNC").bg }
    }) do
    print() -- ???
    end
end

set_hl_gruop()
```
