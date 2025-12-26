local alpha = require("alpha")
local dashboard = require("alpha.themes.dashboard")

local handle = io.open(vim.fn.stdpath("config") .. "./lua/plugins/neue_ascii-art.txt", "r")
local ascii = handle:read("*a")
handle:close()

-- Set header with gold color
dashboard.section.header.val = vim.split(ascii, "\n")
dashboard.section.header.opts.hl = "DashboardHeader"



-- Header (ASCII art)
-- dashboard.section.header.val = {
--     "                                                   ",
--     "                                                   ",
--     "   ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗ ",
--     "   ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║ ",
--     "   ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║ ",
--     "   ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║ ",
--     "   ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║ ",
--     "   ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝ ",
--     "                                                   ",
--     "                                                   ",
-- }

-- Menu buttons
dashboard.section.buttons.val = {
    dashboard.button("f", " " .. " Find file",       "<cmd> lua LazyVim.pick()() <cr>"),
    dashboard.button("n", " " .. " New file",        [[<cmd> ene <BAR> startinsert <cr>]]),
    dashboard.button("r", " " .. " Recent files",    [[<cmd> lua LazyVim.pick("oldfiles")() <cr>]]),
    dashboard.button("g", " " .. " Find text",       [[<cmd> lua LazyVim.pick("live_grep")() <cr>]]),
    dashboard.button("c", " " .. " Config",          "<cmd> lua LazyVim.pick.config_files()() <cr>"),
    dashboard.button("s", " " .. " Restore Session", [[<cmd> lua require("persistence").load() <cr>]]),
    dashboard.button("x", " " .. " Lazy Extras",     "<cmd> LazyExtras <cr>"),
    dashboard.button("l", "󰒲 " .. " Lazy",            "<cmd> Lazy <cr>"),
    dashboard.button("q", " " .. " Quit",            "<cmd> qa <cr>"),
}

-- Footer
dashboard.section.footer.val = "Neovim loaded in " .. vim.fn.printf("%.3f", vim.fn.reltimefloat(vim.fn.reltime(vim.g.start_time))) .. " seconds"

-- Setup alpha
alpha.setup(dashboard.config)

-- Auto-close handling
vim.api.nvim_create_autocmd("User", {
    pattern = "AlphaReady",
    callback = function()
        vim.cmd([[ set showtabline=0 | set laststatus=0 ]])
    end,
})

vim.api.nvim_create_autocmd("User", {
    pattern = "AlphaClosed",
    callback = function()
        vim.cmd([[ set showtabline=2 | set laststatus=3 ]])
    end,
})

vim.api.nvim_set_hl(0, "DashboardHeader", { fg = "#FFD700", bold = true })