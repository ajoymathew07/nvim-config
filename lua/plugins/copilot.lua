return {
  {
    "github/copilot.vim",
    event = "InsertEnter", -- load when you start typing
    config = function()
      vim.g.copilot_enabled = 0 -- start disabled
      vim.g.copilot_no_tab_map = true
    end,
  },
}

