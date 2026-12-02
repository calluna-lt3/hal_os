{ config, lib, pkgs, ... }:

{
    options.mallows.etc.enable = lib.mkEnableOption "etc ####";
    config = lib.mkIf config.mallows.etc.enable {
        # TODO: figure out how to put this in modules
        nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
            "steam"
            "steam-unwrapped"
            "1password-cli"
            "virtualbox-extpack"
            "terraform"
            "osu-lazer-bin"
            "reaper"
            "via"
            "unrar"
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
            unzip
            vim
            wget
            zip
            unrar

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
            croc
            xdg-desktop-portal-wlr
            vesktop
            xhost
            xauth
            xdg-utils
            cifs-utils
        ];

        fonts.packages = with pkgs; [
            lohit-fonts.gujarati
            noto-fonts-cjk-sans
            ibm-plex
        ];
    };
}
