# Auto-start Hyprland on the first TTY after login.
# Hyprland 0.53+ refuses to run unless launched through its start-hyprland wrapper.
if [ -z "${WAYLAND_DISPLAY:-}" ] && [ "${XDG_VTNR:-}" = "1" ]; then
  if command -v start-hyprland >/dev/null 2>&1; then
    exec start-hyprland
  elif command -v Hyprland >/dev/null 2>&1; then
    exec Hyprland
  fi
fi
