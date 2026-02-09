#!/bin/bash
set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}╔═══════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║   Aetheris Compiler Installation             ║${NC}"
echo -e "${BLUE}╚═══════════════════════════════════════════════╝${NC}"
echo

OS=$(uname -s | tr '[:upper:]' '[:lower:]')
ARCH=$(uname -m)

echo -e "${GREEN}✓${NC} Detected OS: $OS"
echo -e "${GREEN}✓${NC} Detected Architecture: $ARCH"

if ! command -v python3 &> /dev/null; then
    echo -e "${RED}✗ Python 3.8+ required${NC}"
    exit 1
fi

PYTHON_VERSION=$(python3 --version | awk '{print $2}')
echo -e "${GREEN}✓${NC} Python $PYTHON_VERSION"

echo -e "${BLUE}→${NC} Creating virtual environment..."
python3 -m venv venv
source venv/bin/activate

echo -e "${BLUE}→${NC} Installing Aetheris..."
pip install --quiet --upgrade pip wheel setuptools
pip install --quiet -e .

INSTALL_DIR="$HOME/.local/bin"
mkdir -p "$INSTALL_DIR"

cat > "$INSTALL_DIR/aetheris" << 'EOFBIN'
#!/bin/bash
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$HOME"
for dir in "$SCRIPT_DIR" "$SCRIPT_DIR/.." "$SCRIPT_DIR/../.."; do
    if [ -f "$dir/aetheris/venv/bin/activate" ]; then
        REPO_ROOT="$dir/aetheris"
        break
    fi
done
if [ -f "$REPO_ROOT/venv/bin/activate" ]; then
    source "$REPO_ROOT/venv/bin/activate"
fi
python3 -m aetheris "$@"
EOFBIN

chmod +x "$INSTALL_DIR/aetheris"

if [[ ":$PATH:" != *":$INSTALL_DIR:"* ]]; then
    echo "export PATH=\"\$PATH:$INSTALL_DIR\"" >> ~/.bashrc
    [ -f ~/.zshrc ] && echo "export PATH=\"\$PATH:$INSTALL_DIR\"" >> ~/.zshrc
fi

echo
echo -e "${GREEN}╔═══════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║   Installation Complete!                      ║${NC}"
echo -e "${GREEN}╚═══════════════════════════════════════════════╝${NC}"
echo
echo -e "${BLUE}Quick Start:${NC}"
echo -e "  1. Restart your shell: ${YELLOW}source ~/.bashrc${NC}"
echo -e "  2. Try an example: ${YELLOW}aetheris run examples/hello_world.aeth${NC}"
echo -e "  3. Get help: ${YELLOW}aetheris --help${NC}"
echo
