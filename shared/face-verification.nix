{
  inputs,
  pkgs,
  config,
  ...
}:
{
  imports = [
    inputs.gaze.nixosModules.default
  ];


  services.gaze = {
    enable = true;
    gui.enable = true;
  };

  security.pam.services.hyprlock.gaze.enable = true;
  security.pam.services.hyprlock.gaze.order = config.security.pam.services.hyprlock.rules.auth.unix.order + 100;
  security.pam.services.hyprlock.nodelay = true;
  security.pam.services.hyprlock.gaze.simultaneous = true;
}