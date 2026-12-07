return {
    {
        "iamcco/markdown-preview.nvim",
        ft = { "markdown" },
        cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
        build = function()
            vim.fn["mkdp#util#install_sync"]()
        end,
        init = function()
            vim.g.mkdp_filetypes = { "markdown" }
        end,
        keys = {
            { '<F5>', '<cmd>MarkdownPreviewToggle<cr>', ft = "markdown", desc = 'toggles the markdown preview in the browser' },
            { '<F6>', '<cmd>MarkdownPreviewStop<cr>',   ft = "markdown", desc = 'stops the markdown preview' },
        }
    },
    {
        'dhruvasagar/vim-table-mode',
        ft = { "markdown" },
        init = function()
            vim.g.table_mode_corner = '|'
            vim.g.table_mode_map_prefix = '<leader>T'
        end,
        config = function()
            vim.api.nvim_create_autocmd('FileType', {
                group = vim.api.nvim_create_augroup('TableModeAuto', { clear = true }),
                pattern = 'markdown',
                callback = function()
                    vim.cmd('silent TableModeEnable')
                end
            })

            -- The first markdown buffer's FileType already fired before this plugin loaded
            vim.cmd('silent TableModeEnable')
        end
    },
    {
        'MeanderingProgrammer/render-markdown.nvim',
        opts = {
            file_types = { "markdown", "Avante", "copilot-chat", "codecompanion", "AgenticChat" },
            render_modes = true,
        },
        ft = { "markdown", "Avante", "AgenticChat" },
        dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' },
    },
    {
        "gaoDean/autolist.nvim",
        ft = {
            "markdown",
            "text",
            "tex",
            "plaintex",
            "norg",
        },
        config = function()
            require("autolist").setup()

            -- vim.keymap.set("i", "<tab>", "<cmd>AutolistTab<cr>")
            -- vim.keymap.set("i", "<s-tab>", "<cmd>AutolistShiftTab<cr>")
            -- vim.keymap.set("i", "<CR>", "<CR><cmd>AutolistNewBullet<cr>")
            -- vim.keymap.set("n", "o", "o<cmd>AutolistNewBullet<cr>")
            -- vim.keymap.set("n", "O", "O<cmd>AutolistNewBulletBefore<cr>")
            -- vim.keymap.set("n", "<CR>", "<cmd>AutolistToggleCheckbox<cr><CR>")
            vim.keymap.set("n", "<leader>r", "<cmd>AutolistRecalculate<cr>")

            -- cycle list types with dot-repeat
            vim.keymap.set("n", "<leader>cn", require("autolist").cycle_next_dr, { expr = true })
            vim.keymap.set("n", "<leader>cp", require("autolist").cycle_prev_dr, { expr = true })

            -- if you don't want dot-repeat
            -- vim.keymap.set("n", "<leader>cn", "<cmd>AutolistCycleNext<cr>")
            -- vim.keymap.set("n", "<leader>cp", "<cmd>AutolistCycleNext<cr>")

            -- functions to recalculate list on edit
            -- vim.keymap.set("n", ">>", ">><cmd>AutolistRecalculate<cr>")
            -- vim.keymap.set("n", "<<", "<<<cmd>AutolistRecalculate<cr>")
            -- vim.keymap.set("n", "dd", "dd<cmd>AutolistRecalculate<cr>")
            -- vim.keymap.set("v", "d", "d<cmd>AutolistRecalculate<cr>")

            vim.api.nvim_create_autocmd('InsertLeave', {
                pattern = { '*.md' },
                callback = function()
                    vim.api.nvim_command("AutolistRecalculate")
                end
            })
        end,
    },
}
