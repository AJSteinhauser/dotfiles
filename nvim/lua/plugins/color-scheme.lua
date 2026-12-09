return {
    {
        "catppuccin/nvim",
        name = "catppuccin",
        config = function()
            require("catppuccin").setup({
                flavour = "mocha",
                -- Auto-detection calls vim.pack, which creates an empty
                -- site/pack/core dir that :checkhealth then warns about.
                auto_integrations = false,
                integrations = {
                    cmp = true,
                    dap = true,
                    dap_ui = true,
                    fidget = true,
                    gitsigns = true,
                    harpoon = true,
                    lsp_trouble = true,
                    mason = true,
                    telescope = { enabled = true },
                },
            })
            vim.cmd("colorscheme catppuccin")
        end,
        lazy = false, -- make sure we load this during startup if it is your main colorscheme
        priority = 1000, -- make sure to load this before all the other start plugins
    },
    -- Kept installed so `:colorscheme rose-pine` / `:colorscheme midnight` still work.
    { "rose-pine/neovim", name = "rose-pine", lazy = true },
    { 'dasupradyumna/midnight.nvim', lazy = true },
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
        -- Maintained fork of norcalli/nvim-colorizer.lua (that one uses APIs nvim 0.13 removes)
        "catgoose/nvim-colorizer.lua",
        event = "BufReadPre",
        opts = {},
    }
}
