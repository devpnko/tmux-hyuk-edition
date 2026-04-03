#!/bin/bash

echo "tmux-hyuk-edition 제거 중..."

# 설정 파일 제거
rm -f ~/.tmux.conf

# 가장 최근 백업 복원
LATEST_BACKUP=$(ls -t ~/.tmux.conf.backup.* 2>/dev/null | head -1)
if [ -n "$LATEST_BACKUP" ]; then
    cp "$LATEST_BACKUP" ~/.tmux.conf
    echo "백업 복원: $LATEST_BACKUP → ~/.tmux.conf"
else
    echo "백업 없음. 기본 상태로 초기화됨."
fi

echo "완료. TPM/플러그인은 유지됩니다."
echo "TPM까지 제거하려면: rm -rf ~/.tmux/plugins"
