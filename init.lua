-- Add near the top of your init.lua or telescope config
if vim.treesitter.language and not vim.treesitter.language.ft_to_lang then
  vim.treesitter.language.ft_to_lang = function(ft)
    return ft  -- passthrough fallback
  end
end


require("auraluvsu.lazy")
require("auraluvsu.set")
require("auraluvsu.remap")
require("auraluvsu.cmp")
require("auraluvsu.sakura")
-- require("auraluvsu.catppuccin")
require("auraluvsu.treesitter")
require("auraluvsu.lsp")
require("auraluvsu.telescope")
require("auraluvsu.autocmd")
require("auraluvsu.conform")
require("auraluvsu.gitsigns")

local note = require('auraluvsu.note')
vim.keymap.set('n', '<leader>tn', note.pick_note, { desc = 'Toggle notes (pick / close)' })
-- vim.keymap.set('n', '<leader>nf', note.pick_note, { desc = 'Find note' })
vim.keymap.set('n', '<leader>nn', note.new_note, { desc = 'New note' })

require("mason-lspconfig").setup({
    ensure_installed = {
        "lua_ls@3.15.0",
        "vtsls",
        "gopls",
        "clangd",
        "jsonls",
        "rust_analyzer"
    },
})

vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.go",
  callback = function()
    vim.lsp.buf.format({ async = false })
  end,
})
