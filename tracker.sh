#!/data/data/com.termux/files/usr/bin/bash
# ╔══════════════════════════════════════╗
# ║        TERMUX TRACKER v1.0           ║
# ║     [ github.com/youruser/repo ]     ║
# ╚══════════════════════════════════════╝

RED='\033[0;31m'
GREEN='\033[0;32m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
BOLD='\033[1m'
NC='\033[0m'

banner() {
  clear
  echo -e "${RED}"
  echo "  ████████╗██████╗  █████╗  ██████╗██╗  ██╗███████╗██████╗ "
  echo "     ██╔══╝██╔══██╗██╔══██╗██╔════╝██║ ██╔╝██╔════╝██╔══██╗"
  echo "     ██║   ██████╔╝███████║██║     █████╔╝ █████╗  ██████╔╝"
  echo "     ██║   ██╔══██╗██╔══██║██║     ██╔═██╗ ██╔══╝  ██╔══██╗"
  echo "     ██║   ██║  ██║██║  ██║╚██████╗██║  ██╗███████╗██║  ██║"
  echo "     ╚═╝   ╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝"
  echo -e "${CYAN}              [ TERMUX LOCATION TRACKER ]${NC}"
  echo -e "${YELLOW}  -----------------------------------------------${NC}"
}

get_location() {
  echo -e "${CYAN}[*] Fetching GPS location...${NC}"
  LOC=$(termux-location -p gps -r once 2>/dev/null)
  LAT=$(echo "$LOC" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d['latitude'])" 2>/dev/null)
  LON=$(echo "$LOC" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d['longitude'])" 2>/dev/null)
  if [ -z "$LAT" ]; then
    echo -e "${YELLOW}[!] GPS unavailable, trying network...${NC}"
    LOC=$(termux-location -p network -r once 2>/dev/null)
    LAT=$(echo "$LOC" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d['latitude'])" 2>/dev/null)
    LON=$(echo "$LOC" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d['longitude'])" 2>/dev/null)
  fi
  MAPS="https://maps.google.com/?q=${LAT},${LON}"
  echo -e "${GREEN}[+] Location: ${LAT}, ${LON}${NC}"
}

get_battery() {
  echo -e "${CYAN}[*] Reading battery...${NC}"
  BAT=$(termux-battery-status 2>/dev/null)
  BAT_LEVEL=$(echo "$BAT" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d['percentage'])" 2>/dev/null)
  BAT_STATUS=$(echo "$BAT" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d['status'])" 2>/dev/null)
  echo -e "${GREEN}[+] Battery: ${BAT_LEVEL}% (${BAT_STATUS})${NC}"
}

get_time() {
  CURRENT_TIME=$(date "+%Y-%m-%d %H:%M:%S")
  TIMEZONE=$(date +%Z)
  echo -e "${GREEN}[+] Time: ${CURRENT_TIME} ${TIMEZONE}${NC}"
}

send_sms() {
  local TARGET="$1"
  MSG="[TRACKER REPORT]
Time   : ${CURRENT_TIME} ${TIMEZONE}
Battery: ${BAT_LEVEL}% (${BAT_STATUS})
Coords : ${LAT}, ${LON}
Maps   : ${MAPS}"

  echo -e "${CYAN}[*] Sending SMS to ${TARGET}...${NC}"
  termux-sms-send -n "$TARGET" "$MSG"
  if [ $? -eq 0 ]; then
    echo -e "${GREEN}[+] SMS sent successfully!${NC}"
  else
    echo -e "${RED}[-] SMS failed. Check permissions.${NC}"
  fi
}

# ── MAIN ──────────────────────────────────────────
banner

# Check termux-api
if ! command -v termux-location &>/dev/null; then
  echo -e "${RED}[-] termux-api not found. Run: pkg install termux-api${NC}"
  exit 1
fi

echo -e "${YELLOW}[?] Enter your phone number (e.g. +1234567890):${NC}"
read -r PHONE

[ -z "$PHONE" ] && echo -e "${RED}[-] No number entered. Exiting.${NC}" && exit 1

get_location
get_battery
get_time

echo ""
echo -e "${YELLOW}══════════════ REPORT ══════════════${NC}"
echo -e "  ${BOLD}Time   :${NC} ${CURRENT_TIME} ${TIMEZONE}"
echo -e "  ${BOLD}Battery:${NC} ${BAT_LEVEL}% (${BAT_STATUS})"
echo -e "  ${BOLD}Coords :${NC} ${LAT}, ${LON}"
echo -e "  ${BOLD}Maps   :${NC} ${MAPS}"
echo -e "${YELLOW}════════════════════════════════════${NC}"
echo ""

send_sms "$PHONE"

echo -e "\n${CYAN}[*] Done. Stay in the shadows.${NC}\n"
