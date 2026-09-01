# Input Method (v2.0.0)

A lightweight input method switcher widget and quick-access panel for [Noctalia Shell](https://noctalia.dev) built with Luau and Declarative UI.

---

## Overview

`Input-Method` allows you to select, monitor, and switch active Fcitx5 input methods directly from Noctalia Shell without opening external GUI tools or memorizing shortcut combinations.

---

## Features

* **Bar Widget**: Displays the language icon and hovering tooltip with the active input method.
* **Pop-up Panel**: 2-column button grid matching your available input methods.
* **Focus Retention**: Uses `keyboard_focus = "none"` so switching input methods doesn't steal focus from your active text input window.
* **Automatic Discovery**: Discovers configured input methods from your Fcitx5 profile (`~/.config/fcitx5/profile`) with fallback to standard defaults.

---

## Entries

| Entry ID | Kind | Description |
| :--- | :--- | :--- |
| `inputmethod` | Bar Widget | Bar button showing current input method and toggle action |
| `panel` | Panel | Quick-switch popup panel (`noctalia msg panel-toggle vinayakgupta29/inputmethod:panel`) |
| `service` | Headless Service | Background monitor for Fcitx5 input method status |

---

## Configuration

Add the widget to your Noctalia bar configuration:

```toml
[widget.inputmethod]
type = "vinayakgupta29/inputmethod:inputmethod"
```

Or open the panel via IPC command:

```bash
noctalia msg panel-toggle vinayakgupta29/inputmethod:panel
```

### Settings

* **Poll Interval (`poll_interval_ms`)**: Interval in milliseconds to check active Fcitx5 input method (default: `1000`).

---

## Screenshots

### Bar Widget in Action
![Input Method Bar Widget](../screenshots/2026-06-12-062212_hyprshot.png)

### Switching Input Methods via Panel
![Switching Input Methods](../screenshots/2026-06-12-062226_hyprshot.png)

---

## Requirements

* **Fcitx5** (`fcitx5-remote`)
* **Noctalia Shell v5+**

---

## License

GPL-3.0-only
