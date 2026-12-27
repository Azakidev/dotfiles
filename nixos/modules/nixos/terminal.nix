{ config, pkgs, ... }:

{
    programs.zsh = {
        enable = true;
        enableCompletion = true;
        autosuggestions.enable = true;
        syntaxHighlighting.enable = true;
    };

    users.users.zazag = {
        shell = pkgs.zsh;
        packages = with pkgs; [
            # The basics
            ghostty
            oh-my-posh
            gh
            # Utilities
            eza
            zoxide
            bat
            ripgrep
            fzf
            tealdeer
            unzip
            tree
            fastfetch
            libcanberra-gtk3

            jq
            yq
            zip
            xxd
            inotify-tools
            viu
            matugen
        ];
    };


    environment.systemPackages = with pkgs; [
        # Essentials
        neovim
        git
        gnumake
        wget
        wl-clipboard
        ffmpeg
        # Programming languages
        tree-sitter
        gcc
        cargo
        rustc
        nodejs
        python314
        jdk
        cmake
        libavif
    ];

}
