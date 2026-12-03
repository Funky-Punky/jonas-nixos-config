# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{
  inputs,
  pkgs,
  ...
}:
{
  imports = [
    ./hardware-configuration.nix

    ../shared/configuration.nix
    ../shared/hyprland/default.nix
    inputs.xremap-flake.nixosModules.default
  ];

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
    # --- Near-pitch-black backgrounds with a whisper of forest green ---
    base00 = "0D110F"; # Default Background (deep obsidian)
    base01 = "111714"; # Lighter UI panels, status bars, line highlight
    base02 = "1D2621"; # Selection Background
    base03 = "4E5E56"; # Comments, Invisibles
    base04 = "7E8F87"; # Dark Foreground (line numbers, secondary UI)

    # --- Neutral crisp foregrounds (removes the green wash from keys/attributes) ---
    base05 = "E1E6E3"; # Default Foreground (crisp neutral off-white)
    base06 = "EEF2F0"; # Light Foreground
    base07 = "F7FAF8"; # Light Background

    # --- Saturated, high-contrast syntax colors ---
    base08 = "E06C75"; # Variables, Tags, Diff Deleted (coral red)
    base09 = "E59B5C"; # Integers, Booleans, Constants (warm amber/orange)
    base0A = "E0C46C"; # Classes, Search Text Background (warm gold)
    base0B = "5EC27E"; # Strings, Diff Inserted (rich forest emerald)
    base0C = "52C4BA"; # Support, Regex, Escape Chars (crisp teal/cyan)
    base0D = "66A3E0"; # Functions, Methods, Headings (clear sky blue)
    base0E = "BA88E0"; # Keywords, Storage, Selector (vibrant lavender/violet)
    base0F = "CF7B67"; # Deprecated, Embedded Tags (rust/terracotta)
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
  ];
  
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
