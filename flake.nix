{
  description = "NixOS images for Proxmox (VM + LXC)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.05";
    nixos-generators = {
      url = "github:nix-community/nixos-generators";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nixos-generators, ... }:
    let
      system = "x86_64-linux";
    in {
      packages.${system} = {
        proxmox-vm = nixos-generators.nixosGenerate {
          inherit system;
          format = "proxmox";
          modules = [ ./hosts/vm1.nix ];
        };

        proxmox-lxc = nixos-generators.nixosGenerate {
          inherit system;
          format = "proxmox-lxc";
          modules = [ ./hosts/lxc1.nix ];
        };
      };
    };
}
