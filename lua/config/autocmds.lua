local autocmd = vim.api.nvim_create_autocmd

-- Resaltar yank
autocmd("TextYankPost", {
  callback = function() vim.highlight.on_yank() end,
})

-- Quitar trailing whitespace al guardar
autocmd("BufWritePre", {
  pattern = "*",
  command = ":%s/\\s\\+$//e",
})

-- Volver a la última posición del cursor al abrir archivo
autocmd("BufReadPost", {
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Cerrar ciertos buffers con q
autocmd("FileType", {
  pattern = { "help", "lazy", "mason", "notify", "lspinfo", "checkhealth" },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = event.buf, silent = true })
  end,
})

-- Detectar Vue como html + js
autocmd({ "BufRead", "BufNewFile" }, {
  pattern = "*.vue",
  callback = function()
    vim.bo.filetype = "vue"
  end,
})
