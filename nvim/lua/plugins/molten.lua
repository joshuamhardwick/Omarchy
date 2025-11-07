return {
  {
    "3rd/image.nvim",
    opts = {
      backend = "kitty",
      integrations = {
        markdown = {
          enabled = true,
          clear_in_insert_mode = false,
          download_remote_image = true,
          only_render_image_at_cursor = false,
        },
      },
      max_width = 100,
      max_height = 12,
    },
  },

  {
    "benlubas/molten-nvim",
    version = "^1.0.0",
    dependencies = { "3rd/image.nvim" },
    build = ":UpdateRemotePlugins",
    init = functions()
      vim.g.molten_image_provider = "image.nvim"
      vim.g.molten_output_win_max_height = 20
      vim.g.molten_virt_text_output = true
      vim.g.molten_auto_open_output = false
    end,
    keys = {
      { "<localleader>mi", ":MoltenIniti<CR>", desc = "Initialize Molten" },
      { "<localleader>e", ":MoltenEvaluateOperator<CR>", desc = "Evaluate operator", silent = true},
      { <localleader>rr", ":MoltenEvaluateLine<CR>", desc = "Evaluate line", silent = true }}
      { "<localleader>r", ":<C-u>MoltenEvaluateVisual<CR>gv", mode = "v", desc = "Evaluate visual", silent = true },
      { "<localleader>rc", ":MoltenReevaluateCell<CR>", desc = "Re-evaluate cell", silent = true },
      { "<localleader>rd", ":MoltenDelete<CR>", desc = "Delete cell", silent = true },
      { "<localleader>ro", ":MoltenShowOutput<CR>", desc = "Show output", silent = true },
      { "<localleader>rh", ":MoltenHideOutput<CR>", desc = "Hide output", silent = true },
    },
  },
}
