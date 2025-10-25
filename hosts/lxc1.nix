{ config, pkgs, ... }: {
  imports = [ ./common-lxc.nix ];

  networking.hostName = "lxc1";

  environment.systemPackages = with pkgs; [
    iproute2
    nettools
  ];
}
