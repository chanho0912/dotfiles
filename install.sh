#!/usr/bin/env bash
# dotfiles 자동 설치 스크립트
# 사용법: ./install.sh

set -euo pipefail

cd "$(dirname "$0")"

# stow 설치 확인
if ! command -v stow >/dev/null 2>&1; then
    echo "GNU Stow가 필요해요. 설치: brew install stow"
    exit 1
fi

# 패키지 목록 (폴더 추가 시 여기에 이름 넣기)
PACKAGES=(tmux)

for pkg in "${PACKAGES[@]}"; do
    if [[ -d "$pkg" ]]; then
        echo "→ stow $pkg"
        stow -R "$pkg"
    else
        echo "⚠  $pkg 폴더 없음, 건너뜀"
    fi
done

echo ""
echo "완료. 'stow -D <패키지>' 로 제거 가능."
