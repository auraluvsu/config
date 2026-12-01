require('telescope').setup({
    defaults = {
        cwd = "~/projects/",
        -- preview = {
        --     treesitter = false,
        -- },
        file_ignore_patterns = {
            'node_modules',
            '%.git',
            'dist',
            'package%.json$',
            'package%-lock%.json$',
            'tsconfig%.json$',
        },
        vimgrep_arguments = {
            'rg',
            '--color=never',
            '--no-heading',
            '--with-filename',
            '--line-number',
            '--column',
            '--smart-case',
        },
        -- This enables the border around Telescope windows
        border = true,
        borderchars = { '─', '│', '─', '│', '╭', '╮', '╯', '╰' },
        prompt_prefix = " ",
        selection_caret = " ",
        layout_config = {
            width = 0.9,
            height = 0.8,
        },
    },
    pickers = {
        live_grep = {
            hidden = true,
            file_ignore_patterns = {
                'node_modules',
                '%.git',
                'dist',
                'package%.json$',
                'package%-lock%.json$',
                'tsconfig%.json$',
            },
            cwd = "~/projects/",
        },
        find_files = {
            hidden = true,
            file_ignore_patterns = {
                'node_modules',
                '%.git',
                'dist',
                'package%.json$',
                'package%-lock%.json$',
                'tsconfig%.json$',
            },
            previewer = true,
            cwd = "~/projects/",
        },
    },
})

-- Floating windows and Telescope — shadotheme palette with transparent bg
vim.api.nvim_set_hl(0, "NormalBorder",              { fg = "NONE",     bg = "NONE" })
vim.api.nvim_set_hl(0, "FloatBorder",               { fg = "#bd93f9",  bg = "NONE" })  -- soft purple

vim.api.nvim_set_hl(0, "TelescopeNormal",           { fg = "#e0d4f7",  bg = "NONE" })  -- light lavender text
vim.api.nvim_set_hl(0, "TelescopeBorder",           { fg = "#bd93f9",  bg = "NONE" })  -- soft purple

vim.api.nvim_set_hl(0, "TelescopePromptBorder",     { fg = "#ff79c6",  bg = "NONE" })  -- pink (active/prompt)
vim.api.nvim_set_hl(0, "TelescopePromptNormal",     { fg = "NONE",     bg = "NONE" })
vim.api.nvim_set_hl(0, "TelescopePromptTitle",      { fg = "#ff79c6",  bg = "NONE",  bold = true })

vim.api.nvim_set_hl(0, "TelescopeResultsBorder",    { fg = "#6272a4",  bg = "NONE" })  -- muted blue-grey
vim.api.nvim_set_hl(0, "TelescopeResultsNormal",    { fg = "#dfb7e8",  bg = "NONE" })  -- pale mauve text
vim.api.nvim_set_hl(0, "TelescopeResultsTitle",     { fg = "#8897F4",  bg = "NONE",  bold = true })  -- periwinkle

vim.api.nvim_set_hl(0, "TelescopePreviewBorder",    { fg = "#8677d9",  bg = "NONE" })  -- muted purple
vim.api.nvim_set_hl(0, "TelescopePreviewNormal",    { fg = "NONE",     bg = "NONE" })
vim.api.nvim_set_hl(0, "TelescopePreviewTitle",     { fg = "#8677d9",  bg = "NONE",  bold = true })
