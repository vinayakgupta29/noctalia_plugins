# Input-Method

A lightweight input method switcher widget for Noctalia Shell built with Qt/QML and Quickshell.

## Overview

`Input-Method` was created to make switching between multiple input methods faster and more convenient for multilingual users.

While Fcitx already provides input method management, changing input methods often requires opening the Fcitx GUI or remembering keyboard shortcuts. For users who regularly switch between several languages and writing systems, this can interrupt workflow and reduce productivity.

This plugin integrates directly into Noctalia Shell as a widget, allowing quick input method switching from the shell itself.

The project was developed with Qt/QML and Quickshell, with assistance from Antigravity during development.

---

## Features

* Simple widget-based input method switching
* Integrated directly into Noctalia Shell
* Designed for multilingual typing workflows
* Eliminates the need to open the Fcitx GUI repeatedly
* Lightweight Qt/QML implementation

---

## Requirements

### Operating System

* Arch Linux

### Dependencies

* Fcitx
* Noctalia Shell
* Quickshell

---

## Installation

Clone the repository:

```bash
git clone https://github.com/vinayakgupta29/noctalia_plugins
```

Move the `inputmethod` directory into your Noctalia plugins directory:

```bash
cd noctalia_plugins
mkdir -p ~/.config/noctalia/plugins
cp -r inputmethod ~/.config/noctalia/plugins/
```

The final directory structure should look like:

```text
~/.config/noctalia/plugins/
└── inputmethod/
```

Restart Noctalia Shell if required.

---

## Configuration

Currently the widget is designed to work with Fcitx and listens for the following hardcoded input methods:

```json
{
  "ims": [
    "keyboard-us",
    "m17n_hi_itrans",
    "m17n_sa_itrans",
    "mozc",
    "m17n_hi_vedmata",
    "m17n_hi_inscript2"
  ]
}
```

### Included Input Methods

| Input Method      | Description      |
| ----------------- | ---------------- |
| keyboard-us       | English (US)     |
| m17n_hi_itrans    | Hindi ITRANS     |
| m17n_sa_itrans    | Sanskrit ITRANS  |
| mozc              | Japanese Input   |
| m17n_hi_vedmata   | Hindi Vedmata    |
| m17n_hi_inscript2 | Hindi InScript 2 |

---

## Screenshots

### Widget in Action


![Input Method Widget](./screenshots/2026-06-12-062212_hyprshot.png)

### Switching Input Methods


![Switching Input Methods](./screenshots/2026-06-12-062226_hyprshot.png)


---

## Why This Exists

As someone who frequently types in multiple languages, constantly opening the Fcitx configuration window became inconvenient. Keyboard shortcuts worked, but they were not ideal when juggling several input methods.

This widget provides a more discoverable and convenient interface directly inside Noctalia Shell, making language switching much smoother during day-to-day use.

---

## Limitations

Current limitations include:

* Supports only Fcitx-based input methods
* Input method list is hardcoded
* New input methods must be manually added to the source code
* No automatic discovery of installed input methods

---

## Roadmap

Planned improvements:

* [ ] Dynamic detection of installed input methods
* [ ] Remove hardcoded input method list
* [ ] Support additional input method frameworks beyond Fcitx
* [ ] Improved configuration options
* [ ] Better customization and theming support

---

## Technology Stack

* Qt/QML
* Quickshell
* Fcitx
* Noctalia Shell

---

## Contributing

Contributions, bug reports, and feature suggestions are welcome.

If you have ideas for supporting additional input frameworks or improving the widget's usability, feel free to open an issue or submit a pull request.

---

## License
    
    GPLv3

---

## Acknowledgements

* Noctalia Shell
* Quickshell
* Fcitx
* Antigravity for development assistance

