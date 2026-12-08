{ pkgs, ...}:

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
    newSession = true;
    keyMode = "vi";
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
