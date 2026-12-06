# decks

A collection of slide decks authored and managed as code.

スライドを管理するリポジトリです。デッキごとにディレクトリを分けて、そのディレクトリごとに使うツールを決めてスライドを作成します。

[Marp](https://marp.app/), [Slidev](https://sli.dev/), [Peitho](https://github.com/mizzy/peitho) などを使うのを想定しています。

## ディレクトリ構成

```
.
├── decks/                  # スライドはすべてここに置く
│   └── <deck-name>/        # 1 デッキ = 1 ディレクトリ
│       ├── README.md       # 概要、使っているツール、ビルド方法
│       ├── package.json    # ツールと "build" スクリプト（Node 系ツールの場合）
│       └── ...             # スライド本体、画像など
├── AGENTS.md               # AI エージェント向けの作業ルール
└── CLAUDE.md               # AGENTS.md を読み込むだけのファイル
```

## デッキの規約

- ディレクトリ名は `decks/<deck-name>/`。`<deck-name>` は英小文字・数字・ハイフンのみ（例: `2026-12-team-kickoff`）。
- 各デッキは自己完結させる。依存関係、設定ファイル、画像はすべてそのディレクトリの中に置き、リポジトリ直下には置かない。
- 各デッキに `README.md` を置き、タイトル、使っているツール、ビルド・プレビュー方法を書く。
- Node 系ツールを使う場合は `package.json` に次のスクリプトを用意する。
  - `build`: 成果物を `dist/` に出力する（CI はこれを実行する）
  - `dev`: ローカルプレビュー（任意）

## Claude Code で作業する

- 作業ルールは [AGENTS.md](AGENTS.md) にまとめています。`CLAUDE.md` は `@AGENTS.md` で読み込むだけです。Claude Code は `CLAUDE.local.md` があると AGENTS.md を自動で読まなくなるため、明示的に取り込んでいます。
