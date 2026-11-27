return {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    cmd = { "TSUpdate", "TSInstall" },
    opts = {
        highlight = { enable = true, additional_vim_regex_highlighting = false },
        indent = { enable = true },
        ensure_installed = {
            "bash",
            "c",
            "diff",
            "html",
            "javascript",
            "jsdoc",
            "json",
            "lua",
            "luadoc",
            "markdown",
            "markdown_inline",
            "python",
            "query",
            "regex",
            "svelte",
            "typescript",
            "vim",
            "vimdoc",
            "yaml",
        },
    },
    config = function(_, opts)
        require("nvim-treesitter").setup(opts)

        vim.api.nvim_create_autocmd("User", {
            pattern = "TSUpdate",
            callback = function()
                local parsers = require("nvim-treesitter.parsers")

                parsers.luau = {
                    install_info = {
                        url = "https://github.com/0hirume/tree-sitter-luau",
                        branch = "main",
                        queries = "queries/neovim",
                    },
                }
            end,
        })

        vim.api.nvim_create_autocmd({ "FileType" }, {
            pattern = { "svelte", "luau" },
            callback = function()
                vim.treesitter.start()
            end,
        })
    end,
}
