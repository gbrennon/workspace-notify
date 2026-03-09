# workspace-notifier

A lightweight daemon that sends desktop notifications when an i3 workspace becomes urgent.

## How it works

`workspace-notify.sh` subscribes to i3's IPC workspace events. When a workspace transitions to the `urgent` state, it fires a `notify-send` notification so you never miss activity in a background workspace.

## Requirements

- [i3](https://i3wm.org/)
- [jq](https://jqlang.org/)
- `libnotify` (`notify-send`)

## Installation

```bash
./install.sh
systemctl --user enable --now workspace-notify
```

`install.sh` copies the script to `~/.local/bin/` and registers a systemd user service that starts automatically with your graphical session.

## Uninstall

```bash
systemctl --user disable --now workspace-notify
rm ~/.local/bin/workspace-notify.sh
rm ~/.config/systemd/user/workspace-notify.service
systemctl --user daemon-reload
```
