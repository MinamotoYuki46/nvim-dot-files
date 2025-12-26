require("mason").setup()
require("mason-lspconfig").setup({
    ensure_installed = {
        "asm_lsp", "clangd", "jdtls", "intelephense", "pyright", "rust_analyzer", "lua_ls"
    },
    automatic_installation = true,
})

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
    vim.lsp.enable(config, { name = name })
end
