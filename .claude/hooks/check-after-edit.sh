#!/usr/bin/env bash
# .claude/hooks/check-after-edit.sh
# PostToolUse(Edit|Write) フック: .ts/.tsx を編集したら lint とテストを実行する。
# 問題があれば exit 2 で結果を Claude に伝え、修正させる。

if ! command -v jq >/dev/null 2>&1; then
  echo "jq がインストールされていないため、編集後のチェックができません。" >&2
  exit 1
fi

changed_file="$(jq -r '.tool_input.file_path // empty')"

case "$changed_file" in
  *.ts|*.tsx)
    # 結果を Claude に伝えるため、出力を標準エラーに送る
    if ! { npm run lint && npm run test:run; } >&2; then
      echo "lint またはテストでエラーがあります。上の内容を確認して修正してください。" >&2
      exit 2
    fi
    ;;
esac

exit 0
