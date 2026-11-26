# Language toolchains and coding agents.
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    cargo
    pnpm
    nixd
    nil
    sops # edit secrets/: sops secrets/secrets.yaml
    age
    lazydocker
    time # GNU time: `command time -v <cmd>` for peak RSS, CPU, page faults
  ];

  # Per-project environments: `echo "use flake" > .envrc && direnv allow`.
  # nix-direnv caches the dev shell and pins it as a GC root.
  # Fish integration is enabled automatically since programs.fish is on.
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    config.global.hide_env_diff = true;
  };

  programs.git.ignores = [ ".direnv/" ];

  programs.uv = {
    enable = true;
    python = {
      versions = [ "3.13" ];
      default = "3.13";
    };
  };
}
