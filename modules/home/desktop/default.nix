# NixOS niri + DankMaterialShell desktop (pairs with modules/nixos/desktop/niri.nix).
{
  config,
  lib,
  pkgs,
  hostname,
  ...
}:
let
  hostNiri = "niri/hosts/${hostname}.kdl";

  # DMS keeps the wallpaper in its runtime state, not in dotfiles/dms.
  # Point it at the managed wallpaper (see modules/home/apps/wallpaper.nix) when
  # it has none or its file is gone, so one picked in DMS's UI is left alone.
  setDmsWallpaper = pkgs.writeShellScript "set-dms-wallpaper" ''
    state="${config.xdg.stateHome}/DankMaterialShell/session.json"
    current=$(${lib.getExe pkgs.jq} -r '.wallpaperPath // ""' "$state" 2>/dev/null || true)
    if [ -n "$current" ] && [ -e "$current" ]; then
      exit 0
    fi
    mkdir -p "$(dirname "$state")"
    [ -s "$state" ] || echo '{}' > "$state"
    tmp=$(mktemp)
    ${lib.getExe pkgs.jq} --arg p "${config.wallpaper.path}" '.wallpaperPath = $p' "$state" > "$tmp"
    mv "$tmp" "$state"
  '';
in
{
  imports = [
    ./theme.nix
    ./audio.nix
    ./syncthing.nix
  ];

  # DMS writes into these at runtime (theme, bar, generated niri includes),
  # so they're linked live; changes show up in `git diff`.
  dotfiles.link = {
    niri = "niri";
    DankMaterialShell = "dms"; # DMS reads both names
    dms = "dms";
  };

  home.activation.dmsWallpaper = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    run ${setDmsWallpaper}
  '';
  # Per-host niri overrides (monitor layout), included last by niri/config.kdl.
  # Lives outside ~/.config/niri because that dir is the live-linked repo folder.
  xdg.configFile."niri-host.kdl" = lib.mkIf (builtins.pathExists ../../../dotfiles/${hostNiri}) {
    source = config.lib.file.mkOutOfStoreSymlink "${config.dotfiles.repoPath}/dotfiles/${hostNiri}";
  };
}
