return function()
  return {
    'sakhnik/nvim-gdb',
    cmd = { 'GdbStart', 'GdbStartLLDB', 'GdbStartPDB', 'GdbStartBashDB' },
    config = function()
      vim.g.nvimgdb_config_override = {
        sign_breakpoint = { '🔴' },
        sign_current_line = '▶️',
      }
    end,
  }
end
