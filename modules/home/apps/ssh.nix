# SSH via the 1Password agent (-> ~/.ssh/config). Keys stay in 1Password; ssh asks
# the desktop app to sign. One-time per machine: 1Password > Settings > Developer >
# "Use the SSH agent", then add the key's public half to GitHub.
{ config, ... }:
{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    matchBlocks."*" = {
      identityAgent = "${config.home.homeDirectory}/.1password/agent.sock";
      # Pinned GitHub host key, so the first clone/push doesn't prompt.
      userKnownHostsFile = "~/.ssh/known_hosts ~/.ssh/known_hosts_pinned";
    };
  };

  # Published at https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints
  home.file.".ssh/known_hosts_pinned".text = ''
    github.com ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMqqnkVzrm0SdG6UOoqKLsabgH5C9okWi0dh2l9GKJl
  '';
}
