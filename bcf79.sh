#!/data/data/com.termux/files/usr/bin/bash
set -u

G='\033[1;92m'; C='\033[1;96m'; R='\033[1;91m'
Y='\033[1;93m'; W='\033[1;97m'; DIM='\033[2m'; X='\033[0m'

pause(){ read -rp "Press Enter to continue..." _; }

banner(){
  clear
  echo -e "${G}"
  cat <<'EOF'
 ____   ____ _____ _____ ___
| __ ) / ___|  ___|  ___/ _ \
|  _ \| |   | |_  | |_ | | | |
| |_) | |___|  _| |  _|| |_| |
|____/ \____|_|   |_|   \___/
EOF
  echo -e "${C}       BANGLADESH CYBER FORCE 79${X}"
  echo -e "${Y}          GHOST TERMINAL V1.0${X}"
  echo -e "${DIM}     Cosmetic Termux theme and utilities${X}\n"
}

ghost(){
  local frames=(" .-========-. " "/  .----.  \\" "|  ( 👻 )  |" "\\  '----'  /" " '-========-' ")
  for _ in 1 2 3; do
    for f in "${frames[@]}"; do
      printf '\033[H\033[2J'
      echo -e "${G}\n       $f\n${C}  BANGLADESH CYBER FORCE 79${X}"
      sleep 0.16
    done
  done
  pause
}

system_info(){
  banner
  echo -e "${C}Device:${X} $(getprop ro.product.model 2>/dev/null || echo Android)"
  echo -e "${C}Android:${X} $(getprop ro.build.version.release 2>/dev/null || echo Unknown)"
  echo -e "${C}Architecture:${X} $(uname -m)"
  echo -e "${C}Kernel:${X} $(uname -r)"
  echo -e "${C}Storage:${X}"
  df -h "$HOME" 2>/dev/null | tail -n 1 || true
  echo
  pause
}

while true; do
  banner
  echo -e " ${G}[1]${W} Start ghost animation"
  echo -e " ${G}[2]${W} Device / system information"
  echo -e " ${G}[3]${W} Color preview"
  echo -e " ${G}[4]${W} About this project"
  echo -e " ${G}[5]${W} Exit${X}\n"
  read -rp "$(echo -e "${C}BCF79@termux ${G}➜ ${X}")" choice
  case "$choice" in
    1) ghost ;;
    2) system_info ;;
    3) banner; echo -e "${R}RED  ${G}GREEN  ${C}CYAN  ${Y}YELLOW  ${W}WHITE${X}"; echo; pause ;;
    4) banner; echo "Bangladesh Cyber Force 79 is a visual Termux theme."; echo "It does not perform attacks, scans, account access, or security bypasses."; echo; pause ;;
    5) clear; exit 0 ;;
    *) echo -e "${R}Invalid choice.${X}"; sleep 1 ;;
  esac
done
