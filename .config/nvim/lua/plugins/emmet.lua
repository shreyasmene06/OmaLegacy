return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        emmet_language_server = {
          filetypes = {
            "css",
            "eruby",
            "html",
            "javascript",
            "javascriptreact",
            "less",
            "sass",
            "scss",
            "pug",
            "typescriptreact",
            "vue",
          },
          init_options = {
            showAbbreviationSuggestions = true,
            showSuggestionsAsSnippets = true,
          },
        },
      },
    },
  },
}
