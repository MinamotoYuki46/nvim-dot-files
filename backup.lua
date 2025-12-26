-- =========================================
-- 🌙 Neovim Modern Dev Setup
-- =========================================

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- =========================================
-- 🔧 General Settings
-- =========================================
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.termguicolors = true
vim.opt.cursorline = true
vim.opt.clipboard = "unnamedplus"
vim.opt.wrap = false
vim.g.mapleader = " "

-- =========================================
-- 🚀 Plugins
-- =========================================
require("lazy").setup({
  { "catppuccin/nvim", name = "catppuccin", priority = 1000 },
  { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },
  { "nvim-telescope/telescope.nvim", dependencies = { "nvim-lua/plenary.nvim" } },
  { "neovim/nvim-lspconfig" },
  { "williamboman/mason.nvim" },
  { "williamboman/mason-lspconfig.nvim" },
  { "hrsh7th/nvim-cmp" },
  { "hrsh7th/cmp-nvim-lsp" },
  { "hrsh7th/cmp-buffer" },
  { "L3MON4D3/LuaSnip" },
  { "nvim-lualine/lualine.nvim" },
  { "nvim-tree/nvim-tree.lua" },
  { "nvim-tree/nvim-web-devicons" },
})

-- =========================================
-- 🎨 Theme
-- =========================================
vim.cmd.colorscheme("catppuccin")

-- =========================================
-- 🧠 Treesitter
-- =========================================
require("nvim-treesitter.configs").setup({
  ensure_installed = { "c", "cpp", "lua", "python", "java", "php", "rust" },
  highlight = { enable = true },
  indent = { enable = true },
})

-- =========================================
-- 🧰 LSP & Mason
-- =========================================
require("mason").setup()
require("mason-lspconfig").setup({
  ensure_installed = {
    "asm_lsp",          -- Assembly
    "clangd",           -- C / C++
    "jdtls",            -- Java
    "intelephense",     -- PHP
    "pyright",          -- Python
    "rust_analyzer",    -- Rust
    "lua_ls",           -- Lua
  },
  automatic_installation = true,
})

local lspconfig = require("lspconfig")
local capabilities = require("cmp_nvim_lsp").default_capabilities()

local servers = {
  asm_lsp = {},
  clangd = {},
  jdtls = {},
  intelephense = {},
  pyright = {},
  rust_analyzer = {},
  lua_ls = {
    settings = {
      Lua = {
        diagnostics = { globals = { "vim" } },
        workspace = { checkThirdParty = false },
      },
    },
  },
}

for name, config in pairs(servers) do
  config.capabilities = capabilities
  lspconfig[name].setup(config)
end

-- =========================================
-- 💡 Completion
-- =========================================
local cmp = require("cmp")
cmp.setup({
  snippet = { expand = function(args) require("luasnip").lsp_expand(args.body) end },
  mapping = cmp.mapping.preset.insert({
    ["<Tab>"] = cmp.mapping.select_next_item(),
    ["<S-Tab>"] = cmp.mapping.select_prev_item(),
    ["<CR>"] = cmp.mapping.confirm({ select = true }),
  }),
  sources = cmp.config.sources({
    { name = "nvim_lsp" },
    { name = "buffer" },
  }),
})

-- =========================================
-- 🧭 Telescope
-- =========================================
require("telescope").setup()
vim.keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>", {})
vim.keymap.set("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", {})

-- =========================================
-- 🌳 File Explorer
-- =========================================
require("nvim-tree").setup()
vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>")

-- =========================================
-- 📊 Lualine
-- =========================================
require("lualine").setup({
  options = { theme = "catppuccin" },
})
