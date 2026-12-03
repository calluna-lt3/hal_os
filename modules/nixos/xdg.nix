{ config, lib, pkgs, ... }:
let
    downloadDirectory = "${config.users.users.mlwpsh.home}/storage/downloads";
in {
    options.mallows.xdg.enable = lib.mkEnableOption "xD gg";
    config = lib.mkIf config.xdg.networking.enable {
        xdg = {
            enable = true;
            userDirs = {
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
