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
    ./desktop-audio2.nix
    ../shared/configuration.nix
    ../shared/hyprland/default.nix
    ../shared/hyprland/davinci.nix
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
  programs.ydotool.enable = true;

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  #boot.supportedFilesystems = [ "ntfs" ];

  time.hardwareClockInLocalTime = true;

  networking.hostName = "desktop-nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  #networking.firewall = {
  #  enable = true;
  #  allowedTCPPorts = [ 5201 3007 ];
  #};

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.hostId = "209ee754";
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

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;


  stylix.image = ../shared-home/hyprland/walls/moon-palm-purple.jpg;
  stylix.base16Scheme = "${pkgs.base16-schemes}/share/themes/tokyo-night-dark.yaml";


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
