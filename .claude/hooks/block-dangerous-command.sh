#!/usr/bin/env bash
# .claude/hooks/block-dangerous-command.sh
# PreToolUse(Bash) フック: 危険なコマンドを exit 2 でブロックする。

# jq がないと判定できずに素通りしてしまうため、その場合は止めて知らせる
if ! command -v jq >/dev/null 2>&1; then
  echo "jq がインストールされていないため、コマンドの安全確認ができません。jq をインストールしてください。" >&2
  exit 2
fi

command="$(jq -r '.tool_input.command // empty')"

# rm -rf / 強制 push / sudo / curl・wget / .env の読み書き / settings.json の書き換え
if echo "$command" | grep -Eq \
  'rm[[:space:]]+-[a-zA-Z]*(rf|fr)|git[[:space:]]+push.*[[:space:]](--force|-f)([[:space:]]|$)|(^|[[:space:];&|])(sudo|curl|wget)[[:space:]]|\.env([[:space:]]|$)|(>|sed[[:space:]]+-i).*\.claude/settings\.json'; then
  echo "Blocked dangerous command: $command" >&2
  exit 2
fi

exit 0
