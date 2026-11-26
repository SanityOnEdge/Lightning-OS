# Lightning-OS

(Autor: Maciej Bronisz)

A Linux performance optimization and desktop automation suite built for **CachyOS (Arch Linux)** and **KDE Plasma**. Combines hardware-tuned system scripts, an automated Wine/Proton gaming wrapper, and repeatable dotfile synchronization for fast workstation setup.

Originally tuned for an **Intel CPU + AMD Radeon RX 7600** setup, with modular configuration files that can be adapted to other hardware.

> **Tip:** Add a screenshot of your KDE Plasma desktop (with Fastfetch / Alacritty / btop) here.

## Key Features

* **Dynamic Performance Management:** Switches CPU governors (`performance` / `powersave`), tunes kernel memory parameters (`vm.swappiness`, `vm.max_map_count`), and integrates with `gamemode` and `ananicy-cpp`.
* **Custom Gaming Wrapper (`lightning-run`):** Drop-in launch wrapper for Steam (`lightning-run %command%`) and standalone Wine titles. Configures DXVK/Proton environment variables on the fly and manages GameMode and MangoHUD overlays.
* **Desktop Integration for Windows Apps:** Adds KDE context-menu actions to launch `.exe` installers via Wine (including silent install support for GOG/InnoSetup packages).
* **Automated Provisioning:** Installs required packages, configures `/opt/lightning-os` directory structure, sets up user permissions, and prepares storage mounts in `/etc/fstab`.
* **Zero-Touch Dotfile Backup & Restore:** Synchronizes KDE Plasma settings, themes, fonts, icons, wallpapers, and terminal configs (`Alacritty`, `fish`, `btop`, `fastfetch`).

## Optional: Lossless Scaling (LSFG) Integration

The `lightning-run` wrapper supports frame generation via Lossless Scaling. Due to licensing restrictions, proprietary `.dll` files are not distributed in this repository.

To enable LSFG support, place your licensed `Lossless.dll` and `DDraw.dll` files in the repository root **before** running `Setup-Lightning.sh`. The installer copies them to `/opt/lightning-os/` and links them automatically into Wine/Proton prefixes.

## Repository Structure

* `Setup-Lightning.sh` – Main provisioning script (packages, Wine prefix, wrappers, environment variables).
* `Lightning-Core.sh` – Power-profile and kernel memory controller (`start` / `stop`).
* `Save-Cosmetics.sh` / `Apply-Cosmetics.sh` – Backup and restoration scripts for KDE Plasma dotfiles and assets.
* `MangoHUD.conf` / `DXVk.conf` – Custom monitoring and graphics translation presets.
* `User.reg` – Preconfigured Wine registry overrides.

## Quick Start

Run the installer as a **regular user** (do not invoke with `sudo` — the script prompts for elevated privileges only where required, preserving user-scope KDE/D-Bus sessions and file ownership):

```bash
git clone https://github.com/SanityOnEdge/<repo-name>.git
cd <repo-name>
chmod +x *.sh
./Setup-Lightning.sh
```

To use the gaming wrapper in Steam, set a game's Launch Options to:
```text
lightning-run %command%
```

## Tech Stack

Bash, Linux (Arch / CachyOS), Systemd, KDE Plasma, Wine / Proton, DXVK, GameMode, MangoHUD.
