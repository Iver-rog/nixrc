{ pkgs, ... }:
{
  programs.neovim = {
    enable = true;
    vimAlias = true;
    defaultEditor = true;
    withPython3 = true;
    withRuby = true;
    plugins = with pkgs.vimPlugins; [
      vim-tmux-navigator
      nvim-treesitter.withAllGrammars
      plenary-nvim
      gruvbox-material
      which-key-nvim
      telescope-nvim
      nvim-tree-lua
      gitsigns-nvim
      mini-nvim # [S]elect [a]round [(] pattern
      colorizer
      dropbar-nvim # breadcrumbs

      # == LSP ==
      nvim-lspconfig
      lspkind-nvim
      # Useful status updates for LSP
      fidget-nvim

      typst-preview-nvim

      # == Auto Complete ==
      nvim-cmp
      lazydev-nvim
      cmp-nvim-lsp
      cmp_luasnip
      cmp-path
      luasnip

      # == debugging ==
      nvim-dap-ui
      nvim-dap
    ];

    extraPackages = with pkgs; [
      wl-clipboard
      ripgrep # needed dependency for treesitter nvim plugin

      # == LSP ==
      rust-analyzer
      nil # nix language server
      clang-tools #c/c++
      pyright
      lua-language-server
      tinymist

      vscode-extensions.vadimcn.vscode-lldb
      wgsl-analyzer

      typescript
      typescript-language-server
      angular-language-server
    ];
  };
  xdg.configFile.nvim = {
    source = ./nvim;
    recursive = true;
  };
}
