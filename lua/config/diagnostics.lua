-- Reduce noise from warnings/hints
vim.diagnostic.config({
  virtual_text = false, -- no inline text at all
  signs = true,
  underline = {
    severity = { min = vim.diagnostic.severity.ERROR },
  },
})
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function()
    vim.api.nvim_set_hl(0, "DiagnosticError", { fg = "#db4b4b" })
    vim.api.nvim_set_hl(0, "DiagnosticWarn",  { fg = "#e0af68" })
    vim.api.nvim_set_hl(0, "DiagnosticInfo",  { fg = "#0db9d7" })
    vim.api.nvim_set_hl(0, "DiagnosticHint",  { fg = "#9aa5ce" })
  end,
})

