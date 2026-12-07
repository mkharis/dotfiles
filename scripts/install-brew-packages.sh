#!/bin/bash

# update Homebrew and upgrade installed packages
brew update
brew upgrade

# languages, runtimes, and package managers
packages=(
    composer                    # PHP dependency manager
    go                          # Go programming language
    node                        # JavaScript runtime
    uv                          # Python package and virtualenv manager
)

# CLI tools
packages+=(
    atuin                       # shell history sync
    bat                         # cat with syntax highlighting
    btop                        # system monitor
    duf                         # disk usage viewer
    eza                         # ls replacement
    fd                          # file search
    fzf                         # fuzzy finder
    gdu                         # disk usage analyzer
    gh                          # GitHub CLI
    herdr                       # terminal workspace manager for AI agents
    lazygit                     # Git TUI
    neovim                      # text editor
    ripgrep                     # text search
    starship                    # shell prompt
    stow                        # dotfile symlink manager
    tree-sitter-cli             # parser generator for editors
    zoxide                      # directory jumping
)

# yazi and its dependencies
packages+=(
    yazi                        # file manager
    ffmpeg-full                 # video and audio preview
    imagemagick-full            # image preview
    sevenzip                    # archive preview
    jq                          # JSON preview
    poppler                     # PDF preview
    resvg                       # SVG preview
)

# font
packages+=(
    font-jetbrains-mono-nerd-font  # monospace Nerd Font
)

brew install "${packages[@]}"

# force-link ffmpeg-full and imagemagick-full so yazi can find them
brew link ffmpeg-full imagemagick-full -f --overwrite
