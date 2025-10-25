# NixOS Proxmox Image Builder

This project uses [nixos-generators](https://github.com/nix-community/nixos-generators)
to build NixOS images for **Proxmox VMs** and **LXC containers**.

## 🧱 Build

```bash
# VM image (.vma)
nix build .#proxmox-vm

# LXC template (.tar.xz)
nix build .#proxmox-lxc
```

Artifacts will appear under `result/`.

## 📤 Upload to Proxmox

**For VM:**
```bash
scp result/*.vma root@proxmox:/tmp/
ssh root@proxmox "qm importdisk 100 /tmp/*.vma local-lvm && rm /tmp/*.vma"
```

**For LXC:**
```bash
scp result/*.tar.xz root@proxmox:/var/lib/vz/template/cache/
pct create 200 local:vztmpl/nixos-lxc.tar.xz   --hostname nixos-lxc   --rootfs local-lvm:8   --memory 512   --features nesting=1
```

Each host configuration lives in `hosts/`.
