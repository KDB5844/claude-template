#!/usr/bin/env bash
#
# apply-claude-template.sh
#
# start.spring.io 로 생성한 Spring Boot 프로젝트에 Claude Code 설정 파일들을 복사한다.
# 이 스크립트는 자신이 위치한 템플릿 디렉토리(상위 디렉토리)를 자동으로 인식한다.
#
# 사용 예:
#   ./scripts/apply-claude-template.sh ~/projects/my-app
#   ./scripts/apply-claude-template.sh -f ~/projects/my-app    # 확인 없이 덮어쓰기

set -euo pipefail

usage() {
    cat <<'USAGE'
Usage: apply-claude-template.sh [-f] <target-directory>

Claude Code 설정(.claude/, .claude-plugin/, CLAUDE.md, docs/, LICENSE)을
대상 디렉토리(start.spring.io 결과)에 복사한다.

Arguments:
  target-directory   start.spring.io 결과가 풀린 디렉토리 경로

Options:
  -f, --force        기존 파일이 있어도 확인 없이 덮어쓰기
  -h, --help         이 도움말 출력

Examples:
  apply-claude-template.sh ~/projects/my-app
  apply-claude-template.sh -f ~/projects/my-app
USAGE
}

# --- 옵션 파싱 ---
FORCE=0
while [[ $# -gt 0 ]]; do
    case "$1" in
        -f|--force) FORCE=1; shift ;;
        -h|--help)  usage; exit 0 ;;
        -*)         echo "알 수 없는 옵션: $1" >&2; usage; exit 1 ;;
        *)          break ;;
    esac
done

if [[ $# -ne 1 ]]; then
    usage
    exit 1
fi

TARGET="$1"
TEMPLATE="$( cd "$( dirname "${BASH_SOURCE[0]}" )/.." && pwd )"

# --- 검증 ---
if [[ ! -d "$TARGET" ]]; then
    echo "✗ 대상 디렉토리가 존재하지 않습니다: $TARGET" >&2
    exit 1
fi

if [[ ! -f "$TARGET/pom.xml" && ! -f "$TARGET/build.gradle" && ! -f "$TARGET/build.gradle.kts" ]]; then
    echo "⚠ $TARGET 에 pom.xml/build.gradle 이 없습니다. Spring Boot 프로젝트가 맞나요?" >&2
    if [[ $FORCE -eq 0 ]]; then
        read -r -p "계속 진행할까요? [y/N] " yn
        case "$yn" in [yY]|[yY][eE][sS]) ;; *) echo "취소됨."; exit 0 ;; esac
    fi
fi

# --- 복사 대상 ---
ITEMS=(".claude" ".claude-plugin" "CLAUDE.md" "LICENSE" "docs")

# --- 충돌 확인 ---
CONFLICTS=()
for item in "${ITEMS[@]}"; do
    if [[ -e "$TARGET/$item" ]]; then
        CONFLICTS+=("$item")
    fi
done

if [[ ${#CONFLICTS[@]} -gt 0 && $FORCE -eq 0 ]]; then
    echo "다음이 이미 대상에 존재합니다:"
    for c in "${CONFLICTS[@]}"; do echo "  - $c"; done
    read -r -p "덮어쓸까요? [y/N] " yn
    case "$yn" in
        [yY]|[yY][eE][sS]) ;;
        *) echo "취소됨. (-f 로 강제 진행 가능)"; exit 0 ;;
    esac
fi

# --- 복사 실행 ---
echo "→ Claude 설정 복사 중..."
for item in "${ITEMS[@]}"; do
    if [[ -e "$TEMPLATE/$item" ]]; then
        cp -R "$TEMPLATE/$item" "$TARGET/"
        echo "  ✓ $item"
    else
        echo "  ⚠ $item 가 템플릿에 없음 (skip)"
    fi
done

# --- README 에 attribution 한 줄 추가 ---
README="$TARGET/README.md"
ATTR_MARKER="Claude Code Spring Boot 한국 템플릿"
if [[ -f "$README" ]]; then
    if ! grep -q "$ATTR_MARKER" "$README"; then
        cat >> "$README" <<'EOF'

---
이 프로젝트는 **Claude Code Spring Boot 한국 템플릿** 기반으로 시작됨.
- Claude 작업 지침: [CLAUDE.md](CLAUDE.md)
- 한국어 agent/skill 가이드: [docs/ko/AGENTS_AND_SKILLS.md](docs/ko/AGENTS_AND_SKILLS.md)
EOF
        echo "  ✓ README.md 에 attribution 추가"
    else
        echo "  - README.md 에 이미 attribution 있음 (skip)"
    fi
else
    cat > "$README" <<'EOF'
# (프로젝트 이름)

이 프로젝트는 **Claude Code Spring Boot 한국 템플릿** 기반으로 시작됨.
- Claude 작업 지침: [CLAUDE.md](CLAUDE.md)
- 한국어 agent/skill 가이드: [docs/ko/AGENTS_AND_SKILLS.md](docs/ko/AGENTS_AND_SKILLS.md)
EOF
    echo "  ✓ README.md 생성"
fi

cat <<DONE

✓ 완료. 다음 명령으로 Claude Code 시작:
    cd $TARGET
    claude
DONE
