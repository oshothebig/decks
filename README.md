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
│       ├── cloud-setup.sh  # Claude Code クラウド環境のセットアップスクリプト
│       └── cloud-session-start.sh # Claude Code の SessionStart フック
├── .github/workflows/      # GitHub Actions
├── AGENTS.md               # AI エージェント向けの作業ルール
└── CLAUDE.md               # AGENTS.md を読み込むだけのファイル
```

## デッキの規約

- デッキはリポジトリ直下に `<deck-name>/` として置く。`<deck-name>` は英小文字・数字・ハイフンのみ（例: `2026-12-team-kickoff`）。
- 各デッキは自己完結させる。依存関係、設定ファイル、画像はすべてそのディレクトリの中に置く。
- 各デッキに `README.md` を置き、タイトル、使っているツール、ビルド・プレビュー方法を書く。
- Node 系ツールを使う場合は `package.json` に次のスクリプトを用意する。
  - `build`: 成果物を `dist/` に出力する（CI はこれを実行する）
  - `dev`: ローカルプレビュー（任意）

## CI（GitHub Actions）

`.github/workflows/build-decks.yml` が、変更のあったデッキだけを `npm ci && npm run build` でビルドし、`dist/` を成果物としてアップロードします。`package.json` のないデッキはスキップされます。手動実行（workflow_dispatch）では全デッキをビルドします。

## Claude Code で作業する

- **クラウド環境**: claude.ai/code の環境設定で、Setup script に [`.claude/scripts/cloud-setup.sh`](.claude/scripts/cloud-setup.sh) の内容を貼り付けてください（日本語フォントをインストールし、PDF 出力の文字化けを防ぎます）。
- **SessionStart フック**: `.claude/settings.json` から [`.claude/scripts/cloud-session-start.sh`](.claude/scripts/cloud-session-start.sh) を呼び、クラウドセッションでは各デッキの npm 依存関係をインストールします。ローカルでは何もしません。Claude プロジェクトのスレッドではリポジトリのフックが実行されないため、必要なら Claude にこのスクリプトを実行させてください。
