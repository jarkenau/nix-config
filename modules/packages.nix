{ pkgs, claude-code, ... }:

{
  # Shared package list for both macOS and Linux
  home.packages = with pkgs; [
    git
    zsh
    tmux
    fzf
    ripgrep
    htop
    tree
    curl
    unzip
    starship
    fastfetch
    nerd-fonts.jetbrains-mono
    claude-code
    uv
    ruby
    (pre-commit.overridePythonAttrs {
      doCheck = false;
      nativeCheckInputs = [ ];
      preCheck = "";
      dontUsePytestCheck = true;
    })
    texlive.combined.scheme-medium
  ];
}
