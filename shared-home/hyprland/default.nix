{
  pkgs,
  inputs,
  osConfig,
  lib,
  ...
}:
let
  isLaptop = (osConfig.networking.hostName or "") == "g9-nixos";
in
{
  imports = [
    ./hyprland.nix
    ./waybar.nix
    inputs.walker.homeManagerModules.default
  ];

  home.packages = with pkgs; [
  ];

  programs.hyprlock = {
    enable = true;
    settings = {
      general = {
        hide_cursor = true;
        grace = 0;
      };
      background = {
        blur_passes = 3;
        blur_size = 8;
      };
      input-field = {
        size = "250, 50";
        position = "0, -80";
        monitor = "";
        dots_center = true;
        fade_on_empty = false;
        placeholder_text = "<i>Password or Face...</i>";
      };
    };
  };

  # stylix.targets.hyprlock.enable = false;

  services.hypridle = {
    enable = true;
    settings = {
      general = {
        lock_cmd = "pidof hyprlock || hyprlock";
        before_sleep_cmd = "loginctl lock-session";
        # Turn displays on, wait 0.8s for the webcam to initialize, then press Enter to start Gaze
        after_sleep_cmd =
          "hyprctl dispatch 'hl.dsp.dpms({ action = \"enable\" })'"
          + lib.optionalString isLaptop "; pidof hyprlock && sleep 0.1 && ydotool key 28:1 28:0";
        inhibit_sleep = 3;
      };

      listener = [
        {
          # Lock screen after 5 minutes (300s) of no input
          timeout = 300;
          on-timeout = "loginctl lock-session";
        }
        {
          # Turn off screen 30 seconds after locking
          timeout = 330;
          on-timeout = "hyprctl dispatch 'hl.dsp.dpms({ action = \"disable\" })'";
          on-resume =
            "hyprctl dispatch 'hl.dsp.dpms({ action = \"enable\" })'"
            + lib.optionalString isLaptop "; pidof hyprlock && sleep 0.1 && ydotool key 28:1 28:0";
        }
        {
          # Optional: suspend laptop after 15 minutes (900s) of inactivity
          timeout = 900;
          on-timeout = "systemctl suspend";
        }
      ];
    };
  };

  services.hyprpolkitagent.enable = true;

  services.swaync = {
    enable = true;
  };

  programs.walker.enable = true;
  programs.walker.runAsService = true;

  programs.vscode = {
    enable = true;
    argvSettings = {
      disable-hardware-acceleration = true;
    };
    profiles.default.extensions = with pkgs.vscode-extensions; [
      jnoortheen.nix-ide
      hashicorp.terraform
      # asvetliakov.vscode-neovim
      vscodevim.vim
    ];
  };

  # services.hyprpaper = {
  #   enable = true;
  #   settings = {
  #     # splash = false;
  #     wallpaper = [
  #       {
  #         # fit_mode = "tile";
  #         monitor = "";
  #         path = "/home/jonas/jonas-nixos-config/shared-home/hyprland/walls/moon-palm-purple.jpg";
  #       }
  #     ];
  #   };
  # };
}
