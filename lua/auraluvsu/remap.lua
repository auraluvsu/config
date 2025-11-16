local set = vim.keymap.set
local builtin = require('telescope.builtin')
vim.g.mapleader = " "
set('n', 'gr', vim.lsp.buf.references, {})
set("n", "<leader>pv", function()
    vim.cmd("cd ~/projects/unc/")
    vim.cmd("Oil")
end, {})
set("n", "<leader>w", vim.cmd.bd)
set("n", "<leader>ts", vim.cmd.Telescope)
set("n", "<leader>rp", function()
    builtin.find_files { cwd = vim.fn.stdpath "config", prompt_title = "neovim"}
end, {})
set("n", "<leader>ds", function()
    builtin.lsp_document_symbols()
end, {})
set('n', '<leader>pf', function()
    builtin.find_files {
        find_command = { "rg", "--ignore", "--hidden","--files", "--glob", "!.git" },
        prompt_title = "Fuzzy Finder 📁",
    }
end, {desc = "Find Files"})
set('n', '<leader>lg', function()
    builtin.live_grep({
        prompt_title = "Live Grep 🔥"
    })
end, {desc = "Grep"})
set('n', 'gd', vim.lsp.buf.definition, {})
set("v", "J", ":m '>+1<CR>gv=gv")
set("v", "K", ":m '<-2<CR>gv=gv")
set("n", "<Tab>", "<C-u>zz")
set("n", "<Backspace>", "<C-d>zz")
set("v", "<Tab>", "<C-u>zz")
set("v", "<Backspace>", "<C-d>zz")
set("n", "n", "nzzzv")
set("n", "N", "nzzzv")

set("n", "<leader>y", "\"+y")
set("v", "<leader>y", "\"+y")
set("n", "<leader>Y", "\"+Y")
