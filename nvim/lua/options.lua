vim.opt.number = true                           -- display line number
vim.opt.relativenumber = true                   -- display relative line number
vim.opt.scrolloff = 8                           -- always display 8 rows above/below when scrolling
vim.opt.sidescrolloff = 8                       -- always display 8 columns left/right when scrolling
vim.opt.splitbelow = true                       -- move to below window on horizontal split
vim.opt.splitright = true                       -- move to right window on vertical split
vim.opt.clipboard = 'unnamedplus'               -- Use Linux system clipboard
vim.opt.undofile = true                         -- persistent undo
vim.opt.fillchars:append({ eob = ' ' })         -- remove the ~ from end of buffer
vim.opt.list = true                             -- enable the below list chars
vim.opt.listchars = { trail = '·', tab = '  ' } -- add dot as trail char
vim.opt.expandtab = true                        -- use spaces instead of tab
vim.opt.smartindent = true                      -- enable automatic indentation
vim.opt.cmdheight = 0                           -- set height of command line area
vim.opt.shiftwidth = 4                          -- number of spaces for shifting with < or >
vim.opt.tabstop = 4                             -- number of spaces tab character represents
vim.opt.softtabstop = 4                         -- number of spaces for tab when expandtab enabled
vim.opt.ignorecase = true                       -- set search patterns to be case insensitive
vim.opt.smartcase = true                        -- enable search patterns to be case sensitive only if search patterns contains uppercase letters
vim.opt.wrap = false                            -- disable wrap text
vim.opt.confirm = true                          -- ask for confirmation instead of erroring when try to exit unsaved file
vim.opt.shortmess:append({ I = true })          -- disable the splash screen
vim.opt.wildmode = 'longest:full,full'          -- complete the longest common match, and allow tabbing the results to fully complete them
vim.opt.showmode = false                        -- hide mode in the command line (lualine shows it)
vim.opt.updatetime = 100                        -- update time to be 100ms (autocompletion, syntax checking, etc)

vim.diagnostic.config({ virtual_text = true })   -- show error messages at the end of the line
