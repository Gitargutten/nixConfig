{ pkgs, lib, config, ... }:

{
  programs.ghostty = {
    enable = true;

    # Installed through HomeBrew on macOS, so avoid installing it here.
    package = if pkgs.stdenv.hostPlatform.isDarwin then null else pkgs.ghostty;

    settings = {
      font-family = "FiraCode Nerd Font";
      font-size = 13;
      theme = "Catppuccin Latte";

      macos-option-as-alt = true;
      window-decoration = false;

      window-padding-x = 16;
      window-padding-balance = true;

      cursor-style = "block";
      custom-shader = "shaders/lantern-cursor.glsl";

    };
  };
  xdg.configFile."ghostty/shaders".source = pkgs.fetchFromGitHub {
    owner = "AlexArrufat";
    repo = "ghostty-lantern-cursor";
    rev = "main";
    hash = "sha256-sBYhl6e9O8H/fNkm3G8DgASthDT3CphDMXVv193LdjU=";
  };
}
