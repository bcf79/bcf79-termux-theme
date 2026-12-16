#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

GREEN='\033[1;92m'; CYAN='\033[1;96m'; RESET='\033[0m'
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INSTALL_DIR="$HOME/.bcf79"

echo -e "${CYAN}Installing Bangladesh Cyber Force 79 theme...${RESET}"
pkg update -y
pkg install -y bash coreutils

mkdir -p "$INSTALL_DIR" "$HOME/.termux"
cp "$PROJECT_DIR/bcf79.sh" "$INSTALL_DIR/"
cp "$PROJECT_DIR/colors.properties" "$HOME/.termux/colors.properties"

if ! grep -q 'BCF79_THEME_START' "$HOME/.bashrc" 2>/dev/null; then
cat >> "$HOME/.bashrc" <<'EOF'

# BCF79_THEME_START
alias bcf79='bash "$HOME/.bcf79/bcf79.sh"'
# BCF79_THEME_END
EOF
fi

echo -e "${GREEN}Installed successfully.${RESET}"
echo "Restart Termux, then run: bcf79"
echo "To apply terminal colors immediately, restart the Termux session."
