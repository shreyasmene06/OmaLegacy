return {
    {
        "bjarneo/aether.nvim",
        branch = "v2",
        name = "aether",
        priority = 1000,
        opts = {
            transparent = false,
            colors = {
                -- Background colors
                bg = "#09090d",
                bg_dark = "#09090d",
                bg_highlight = "#626384",

                -- Foreground colors
                -- fg: Object properties, builtin types, builtin variables, member access, default text
                fg = "#f1f1f4",
                -- fg_dark: Inactive elements, statusline, secondary text
                fg_dark = "#d3d3de",
                -- comment: Line highlight, gutter elements, disabled states
                comment = "#626384",

                -- Accent colors
                -- red: Errors, diagnostics, tags, deletions, breakpoints
                red = "#598fc0",
                -- orange: Constants, numbers, current line number, git modifications
                orange = "#82b0d9",
                -- yellow: Types, classes, constructors, warnings, numbers, booleans
                yellow = "#7789cf",
                -- green: Comments, strings, success states, git additions
                green = "#6a8ecd",
                -- cyan: Parameters, regex, preprocessor, hints, properties
                cyan = "#986acd",
                -- blue: Functions, keywords, directories, links, info diagnostics
                blue = "#7668cf",
                -- purple: Storage keywords, special keywords, identifiers, namespaces
                purple = "#a58fd6",
                -- magenta: Function declarations, exception handling, tags
                magenta = "#dad1f0",
            },
        },
        config = function(_, opts)
            require("aether").setup(opts)
            vim.cmd.colorscheme("aether")

            -- Enable hot reload
            require("aether.hotreload").setup()
        end,
    },
    {
        "LazyVim/LazyVim",
        opts = {
            colorscheme = "aether",
        },
    },
}
