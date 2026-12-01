# Non-NixOS Linux, standalone home-manager (every homeConfigurations entry).
#   home-manager switch --flake ~/nixos-config#<user>@<name>   (alias: hms)
{ homeConfig, ... }:
{
  programs.home-manager.enable = true;
  programs.fish.shellAliases.hms = "home-manager switch --flake ~/nixos-config#${homeConfig} -b bak";

  # Integrate with the host distro (XDG dirs, desktop entries, locales).
  targets.genericLinux.enable = true;
}
