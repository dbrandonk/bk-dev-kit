local keep = {
  { "n", "<leader>ca", false },
  { "n", "<leader>cA", false },
}

return {
  "sindrets/diffview.nvim",
  cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
  keys = {
    { "<leader>gv", "<cmd>DiffviewOpen<cr>", desc = "Diffview Open" },
    { "<leader>gV", "<cmd>DiffviewClose<cr>", desc = "Diffview Close" },
  },
  opts = {
    keymaps = {
      view = keep,
      file_panel = keep,
      file_history_panel = keep,
    },
  },
}
