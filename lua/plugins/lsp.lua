
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        clangd = {
          cmd = {
            "clangd",
            "--background-index",
            "--clang-tidy",
            "--completion-style=detailed",
            "--header-insertion=never",
            "--offset-encoding=utf-16",
            "--",
          },
          init_options = {
            clangdFileStatus = true,
            completeUnimported = true,
            fallbackFlags = { "-std=c++20" },
            usePlaceholders = true,
          },
          on_attach = function(client, bufnr)
            -- Optional custom keymap example
            vim.keymap.set("n", "<leader>ch", "<cmd>ClangdSwitchSourceHeader<cr>", { buffer = bufnr, desc = "Switch Source/Header" })
          end,
        },
      },
    },
  },
}
