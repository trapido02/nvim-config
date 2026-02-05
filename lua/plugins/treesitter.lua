return {
    { -- Highlight, edit, and navigate code
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        config = function()
            local filetypes = { "bash", "c", "cpp", "python", "diff", "html", "lua", "luadoc", "markdown", "markdown_inline", "query", "vim", "vimdoc" }

            -- Lazy-load Treesitter only when opening a file of the configured types
            vim.api.nvim_create_autocmd("FileType", {
                pattern = filetypes,
                callback = function()
                    -- Setup Treesitter with your existing options
                    require("nvim-treesitter.configs").setup {
                        ensure_installed = filetypes,
                        auto_install = true,
                        highlight = {
                            enable = true,
                            additional_vim_regex_highlighting = { "ruby" },
                        },
                        indent = {
                            enable = true,
                            disable = { "ruby" },
                        },
                    }
                end,
            })
        end,
    },
}
