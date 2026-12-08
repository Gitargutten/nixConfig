{ pkgs, self, username, ...}:
let
  terminal-browser = pkgs.callPackage ../../pkgs/terminal-browser.nix { };
in
{

  system.primaryUser = username;


  users.users.andreasfosshaug = {
      name = username;
      home = "/Users/${username}";
      shell = pkgs.zsh;
    };

  fonts.packages = with pkgs; [
    nerd-fonts.fira-code
    nerd-fonts.hack
  ];

  homebrew = {
    enable = true;
    onActivation.cleanup = "zap";

    taps = [
      {
        name = "ddalcu/mlx-serve";
        clone_target = "https://github.com/ddalcu/mlx-serve";
        trusted = true;
      }
    ];

    casks = [
      "emacs-app"
      "actual"
      "android-studio"
      "anki"
      "autodesk-fusion"
      "balenaetcher"
      "bambu-studio"
      "bruno"
      "clion"
      "devutils"
      "discord"
      "draw-things"
      "espanso"
      "figma"
      "ghostty"
      "google-gemini"
      "grandperspective"
      "iina"
      "intellij-idea"
      "keka"
      "keyclu"
      "kicad"
      "mattermost"
      "moonlight"
      "musescore"
      "ngrok"
      "numi"
      "obsidian"
      "prismlauncher"
      "racket"
      "raycast"
      "spotify"
      "steam"
      "tailscale-app"
      "topaz-photo-ai"
      "topaz-video-ai"
      "tor-browser"
      "transmission"
      "utm"
      "visual-studio-code"
      "vlc"
      "vorssaint"
      "webstorm"
      "wireshark-app"
      "handbrake-app"
      "xquartz"
      "zed"
      "zen"
      "logi-options+"
      "microsoft-outlook"
      "microsoft-powerpoint"
      "microsoft-teams"
      "mlx-serve"
      "docker-desktop"
      "hermes-desktop"
      "sabnzbd"
    ];
    brews = [
    ];
  };

  environment.systemPackages = [
    pkgs.vim
    pkgs.macpm
    pkgs.moonlight
    pkgs.nixd
    pkgs.nil
    terminal-browser
    pkgs.viu 
  ];

  nix.settings.experimental-features = "nix-command flakes";
  nixpkgs.hostPlatform = "aarch64-darwin";

  system = {
    configurationRevision = self.rev or self.dirtyRev or null;
    stateVersion = 6;
  };
}
