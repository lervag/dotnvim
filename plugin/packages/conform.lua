vim.pack.add { "https://github.com/stevearc/conform.nvim" }

require("conform").setup {
  formatters_by_ft = {
    graphql = { "prettierd" },
    groovy = { "npm-groovy-lint" },
    javascript = { "prettierd" },
    javascriptreact = { "prettierd" },
    json = { "prettierd" },
    kotlin = { "ktlint" },
    lua = { "stylua" },
    markdown = { "prettierd", "markdownlint", "markdown-toc" },
    mdx = { "prettierd", "markdownlint", "markdown-toc" },
    sql = { "pg_format" },
    typescript = { "prettierd" },
    typescriptreact = { "prettierd" },
  },
}

vim.keymap.set("n", "<leader>lf", function()
  require("conform").format {
    async = true,
    lsp_format = "fallback",
  }
end, { desc = "Format buffer" })

vim.keymap.set("x", "<leader>lf", function()
  require("conform").format {
    async = true,
    lsp_format = "fallback",
  }
end, { desc = "Format selection" })
