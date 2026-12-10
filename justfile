# リポジトリ共通のタスク。デッキ固有のタスクは各デッキの中で管理する。

# レシピの一覧を表示する
default:
    @just --list

# 新しいデッキのディレクトリを .templates/deck/ から作る
new $name:
    #!/usr/bin/env bash
    set -euo pipefail
    if [[ -e "$name" ]]; then
        echo "error: $name already exists" >&2
        exit 1
    fi
    cp -R .templates/deck "$name"
    # 雛形自体がデッキと誤認されないよう、マーカーは雛形に含めずここで作る
    touch "$name/.deck"
    readme="$(<"$name/README.md")"
    printf '%s\n' "${readme//__DECK_NAME__/$name}" > "$name/README.md"
    echo "created $name/"
