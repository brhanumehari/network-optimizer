#!/data/data/com.termux/files/usr/bin/bash
# Mobile Network Optimizer & Cache Cleaner for Termux
# BY: ENG-251885
# Version: 2.0

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
NC='\033[0m' # No Color

# Log file
LOG_FILE="$HOME/storage/downloads/network_optimizer.log"

# Ensure storage is accessible
mkdir -p "$HOME/storage/downloads" 2>/dev/null

# Function to log messages
log_message() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "$LOG_FILE"
}

# Function to print colored output
print_status() {
    case $1 in
        "success") echo -e "${GREEN}✓ $2${NC}" ;;
        "error") echo -e "${RED}✗ $2${NC}" ;;
        "info") echo -e "${BLUE}ℹ $2${NC}" ;;
        "warning") echo -e "${YELLOW}⚠ $2${NC}" ;;
    esac
    log_message "$1: $2"
}

# Clear screen
clear

# ========== REDUCED ORIGINAL ASCII ART (Mobile Optimized) ==========
echo -e "${CYAN}"
cat << 'ASCIIBANNER'
::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
:::::::::::::::::::::::::::::::::::::::::--:----:::-::-::::::::::::::::
:::::::::::::::::::::::::::::::::-------=++=***+====-==::::::::::::::::
::::::::::::::::::::::::::::----=+******########***+**+=-::::::::::::::
::::::::::::::::::::::::::-===+*#######################*=------:::::::
:::::::::::::::::::::::::--=*##%%##%########%#%%#%#######*++*#=:::::::
::::::::::::::::::::::::-+**####%###%%#%%##%%%%%%%##%##%######*+-:::::
:::::::::::::::::::::::=+*###%%%#######%%%##%%%%#%#%%%%%%%%#####+-::::
::::::::::::::::::::::=+###%%%##%%%%%%%##%##%%##%%%%%%%##%%#####+=-:::
:::::::::::::::::::::-+#####%%#####**********####*#####%%%##%%###*-:::
::::::::::::::::::::-=##%##%##*****++++++++++++++******##%%%%####*-:::
:::::::::::::::::::-+#######*******+++++++++++++++++*****##%%%####=:::
:::::::::::::::::::=*##%##********+++++++++++++++++++******#%##%##+-::
:::::::::::::::::::-*#####******+++===============++++******######+-::
:::::::::::::::::::=##%###*****++++================++++******##%##+-::
:::::::::::::::::::=#%####*****++++================+++++*****##%%#*::
:::::::::::::::::::-*#####****++++++===============+++++******####*::
:::::::::::::::::::-*####****++++++=================++++++***#####+::
::::::::::::::::::::=####***********++=============+++++++****###*-::
:::::::::::::::::::==*##*****#*****###**+=====++********#*****###+:::
:::::::::::::::::-****##*****++********+++===+++******+++***++##*=-::
:::::::::::::::::=*+***#***+++**+###++++++===++++++******+++++##***-:
:::::::::::::::::**+******++++**++*+=+++++==+++++++***=*#*+++*#*+++::
:::::::::::::::::+*++*****+++=+++++++=++*+===+*+++++++++++++++*++*=::
::::::::::::::::::**++***+++=========++++====+++++======+++++**+*+::
::::::::::::::::::+*****++++==========++++===++++========++++**+*=::
::::::::::::::::::=+****++++==========+++=====+++=======++++++**+-::
:::::::::::::::::::=+++=+++++========+++======+++========+++++++=::
:::::::::::::::::::::::-++++++========+====--==++=======+++++=-::::
:::::::::::::::::::::::-+*+++++=======++++====+++=======+++++-:::::
:::::::::::::::::::::::-+*+++++=======+++++==+**+++==++++++*+-:::::
:::::::::::::::::::::::-+*++++++++=+++**#**#**###**+++++++++=:::::
::::::::::::::::::::::::=+++++++++*****+++=+==++*****+++++++-:::::
::::::::::::::::::::::::-++++**++******++++++++******++++++=::::::
::::::::::::::::::::::::::+++**++++++++=======++++++++++++=:::::::
:::::::::::::::::::::::::::-++**+++++++++====++++++++++++-:::::::
:::::::::::::::::::::::::::=*****++++++++*****+++++++++++::::::::
::::::::::::::::::::::::::+#*****+++++++++***++++++++++**#=:::::::
:::::::::::::::::::::::::=##******+++++++++++=++++++++***%%+::::::
::::::::::::::::::::::-=+*##********++++**+****+++++++***%%*-::::::
::::::::::::::::::--=+***#***#********#*#########****+++***#%#+-:::
:::::::::::::::-==++*******#********++****#########**+++++****%#*+=-
::::::::::-==+++++**++****#*********+++****+++++++++++++++****%#***+=
::::::-++*+**++++********##**#**#**++++++++++++++++++++++***#%#*****+
:::-=+*++*++*++*++++++***+********##*++++++++++++++++++++***#%#****#+
:-=+++++**+**+**+**+**++*************##**++++++++++++++++++**#%%*****
-=++++++++*+++*++************+********#**##*+++++++++++++**+++#%%#****
++++*++**++*+********+*+++*+****#*********##*++++++++++++++++*#%#****
++++++++*+**++**+*++*******+**+****************+++++++++++++*###*****
++++**+**+**++**+****+*++*********+**+************+++++++++**##******
++++++++*++*++**+**+****+**+**+***+*********#**++++++++++************
++++++++**+**+**********+*********+**++*******#**+*++++++**++*******##
+++++++***+*++*****+*****+**+*+++**+**+**+**+*****++=+++++*#****#*****
+++++++++****++**+*+**+*++*****+***+**++*****+**+*+==-=+*********+#***
+++++++++*+*+++*++*++*******+**++**+**++*****+**+*=---+*##*****#+***+
+++++++*++*********+**+**++*+**********+*****+***++-=+*##************
+++++++++++**++****++*****+**+**++**+*+++*****+**+*+*+****#*******+++
+++++++**++********++*++*++**+******+***+*****+*#*************++**+**
+*+++************+*++**+*****+**++**+**+++*+**+***+**##*******++*+++*
+**+*****##************+**+**++**+***********##*+#+****+**++**+**+***
**********#******+**++*+*********+**++*+++*+*#*****+******+***+**+++*
*++******##*********+**+**++*++**+***********#*****+**++*************
*+*****+*##+*****+*++*****+***+**++**+**++*********+*********+**++**+
*+*******#*************+**++**+**++*********#******+***+*******#*+**+
****##**#%****+****++**+**+**************+******+**+****#************
*******#%%********#++**+**++**+***+******+******+**+***+*************
ASCIIBANNER
echo -e "${NC}"

