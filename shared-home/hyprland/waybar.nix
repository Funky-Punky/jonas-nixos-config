{
  config,
  lib,
  pkgs,
  inputs,
  osConfig,
  ...
}:
let
  isLaptop = (osConfig.networking.hostName or "") == "g9-nixos";
in
{

  imports = [
    # inputs.nixpkgs-unstable.waybar
  ];

  programs.waybar = {
    enable = true;
    package = inputs.waybar.packages.${pkgs.system}.default;
    systemd = {
      enable = true; # disable it,autostart it in hyprland conf
      targets = [ "graphical-session.target" ];
    };
    style = builtins.readFile ./style.css;

    settings.main = {
      "layer" = "top";
      "position" = "top";
      modules-left = [
        "custom/launcher"
        "hyprland/window"
        "hyprland/workspaces"
        # "custom/wall"
        "cava"
        "mpris"
      ];
      modules-center = [
        "clock"
      ];
      modules-right = [
        "tray"
      ]
      ++ lib.optionals isLaptop [
        "power-profiles-daemon"
      ]
      ++ [
        "idle_inhibitor"
      ]
      ++ lib.optionals isLaptop [
        "backlight"
      ]
      ++ [
        "wireplumber"
        "memory"
        "cpu"
        "network"
        "battery"
      ];
      "custom/launcher" = {
        "format" = "";
        "on-click" = "pkill rofi || rofi -show drun";
        "tooltip" = false;
      };
      "hyprland/window" = {
        format = "";
        separate-outputs = true;
      };
      /*
        "custom/wall" = {
          "on-click" = ${sharedScripts.wallpaper_random}/bin/wallpaper_random";
          "on-click-middle" = "${sharedScripts.default_wall}/bin/default_wall";
          "on-click-right" = killall dynamic_wallpaper || ${sharedScripts.dynamic_wallpaper}/bin/dynamic_wallpaper &";
          "format" = " 󰠖 ";
          "tooltip" = false;
        };
      */
      "hyprland/workspaces" = {
        "format" = "{name}";
        "on-click" = "activate";
        # "on-scroll-up" = "hyprctl dispatch workspace e+1";
        # "on-scroll-down" = "hyprctl dispatch workspace e-1";
      };
      "backlight" = {
        "device" = "intel_backlight";
        "on-scroll-up" = "brightnessctl s 5%-";
        "on-scroll-down" = "brightnessctl s 5%+";
        "format" = "{icon} {percent:>3}%";
        "format-icons" = [
          "󰃝"
          "󰃞"
          "󰃟"
          "󰃠"
        ];
      };
      "wireplumber" = {
        "scroll-step" = 5;
        "format" = "{icon} {volume:>3}%";
        "format-muted" = "󰖁 Muted";
        "format-icons" = {
          "default" = [
            ""
            ""
            ""
          ];
        };
        "on-click" = "pavucontrol";
        "tooltip" = true;
      };
      "battery" = {
        "interval" = 10;
        "states" = {
          "warning" = 20;
          "critical" = 10;
        };
        "format" = "{icon} {capacity:>3}%";
        "format-icons" = [
          "󰁺"
          "󰁻"
          "󰁼"
          "󰁽"
          "󰁾"
          "󰁿"
          "󰂀"
          "󰂁"
          "󰂂"
          "󰁹"
        ];
        "format-full" = "{icon} {capacity}%";
        "format-charging" = "󰂄 {capacity}%";
        "tooltip" = true;
        "tooltip-format" = "{timeTo}";
      };
      "clock" = {
        "interval" = 1;
        "format" = "{:%H:%M}";
        "tooltip" = true;
        #"tooltip-format"= "{=%A; %d %B %Y}\n<tt>{calendar}</tt>";
        # "tooltip-format" = "{%A; %b %Y}";
        "tooltip-format" = "<tt><small>{calendar}</small></tt>";
      };
      "memory" = {
        "interval" = 1;
        "format" = " {percentage}%";
        "on-click" = "alacritty -e htop";
        "states" = {
          "warning" = 85;
        };
      };
      "cpu" = {
        "interval" = 1;
        "format" = " {usage:>2}%";
        "on-click" = "alacritty -e htop";
      };
      "network" = {
        "format-disconnected" = "󰯡  Disconnected";
        "format-ethernet" = "󰀂 ";
        "format-linked" = "󰖪 (No IP)";
        "format-wifi" = "󰖩 ";
        "interval" = 1;
        "tooltip" = true;
        "tooltip-format" = "󰖩  {essid} ({ipaddr})";
      };
      "tray" = {
        "icon-size" = 15;
        "spacing" = 5;
      };
      "mpris" = {
        "player" = "spotify";
        "format" = "{status_icon}  {artist}  {title}";
        "format-paused" = "{status_icon}  {artist}  {title}";
        "player-icons" = {
          "default" = "▶";
          "mpv" = "🎵";
        };
        "status-icons" = {
          "playing" = "";
          "paused" = "";
          "stopped" = "";
        };
      };
      "cava" = {
        "framerate" = 60;
        "autosens" = 1;
        "bars" = 5;
        "lower_cutoff_freq" = 50;
        "higher_cutoff_freq" = 10000;
        "method" = "pipewire";
        "source" = "spotify";
        "stereo" = false;
        "reverse" = false;
        "bar_delimiter" = 0;
        "monstercat" = false;
        "waves" = false;
        "noise_reduction" = 0.77;
        "input_delay" = 2;
        "format-icons" = [
          "▁"
          "▂"
          "▃"
          "▄"
          "▅"
          "▆"
          "▇"
          "█"
        ];
        "actions" = {
          "on-click-right" = "mode";
        };
      };
      power-profiles-daemon = {
        format = "{icon}";
        tooltip-format = "Power profile: {profile}\nDriver: {driver}";
        tooltip = true;
        format-icons = {
          default = "";
          performance = ""; # Or Nerd Font: "󰓅"
          balanced = ""; # Or Nerd Font: "󰾅"
          power-saver = ""; # Or Nerd Font: "󰾆"
        };
      };
      idle_inhibitor = {
        format = "{icon}";
        format-icons = {
          activated = "󰅶"; # Or "Caffeinated" / "󰅶" if using a Nerd Font
          deactivated = "󰾪"; # Or "Normal" / "󰾪"
        };
        tooltip = true;
        tooltip-format = "Idle inhibitor: {status}";
      };
    };
  };
}
