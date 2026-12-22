-- Bootstrap lazy.nvim (automatically install if missing)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable", -- latest stable release
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

-- Setup plugins
require("lazy").setup({
    -- Simple plugins
    "tpope/vim-surround",
    "tpope/vim-commentary",
    "airblade/vim-gitgutter",

    -- Fzf / Telescope
    {
        "nvim-telescope/telescope.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
        config = function()
            require("plugins.telescope-c.config")
        end,
    },

    -- Autocompletion (CMP)
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            -- "quangnguyen30192/cmp-nvim-ultisnips",
            -- "saadparwaiz1/cmp_luasnip",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
            -- "onsails/lspkind.nvim",
        },
        config = function()
            require("plugins.cmp-config.config")
        end,
    },

    -- LSP Config
    {
        "neovim/nvim-lspconfig",
        dependencies = { "hrsh7th/nvim-cmp" }, -- Load after cmp
        config = function()
            require("plugins.lsp")
        end,
    },

    -- Colorscheme
    {
        "catppuccin/nvim",
        name = "catppuccin",
        priority = 1000, -- Ensure it loads first
        config = function()
            vim.cmd.colorscheme "catppuccin-mocha"
        end,
    },

    -- Floaterm
    {
        "voldikss/vim-floaterm",
        config = function()
            require("plugins.floaterm.config")
        end,
    },

    -- Copilot
    {
        "github/copilot.vim",
        config = function()
            require("plugins.copilot.config")
        end,
    },

    -- {
    --   "carlos-algms/agentic.nvim",

    --   --- @type agentic.PartialUserConfig
    --   opts = {
    --     -- Any ACP-compatible provider works. Built-in: "claude-agent-acp" | "gemini-acp" | "codex-acp" | "opencode-acp" | "cursor-acp" | "copilot-acp" | "auggie-acp" | "mistral-vibe-acp" | "cline-acp" | "goose-acp" | "kiro-acp" | "pi-acp"
    --     provider = "claude-agent-acp", -- setting the name here is all you need to get started
    --   },

    --   -- these are just suggested keymaps; customize as desired
    --   keys = {
    --     {
    --       "<C-\\>",
    --       function() require("agentic").toggle() end,
    --       mode = { "n", "v", "i" },
    --       desc = "Toggle Agentic Chat"
    --     },
    --     {
    --       "<C-'>",
    --       function() require("agentic").add_selection_or_file_to_context() end,
    --       mode = { "n", "v" },
    --       desc = "Add file or selection to Agentic to Context"
    --     },
    --     {
    --       "<C-,>",
    --       function() require("agentic").new_session() end,
    --       mode = { "n", "v", "i" },
    --       desc = "New Agentic Session"
    --     },
    --     {
    --       "<A-i>r", -- ai Restore
    --       function()
    --           require("agentic").restore_session()
    --       end,
    --       desc = "Agentic Restore session",
    --       silent = true,
    --       mode = { "n", "v", "i" },
    --     },
    --     {
    --       "<leader>ad", -- ai Diagnostics
    --       function()
    --           require("agentic").add_current_line_diagnostics()
    --       end,
    --       desc = "Add current line diagnostic to Agentic",
    --       mode = { "n" },
    --     },
    --     {
    --       "<leader>aD", -- ai all Diagnostics
    --       function()
    --           require("agentic").add_buffer_diagnostics()
    --       end,
    --       desc = "Add all buffer diagnostics to Agentic",
    --       mode = { "n" },
    --     },
    --   },
    -- },

    -- Treesitter
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        lazy = false,
        config = function()
            require("plugins.treesitter.config")
        end,
    },

    -- {
    --     "nvim-treesitter/nvim-treesitter-textobjects",
    --     dependencies = { "nvim-treesitter/nvim-treesitter" },
    -- },

    -- Debugger (DAP)
    {
        "mfussenegger/nvim-dap",
        dependencies = {
            {
                "mfussenegger/nvim-dap-python",
                ft = { "python" },
            }

        },
        config = function()
            require("plugins.dap.config")
        end,
    },

    -- R Language
    {
        "R-nvim/R.nvim",
        ft = { "r", "rmd" },
        config = function()
            require("plugins.rnvim.config")
        end,
    },

    -- managing lsp etc
    {
        "mason-org/mason.nvim",
        opts = {}
    },
    {
        "NakLast/antigravity-cli.nvim",
        opts = {
            command = "agy",
            width_ratio = 0.85,
            height_ratio = 0.85,
        },
        keys = {
            { "<leader>ag", "<cmd>AntigravityToggle<cr>", desc = "Toggle Antigravity Agent" },
        },
    },
})
