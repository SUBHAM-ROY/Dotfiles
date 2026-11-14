# NixOS Setup Guide

## 1. Install NixOS

Install NixOS normally. The installer generates a machine-specific
`/etc/nixos/hardware-configuration.nix` and a stock `/etc/nixos/configuration.nix`
(the repo's flake replaces the latter; only the hardware file is reused — see step 3).

## 2. Clone dotfiles locally

git isn't in the base system yet, so grab it with a throwaway shell:

```bash
nix-shell -p git --run "git clone https://github.com/SUBHAM-ROY/Dotfiles ~/dotfiles"
```

## 3. Use this machine's hardware config

The repo's `hardware-configuration.nix` is specific to my machine. Replace it with the one
the installer generated for this box:

```bash
cp /etc/nixos/hardware-configuration.nix ~/dotfiles/nix/os/hardware-configuration.nix
```

The installer's file has no compression configured — re-add `compress=zstd`
to the `options` of the three btrfs mounts (`/`, `/home`, `/nix`), matching
what was in the repo version.

## 4. First rebuild (from the local clone)

```bash
# Flakes aren't enabled yet, so pass the experimental features for this first rebuild.
# This also activates Home Manager (users.sroy) — no standalone HM run needed.
sudo NIX_CONFIG="experimental-features = nix-command flakes" \
  nixos-rebuild switch --flake ~/dotfiles/nix#roynix
```

Flakes are now enabled, so from here on use `nh`:

```bash
nh os switch
```

## 5. Install external KDE plugins

Everything from `kde.nix` packages (`candy-icons`, `kdePackages.krohnkite`, `kara`, `nordic`,
`plasma-panel-colorizer`) is already handled by Nix. The **Nordic** theme provides the color
scheme `NordicDarker`, cursor theme `Nordic-cursors` and aurorae window decoration `Nordic`
used by `kde.nix`.

The only manual install left, from the KDE Store:

- **Modern Clock** desktop widget (`com.github.prayag2.modernclock`)

## 6. Apply plasma-manager config once

In `nix/home-manager/kde/kde.nix`:

```nix
programs.plasma = {
  enable = true;   # flip from false to true
  overrideConfig = true;
  ...
};
```

```bash
nh os switch
```

After it applies, flip back to `enable = false` so subsequent rebuilds don't reset manual KDE tweaks:

```bash
# Optional: reload plasma shell without logout
reload-plasma
```

## 7. Colorizer

Nord preset and global overrides are applied by home-manager.

Open Panel Colorizer settings → Global Overrides → Import → Apply.

## Now enjoy your pretty NixOS! ❄️🎉
