#!/usr/bin/env bash
set -euo pipefail
mkdir -p "${HOME}/.local/bin" "${HOME}/.local/share/applications"
install -m 755 shoji-settings "${HOME}/.local/bin/shoji-settings"
install -m 755 shoji-app-install "${HOME}/.local/bin/shoji-app-install"
sed "s|^Exec=shoji-settings|Exec=${HOME}/.local/bin/shoji-settings|" desktop/shoji-settings.desktop > "${HOME}/.local/share/applications/shoji-settings.desktop"
sed "s|^Exec=shoji-app-install|Exec=${HOME}/.local/bin/shoji-app-install|" desktop/shoji-app-install.desktop > "${HOME}/.local/share/applications/shoji-app-install.desktop"
update-desktop-database "${HOME}/.local/share/applications" 2>/dev/null || true
echo "Installed shoji-settings and shoji-app-install to ${HOME}/.local/bin"
