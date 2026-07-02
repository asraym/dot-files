return {
    {
        "rebelot/kanagawa.nvim",
        priority = 1000,
        lazy = false,

        config = function()
            require("kanagawa").setup({
                theme = "wave",

                transparent = false,

                compile = false,

                overrides = function(colors)
                    return {
                        NormalFloat = { bg = colors.palette.sumiInk1 },
                    }
                end,
            })

            vim.cmd.colorscheme("kanagawa-wave")
        end,
    },
}
