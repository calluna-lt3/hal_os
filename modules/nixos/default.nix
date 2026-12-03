{ ... }:

{
    imports = [
        ./mcsr
        ./neovim
        ./services
        ./virtualisation
        ./users.nix
        ./keyd.nix
        ./networking.nix
        ./sops.nix
        ./lua.nix
        ./ssh.nix
        ./python.nix
        ./xdg.nix
        ./etc.nix
    ];
}
