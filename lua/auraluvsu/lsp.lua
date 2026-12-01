local cmp_capabilities = require("blink.cmp").get_lsp_capabilities()

-- Defaults shared by every server
vim.lsp.config('*', {
    capabilities = cmp_capabilities,
    flags = {
        allow_incremental_sync = true, -- send only changed ranges, not the whole file
        debounce_text_changes = 50,    -- default is 150ms
    },
})

vim.lsp.config['vtsls'] = {
    cmd = { "vtsls", "--stdio" },
    filetypes = {
        'javascript',
        'javascriptreact',
        'typescript',
        'typescriptreact'
    },
    root_markers = {
        'tsconfig.json',
        'jsconfig.json',
        'package.json',
        '.git',
        'tsconfig.base.json',
    },
}

vim.lsp.config['gopls'] = {
    cmd = { "gopls" },
    filetypes = { "go", "gomod", "gowork", "gotmpl" },
    root_markers = { "go.work", "go.mod", ".git" },
    settings = {
        gopls = {
            gofumpt = true,
            staticcheck = true,
            analyses = {
                unusedparams = true,
                shadow = true,
            },
            usePlaceholders = true,
        },
    },
}

-- Lua
vim.lsp.config['lua_ls'] = {
    cmd = { "lua-language-server" },
    filetypes = { "lua" },
    root_markers = {
        ".luarc.json",
        ".luarc.jsonc",
        ".git"
    },
    settings = {
        Lua = {
            runtime = {
                version = 'LuaJIT',
            },
            diagnostics = {
                globals = {
                    'vim',
                    'require'
                },
            },
            workspace = {
                library = vim.api.nvim_get_runtime_file("", true),
            },
            telemetry = {
                enable = false,
            },
        },
    },
}

vim.lsp.config['hyprls'] = {
    cmd = { "hyprls" },
    filetypes = { "hyprlang" },
    root_markers = { "hyprland.conf", "hyprland.lua", "hyprlock.conf", "hyprpaper.conf", ".git" },
}

vim.lsp.config['clangd'] = {
    cmd = { "clangd", "--header-insertion=never" },
    filetypes = { "c", "cpp", "objc", "objcpp", "cuda" },
    root_markers = { ".clangd", "compile_commands.json", "compile_flags.txt", ".git" },
}

vim.lsp.config['zls'] = {
    cmd = { "zls" },
    filetypes = { "zig", "zir" },
    root_markers = { "build.zig", ".git" },
}

vim.lsp.config['rust_analyzer'] = {
    cmd = { "rust-analyzer" },
    filetypes = { "rust" },
    root_markers = { "Cargo.toml", ".git" },
    settings = {
        ["rust-analyzer"] = {
            cargo = { allFeatures = true },
            diagnostics = {
                enable = true,
            },
            rustc = {
                source = "discover"
            },
        },
    },
    flags = {
        allow_incremental_sync = true,
    }
}

vim.lsp.config['jsonls'] = {
    cmd = { "vscode-json-language-server", "--stdio" },
    filetypes = { "json", "jsonc" },
    root_markers = { "package.json", ".git" },
}

vim.lsp.config['pyright'] = {
    cmd = { "pyright-langserver", "--stdio" },
    filetypes = { "python" },
    root_markers = { "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", "pyrightconfig.json", ".git" },
    settings = {
        python = {
            analysis = {
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
                diagnosticMode = "openFilesOnly",
            },
        },
    },
}

-- Starts each server automatically for its `filetypes`
vim.lsp.enable({
    'vtsls',
    'gopls',
    'lua_ls',
    'hyprls',
    'clangd',
    'zls',
    'rust_analyzer',
    'jsonls',
    'pyright',
    -- 'jdtls',
})

-- Format on save (TS/JS and C/C++)
vim.api.nvim_create_autocmd("BufWritePre", {
    pattern = { "*.ts", "*.tsx", "*.js", "*.jsx", "*.c", "*.cc", "*.cpp", "*.h", "*.hh", "*.hpp" },
    callback = function()
        vim.lsp.buf.format({ async = false })
    end,
})

vim.diagnostic.config({
    virtual_text = false,
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "󰅚 ",
            [vim.diagnostic.severity.WARN] = " ",
            [vim.diagnostic.severity.HINT] = "󰌵 ",
            [vim.diagnostic.severity.INFO] = " ",
        },
    },
    underline = true,
    update_in_insert = false, -- redrawing diagnostics on every keystroke makes typing feel laggy
    severity_sort = true,
    float = {
        prefix = "●",
        border = "rounded",
        source = 'if_many',
        focusable = true,
        header = "",
        suffix = "",
    },
})

-- Keybind: open diagnostic float
vim.keymap.set("n", "ge", function()
    vim.diagnostic.open_float()
end, { desc = "Open diagnostic float" })
