-- lua/plugins/debugging.lua (Ensure Mason is included)
return {
  {
    'mfussenegger/nvim-dap',
    dependencies = {
      { 'rcarriga/nvim-dap-ui', dependencies = { 'nvim-neotest/nvim-nio' } },
      -- Add Mason for easy debugger installation
      { 'williamboman/mason.nvim' },
      { 'jay-babu/mason-nvim-dap.nvim' }, -- CRUCIAL for auto-configuring the Java server
    },
    config = function()
      local dap = require 'dap'
      local dapui_ok, dapui = pcall(require, 'dapui')

      if dapui_ok then
        dapui.setup()
        dap.listeners.after.event_initialized['dapui_config'] = function()
          dapui.open()
        end
        dap.listeners.before.event_terminated['dapui_config'] = function()
          dapui.close()
        end
        dap.listeners.before.event_exited['dapui_config'] = function()
          dapui.close()
        end
      end

      -- Load Java configuration AFTER DAP and DAP-UI are set up
      pcall(require, 'dap.java')

      -- Keymaps
      vim.keymap.set('n', '<F5>', dap.continue, { desc = 'DAP: Continue' })
      vim.keymap.set('n', '<F10>', dap.step_over, { desc = 'DAP: Step Over' })
      vim.keymap.set('n', '<F11>', dap.step_into, { desc = 'DAP: Step Into' })
      vim.keymap.set('n', '<F12>', dap.step_out, { desc = 'DAP: Step Out' })
      vim.keymap.set('n', '<Leader>b', dap.toggle_breakpoint, { desc = 'DAP: Toggle Breakpoint' })
      vim.keymap.set('n', '<Leader>B', function()
        dap.set_breakpoint(vim.fn.input 'Breakpoint condition: ')
      end, { desc = 'DAP: Conditional Breakpoint' })
      vim.keymap.set('n', '<Leader>dr', dap.repl.open, { desc = 'DAP: Open REPL' })
      vim.keymap.set('n', '<Leader>dl', dap.run_last, { desc = 'DAP: Run Last' })
    end,
  },
}
