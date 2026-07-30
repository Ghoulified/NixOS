{ config, pkgs, ... }:

{
  home.username = "ghoul";
  home.homeDirectory = "/home/ghoul";

  home.stateVersion = "26.05";

  xdg.configFile."niri/config.kdl".source = ./niri/config.kdl;

  home.packages = with pkgs; [
    brave
    discord
  ];

  programs.home-manager.enable = true;

  programs.noctalia.enable = true;

  programs.alacritty.enable = true;

  programs.fastfetch.enable = true;

  programs.bash = {
    enable = true;

    initExtra = ''
      fastfetch
    '';
  };
}
