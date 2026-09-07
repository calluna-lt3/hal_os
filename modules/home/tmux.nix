{ config, lib, pkgs, ...}:

{
    options.mallows.home.tmux.enable = lib.mkEnableOption "FIXING!";
    config = lib.mkIf config.mallows.home.tmux.enable {
        home-manager.users."mlwpsh".programs.tmux = {
            enable = true;
            prefix = "C-Space";
            keyMode = "vi";
            extraConfig = ''
                set -g status-style bg=default

                bind h                  select-pane -L
                bind j                  select-pane -D
                bind k                  select-pane -U
                bind l                  select-pane -R

                bind -r C-h         resize-pane -L
                bind -r C-j         resize-pane -D
                bind -r C-k         resize-pane -U
                bind -r C-l         resize-pane -R

                bind v                  split-window    -h -c "#{pane_current_path}"
                bind \"                 split-window    -v -c "#{pane_current_path}"
                bind Space              select-window   -t :=0
            '';
        };
    };
}
