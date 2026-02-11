# Tray Icons: Pinned

A GNOME Shell extension that brings back tray icons to the top panel with improved stability.

![Screenshot](screenshot.png)

## About

This is a fork of [Tray Icons: Reloaded](https://github.com/MartinPL/Tray-Icons-Reloaded) with fixes for icon displacement issues.

### Features

- **Fixed icon displacement** after VPN connection/disconnection
- **Fixed icon displacement** after screen lock/unlock
- **Pin icons to top** - keep specific icons always visible in the panel
- **Improved layout stability** by monitoring panel right box changes
- **Force redraw** mechanism to ensure icons stay in place

## Installation

### From GNOME Extensions

1. Visit [extensions.gnome.org](https://extensions.gnome.org/) (when published)
2. Search for "Tray Icons: Pinned"
3. Click Install

### Manual Installation

```bash
# Clone the repository
git clone https://github.com/elgranr/tray-icons-pinned.git

# Build and install
cd tray-icons-pinned
./build.sh install
```

### From ZIP

```bash
cd tray-icons-pinned
./build.sh
# Upload the generated .zip file to extensions.gnome.org
```

## Configuration

Open GNOME Extensions app or run:

```bash
gnome-extensions prefs tray-icons-pinned@elgranr.github.io
```

## Supported GNOME Versions

- GNOME 42

## License

GPL-3.0 - See [LICENSE](LICENSE) for details.

## Credits

- Original extension: [Tray Icons: Reloaded](https://github.com/MartinPL/Tray-Icons-Reloaded) by MartinPL
