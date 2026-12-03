#!/bin/bash
if ! prompt_default_no "Install Tailscale?"; then
    return
fi

curl --fail --silent --show-error --location https://tailscale.com/install.sh | sh
sudo systemctl enable --now tailscaled
sudo tailscale set --operator="$USER"

if prompt_default_yes "Start the Tailscale tray application?"; then
    tailscale configure systray --enable-startup=freedesktop
    info "Relog or run 'tailscale systray'"
fi

info "Tailscale is installed and logged out."
