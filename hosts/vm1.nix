{ config, pkgs, ... }: {
  imports = [ ./common-vm.nix ];

  networking.hostName = "vm1";

  environment.systemPackages = with pkgs; [
    htop
  ];
}
