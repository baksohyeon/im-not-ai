#!/usr/bin/env bash
# Humanize KR — 사용자 전역(~/.claude/) 심볼릭 링크 설치
# 멱등(idempotent)하게 작성되어 여러 번 실행해도 안전.
set -euo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"
TARGET="${HOME}/.claude"

AGENTS=(
  ai-tell-detector
  content-fidelity-auditor
  humanize-monolith
  humanize-web-architect
  korean-ai-tell-taxonomist
  korean-style-rewriter
  naturalness-reviewer
)

COMMANDS=(
  humanize
  humanize-redo
)

mkdir -p "${TARGET}/skills" "${TARGET}/agents" "${TARGET}/commands"

ln -sfn "${REPO}/.claude/skills/humanize-korean" "${TARGET}/skills/humanize-korean"

for f in "${AGENTS[@]}"; do
  ln -sfn "${REPO}/.claude/agents/${f}.md" "${TARGET}/agents/${f}.md"
done

for f in "${COMMANDS[@]}"; do
  ln -sfn "${REPO}/.claude/commands/${f}.md" "${TARGET}/commands/${f}.md"
done

echo "✓ Humanize KR 전역 설치 완료"
echo "  skill:    ${TARGET}/skills/humanize-korean"
echo "  agents:   ${#AGENTS[@]}개 → ${TARGET}/agents/"
echo "  commands: ${#COMMANDS[@]}개 → ${TARGET}/commands/"
echo ""
echo "다음 단계: 레포 밖에서 'cd ~ && claude' 후 /humanize 또는"
echo "          \"이 AI 글 자연스럽게 윤문해줘:\" 트리거로 동작 확인."
