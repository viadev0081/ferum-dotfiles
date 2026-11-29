#!/usr/bin/bash

function install-deps {
    echo "██       ██  ██     ████     ███████    █████████  ██       ██"
    echo "██       ██  ██    ██  ██    ██     ██  ██      █  ██       ██ "
    echo "██       ██  ██   ██    ██   ██     ██  ██      █  ██       ██ "
    echo " ██     ██   ██  ██      ██  ██     ██  █████████   ██     ██  "
    echo "  ██   ██    ██  ██████████  ██     ██  ██           ██   ██   "
    echo "   ██ ██     ██  ██      ██  ██     ██  ██            ██ ██    "
    echo "    ███      ██  ██      ██  ███████    █████████      ███     "
    echo " "
    echo "███████    █████████ ██████████ ████████ ██ ██      █████████ ███████ "
    echo "██     ██  ██     ██     ██     ██       ██ ██      ██      █ ██      "
    echo "██     ██  ██     ██     ██     ██       ██ ██      ██      █ ██      "
    echo "██     ██  ██     ██     ██     ████████ ██ ██      █████████ ███████ "
    echo "██     ██  ██     ██     ██     ██       ██ ██      ██             ██ "
    echo "██     ██  ██     ██     ██     ██       ██ ██      ██             ██ "
    echo "███████    █████████     ██     ██       ██ ███████ █████████ ███████ "

    echo "change your distro group: "
    echo "1.arch  2.void"
    read group

    if [ "$group" == "1" ]; then
        echo "Started installing depends for Arch Linux."
        echo "installing pacman packages"

        echo ""

        echo "installing utilities for download files from internet."
        sudo pacman -S curl wget

        echo "installing fonts"
        sudo pacman -S ttf-jetbrains-mono-nerd ttf-adwaitamono-nerd

        echo "installing utilities for screenshots"
        sudo pacman -S grim slurp

        echo "installing panels, launchers, screen lockers, notification centers"
        sudo pacman -S waybar wofi swaylock swaync hyprlock hyprpaper hyprpicker

        echo "installing shells"
        sudo pacman -S fish zsh nushell

        echo "installing plugin managers for fish and vim"
        curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish \
            | source && fisher install jorgebucaran/fisher

        curl -fLo ~/.vim/autoload/plug.vim --create-dirs \
            https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim

        echo "installing base utilities"
        sudo pacman -S base-devel git bat tree eza exa lazygit yazi mc starship zoxide btop htop cmatrix cava wl-clipboard
        sudo pacman -S neovim vim helix micro

        echo "installing window managers and noctalia shell"
        sudo pacman -S mangowm niri hyprland noctalia

        echo "installing terminals"
        sudo pacman -S kitty alacritty ghostty foot

        echo "installing utilities for sound bluetooth and wifi"
        sudo pacman -S nm-applet blueman pipewire pipewire-pulse pipewire-alsa wireplumber

        echo "installing yay util for AUR"
        git clone https://aur.archlinux.org/yay-bin.git
        cd yay-bin
        makepkg -si

        echo "installing swayfx, cbonsai-focus, wleave and wlogout"
        yay -S swayfx
        yay -S cbonsai-focus-git
        yay -S wlogout
        yay -S wleave

        echo "installing starship theme for zsh and fish"
        starship init fish
        starship init zsh
    elif [ "$group" == "2" ]; then
        echo "пока что установка зависимостей для Void Linux не поддерживается"
    else
        echo "unknown distro group"
    fi
}

install-deps
