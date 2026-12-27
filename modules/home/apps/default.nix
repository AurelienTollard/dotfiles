# GUI apps: usable on NixOS and on any Linux desktop (standalone home-manager).
{ pkgs, ... }:
{
  imports = [
    ./terminal.nix
    ./editor.nix
    ./browser.nix
    ./files.nix
    ./notes.nix
    ./media.nix
    ./discord.nix
    ./ssh.nix
    ./wallpaper.nix
  ];

  # pkgs.claude-desktop comes from the claude-desktop overlay (see flake.nix).
  home.packages = [
    pkgs.claude-desktop
    pkgs.t3code
    pkgs.opencode-desktop
    pkgs.mistral-vibe
    pkgs.calibre
    pkgs.nerd-fonts.jetbrains-mono
    pkgs.sonora
  ];
  fonts.fontconfig.enable = true;
}
