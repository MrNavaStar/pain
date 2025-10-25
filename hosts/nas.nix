{ config, pkgs, ... }: {
  imports = [ ./common-lxc.nix ];

  networking.hostName = "NAS";

  environment.systemPackages = with pkgs; [
    btop
	hddtemp
    mergerfs
	snapraid
	nfs-utils
	scrutiny
  ];

  boot.initrd = {
    supportedFilesystems = [ "nfs" ];
    kernelModules = [ "nfs" ];
  };
}
