return {
    {
        "3rd/image.nvim",
        enabled = function ()
           return not require("lib.utils").is_on_windows()
        end,
        build = false,
        event = "VeryLazy",
        opts = {
            processor = "magick_cli",
        }
    },
    {
        "HakonHarnes/img-clip.nvim",
        enabled = function ()
           return not require("lib.utils").is_on_windows()
        end,
        event = "VeryLazy",
        opts = {
            default = {
                dir_path = "assets",             -- folder next to the note
                file_name = "%Y-%m-%d-%H-%M-%S", -- timestamped filenames
                relative_to_current_file = true,
            },
        },
        keys = {
            { "<leader>p", "<cmd>PasteImage<cr>", desc = "Paste clipboard image" },
        },
    },
}
