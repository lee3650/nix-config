{ pkgs, ... }:
{
  programs.neovim = {
    enable = true;
    vimAlias = true;

    extraPackages = with pkgs; [
      gopls
      gotools
      gofumpt
      buf
      ripgrep
      fd
    ];

    plugins = with pkgs.vimPlugins; [
      nvim-lspconfig
      blink-cmp
      (nvim-treesitter.withPlugins (p: [
        p.go
        p.gomod
        p.gosum
        p.gowork
        p.lua
        p.nix
        p.proto
      ]))
      conform-nvim
      telescope-nvim
      plenary-nvim
      gitsigns-nvim
      which-key-nvim
    ];

    initLua = ''
      vim.g.mapleader = " "
      vim.o.number = true
      vim.o.signcolumn = "yes"
      vim.o.clipboard = "unnamedplus"
      vim.o.undofile = true
      vim.o.ignorecase = true
      vim.o.smartcase = true
      vim.o.updatetime = 250
      vim.o.tabstop = 2
      vim.o.shiftwidth = 2
      vim.o.expandtab = true

      vim.api.nvim_create_autocmd("FileType", {
        callback = function() pcall(vim.treesitter.start) end,
      })

      require("blink.cmp").setup({ keymap = { preset = "default" } })
      require("gitsigns").setup()
      require("which-key").setup()

      vim.lsp.config("gopls", {
        settings = { gopls = {
          gofumpt = true,
          staticcheck = true,
          usePlaceholders = true,
          analyses = { unusedparams = true, shadow = true },
          hints = { parameterNames = true, assignVariableTypes = true },
        } },
      })
      vim.lsp.enable({ "gopls", "buf_ls" })
      vim.lsp.inlay_hint.enable(true)
      vim.diagnostic.config({ virtual_text = true })

      require("conform").setup({
        formatters_by_ft = { go = { "goimports", "gofumpt" } },
        format_on_save = { timeout_ms = 500, lsp_format = "fallback" },
      })

      local tb = require("telescope.builtin")
      vim.keymap.set("n", "<leader>ff", tb.find_files, { desc = "find files" })
      vim.keymap.set("n", "<leader>fg", tb.live_grep, { desc = "grep" })
      vim.keymap.set("n", "<leader>fs", tb.lsp_document_symbols, { desc = "symbols" })
      vim.keymap.set("n", "gr", tb.lsp_references, { desc = "references" })
    '';
  };
}
