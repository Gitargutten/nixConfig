{ pkgs, ... }:

{
  programs.ghostty = {
    enable = true;

    # Installed through HomeBrew on macOS, so avoid installing it here.
    package = if pkgs.stdenv.hostPlatform.isDarwin then null else pkgs.ghostty;

    settings = {
      font-family = "FiraCode Nerd Font";
      font-size = 13;
      theme = "Catppuccin Latte";

      macos-option-as-alt = false;
      window-decoration = true;

      window-padding-x = 8;
      window-padding-balance = true;

      cursor-style = "block";
      custom-shader = "shaders/lantern-cursor.glsl";

    };
  };
  xdg.configFile."ghostty/shaders".source = pkgs.fetchFromGitHub {
    owner = "AlexArrufat";
    repo = "ghostty-lantern-cursor";
    rev = "main";
    hash = "sha256-JGgJ9yGFYg5SRf9XpU31Aha4CtRhZXPKRGqGywIcLs0=";
  };
}
