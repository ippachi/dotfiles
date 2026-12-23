vim.pack.add({
  { src = "https://github.com/tpope/vim-fugitive" },
  { src = "https://github.com/rbong/vim-flog" },
  { src = "https://github.com/nvim-tree/nvim-web-devicons" },
  { src = "https://github.com/dlyongemallo/diffview-plus.nvim" },
  { src = "https://github.com/stevearc/conform.nvim" },
  { src = "https://github.com/nvim-mini/mini.surround" },
  { src = "https://github.com/nvim-mini/mini.trailspace" },
  { src = "https://github.com/stevearc/oil.nvim" },
  { src = "https://github.com/rebelot/kanagawa.nvim" },
  { src = "https://github.com/vim-test/vim-test" },
  { src = "https://github.com/mfussenegger/nvim-lint" },
  { src = "https://github.com/lewis6991/gitsigns.nvim" },
  { src = 'https://github.com/neovim/nvim-lspconfig' },
  { src = "https://github.com/folke/snacks.nvim" },
  { src = "https://github.com/julienvincent/hunk.nvim" },
  { src = "https://github.com/MunifTanjim/nui.nvim" }
})

-- diffview-plus
vim.keymap.set("n", "<leader>do", function() vim.cmd[[DiffviewOpen]] end)
require("diffview").setup({
  enhanced_diff_hl = true,
  view = {
    merge_tool = {
      layout = "diff4_mixed",
    },
  },
  keymaps = {
    file_panel = {
      {
        "n", "cc",
        "<Cmd>Git commit <bar> wincmd J<CR>",
        { desc = "Commit staged changes" },
      },
      {
        "n", "ca",
        "<Cmd>Git commit --amend <bar> wincmd J<CR>",
        { desc = "Amend the last commit" },
      },
      {
        "n", "c<space>",
        ":Git commit ",
        { desc = "Populate command line with \":Git commit \"" },
      },
    },
  },
  win_config = {
    width = "auto"
  }
})

-- conform
require("conform").setup({
  format_on_save = {
    -- These options will be passed to conform.format()
    timeout_ms = 500,
    lsp_format = "fallback",
  },
  formatters_by_ft = {
    javascript = { "prettierd", "prettier", stop_after_first = true, lsp_format = "fallback" },
    typescript = { "prettierd", "prettier", stop_after_first = true, lsp_format = "fallback" },
    javascriptreact = { "prettierd", "prettier", stop_after_first = true, lsp_format = "fallback" },
    typescriptreact = { "prettierd", "prettier", stop_after_first = true, lsp_format = "fallback" },
  },
})

-- mini.surround
require('mini.surround').setup()

-- mini.trailspace
require('mini.trailspace').setup()

-- oil.nvim
require("oil").setup()
vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })

-- kanagawa.nvim
vim.cmd.colorscheme("kanagawa")

-- vim-test
vim.keymap.set("n", "<leader>tn", ":TestNearest<CR>", { silent = true, desc = "Run nearest test" })
vim.keymap.set("n", "<leader>tl", ":TestLast<CR>",    { silent = true, desc = "Run last test" })
vim.keymap.set("n", "<leader>tf", ":TestFile<CR>",    { silent = true, desc = "Run current file tests" })

-- gitsigns.nvim
require("gitsigns").setup({})

-- snacks.nvim
require("snacks").setup()
