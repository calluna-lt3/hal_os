{ config, lib, pkgs, ...}:

{
    options.mallows.home.foot.enable = lib.mkEnableOption " zomg ! ";
    config = lib.mkIf config.mallows.home.foot.enable {
        home-manager.users."mlwpsh".programs.foot = {
            enable = true;
            settings = {
                main = {
                    font = "IBM Plex Mono:size=14";
                };
            };
        };
    };
}
