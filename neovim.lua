return {
    {
        "bjarneo/aether.nvim",
        name = "aether",
        priority = 1000,
        opts = {
            disable_italics = false,
            colors = {
                -- Monotone shades (base00-base07)
                base00 = "#150B06", -- Default background
                base01 = "#523b2f", -- Lighter background (status bars)
                base02 = "#150B06", -- Selection background
                base03 = "#523b2f", -- Comments, invisibles
                base04 = "#FBF3C3", -- Dark foreground
                base05 = "#ffffff", -- Default foreground
                base06 = "#ffffff", -- Light foreground
                base07 = "#FBF3C3", -- Light background

                -- Accent colors (base08-base0F)
                base08 = "#cc845c", -- Variables, errors, red
                base09 = "#e5b89f", -- Integers, constants, orange
                base0A = "#FDE394", -- Classes, types, yellow
                base0B = "#FDECAD", -- Strings, green
                base0C = "#FDDB86", -- Support, regex, cyan
                base0D = "#d7a47f", -- Functions, keywords, blue
                base0E = "#e0a785", -- Keywords, storage, magenta
                base0F = "#fffbee", -- Deprecated, brown/yellow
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
