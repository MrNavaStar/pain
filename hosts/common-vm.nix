{ config, pkgs, ... }: {
  imports = [ ./common.nix ];

  boot.loader.grub.device = "/dev/vda";

  virtualisation.diskSize = 20480; # 20 GB
  virtualisation.memorySize = 2048;

  services.cloud-init.enable = true;
}
