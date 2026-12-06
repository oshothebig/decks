# decks

A collection of slide decks authored and managed as code.

スライドを管理するリポジトリです。デッキごとにディレクトリを分けて、そのディレクトリごとに使うツールを決めてスライドを作成します。

[Marp](https://marp.app/), [Slidev](https://sli.dev/), [Peitho](https://github.com/mizzy/peitho) などを使うのを想定しています。

## ディレクトリ構成

```
.
├── <deck-name>/            # 1 デッキ = 1 ディレクトリ
│   ├── README.md           # 概要、使っているツール、ビルド方法
│   ├── package.json        # ツールと "build" スクリプト（Node 系ツールの場合）
│   └── ...                 # スライド本体、画像など
├── .claude/
│   ├── settings.json       # Claude Code のプロジェクト設定
│   └── scripts/
│       └── cloud-session-start.sh # Claude Code の SessionStart フック
├── .editorconfig           # エディタ共通の書式設定（文字コード、改行、インデント）
├── AGENTS.md               # AI エージェント向けの作業ルール
├── CLAUDE.md               # AGENTS.md を読み込むだけのファイル
├── mise.toml               # リポジトリ共通の開発ツール（just、Node.js）
└── mise.lock               # mise が解決したツールのバージョンを固定するロックファイル
```

## 開発ツール

リポジトリ共通の開発ツールは [mise](https://mise.jdx.dev/) で管理します（`mise.toml`）。

- [just](https://just.systems/): タスクランナー。バージョンは `mise.toml` で固定。
- [Node.js](https://nodejs.org/): LTS。実際のバージョンは `mise.lock` で固定。

`mise install` でインストールします。`[tool_config]` に `locked = true` を設定しているので、このリポジトリのツールは `mise.lock` にないバージョンだとインストールされません（個人の mise 設定のツールには影響しません）。バージョンを上げるときは次のようにして、`mise.toml` と `mise.lock` の差分をコミットします。

- Node.js: `mise lock --bump node` で最新の LTS に更新する。
- just: `mise.toml` のバージョンを書き換えてから `mise lock` を実行する。

デッキで別のバージョンが必要な場合は、そのデッキのディレクトリに `mise.toml` を置いて上書きします。

## デッキの規約

- デッキはリポジトリ直下に `<deck-name>/` として置く。`<deck-name>` は英小文字・数字・ハイフンのみ（例: `2026-12-team-kickoff`）。
- 各デッキは自己完結させる。依存関係、設定ファイル、画像はすべてそのディレクトリの中に置く。
- 各デッキに `README.md` を置き、タイトル、使っているツール、ビルド・プレビュー方法を書く。
- Node 系ツールを使う場合は `package.json` に次のスクリプトを用意する。
  - `build`: 成果物を `dist/` に出力する
  - `dev`: ローカルプレビュー（任意）
