{ pkgs, ... }:

{
  programs.vim = {
    enable = true;
    defaultEditor = true;
    # vim-full includes X11 and stalls on startup when XQuartz is installed
    packageConfigurable = if pkgs.stdenv.isDarwin then pkgs.vim else pkgs.vim-full;

    plugins = with pkgs.vimPlugins; [
      vim-sensible    # sane defaults (incsearch, backspace, etc.)
      catppuccin-vim  # same Frappé theme as tmux
      ale             # language servers: errors, completion, go-to-def, format on save
      fzf-vim         # fuzzy file/text search
      vim-commentary  # gcc toggles a comment
    ];

    extraConfig = ''
      let mapleader = " "

      " Basics
      set number relativenumber
      set mouse=a
      set expandtab shiftwidth=4 tabstop=4
      set ignorecase smartcase
      set signcolumn=yes

      " True color (the t_8f/t_8b lines are needed inside tmux)
      let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
      let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
      set termguicolors
      colorscheme catppuccin_frappe

      " ALE: Python + C
      let g:ale_linters = {'python': ['pyright', 'ruff'], 'c': ['clangd']}
      let g:ale_fixers = {
        \ '*': ['remove_trailing_lines', 'trim_whitespace'],
        \ 'python': ['ruff', 'ruff_format'],
        \ 'c': ['clang-format'],
        \ }
      let g:ale_fix_on_save = 1
      " 4-space C formatting, unless the project has its own .clang-format
      let g:ale_c_clangformat_style_option = '{BasedOnStyle: LLVM, IndentWidth: 4}'
      let g:ale_c_clangformat_use_local_file = 1

      nnoremap gd :ALEGoToDefinition<CR>
      nnoremap gr :ALEFindReferences<CR>
      nnoremap K  :ALEHover<CR>
      nnoremap <leader>rn :ALERename<CR>
      nmap ]d <Plug>(ale_next_wrap)
      nmap [d <Plug>(ale_previous_wrap)

      " fzf
      nnoremap <leader>f :Files<CR>
      nnoremap <leader>g :Rg<CR>
      nnoremap <leader>b :Buffers<CR>
    '';
  };

  home.packages = with pkgs; [
    pyright      # Python language server
    ruff         # Python linter + formatter
    clang-tools  # clangd + clang-format
  ];
}
