{
  pkgs,
  config,
  inputs,
  ...
}: {
  imports = [
    inputs.stylix.nixosModules.stylix
  ];
  stylix = {
    enable = true;
    polarity = "dark";
    opacity.terminal = 0.9;
    #icons = {
    #  enable = true;
    #  package = pkgs.mate.mate-icon-theme;
    #};
    cursor = {
      size = 28;
      package = pkgs.openzone-cursors;
      name = "OpenZone_White_Slim";
    };
    fonts = {


      # monospace = {
      #   package = pkgs.nerd-fonts.jetbrains-mono;
      #   name = "JetBrainsMono Nerd Font Mono";
      # };

      # sansSerif = {
      #   package = pkgs.nerd-fonts.jetbrains-mono;
      #   name = "JetBrainsMono Nerd Font Mono";
      # };

      # serif = {
      #   package = pkgs.nerd-fonts.jetbrains-mono;
      #   name = "JetBrainsMono Nerd Font Mono";
      # };




      # monospace = {
      #   package = pkgs.nerd-fonts.hack;
      #   name = "Hack Nerd Font";
      # };

      # sansSerif = {
      #   package = pkgs.nerd-fonts.hack;
      #   name = "Hack Nerd Font";
      # };

      # serif = {
      #   package = pkgs.nerd-fonts.hack;
      #   name = "Hack Nerd Font";
      # };



      # monospace = {
      #   package = pkgs.nerd-fonts.martian-mono;
      #   name = "MartianMono Nerd Font";
      # };

      # sansSerif = {
      #   package = pkgs.nerd-fonts.martian-mono;
      #   name = "MartianMono Nerd Font";
      # };

      # serif = {
      #   package = pkgs.nerd-fonts.martian-mono;
      #   name = "MartianMono Nerd Font";
      # };



      monospace = {
        package = pkgs.nerd-fonts.dejavu-sans-mono;
        name = "DejaVu Sans Mono";
      };

      sansSerif = {
        package = pkgs.nerd-fonts.dejavu-sans-mono;
        name = "DejaVu Sans Mono";
      };

      serif = {
        package = pkgs.nerd-fonts.dejavu-sans-mono;
        name = "DejaVu Sans Mono";
      };

      sizes = {
        applications = 10;
        terminal = 14;
        desktop = 14;
        popups = 12;
      };
    };
  };
}
