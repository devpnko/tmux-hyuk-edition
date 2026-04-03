#!/bin/bash
set -e

echo "=============================="
echo "  tmux-hyuk-edition installer"
echo "=============================="
echo ""

# 색상
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

# 1. tmux 설치 확인
if ! command -v tmux &>/dev/null; then
    echo -e "${YELLOW}tmux가 설치되어 있지 않습니다. 설치 중...${NC}"
    if command -v apt &>/dev/null; then
        sudo apt update && sudo apt install -y tmux
    elif command -v brew &>/dev/null; then
        brew install tmux
    elif command -v pacman &>/dev/null; then
        sudo pacman -S --noconfirm tmux
    else
        echo -e "${RED}패키지 매니저를 찾을 수 없습니다. tmux를 수동 설치해주세요.${NC}"
        exit 1
    fi
fi
echo -e "${GREEN}[OK]${NC} tmux $(tmux -V)"

# 2. 기존 설정 백업
if [ -f ~/.tmux.conf ]; then
    BACKUP=~/.tmux.conf.backup.$(date +%Y%m%d_%H%M%S)
    cp ~/.tmux.conf "$BACKUP"
    echo -e "${YELLOW}[백업]${NC} 기존 설정 → $BACKUP"
fi

# 3. 설정 파일 복사
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cp "$SCRIPT_DIR/tmux.conf" ~/.tmux.conf
echo -e "${GREEN}[OK]${NC} ~/.tmux.conf 설치 완료"

# 4. TPM 설치
if [ ! -d ~/.tmux/plugins/tpm ]; then
    echo "TPM(플러그인 매니저) 설치 중..."
    git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm 2>/dev/null
    echo -e "${GREEN}[OK]${NC} TPM 설치 완료"
else
    echo -e "${GREEN}[OK]${NC} TPM 이미 설치됨"
fi

# 5. TPM 플러그인 자동 설치
echo "플러그인 설치 중..."
~/.tmux/plugins/tpm/bin/install_plugins 2>/dev/null || true
echo -e "${GREEN}[OK]${NC} 플러그인 설치 완료"

# 6. yazi 설치 확인 (선택)
if ! command -v yazi &>/dev/null; then
    echo ""
    echo -e "${YELLOW}[선택]${NC} yazi(파일탐색기)가 없습니다."
    echo "  설치하려면: cargo install --locked yazi-fm yazi-cli"
    echo "  또는: brew install yazi"
else
    echo -e "${GREEN}[OK]${NC} yazi 설치됨"
fi

# 7. 기존 tmux 세션에 설정 반영
tmux source-file ~/.tmux.conf 2>/dev/null || true

echo ""
echo "=============================="
echo -e "${GREEN}  tmux-hyuk-edition 설치 완료!${NC}"
echo "=============================="
echo ""
echo "주요 단축키:"
echo "  Prefix        : Ctrl+Space"
echo "  페인 분할     : Prefix + |  (좌우)"
echo "                  Prefix + -  (상하)"
echo "  페인 이동     : Alt + h/j/k/l (prefix 불필요)"
echo "  페인 리사이즈 : Prefix + H/J/K/L"
echo "  페인 줌       : Prefix + z"
echo "  윈도우 생성   : Prefix + c"
echo "  윈도우 목록   : Prefix + w"
echo "  윈도우 이름   : Prefix + ,"
echo "  세션 이름     : Prefix + $"
echo "  파일탐색기    : Prefix + Tab"
echo "  설정 리로드   : Prefix + r"
echo "  복사모드 진입 : Prefix + Enter"
echo ""
