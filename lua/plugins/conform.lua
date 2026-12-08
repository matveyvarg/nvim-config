return {
  "stevearc/conform.nvim",
  event = { "BufWritePre", "BufNewFile" },
  cmd = { "Format" },
  
  -- Define your manual formatting keymap here so lazy.nvim handles it
  keys = {
    {
      "<leader>gf",
      function()
        require("conform").format({
          lsp_format = "fallback",
          timeout_ms = 500,
        })
      end,
      mode = { "n", "v" },
      desc = "Format file or range",
    },
  },
  
  -- The config function runs after the plugin loads
  config = function()
    require("conform").setup({
      formatters_by_ft = {
        -- Lua
        lua = { "stylua" },
        
        -- Python
        python = { "isort", "black" },
        
        -- Web/Config
        javascript = { "prettier" },
        html = { "prettier" },
        json = { "prettier" },
        yaml = { "prettier" },
        
        -- Shell
        sh = { "shfmt" },
      },
      
      -- Automatically format when you save a file
      format_on_save = function(bufnr)
        -- Saving should still work when optional formatters aren't installed.
        for _, formatter in ipairs(require("conform").list_formatters(bufnr)) do
          if formatter.available then
            return { timeout_ms = 1000, lsp_format = "fallback" }
          end
        end
        for _, client in ipairs(vim.lsp.get_clients({ bufnr = bufnr })) do
          if client:supports_method("textDocument/formatting", bufnr) then
            return { timeout_ms = 1000, lsp_format = "fallback" }
          end
        end
      end,
    })
    vim.api.nvim_create_user_command("Format", function()
      require("conform").format({ lsp_format = "fallback", timeout_ms = 1000 })
    end, { desc = "Format the current buffer" })
  end,
}
