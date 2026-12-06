# decks

A collection of slide decks authored and managed as code.

スライドをコードとして管理するリポジトリです。リポジトリ全体で使うスライドツールは決めず、デッキごとにディレクトリを分けて、そのディレクトリの中で好きなツール（Marp、Slidev、reveal.js など）を使います。

## ディレクトリ構成

```
.
├── decks/                  # スライドはすべてここに置く
│   └── <deck-name>/        # 1 デッキ = 1 ディレクトリ
│       ├── README.md       # 概要、使っているツール、ビルド方法
│       ├── package.json    # ツールと "build" スクリプト（Node 系ツールの場合）
│       └── ...             # スライド本体、画像など
├── scripts/
│   ├── cloud-setup.sh      # Claude Code クラウド環境のセットアップスクリプト
│   └── session-start.sh    # Claude Code の SessionStart フック
├── .claude/settings.json   # Claude Code のプロジェクト設定
├── .github/workflows/      # GitHub Actions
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
- `package-lock.json` はコミットする。`node_modules/` と `dist/` はコミットしない。

## 新しいデッキの始め方

```sh
mkdir -p decks/<deck-name> && cd decks/<deck-name>
npm init -y
# 例: Marp の場合
npm install --save-dev @marp-team/marp-cli
npm pkg set scripts.build="marp slides.md -o dist/index.html"
npm pkg set scripts.dev="marp -s ."
```

## CI（GitHub Actions）

`.github/workflows/build-decks.yml` が、変更のあったデッキだけを `npm ci && npm run build` でビルドし、`dist/` を成果物としてアップロードします。`package.json` のないデッキはスキップされます。手動実行（workflow_dispatch）では全デッキをビルドします。

## Claude Code で作業する

- 作業ルールは [AGENTS.md](AGENTS.md) にまとめています。`CLAUDE.md` はそれを読み込むだけです。
- **クラウド環境**: claude.ai/code の環境設定で、Setup script に [`scripts/cloud-setup.sh`](scripts/cloud-setup.sh) の内容を貼り付けてください（日本語フォントをインストールし、PDF 出力の文字化けを防ぎます）。
- **SessionStart フック**: `.claude/settings.json` から [`scripts/session-start.sh`](scripts/session-start.sh) を呼び、クラウドセッションでは各デッキの npm 依存関係をインストールします。ローカルでは何もしません。Claude プロジェクトのスレッドではリポジトリのフックが実行されないため、必要なら Claude にこのスクリプトを実行させてください。
