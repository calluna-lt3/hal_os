{ config, lib, pkgs, ... }:

{
    options.mallows.etc.enable = lib.mkEnableOption "etc ####";
    config = lib.mkIf config.mallows.etc.enable {
        # TODO: figure out how to put this in modules
        nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
            "steam"
            "steam-unwrapped"
            "1password-cli"
            "discord"
            "discord-unwrapped"
            "virtualbox-extpack"
            "terraform"
            "osu-lazer-bin"
            "reaper"
        ];

        environment.systemPackages = with pkgs; [
            # programming
            ghc
            haskell-language-server
            gcc
            clang
            clang-tools
            cargo
            rustc
            rust-analyzer
            man-pages

            # graphics
            clinfo
            vulkan-tools

            # audio
            pavucontrol

            # system tools
            curl
            htop
            tmux
            unzip
            vim
            wget
            zip

            # extra
            fastfetch
            age
            gnupg
            fzf
            imv
            ffmpeg
            mpv

            ccache
            temurin-bin-17
            terraform
            osu-lazer-bin
            croc
            xdg-desktop-portal-wlr
            vesktop
            xhost
            xauth
            xdg-utils
            restic
            cifs-utils
        ];

        fonts.packages = with pkgs; [
            lohit-fonts.gujarati
            noto-fonts-cjk-sans
            ibm-plex
        ];
    };
}
