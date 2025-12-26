require("nvim-treesitter.configs").setup({
    ensure_installed = { "c", "cpp", "lua", "python", "java", "php", "rust" },
    highlight = { enable = true },
    indent = { enable = true },
})
