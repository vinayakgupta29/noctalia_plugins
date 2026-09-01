# Input-Method (Noctalia v5+)

A lightweight input method switcher widget and panel for [Noctalia Shell](https://noctalia.dev) built with Luau and Declarative UI.

> [!NOTE]
> Looking for the legacy Noctalia v4 (Quickshell/QML) plugin? Switch to the [`noctalia-v4`](https://github.com/vinayakgupta29/noctalia_plugins/tree/noctalia-v4) branch or check the [`v4-legacy`](https://github.com/vinayakgupta29/noctalia_plugins/releases/tag/v4-legacy) tag.

---

## Overview

`Input-Method` was created to make switching between multiple input methods faster and more convenient for multilingual users directly from Noctalia Shell.

While Fcitx provides input method management, switching often requires remembering multiple shortcut keys or opening GUI config tools. This plugin embeds seamlessly into Noctalia Shell as a bar widget and a quick-access panel with 2-column input method selection.

---

## Features

* **Bar Widget**: Displays language icon and tooltip with the currently active input method.
* **Declarative UI Panel**: 2-column grid to quickly select and switch input methods.
* **Focus Retention**: Uses `keyboard_focus = "none"` so selecting an input method does not steal focus from your active typing window.
* **Automatic Discovery**: Discovers configured input methods from your Fcitx5 profile (`~/.config/fcitx5/profile`) with fallback to standard defaults.
* **Lightweight**: Built on Noctalia v5+'s native Luau runtime and declarative UI framework.

---

## Requirements

* **OS**: Linux (Arch Linux or any Wayland compositor running Noctalia)
* **Shell**: [Noctalia Shell v5+](https://docs.noctalia.dev)
* **Input Method Engine**: [Fcitx5](https://fcitx-im.org/) (`fcitx5-remote`)

---

## Installation

### Option 1: Import via Noctalia Plugin Catalogue (Recommended)

Add this repository URL in Noctalia Settings → Plugins (or add to your sources):

```text
https://github.com/vinayakgupta29/noctalia_plugins
```

Noctalia will automatically discover the plugin from `catalog.toml` / `catalogue.toml` and allow one-click installation and updates.

### Option 2: Manual Installation

Clone this repository and copy the `inputmethod` folder into your local Noctalia plugins directory:

```bash
git clone https://github.com/vinayakgupta29/noctalia_plugins
mkdir -p ~/.local/share/noctalia/plugins
cp -r noctalia_plugins/inputmethod ~/.local/share/noctalia/plugins/
```

The resulting directory structure:

```text
~/.local/share/noctalia/plugins/
└── inputmethod/
    ├── plugin.toml
    ├── service.luau
    ├── widget.luau
    ├── panel.luau
    └── translations/
        └── en.json
```

---

## Configuration

Enable the widget in your Noctalia bar configuration:

```toml
[widget.inputmethod]
type = "vinayakgupta29/inputmethod:inputmethod"
```

Or add `"vinayakgupta29/inputmethod:inputmethod"` to your bar's widget list in the Noctalia settings GUI.

### Settings

* **Poll Interval (`poll_interval_ms`)**: Frequency to check the active input method (default: `1000` ms). Configurable in Noctalia Settings → Plugins.

---

## Screenshots

### Widget in Action
![Input Method Widget](./screenshots/2026-06-12-062212_hyprshot.png)

### Switching Input Methods
![Switching Input Methods](./screenshots/2026-06-12-062226_hyprshot.png)

---

## Technology Stack

* **Runtime**: Luau (Noctalia v5+)
* **UI**: Noctalia Declarative UI (`ui.*`, `barWidget.*`, `panel.*`)
* **Backend**: Fcitx5 (`fcitx5-remote`)

---

## License

GPL-3.0-only
