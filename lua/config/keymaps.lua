local map = vim.keymap.set
vim.g.mapleader      = " "
vim.g.maplocalleader = "\\"

-- Salir / guardar
map("n", "<leader>w", "<cmd>w<cr>",       { desc = "Save" })
map("n", "<leader>q", "<cmd>q<cr>",       { desc = "Quit" })
map("n", "<leader>Q", "<cmd>qa!<cr>",     { desc = "Quit all (force)" })
map("n", "<C-s>",     "<cmd>w<cr>",       { desc = "Save" })

-- Navegar paneles
map("n", "<C-h>", "<C-w>h", { desc = "Go left pane" })
map("n", "<C-j>", "<C-w>j", { desc = "Go down pane" })
map("n", "<C-k>", "<C-w>k", { desc = "Go up pane" })
map("n", "<C-l>", "<C-w>l", { desc = "Go right pane" })

-- Resize paneles
map("n", "<C-Up>",    "<cmd>resize +2<cr>",          { desc = "Increase height" })
map("n", "<C-Down>",  "<cmd>resize -2<cr>",          { desc = "Decrease height" })
map("n", "<C-Left>",  "<cmd>vertical resize -2<cr>", { desc = "Decrease width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase width" })

-- Buffers
map("n", "<S-h>",     "<cmd>bprevious<cr>",          { desc = "Prev buffer" })
map("n", "<S-l>",     "<cmd>bnext<cr>",              { desc = "Next buffer" })
map("n", "<leader>bd","<cmd>bdelete<cr>",            { desc = "Delete buffer" })

-- Líneas — mover en visual
map("v", "J", ":m '>+1<cr>gv=gv", { desc = "Move lines down" })
map("v", "K", ":m '<-2<cr>gv=gv", { desc = "Move lines up" })

-- Mantener cursor al medio al buscar / paginar
map("n", "n",     "nzzzv",    { desc = "Next search (centered)" })
map("n", "N",     "Nzzzv",    { desc = "Prev search (centered)" })
map("n", "<C-d>", "<C-d>zz",  { desc = "Page down (centered)" })
map("n", "<C-u>", "<C-u>zz",  { desc = "Page up (centered)" })

-- Pegar sin perder el registro
map("x", "<leader>p", '"_dP', { desc = "Paste without losing register" })

-- Neo-tree
map("n", "<leader>e", "<cmd>Neotree toggle<cr>",           { desc = "Toggle file tree" })
map("n", "<leader>o", "<cmd>Neotree focus<cr>",            { desc = "Focus file tree" })

-- Telescope
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>",    { desc = "Find files" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>",     { desc = "Live grep" })
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>",       { desc = "Buffers" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<cr>",     { desc = "Help tags" })
map("n", "<leader>fr", "<cmd>Telescope oldfiles<cr>",      { desc = "Recent files" })
map("n", "<leader>fc", "<cmd>Telescope colorscheme<cr>",   { desc = "Colorschemes" })

-- Gitsigns (definidos en el plugin)
-- LSP (definidos en el plugin)

-- Diagnósticos
map("n", "<leader>xx", "<cmd>Telescope diagnostics<cr>",   { desc = "Diagnostics" })
map("n", "[d",         vim.diagnostic.goto_prev,           { desc = "Prev diagnostic" })
map("n", "]d",         vim.diagnostic.goto_next,           { desc = "Next diagnostic" })

-- Minimap
map("n", "<leader>mm", "<cmd>lua require('codewindow').toggle_minimap()<cr>", { desc = "Toggle minimap" })

-- Limpiar highlights
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear highlights" })
