-- ==============================================================================
-- Execs (Autostart)
-- En hyprlang era exec-once = ...; en Lua se usa el evento hyprland.start
-- ==============================================================================

hl.on("hyprland.start", function()
    -- Demonios esenciales
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("waybar")
    hl.exec_cmd("eww daemon")
    hl.exec_cmd("swaync")
    hl.exec_cmd("udiskie") -- monta discos y unidades removibles
    hl.exec_cmd("hypridle")

    -- Portapapeles
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")

    -- Wallpaper daemon
    hl.exec_cmd("swaybg -m fill -i ~/Pictures/wallpapers/background.jpg")

    -- Cursor
    hl.exec_cmd("hyprctl setcursor Bibata-Modern-Ice 24")

    -- Apps gráficas como root (gparted vía pkexec) necesitan acceso al X server de XWayland.
    -- XWayland arranca en modo perezoso, por eso se reintenta hasta que esté disponible.
    hl.exec_cmd("sh -c 'for i in $(seq 30); do xhost +SI:localuser:root >/dev/null 2>&1 && break; sleep 2; done'")

    -- Tema GTK
    hl.exec_cmd('gsettings set org.gnome.desktop.interface gtk-theme "Catppuccin-Macchiato-Mauve"')
    hl.exec_cmd('gsettings set org.gnome.desktop.interface icon-theme "Papirus-Dark"')
    hl.exec_cmd('gsettings set org.gnome.desktop.interface font-name "JetBrains Mono 10"')
end)
