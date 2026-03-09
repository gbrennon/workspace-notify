#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="${HOME}/.local/bin"
SYSTEMD_USER_DIR="${HOME}/.config/systemd/user"

install_script() {
  local src="$1"
  local dest="${BIN_DIR}/$(basename "$src")"
  cp "$src" "$dest"
  chmod +x "$dest"
  echo "  Installed: $dest"
}

install_service() {
  local service_name="$1"
  local exec_path="$2"
  local description="$3"
  local service_file="${SYSTEMD_USER_DIR}/${service_name}.service"

  cat > "$service_file" <<EOF
[Unit]
Description=${description}
After=graphical-session.target
PartOf=graphical-session.target

[Service]
Type=simple
ExecStart=${exec_path}
Restart=on-failure
RestartSec=5

[Install]
WantedBy=graphical-session.target
EOF

  echo "  Created service: $service_file"
}

echo "==> Creating directories..."
mkdir -p "$BIN_DIR" "$SYSTEMD_USER_DIR"

echo "==> Installing scripts..."
install_script "${SCRIPT_DIR}/workspace-notify.sh"
install_script "${SCRIPT_DIR}/agnostic-notifier.sh"

echo "==> Creating systemd user services..."
install_service \
  "workspace-notify" \
  "${BIN_DIR}/workspace-notify.sh" \
  "i3 urgent workspace notifier"

install_service \
  "agnostic-notifier" \
  "${BIN_DIR}/agnostic-notifier.sh" \
  "X11 window attention notifier"

echo "==> Reloading systemd user daemon..."
systemctl --user daemon-reload

echo ""
echo "Installation complete. To enable a service, run:"
echo "  systemctl --user enable --now workspace-notify"
echo "  systemctl --user enable --now agnostic-notifier"
echo ""
echo "Note: workspace-notify requires i3. agnostic-notifier works with any X11 WM."
