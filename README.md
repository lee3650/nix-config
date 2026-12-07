# nix-config

My personal NixOS flake config. KDE Plasma 6/Wayland desktop.

## Layout

```
nix-config/
├── flake.nix / flake.lock
├── hosts/nixos-pc/
│   ├── configuration.nix          # system-level (boot, services, users, drivers)
│   └── hardware-configuration.nix
├── home/
│   ├── islee.nix                  # imports every module below
│   └── modules/                   # one file per program (git.nix, zsh.nix, ...)
└── dotfiles/                      # raw config files for unmanaged programs
    └── btop/
```

Most programs are configured one of two ways:

- **Home-manager options** (e.g. `programs.git`) declared directly in a
  `home/modules/<name>.nix`.
- **Raw configs** without full home-manager option coverage live under
  `dotfiles/`, and the matching `home/modules/<name>.nix` symlinks it into
  place with `mkOutOfStoreSymlink` so edits show up without a rebuild.

## Inputs

The only inputs are nixpkgs and home-manager.

## Building

```sh
# dry-run — builds the system without switching, no sudo needed
nixos-rebuild build --flake .

# apply (zsh alias for sudo nixos-rebuild switch --flake ~/nix-config#nixos-pc)
nixos-rebuild-switch

# update flake inputs and apply (zsh alias, uses nh)
nixos-upgrade
```

## License

[MIT](LICENSE)
