local cmp_capabilities = require("cmp_nvim_lsp").default_capabilities()



vim.lsp.config['ts_ls'] = {
    flags = { allow_incremental_sync = false },  -- 👈 avoid the buggy path
    cmd = { "typescript-language-server", "--stdio" },
    root_dir = function(fname)
        -- Find nearest marker and return its directory as project root
        local root = vim.fs.root(fname, { "tsconfig.json", "jsconfig.json", "package.json", ".git" })
        return root or vim.fn.getcwd()
    end,
    capabilities = cmp_capabilities,
    settings = {
        typescript = {
            format = {
                enable = true,
            },
        },
        javascript = {
            format = {
                enable = true,
            },
        },
    },
    init_options = {
        hostInfo = "neovim",
    },
}

vim.lsp.config['gopls'] = {
    flags = { allow_incremental_sync = false },  -- 👈 avoid the buggy path
    cmd = { "gopls" },
    root_dir = function(fname)
        return vim.fs.root(fname, { "go.work", "go.mod", ".git" }) or vim.fn.getcwd()
    end,
    capabilities = cmp_capabilities,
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
    flags = { allow_incremental_sync = false },  -- 👈 avoid the buggy path
    cmd = { "lua-language-server" },
    root_dir = function(fname)
        return vim.fs.root(fname, { ".luarc.json", ".luarc.jsonc", ".git" }) or vim.fn.getcwd()
    end,
    capabilities = cmp_capabilities,
    settings = {
        Lua = {
            diagnostics = { globals = { "vim" } },
        },
    },
}

vim.lsp.config['clangd'] = {
    -- flags = { allow_incremental_sync = false },  -- 👈 avoid the buggy path
    cmd = { "clangd" },
    root_dir = function(fname)
        return vim.fs.root(fname, { ".git" }) or vim.fn.getcwd()
    end,
    capabilities = cmp_capabilities,
}

vim.lsp.config['pyright'] = {
    flags = { allow_incremental_sync = false },  -- 👈 avoid the buggy path
    cmd = { "pyright" },
    root_dir = function(fname)
        return vim.fs.root(fname, { ".py", ".git" }) or vim.fn.getcwd()
    end,
    capabilities = cmp_capabilities,
}

vim.lsp.config['zls'] = {
    flags = { allow_incremental_sync = false },  -- 👈 avoid the buggy path
    cmd = { "zls" },
    root_dir = function(fname)
        return vim.fs.root(fname, { ".zig", ".git" }) or vim.fn.getcwd()
    end,
    capabilities = cmp_capabilities,
}

vim.api.nvim_create_autocmd({ "BufReadPre", "BufNewFile" }, {
    pattern = { "*.ts", "*.tsx", "*.js", "*.jsx" },
    callback = function(args)
        vim.lsp.start(vim.lsp.config['ts_ls'], { bufnr = args.buf })
    end,
})

-- Go
vim.api.nvim_create_autocmd({ "BufReadPre", "BufNewFile" }, {
    pattern = { "*.go", "go.mod", "go.work" },
    callback = function(args)
        vim.lsp.start(vim.lsp.config['gopls'], { bufnr = args.buf })
    end,
})

-- Lua
vim.api.nvim_create_autocmd({ "BufReadPre", "BufNewFile" }, {
    pattern = { "*.lua" },
    callback = function(args)
        vim.lsp.start(vim.lsp.config['lua_ls'], { bufnr = args.buf })
    end,
})


vim.diagnostic.config({
  virtual_text = {
    prefix = "●",  -- this gives that nice bubble look
    spacing = 2,
  },
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  float = {
    border = "rounded",
    source = "always",
    focusable = false,
    header = "",
    suffix = "",
  },
})


local signs = {
  Error = " ",  -- or "󰅚 ", "✘", etc.
  Warn = " ",
  Hint = "󰌵 ",
  Info = " "
}

for type, icon in pairs(signs) do
  local hl = "DiagnosticSign" .. type
  vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = "" })
end
