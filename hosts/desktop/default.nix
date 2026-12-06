# Main desktop: NVIDIA RTX 3060.
{
  hostname,
  ...
}:
{
  imports = [ ./hardware-configuration.nix ];

  networking.hostName = hostname;

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  # Default (LTS) kernel on purpose: the NVIDIA driver often lags behind
  # linuxPackages_latest and fails to build against it.

  nvidia.enable = true;
  gaming.enable = true;
  docker.enable = true;

  # 1.8T NVMe "data" disk: media, downloads and container state for the docker services.
  # nofail keeps boot going if the disk is missing; docker then refuses to start
  # instead of writing into the empty mountpoint on the root disk.
  fileSystems."/mnt/Storage" = {
    device = "/dev/disk/by-uuid/43d75403-0d23-40b7-bd76-55883faec401";
    fsType = "ext4";
    options = [ "nofail" ];
  };
  systemd.services.docker.unitConfig.RequiresMountsFor = [ "/mnt/Storage" ];

  # First NixOS version installed on this machine. Never change it.
  # TODO: set to the value from the desktop's /etc/nixos/configuration.nix.
  # See https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion
  system.stateVersion = "26.11";
}
