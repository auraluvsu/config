-- lua/plugins/blink.lua (or wherever your plugin specs live)
return {
  "saghen/blink.cmp",
  -- pin to a tagged release so lazy.nvim grabs the pre-built binary
  -- (avoids needing a nightly Rust toolchain to build the fuzzy matcher)
  version = "1.*",
  dependencies = {
    "L3MON4D3/LuaSnip", -- keeping your existing snippet engine
  },
  opts = {
    snippets = {
      preset = "luasnip", -- tells blink to expand via LuaSnip, same as your old config
    },
    keymap = {
      ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
      ["<CR>"] = { "select_and_accept", "fallback" },
      ["<Tab>"] = { "select_next", "fallback" },
      ["<S-Tab>"] = { "select_prev", "fallback" },
    },
    sources = {
      default = { "lsp", "luasnip", "buffer", "path" },
    },
  },
  opts_extend = { "sources.default" },
}
