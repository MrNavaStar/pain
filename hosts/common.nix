{ config, pkgs, ... }: {
  networking.hostName = "nixos-host";
  time.timeZone = "UTC";

  services.openssh.enable = true;

  users.users.root = {
    isNormalUser = false;
    initialPassword = "root"; # Change or use SSH keys
  };

  environment.systemPackages = with pkgs; [];
}
