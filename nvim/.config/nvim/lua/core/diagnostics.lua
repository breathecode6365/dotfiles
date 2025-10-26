-- ~/.config/nvim/lua/core/diagnostics.lua

-- Global diagnostic settings (affects all LSPs)
vim.diagnostic.config({
  virtual_text = true,   -- show inline messages beside code
  signs = true,          -- show signs in the left gutter
  underline = true,      -- underline errors/warnings
  update_in_insert = false, -- don't show diagnostics while typing
  severity_sort = true,  -- sort by severity (Error > Warn > Info > Hint)
  float = {
    border = "rounded",  -- rounded borders for floating windows
    source = "always",   -- show the source of the diagnostic
  },
})

-- Custom diagnostic icons (requires Nerd Font)
local signs = { Error = " ", Warn = " ", Hint = " ", Info = " " }
for type, icon in pairs(signs) do
  local hl = "DiagnosticSign" .. type
  vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = "" })
end
