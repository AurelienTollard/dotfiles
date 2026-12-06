# Discord.
# Workaround: since 1.0.171 Discord only finds its bundled modules through the
# new updater or build_info.json's localModulesRoot, and nixpkgs sets neither,
# so it crashes on launch with "Cannot find module 'discord_desktop_core'".
# Drop the override once nixpkgs patches build_info.json itself.
{ pkgs, lib, ... }:
let
  discord = pkgs.discord.override {
    unwrappedDiscord = pkgs.discord.unwrappedDiscord.overrideAttrs (old: {
      postInstall = (old.postInstall or "") + ''
        info=$out/opt/Discord/resources/build_info.json
        ${lib.getExe pkgs.jq} --arg root "$out/opt/Discord/modules" \
          '. + { disableUpdater: true, localModulesRoot: $root }' "$info" > build_info.json
        mv build_info.json "$info"
      '';
    });
  };
in
{
  home.packages = [ discord ];
}
