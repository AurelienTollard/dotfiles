# Work laptop: non-NixOS Linux desktop, standalone home-manager (see ./standalone.nix).
{ pkgs, ... }:
{
  imports = [ ../../modules/home/apps ];

  # Defaults to wallpapers/cat_wp.jpg, linked at ~/.local/share/wallpapers/current
  # (point the desktop's wallpaper setting there). Use another image here with:
  # wallpaper.image = ../../wallpapers/work.jpg;

  # Things NixOS hosts get from the system config instead.
  home.packages = with pkgs; [
    _1password-gui
    _1password-cli
    docker
    papirus-icon-theme
  ];
}
