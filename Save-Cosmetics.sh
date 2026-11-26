#!/bin/bash

# =================================================================
# LIGHTNING-OS SAVE-COSMETICS V3.7.0 - FULL BACKUP MODE
# =================================================================

echo "========================================="
echo " ZAPISYWANIE KONFIGURACJI WYGLĄDU"
echo "========================================="

BASE_DIR="$PWD/cosmetic/dotfiles"
mkdir -p "$BASE_DIR/config"
mkdir -p "$BASE_DIR/local_share"

echo "1/2 Zgrywanie konfiguracji ustawień (~/.config)..."
configs=(
    "autostart"
    "alacritty"
    "btop"
    "btop-launcher.sh"
    "fastfetch"
    "fish"
    "kdeglobals"
    "kwinrc"
    "gtk-3.0"
    "gtk-4.0"
    "ksplashrc"
    "kscreenlockerrc"
    "kcminputrc"
    "plasmarc"
    "plasma-org.kde.plasma.desktop-appletsrc"
    "plasmashellrc"
    "kwinrulesrc"
)

for item in "${configs[@]}"; do
    if [ -e "$HOME/.config/$item" ]; then
        cp -rf "$HOME/.config/$item" "$BASE_DIR/config/"
        echo "  [ OK ] Konfiguracja: $item"
    fi
done

echo "2/2 Zgrywanie plików motywów i tapet (~/.local/share)..."
shares=(
    "icons"
    "fonts"
    "aurorae"
    "color-schemes"
    "kwin"
    "plasma"
    "wallpapers"
)

for item in "${shares[@]}"; do
    if [ -d "$HOME/.local/share/$item" ]; then
        cp -rf "$HOME/.local/share/$item" "$BASE_DIR/local_share/"
        echo "  [ OK ] Zasoby: $item"
    fi
done

echo "========================================="
echo " ZAPIS ZAKOŃCZONY! Pliki zapisano w:"
echo " $BASE_DIR"
echo "========================================="
