# Work laptop: non-NixOS Linux desktop, standalone home-manager (see ./standalone.nix).
{ pkgs, ... }:
{
  imports = [ ../../modules/home/apps ];

  # Things NixOS hosts get from the system config instead.
  home.packages = with pkgs; [
    _1password-gui
    _1password-cli
    docker
    papirus-icon-theme
  ];
}
