return {
    {
        "lewis6991/gitsigns.nvim",

        config = function()

            require("gitsigns").setup()

            local gs = require("gitsigns")

            vim.keymap.set("n", "]h", gs.next_hunk, { desc = "Next Git Hunk" })
            vim.keymap.set("n", "[h", gs.prev_hunk, { desc = "Previous Git Hunk" })

            vim.keymap.set("n", "<leader>hp", gs.preview_hunk, { desc = "Preview Hunk" })

            vim.keymap.set("n", "<leader>hr", gs.reset_hunk, { desc = "Reset Hunk" })

            vim.keymap.set("n", "<leader>hb", function()
                gs.blame_line({ full = true })
            end, { desc = "Git Blame" })

        end,
    },
}
