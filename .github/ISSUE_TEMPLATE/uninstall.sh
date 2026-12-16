#!/data/data/com.termux/files/usr/bin/bash
set -e
rm -rf "$HOME/.bcf79"
if [ -f "$HOME/.bashrc" ]; then
  sed -i '/# BCF79_THEME_START/,/# BCF79_THEME_END/d' "$HOME/.bashrc"
fi
echo "BCF79 command and installed script removed."
echo "If you want to restore default colors, remove or edit ~/.termux/colors.properties."
