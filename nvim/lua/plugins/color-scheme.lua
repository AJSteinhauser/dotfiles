return { 
    {
        "rose-pine/neovim", 
        name = "rose-pine",
        -- config = function()
        --     vim.cmd("colorscheme rose-pine")
        -- end,
        lazy = false, -- make sure we load this during startup if it is your main colorscheme
        -- priority = 1000, -- make sure to load this before all the other start plugins
    },
    { 
        'dasupradyumna/midnight.nvim',
        config = function()
            vim.cmd("colorscheme midnight")
        end,
        lazy = false,
        priority = 1000
    },
    {
        -- `main` is the nvim 0.12-compatible rewrite; the old `master` branch is
        -- archived and crashes the highlighter. Needs the `tree-sitter` CLI.
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        lazy = false,
        build = ":TSUpdate",
        config = function()
            local parsers = {
                "lua", "typescript", "javascript", "html", "css", "scss",
                "python", "rust", "luau",
            }
            require("nvim-treesitter").install(parsers)

            vim.api.nvim_create_autocmd("FileType", {
                callback = function(args)
                    -- Only start where a parser is available.
                    if pcall(vim.treesitter.start, args.buf) then
                        vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                    end
                end,
            })
        end
    },
    {
        "norcalli/nvim-colorizer.lua",
        config = function()
            require'colorizer'.setup()
        end,
    }
}
