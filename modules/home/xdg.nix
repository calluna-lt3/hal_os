{ config, lib, pkgs, ... }:
let
    downloadDirectory = "${config.users.users.mlwpsh.home}/storage/downloads";
in {
    options.mallows.home.xdg.enable = lib.mkEnableOption "xD gg";
    config = lib.mkIf config.mallows.home.xdg.enable {
        home-manager.users."mlwpsh".programs.xdg = {
            enable = true;
            userDirs = {
                enable = true;
                createDirectories = false;
                download = downloadDirectory;
                music = downloadDirectory;
                documents = downloadDirectory;
                desktop = downloadDirectory;
                pictures = downloadDirectory;
                projects = downloadDirectory;
                videos = downloadDirectory;
                templates = downloadDirectory;
                publicShare = downloadDirectory;
            };
        };
    };
}
