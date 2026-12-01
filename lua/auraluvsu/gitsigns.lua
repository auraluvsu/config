require("gitsigns").setup({
    signcolumn = false, -- blame only, no gutter signs
    current_line_blame = true, -- toggle with <leader>tb
    current_line_blame_opts = {
        delay = 300,
    },
    current_line_blame_formatter = " <author>, <author_time:%R>, <abbrev_sha> ",
    on_attach = function(bufnr)
        local gitsigns = require("gitsigns")

        vim.keymap.set("n", "<leader>hb", function()
            gitsigns.blame_line({ full = true })
        end, { buffer = bufnr, desc = "Blame line" })

        vim.keymap.set("n", "<leader>tb", gitsigns.toggle_current_line_blame,
            { buffer = bufnr, desc = "Toggle line blame" })
    end,
})

vim.api.nvim_set_hl(0, "GitSignsCurrentLineBlame", { fg = "#29c293" })
