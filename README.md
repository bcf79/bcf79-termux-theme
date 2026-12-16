# Bangladesh Cyber Force 79 | Termux Ghost Theme

A neon green, cyan and red cosmetic theme for Termux. Includes a custom terminal palette, animated ASCII ghost, interactive menu and basic Android system information.

![Bangladesh Cyber Force 79 banner](assets/bcf79-banner.png)

## Features

- BCF79 ASCII startup banner
- Animated ghost screen
- Neon Termux color palette
- Device, Android, kernel and storage information
- Simple interactive menu
- `bcf79` launcher command
- Uninstaller

## Requirements

- Android with [Termux](https://termux.dev/) installed
- Internet connection for initial package updates

Install Termux from a trusted source such as F-Droid or the official Termux GitHub releases. Avoid outdated Play Store builds.

## Install

```bash
pkg update -y && pkg upgrade -y
pkg install -y git
git clone https://github.com/YOUR-USERNAME/bcf79-termux-theme.git
cd bcf79-termux-theme
chmod +x setup.sh bcf79.sh uninstall.sh
bash setup.sh
```

Close and reopen the Termux session, then run:

```bash
bcf79
```

Replace `YOUR-USERNAME` and the repository name in the clone command with your actual GitHub details.

## Update

```bash
cd bcf79-termux-theme
git pull
bash setup.sh
```

## Uninstall

From the cloned repository directory:

```bash
bash uninstall.sh
```

The uninstaller removes the installed BCF79 script and its alias. It does not delete the cloned repository. To restore the default Termux palette, remove `~/.termux/colors.properties` and restart Termux.

## Project structure

```text
bcf79-termux-theme/
├── assets/
│   └── bcf79-banner.png
├── .github/
│   └── ISSUE_TEMPLATE/
│       └── bug_report.md
├── bcf79.sh
├── colors.properties
├── setup.sh
├── uninstall.sh
├── CHANGELOG.md
├── CODE_OF_CONDUCT.md
├── CONTRIBUTING.md
├── LICENSE
├── README.md
└── SECURITY.md
```

## Safety

This repository is a visual theme and basic local device-information menu only. It does not include DDoS, website defacement, password attacks, unauthorized scanning, account access, or security bypass features. Use it only on devices you own or are authorized to manage.

## License

MIT. See [LICENSE](LICENSE).
