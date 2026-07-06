return {
  -- Molten.nvim: Jupyter kernel integration in Neovim
  {
    "benlubas/molten-nvim",
    build = ":UpdateRemotePlugins",
    init = function()
      vim.g.molten_image_provider = "kitty"
      vim.g.molten_output_virt_lines = true
      vim.g.molten_auto_open_output = true
      vim.g.molten_virt_text_max_lines = 50
      vim.g.molten_wrap_output = true
      vim.g.molten_auto_open_molten_output = true
    end,
    keys = {
      { "<leader>mi", ":MoltenInit<CR>", desc = "Molten Init Kernel" },
      { "<leader>mr", ":MoltenReinit<CR>", desc = "Molten Reinit Kernel" },
      { "<leader>mc", ":MoltenRunCell<CR>", desc = "Molten Run Cell" },
      { "<leader>mC", ":MoltenRunAll<CR>", desc = "Molten Run All" },
      { "<leader>mo", ":MoltenShowOutput<CR>", desc = "Molten Show Output" },
      { "<leader>md", ":MoltenDelete<CR>", desc = "Molten Delete Output" },
      { "<leader>me", ":MoltenEvaluateOperator<CR>", desc = "Molten Evaluate Operator" },
    },
  },

  -- quarto-nvim: Quarto document (.qmd) support
  {
    "quarto-dev/quarto-nvim",
    dependencies = {},
    ft = { "quarto", "markdown" },
    opts = {},
    config = function()
      local quarto = require("quarto")
      quarto.setup({
        codeRunner = {
          enabled = true,
          default_method = "molten",
        },
      })
    end,
    keys = {
      { "<leader>qp", ":QuartoPreview<CR>", desc = "Quarto Preview" },
      { "<leader>qc", ":QuartoClosePreview<CR>", desc = "Quarto Close Preview" },
    },
  },
}
