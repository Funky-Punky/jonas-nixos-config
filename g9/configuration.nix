# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{
  inputs,
  pkgs,
  config,
  ...
}:
{
  imports = [
    ./hardware-configuration.nix

    ../shared/configuration.nix
    ../shared/hyprland/default.nix
    inputs.xremap-flake.nixosModules.default
    inputs.gaze.nixosModules.default
  ];

  services.gaze = {
    enable = true;
    gui.enable = true;
  };

  services.power-profiles-daemon.enable = true;

  security.pam.services.hyprlock.gaze.enable = true;
  security.pam.services.hyprlock.gaze.order = config.security.pam.services.hyprlock.rules.auth.unix.order + 100;
  security.pam.services.hyprlock.nodelay = true;
  security.pam.services.hyprlock.gaze.simultaneous = true;

  services.logind.settings.Login = {
    HandleLidSwitch = "suspend";
    HandleLidSwitchExternalPower = "suspend";
  };
  programs.ydotool.enable = true;

  services.xremap = {
    enable = true;
    # serviceMode = "user";
    # userName = "jonas";
    withHypr = true;
    config.modmap = [
      {
        name = "Global";
        remap = {"CapsLock" = "Esc"; };
      }
    ];

    # Keymap for key combo rebinds
    config.keymap = [
      # {
      #   name = "Vim navigation";
      #   remap = { 
      #     "Super-k" = "up";
      #     "Super-j" = "down";
      #     "Super-h" = "left";
      #     "Super-l" = "right";
      #   };
      # }
    ];
  };

  stylix.image = ../shared-home/hyprland/walls/cabin-forest-green.jpg;
  stylix.base16Scheme = {
    scheme = "Tokyo Night Muted Green";
    author = "Custom (Adapted from Tokyo Night Dark)";
    # --- Softened dark charcoal-pine backgrounds ---
    base00 = "0D110F"; # Default Background (deep dark slate-pine)
    base01 = "151B18"; # Lighter UI panels, file tree, status bars
    base02 = "212A25"; # Selection Background & line highlight
    base03 = "52615A"; # Comments, Invisibles
    base04 = "7E8E86"; # Dark Foreground (line numbers, secondary UI)

    # --- Softer off-white foregrounds (less glare on dark background) ---
    base05 = "C9D2CD"; # Default Foreground (soft neutral off-white)
    base06 = "DCE3DF"; # Light Foreground
    base07 = "EBF0ED"; # Light Background

    # --- Gently muted syntax colors (keeps hue separation without harshness) ---
    base08 = "D4777F"; # Variables, Tags, Diff Deleted (soft coral red)
    base09 = "D99B68"; # Integers, Booleans, Constants (soft amber)
    base0A = "D4BC77"; # Classes, Search Text Background (muted gold)
    base0B = "6BB583"; # Strings, Diff Inserted (muted forest emerald)
    base0C = "62B5AE"; # Support, Regex, Escape Chars (soft teal/cyan)
    base0D = "739FD1"; # Functions, Methods, Headings (soft sky/steel blue)
    base0E = "B08CD1"; # Keywords, Storage, Selector (soft lavender)
    base0F = "C48070"; # Deprecated, Embedded Tags (soft terracotta)
  };

  # boot.kernelParams = [ 
  #   "radeon.si_support=0" 
  #   "amdgpu.si_support=1" 
  #   "radeon.cik_support=0" 
  #   "amdgpu.cik_support=1" 
  # ];

  # services.xserver.videoDrivers = [ "amdgpu" ];

  # hardware.graphics = {
  #   enable = true;
  #   extraPackages = with pkgs; [
  #     intel-media-driver # Für die Intel i530
  #     intel-vaapi-driver
  #     libva-vdpau-driver
  #     libvdpau-va-gl
  #   ];
  # };


  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  time.hardwareClockInLocalTime = true;

  networking.hostName = "g9-nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.


  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager = {
    enable = true;
    plugins = with pkgs; [
        networkmanager-openvpn
    ];
  };
  
  networking.firewall = {
    enable = true;
    # Disable Reverse Path Filtering to allow traffic to flow over the VPN tunnel
    checkReversePath = false; 
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.jonas = {
    isNormalUser = true;
    description = "jonas";
    extraGroups = [
      "networkmanager"
      "wheel"
      "audio"
      "docker"
      "ydotool"
    ];
  };

  nix.settings.trusted-users = [ "root" "jonas" ];

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        Experimental = true;
        FastConnectable = true;
      };
      Policy = {
        AutoEnable = true;
      };
    };
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    bluetui
    upower
  ];

  services.upower.enable = true;
  
  services.blueman.enable = true;

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.05"; # Did you read the comment?

}
