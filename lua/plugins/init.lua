local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git", "clone", "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable", lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)


require("lazy").setup({
    { "catppuccin/nvim", name = "catppuccin", priority = 1000, config = function()
        vim.cmd.colorscheme("catppuccin")
        end
    },
    {
    "goolord/alpha-nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
        require("plugins.dashboard")
        end,
    },
    { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate", config = function()
        require("plugins.treesitter")
        end
    },
    { "nvim-telescope/telescope.nvim", dependencies = { "nvim-lua/plenary.nvim" }, config = function()
        require("plugins.telescope")
        end
    },
    { "nvim-tree/nvim-tree.lua", dependencies = { "nvim-tree/nvim-web-devicons" }, config = function()
        require("plugins.nvimtree")
        end
    },
    { "nvim-lualine/lualine.nvim", config = function()
        require("plugins.lualine")
        end
    },
    { "neovim/nvim-lspconfig", dependencies = {
        "williamboman/mason.nvim",
        "williamboman/mason-lspconfig.nvim",
        "hrsh7th/nvim-cmp",
        "hrsh7th/cmp-nvim-lsp",
        "hrsh7th/cmp-buffer",
        "L3MON4D3/LuaSnip",
        }, config = function()
        require("plugins.lsp")
        require("plugins.cmp")
        end
    },
})