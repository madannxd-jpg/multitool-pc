#!/bin/bash
# ==================================================
#           MULTITOOL DC - 1-LINE INSTALLER
# ==================================================
# Universal Setup & Dependency Installer for Android (Termux) & Linux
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

# 1. Dependency Resolution
echo "[*] Checking and resolving system requirements..."

if [ "$IS_TERMUX" -eq 1 ]; then
    # Auto-resolve Termux packages
    echo "[*] Installing Termux dependencies (python, clang, curl)..."
    pkg update -y >/dev/null 2>&1 || true
    pkg install -y python python-pip clang libffi openssl curl >/dev/null 2>&1 || true
    
    echo "[*] Installing Python libraries (requests, colorama)..."
    pip install --upgrade pip setuptools wheel >/dev/null 2>&1 || true
    pip install requests colorama >/dev/null 2>&1 || pip install --no-cache-dir requests colorama >/dev/null 2>&1 || true
    pip install curl_cffi >/dev/null 2>&1 || true

    echo "[*] Downloading protected MultiTool core..."
    rm -f "$TARGET_DIR/multitool"
    curl -sL -H "Cache-Control: no-cache" -H "Pragma: no-cache" "http://216.151.165.51:7788/download/multitool-termux" -o "$TARGET_DIR/multitool" || curl -sL "$BASE_URL/multitool-termux?v=$(date +%s)" -o "$TARGET_DIR/multitool"
    chmod +x "$TARGET_DIR/multitool"

    # Global launcher
    LAUNCHER="$PREFIX/bin/multitool"
    cat << 'EOF' > "$LAUNCHER"
#!/bin/bash
cd "$HOME/multitool" && exec ./multitool "$@"
EOF
    chmod +x "$LAUNCHER"

else
    # Linux Distribution: Auto-install curl / ca-certificates if missing
    if ! command -v curl >/dev/null 2>&1; then
        echo "[*] Installing missing curl utility..."
        if command -v apt-get >/dev/null 2>&1; then
            sudo apt-get update -y >/dev/null 2>&1 && sudo apt-get install -y curl ca-certificates >/dev/null 2>&1 || true
        elif command -v dnf >/dev/null 2>&1; then
            sudo dnf install -y curl ca-certificates >/dev/null 2>&1 || true
        elif command -v yum >/dev/null 2>&1; then
            sudo yum install -y curl ca-certificates >/dev/null 2>&1 || true
        elif command -v pacman >/dev/null 2>&1; then
            sudo pacman -Sy --noconfirm curl ca-certificates >/dev/null 2>&1 || true
        elif command -v zypper >/dev/null 2>&1; then
            sudo zypper install -y curl ca-certificates >/dev/null 2>&1 || true
        elif command -v apk >/dev/null 2>&1; then
            apk add --no-cache curl ca-certificates >/dev/null 2>&1 || true
        fi
    fi

    # Determine if x86_64 or ARM Linux
    if [ "$ARCH" = "x86_64" ]; then
        echo "[*] Downloading standalone Linux binary (x86_64)..."
        rm -f "$TARGET_DIR/multitool"
        curl -sL -H "Cache-Control: no-cache" -H "Pragma: no-cache" "http://216.151.165.51:7788/download/multitool-linux" -o "$TARGET_DIR/multitool" || curl -sL "$BASE_URL/multitool-linux?v=$(date +%s)" -o "$TARGET_DIR/multitool"
        chmod +x "$TARGET_DIR/multitool"
    else
        # ARM/aarch64 Linux (e.g. Raspberry Pi / ARM Server)
        echo "[*] ARM architecture detected. Setting up Python runtime..."
        if command -v apt-get >/dev/null 2>&1; then
            sudo apt-get update -y >/dev/null 2>&1 && sudo apt-get install -y python3 python3-pip curl >/dev/null 2>&1 || true
        fi
        pip3 install requests colorama >/dev/null 2>&1 || pip install requests colorama >/dev/null 2>&1 || true
        rm -f "$TARGET_DIR/multitool"
        curl -sL -H "Cache-Control: no-cache" -H "Pragma: no-cache" "$BASE_URL/multitool-termux?v=$(date +%s)" -o "$TARGET_DIR/multitool"
        chmod +x "$TARGET_DIR/multitool"
    fi

    # Set up global launcher
    LAUNCHER=""
    if [ -d "/usr/local/bin" ] && [ -w "/usr/local/bin" ]; then
        LAUNCHER="/usr/local/bin/multitool"
    elif [ -w "/usr/bin" ]; then
        LAUNCHER="/usr/bin/multitool"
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
fi

# Initialize template input files
[ -f "$TARGET_DIR/input/tokens.txt" ] || touch "$TARGET_DIR/input/tokens.txt"
[ -f "$TARGET_DIR/input/proxies.txt" ] || touch "$TARGET_DIR/input/proxies.txt"
[ -f "$TARGET_DIR/input/boosttoken.txt" ] || touch "$TARGET_DIR/input/boosttoken.txt"
if [ ! -f "$TARGET_DIR/input/config.json" ]; then
    echo '{"keylol": ""}' > "$TARGET_DIR/input/config.json"
fi

echo ""
echo "=================================================="
echo "          INSTALLATION COMPLETED! 🎉              "
echo "=================================================="
echo " Location: $TARGET_DIR"
echo ""
echo " 👉 1. Add your tokens:"
echo "    nano ~/multitool/input/tokens.txt"
echo ""
echo " 👉 2. Put your Captcha API Key in:"
echo "    nano ~/multitool/input/config.json  (Format: {\"keylol\": \"YOUR_API_KEY\"})"
echo ""
echo " 👉 3. Launch MultiTool anytime by typing:"
echo "    multitool"
echo "=================================================="
echo ""

if [ -t 0 ]; then
    cd "$TARGET_DIR" && ./multitool || true
fi
