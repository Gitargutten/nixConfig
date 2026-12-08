{ pkgs, ...}:
let
  tmux-animated = pkgs.tmux.overrideAttrs (old: {
    pname = "tmux-animated";
    version = "3.8";

    src = pkgs.fetchFromGitHub {
      owner = "jonaburg";
      repo = "tmux-animated";
      rev = "animations";
      hash = "sha256-39tWP13VUiDT6RtCW2zOqrXlBW5+DbZdXHa3Tg/4eAk=";
    };

    nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [
      pkgs.autoreconfHook
      pkgs.bison
    ];

    patches = [ ];
  });
in
{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    setOptions = [ "vi" ];

    history = {
      size = 10000;
      save = 10000;
      share = true;
    };
  };

  programs.direnv = {
      enable = true;
      nix-direnv.enable = true;
    };

  programs.tmux = {
    enable = true;
    package = tmux-animated;
    newSession = true;
    keyMode = "vi";

    extraConfig = ''
      set -g animation-enable on
      set -g animation-duration 150
      set -g animation-pane-duration 150
      set -g animation-easing smoothdamp

      set-window-option -g mode-keys vi
      set -sg escape-time 10
      unbind-key -T copy-mode-vi Enter
      bind-key -T copy-mode-vi Enter send-keys -X copy-selection-and-cancel
      bind-key -T copy-mode-vi y send-keys -X copy-selection-and-cancel
      bind-key -T copy-mode-vi v send-keys -X begin-selection

      set -g allow-passthrough on

    '';
  };

  home.packages = with pkgs; [
    fzf
    neo-cowsay
    docker
    nmap
    sl
    tldr
    tree
    speedtest-cli
    wget
  ];
}
