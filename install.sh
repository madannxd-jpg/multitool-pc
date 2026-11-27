#!/bin/bash
# ==================================================
#           MULTITOOL DC - 1-LINE INSTALLER
# ==================================================
# Universal Setup for Linux & Android (Termux)
# Run: curl -sL https://raw.githubusercontent.com/madannxd-jpg/multitool-pc/main/install.sh | bash

set -e

echo ""
echo "=================================================="
echo "          MULTITOOL DC - UNIFIED SETUP            "
echo "=================================================="
echo ""

ARCH=$(uname -m)
IS_TERMUX=0
if [ -n "$TERMUX_VERSION" ] || [ -d "/data/data/com.termux" ]; then
    IS_TERMUX=1
    echo "[*] Detected Platform: Android (Termux) [$ARCH]"
else
    echo "[*] Detected Platform: Linux [$ARCH]"
fi

TARGET_DIR="$HOME/multitool"
mkdir -p "$TARGET_DIR/input"

BASE_URL="https://raw.githubusercontent.com/madannxd-jpg/multitool-pc/main"

# Initialize template input files
[ -f "$TARGET_DIR/input/tokens.txt" ] || touch "$TARGET_DIR/input/tokens.txt"
[ -f "$TARGET_DIR/input/proxies.txt" ] || touch "$TARGET_DIR/input/proxies.txt"
[ -f "$TARGET_DIR/input/boosttoken.txt" ] || touch "$TARGET_DIR/input/boosttoken.txt"
if [ ! -f "$TARGET_DIR/input/config.json" ]; then
    echo '{"keylol": ""}' > "$TARGET_DIR/input/config.json"
fi

if [ "$IS_TERMUX" -eq 0 ]; then
    echo "[*] Downloading compiled binary for Linux..."
    curl -sL "$BASE_URL/multitool-linux" -o "$TARGET_DIR/multitool"
    chmod +x "$TARGET_DIR/multitool"

    # Set up global launcher
    LAUNCHER=""
    if [ -d "/usr/local/bin" ] && [ -w "/usr/local/bin" ]; then
        LAUNCHER="/usr/local/bin/multitool"
    else
        mkdir -p "$HOME/.local/bin"
        LAUNCHER="$HOME/.local/bin/multitool"
        case ":$PATH:" in
            *":$HOME/.local/bin:"*) ;;
            *) export PATH="$HOME/.local/bin:$PATH" ;;
        esac
    fi

    cat << 'EOF' > "$LAUNCHER"
#!/bin/bash
cd "$HOME/multitool" && exec ./multitool "$@"
EOF
    chmod +x "$LAUNCHER"
else
    echo "[*] Setting up Termux environment..."
    pkg update -y >/dev/null 2>&1 || true
    pkg install -y python curl >/dev/null 2>&1 || true
    
    echo "[*] Fetching secure runtime package..."
    curl -sL "$BASE_URL/multitool-termux" -o "$TARGET_DIR/multitool" || true
    chmod +x "$TARGET_DIR/multitool" 2>/dev/null || true
    
    cat << 'EOF' > "$PREFIX/bin/multitool"
#!/bin/bash
cd "$HOME/multitool" && exec ./multitool "$@"
EOF
    chmod +x "$PREFIX/bin/multitool" 2>/dev/null || true
fi

echo ""
echo "=================================================="
echo "          INSTALLATION COMPLETED! 🎉              "
echo "=================================================="
echo " Location: $TARGET_DIR"
echo ""
echo " 👉 1. Add your tokens (Max 10 per run safe limit):"
echo "    nano ~/multitool/input/tokens.txt"
echo ""
echo " 👉 2. Launch MultiTool anytime by typing:"
echo "    multitool"
echo "=================================================="
echo ""

if [ -t 0 ]; then
    cd "$TARGET_DIR" && ./multitool || true
fi
