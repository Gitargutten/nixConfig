{ config, inputs, username, ...}:

{
  home = {
    # sessionPath = [ "$HOME/.local/bin" "/opt/homebrew/bin" ];
    shellAliases = {
      z = "zed";
    };
  };

  programs.zsh = {
    initContent = ''
      export PATH="$HOME/.local/bin:/opt/homebrew/bin:$PATH"
    '';
    profileExtra = ''
      export PATH="$HOME/.local/bin:/opt/homebrew/bin:$PATH"
    '';
  };

  age.identityPaths = [ "${config.home.homeDirectory}/.ssh/id_rsa"];
  imports = [
    ../../modules/common/programs.nix
    ../../modules/common/starship.nix
    ../../modules/common/ghostty.nix
    ../../modules/common/zed.nix
    ../../modules/common/nvchad.nix

    ../../modules/macbook/programs.nix

    inputs.paneru.homeModules.paneru
  ];
  services.skhd = {
    enable = true;
    config = ''
      cmd - h : :
    '';
  };


  services.paneru = {
      enable = true;
      # Paneru configuration
      # See CONFIGURATION.md for a list of all options
      settings = {
        options = {
          focus_follows_mouse = true;
          mouse_follows_focus = true;
          preset_column_widths = [0.25 0.33 0.5 0.66 0.75];
        };
        bindings = {
          window_focus_west = "cmd - h";
          window_focus_east = "cmd - l";
          window_swap_west = "cmd + shift - h";
          window_swap_east = "cmd + shift - l";
          window_resize = "alt - r";
          window_center = "alt - c";
          window_balance = "alt - b";
          window_nextdisplay = "alt - n";
          quit = "ctrl + alt - q";
        };
      };
    };

  home = {
    username = username;
    homeDirectory = "/Users/${username}";
    stateVersion = "24.05";
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    settings = {
      "github.com" = {
        hostname = "github.com";
        user = "git";
        identityFile = "~/.ssh/id_rsa";
      };

      "in3230" = {
        hostname = "2001:700:2:8201::114b";
        user = "debian";
        forwardX11 = true;
        addKeysToAgent = "yes";
        proxyJump = "andfo@login.uio.no";
      };
      "devServer" = {
        hostname = "192.168.68.64";
        user = "andreas";
        identityFile = "~/.ssh/id_rsa";
      };
      "agentSandbox" = {
        hostname = "192.168.68.19";
        user = "agent";
        identityFile = "~/.ssh/agent_key";
        identitiesOnly = true;
        StrictHostKeyChecking = "no";
        UserKnownHostsFile = "/dev/null";
        ControlMaster = "auto";
        ControlPath = "~/.ssh/cm-%r@%h:%p";
        ControlPersist = "10m";
      };
    };
  };

}