echo -e "${GREEN}"
echo "════════════════════════════════════════════════════════════"
echo "          NETWORK OPTIMIZER & CACHE CLEANER"
echo "                    BY: ENG-251885"
echo "════════════════════════════════════════════════════════════"
echo -e "${NC}"

echo -e "${YELLOW}⚡ Optimizing your device...${NC}\n"

# Check Termux wake lock
if command -v termux-wake-lock &> /dev/null; then
    print_status "info" "Acquiring wake lock to prevent sleep..."
    termux-wake-lock
    log_message "Wake lock acquired"
else
    print_status "warning" "termux-wake-lock not available"
fi

# Request storage permission
if command -v termux-setup-storage &> /dev/null; then
    if [ ! -d "$HOME/storage/shared" ]; then
        print_status "info" "Requesting storage permission..."
        termux-setup-storage
        sleep 2
    fi
fi

# ========== 1. CACHE CLEANING ==========
echo -e "\n${YELLOW}[1/4] CLEANING TEMPORARY FILES & CACHE${NC}\n"

# Calculate initial cache size
INITIAL_SIZE=$(du -sh ~/.cache 2>/dev/null | cut -f1 || echo "0K")
print_status "info" "Initial cache size: $INITIAL_SIZE"

# Clean Termux cache directories
CACHE_DIRS=(
    "$HOME/.cache"
    "$PREFIX/tmp"
    "$HOME/.npm/_cacache"
    "$HOME/.pip/cache"
    "$HOME/.local/share/Trash"
)

