-- Line numbers & cursor
vim.opt.nu = true
vim.opt.relativenumber = true
vim.opt.cursorline = true

-- Indentation
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

-- Wrapping & substitution preview
vim.opt.wrap = false
vim.opt.inccommand = "split"

-- Splits
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.splitkeep  = "screen"

-- Searching
vim.opt.ignorecase = true
vim.opt.smartcase  = true
vim.opt.laststatus = 3

-- Files, undo
vim.opt.undodir = vim.fn.stdpath("data") .. "/undodir"
vim.opt.undofile = true
vim.opt.confirm = true

-- Completion & misc behaviour
vim.opt.updatetime = 250
vim.opt.completeopt = "menuone,noselect,fuzzy,nosort"
vim.opt.shortmess:append("c")
vim.opt.clipboard:append("unnamedplus")
vim.opt.isfname:append("@-@")
vim.opt.guicursor = "n-v-c-i:block"
vim.opt.scrolloff = 4
vim.opt.sidescrolloff = 4

-- UI
vim.opt.signcolumn = "yes"
vim.opt.cmdheight = 0
vim.opt.showmode = false
vim.opt.winborder = "rounded"
vim.opt.termguicolors = true
vim.opt.fillchars = { eob = " ", fold = " ", diff = "/", msgsep = "─" }
vim.opt.messagesopt:append("maxheight:50")
vim.opt.messagesopt:append("timeout:4500")

-- Folds
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldtext = ""
vim.opt.foldlevelstart = 99
