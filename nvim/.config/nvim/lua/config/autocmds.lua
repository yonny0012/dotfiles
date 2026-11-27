local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

-- Restaurar posición del cursor al reabrir un archivo que ya estaba abierto.
autocmd("BufReadPost", {
  desc = "Mover cursor al último punto al reabrir un archivo",
  callback = function()
    local ok, mark = pcall(vim.api.nvim_get_mark, "'", { all = true })
    if ok and mark.row > 1 and mark.col > 0 then
      pcall(vim.api.nvim_win_set_cursor, 0, { mark.row, mark.col })
    end
  end,
})

-- Resaltado de búsqueda por defecto.
vim.opt.hlsearch = true
vim.opt.incsearch = true

-- Indicador de modo de inserción intermitente: desactivado globalmente,
-- pero activado brevemente al entrar/salir de inserción.
vim.opt.showmode = false

autocmd("ModeChanged", {
  group = augroup("InsertModeIndicator", { clear = true }),
  callback = function()
    local mode = vim.api.nvim_get_mode().mode
    vim.opt.showmode = (mode == "i" or mode == "ic" or mode == "ix")
  end,
})