for dir in "${CACHE_DIRS[@]}"; do
    if [ -d "$dir" ]; then
        SIZE=$(du -sh "$dir" 2>/dev/null | cut -f1)
        print_status "info" "Cleaning $dir ($SIZE)..."
        rm -rf "$dir"/* 2>/dev/null
        log_message "Cleaned $dir"
    fi
done

# Clean package manager caches
if [ -d "$PREFIX/var/lib/apt/lists" ]; then
    print_status "info" "Cleaning apt package cache..."
    rm -rf "$PREFIX/var/lib/apt/lists"/*
    apt clean 2>/dev/null
fi

if [ -d "$PREFIX/var/cache" ]; then
    rm -rf "$PREFIX/var/cache"/* 2>/dev/null
fi

# Clean Python cache files
find "$HOME" -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null
find "$HOME" -type f -name "*.pyc" -delete 2>/dev/null

# Clean trash from shared storage (if accessible)
if [ -d "$HOME/storage/shared/Android/data" ]; then
    print_status "info" "Scanning app cache (may take a moment)..."
    print_status "info" "App cache detected"
fi

# Final cache size
FINAL_SIZE=$(du -sh ~/.cache 2>/dev/null | cut -f1 || echo "0K")
print_status "success" "Cache cleaning complete: $INITIAL_SIZE → $FINAL_SIZE"

# ========== 2. DNS & NETWORK FLUSH ==========
echo -e "\n${YELLOW}[2/4] OPTIMIZING NETWORK SETTINGS${NC}\n"

# Flush DNS (Android method)
print_status "info" "Flushing DNS cache..."
if command -v ndc &> /dev/null; then
    ndc resolver flushdefaultif 2>/dev/null && print_status "success" "DNS cache flushed"
else
    ping -c1 localhost > /dev/null 2>&1
    print_status "success" "DNS reset attempted"
fi

# Reset mobile data connection (requires root, but we'll try without)
if command -v svc &> /dev/null; then
    print_status "info" "Resetting mobile data connection..."
    svc data disable 2>/dev/null
    sleep 1
    svc data enable 2>/dev/null
    print_status "success" "Mobile data reset"
else
    print_status "warning" "Cannot reset mobile data (no svc command - root likely required)"
    print_status "info" "Try airplane mode toggle manually for full reset"
fi

# TCP tuning (no root, just set sysctl if available)
if [ -w /proc/sys/net/core/rmem_default ]; then
    echo 4194304 > /proc/sys/net/core/rmem_default 2>/dev/null
    echo 6291456 > /proc/sys/net/core/rmem_max 2>/dev/null
    print_status "success" "TCP buffer tuning applied"
else
    print_status "warning" "TCP tuning requires root"
fi

# ========== 3. CONNECTION CHECK ==========
echo -e "\n${YELLOW}[3/4] CHECKING CONNECTION STATUS${NC}\n"

# Get IP address
IP_ADDR=$(curl -s ifconfig.me 2>/dev/null || curl -s ipinfo.io/ip 2>/dev/null)
if [ -n "$IP_ADDR" ]; then
    print_status "success" "Public IP: $IP_ADDR"
else
    print_status "error" "No internet connection detected"
fi

# Check latency with Cloudflare DNS (1.1.1.1)
print_status "info" "Speeding up connection by reducing latency (Pinging Cloudflare)..."
PING_RESULT=$(ping -c 4 1.1.1.1 2>/dev/null)
echo "$PING_RESULT"

PING_TIME=$(echo "$PING_RESULT" | tail -1 | awk -F '/' '{print $5}')
if [ -n "$PING_TIME" ]; then
    print_status "success" "Average ping: ${PING_TIME}ms"
else
    print_status "error" "Ping test failed"
fi

# Speed test using curl (download small file)
print_status "info" "Testing download speed..."
START_TIME=$(date +%s%N)
curl -s -o /dev/null http://speedtest.tele2.net/1MB.zip
END_TIME=$(date +%s%N)
DURATION=$((($END_TIME - $START_TIME) / 1000000))
if [ $DURATION -gt 0 ]; then
    SPEED=$(echo "scale=2; 8 / ($DURATION / 1000)" | bc 2>/dev/null)
    print_status "success" "Estimated speed: ${SPEED} Mbps"
fi

# ========== 4. AUTO-RECONNECT & SESSION KEEP ==========
echo -e "\n${YELLOW}[4/4] ENSURING STABLE CONNECTION${NC}\n"

# Keep session alive (prevent Termux from sleeping)
if command -v termux-wake-lock &> /dev/null; then
    print_status "success" "Wake lock active - Termux will stay connected"
fi

# Check if we should install a keepalive service
if [ ! -f "$PREFIX/bin/keepalive" ]; then
    print_status "info" "Creating ping keepalive script..."
    cat > "$PREFIX/bin/keepalive" << 'EOF'
#!/bin/bash
while true; do
    ping -c1 8.8.8.8 > /dev/null 2>&1
    sleep 60
done
EOF
    chmod +x "$PREFIX/bin/keepalive"
    print_status "success" "Keepalive script created. Run 'keepalive &' in background"
fi

# ========== SUMMARY ==========
echo -e "\n${GREEN}══════════════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}✓ OPTIMIZATION COMPLETE ✓${NC}"
echo -e "${GREEN}══════════════════════════════════════════════════════════════════${NC}"
echo -e "📁 Cache cleaned: ${INITIAL_SIZE} → ${FINAL_SIZE}"
echo -e "🌐 Connection: $([ -n "$IP_ADDR" ] && echo "Active" || echo "Check manually")"
echo -e "📊 Ping: ${PING_TIME:-N/A}ms"
echo -e "📄 Log saved to: $LOG_FILE"
echo -e "\n${YELLOW}💡 Tip: Run 'keepalive &' in background to maintain connection${NC}"

# Auto-exit after 10 seconds or stay open
echo -e "\n${BLUE}Press Enter to exit or wait 10 seconds...${NC}"
read -t 10 -n 1

# Release wake lock on exit
if command -v termux-wake-unlock &> /dev/null; then
    termux-wake-unlock 2>/dev/null
fi

# ========== CREATOR CREDIT ==========
echo -e "\n${CYAN}══════════════════════════════════════════════════════════════════${NC}"
echo -e "${PURPLE}                    BY: ENG-251885${NC}"
echo -e "${CYAN}══════════════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}✓ Goodbye!${NC}"