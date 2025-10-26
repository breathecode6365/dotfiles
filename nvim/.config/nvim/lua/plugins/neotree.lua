return {
  'nvim-neo-tree/neo-tree.nvim',
  branch = 'v3.x',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'MunifTanjim/nui.nvim',
    'nvim-tree/nvim-web-devicons',
  },
  lazy = false,
  config = function()
    require('neo-tree').setup {
      close_if_last_window = true,
      popup_border_style = 'rounded',
      enable_git_status = true,
      enable_diagnostics = true,
      filesystem = {
        follow_current_file = true, -- expand tree to current file
        filtered_items = {
          visible = true, -- show hidden files (dotfiles)
          hide_dotfiles = false, -- make sure dotfiles are not hidden
        },
      },
      default_component_configs = {
        icon = {
          folder_closed = '',
          folder_open = '',
        },
      },
    }
  end,
}
