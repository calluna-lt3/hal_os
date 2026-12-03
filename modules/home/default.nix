{ ... }:

{
    imports = [
        ./1password.nix
        ./bash.nix
        ./etc.nix
        ./foot.nix
        ./git.nix
        ./steam.nix
        ./sway.nix
        ./tmux.nix
        ./xdg.nix
        ./zathura.nix
    ];

    # <3
    home-manager.users."mlwpsh".home.stateVersion = "25.11";
}
