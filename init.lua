require("auraluvsu.lazy")
require("auraluvsu.set")
require("auraluvsu.remap")
require("auraluvsu.lsp")
-- require("auraluvsu.catppuccin")
-- require("auraluvsu.tokyonight")
require("auraluvsu.rosepine")
require("auraluvsu.treesitter")
require("auraluvsu.cmp")
require("auraluvsu.telescope")
require("auraluvsu.undotree")

vim.keymap.set('n', '<leader>tn', function()
  require('auraluvsu.note').toggle_note()
end, { desc = 'Toggle floating notes' })

require("mason-lspconfig").setup({
    ensure_installed = {
        "lua_ls",
        "ts_ls",
        "gopls",
        "clangd",
        "zls",
        "jsonls",
        "cssls"
    },
    automatic_installation = true,
})

vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.go",
  callback = function()
    vim.lsp.buf.format({ async = false })
  end,
})
