# リポジトリ共通のタスク。デッキ固有のタスクは各デッキの中で管理する。

# レシピの一覧を表示する
default:
    @just --list

# 新しいデッキのディレクトリを README.md の雛形付きで作る
new $name:
    #!/usr/bin/env bash
    set -euo pipefail
    export LC_ALL=C
    if [[ ! "$name" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]]; then
        echo "error: デッキ名には英小文字・数字・ハイフンのみを使ってください: $name" >&2
        exit 1
    fi
    if [[ -e "$name" ]]; then
        echo "error: $name は既に存在します" >&2
        exit 1
    fi
    mkdir "$name"
    cat > "$name/README.md" <<EOF
    # $name

    TODO: デッキのタイトルと概要を書く。

    ## ツール

    TODO: 使っているツール（Marp、Slidev、Peitho など）を書く。

    ## ビルドとプレビュー

    TODO: ビルドとプレビューの方法を書く。
    EOF
    echo "created $name/README.md"
