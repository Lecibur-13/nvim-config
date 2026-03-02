local opt = vim.opt

-- General
opt.number         = true
opt.relativenumber = true
opt.mouse          = "a"
opt.clipboard      = "unnamedplus"
opt.undofile       = true
opt.swapfile       = false
opt.backup         = false
opt.confirm        = true

-- UI
opt.signcolumn     = "yes"
opt.cursorline     = true
opt.termguicolors  = true
opt.scrolloff      = 8
opt.sidescrolloff  = 8
opt.showmode       = false
opt.cmdheight      = 1
opt.pumheight      = 10
opt.splitright     = true
opt.splitbelow     = true

-- Indentation
opt.tabstop        = 2
opt.shiftwidth     = 2
opt.expandtab      = true
opt.smartindent    = true

-- Search
opt.ignorecase     = true
opt.smartcase      = true
opt.hlsearch       = false
opt.incsearch      = true

-- Performance
opt.updatetime     = 200
opt.timeoutlen     = 300

-- Wrap
opt.wrap           = false
opt.linebreak      = true

-- Encoding
opt.fileencoding   = "utf-8"

-- Folds (usar treesitter)
opt.foldmethod     = "expr"
opt.foldexpr       = "nvim_treesitter#foldexpr()"
opt.foldenable     = false
opt.foldlevel      = 99
