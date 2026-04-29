# dotfiles

개인 개발 환경 설정 파일 모음. [GNU Stow](https://www.gnu.org/software/stow/)로 심볼릭 링크 관리.

## 설치 (새 머신)

```bash
git clone https://github.com/chanho0912/dotfiles ~/dotfiles
cd ~/dotfiles
./install.sh
```

## 패키지

| 패키지 | 대상 경로 | 비고 |
|---|---|---|
| `tmux` | `~/.tmux.conf` | tmux 설정 |

## 새 설정 추가하기

1. 새 폴더 만들기: `mkdir -p <name>/<원래 경로>`
2. 설정 파일 옮기기: `mv ~/.foo <name>/.foo`
3. Stow로 링크: `stow <name>`
4. README 표 갱신
