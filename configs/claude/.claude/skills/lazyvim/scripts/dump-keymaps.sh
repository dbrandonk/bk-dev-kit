#!/bin/bash
# Print the live global keymaps as "mode | keys | description", to refresh the list in SKILL.md
# after a LazyVim update. Buffer-local keys (LSP, git hunks, treesitter motions) are not included.
exec nvim --headless "+lua vim.defer_fn(function()
  vim.api.nvim_exec_autocmds('User', { pattern = 'VeryLazy' })
  vim.defer_fn(function()
    for _, mode in ipairs({ 'n', 'x', 'i', 'o' }) do
      for _, k in ipairs(vim.api.nvim_get_keymap(mode)) do
        if k.desc then io.write(mode, ' | ', (k.lhs:gsub('^ ', '<leader>')), ' | ', k.desc, '\n') end
      end
    end
    vim.cmd('qa!')
  end, 1500)
end, 500)" 2>/dev/null
