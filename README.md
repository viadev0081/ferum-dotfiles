# ferum-dotfiles

### Мои конфиги для всяких оконников и программ которые конфигурировал. 
### Или же склад конфигов для всего в мире что можно сконфигурировать в текстовых конфигах.

------------------------------------

### Здесь собраны конфиги для: NixOS и Nix home-manager.
### Для waybar, wofi, swaync, swaylock, hyprpaper, hyprlock, sway/swayfx, niri, hyprland, mangowm, yazi, bat, btop, fastfetch, neofetch, cava, fish, foot, fuzzel, helix, i3status, micro, noctalia shell, nushell, wlogout.
### Также есть сетапы для NeoVim, Vim, bash и zsh.

-------------------------------------

> [!WARNING]
> ### Используйте сетапы NixOS раздельно от основных конфигов. 
> ### Папки я наметил, config/ для основных и nix-setup/ для НиксОС.
> ### И желательно удалить папки в .config/ с вашими конфигами или отнести их в отдельные backup папки.

-------------------------------------

## Установка зависимостей.
### Запустите скрипт scripts/install-deps.sh
```
cd ~/ferum-dotfiles
chmod +x scripts/install-deps.sh
./scripts/install-deps.sh
```
### Пока что есть установка зависимостей только для Arch Linux и Arch-based дистрибутивов.
