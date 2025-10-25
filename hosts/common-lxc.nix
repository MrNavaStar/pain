{ config, pkgs, ... }: {
  imports = [ ./common.nix ];

  boot.isContainer = true;

  services.udev.enable = false;
  systemd.services.systemd-udevd.enable = false;

  networking.useDHCP = true;

  systemd.services.tmp.mountConfig = {
    What = "tmpfs";
    Where = "/tmp";
    Type = "tmpfs";
    Options = "mode=1777";
  };

  fileSystems."/" = {
    device = "rootfs";
    fsType = "ext4";
  };
}
