# Wallpaper shared by every GUI machine, linked to a stable path:
#   ~/.local/share/wallpapers/current
# The desktop points at that path (DMS: modules/home/desktop/default.nix).
# Override per machine with `wallpaper.image = ./some.jpg;`.
{ config, lib, ... }:
{
  options.wallpaper = {
    image = lib.mkOption {
      type = lib.types.path;
      default = ../../../wallpapers/cat_wp.jpg;
      description = "Wallpaper image.";
    };
    path = lib.mkOption {
      type = lib.types.str;
      readOnly = true;
      default = "${config.xdg.dataHome}/wallpapers/current";
      description = "Stable path the image is linked to.";
    };
  };

  config.xdg.dataFile."wallpapers/current".source = config.wallpaper.image;
}
