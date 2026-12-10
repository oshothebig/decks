# decks

A collection of slide decks authored and managed as code.

スライドを管理するリポジトリです。デッキごとにディレクトリを分けて、そのディレクトリごとに使うツールを決めてスライドを作成します。

[Marp](https://marp.app/), [Slidev](https://sli.dev/), [Peitho](https://github.com/mizzy/peitho) などを使うのを想定しています。

## ディレクトリ構成

```
.
├── <deck-name>/            # 1 デッキ = 1 ディレクトリ
│   ├── .deck               # デッキのディレクトリであることを示す空のマーカーファイル
│   ├── README.md           # 概要、使っているツール、ビルド方法
│   ├── package.json        # ツールと "build" スクリプト（Node 系ツールの場合）
│   └── ...                 # スライド本体、画像など
├── .claude/
│   ├── settings.json       # Claude Code のプロジェクト設定
│   └── scripts/
│       └── cloud-session-start.sh # Claude Code の SessionStart フック
├── .templates/
│   └── deck/               # just new で使うデッキの雛形
├── .editorconfig           # エディタ共通の書式設定（文字コード、改行、インデント）
├── AGENTS.md               # AI エージェント向けの作業ルール
├── CLAUDE.md               # AGENTS.md を読み込むだけのファイル
├── justfile                # リポジトリ共通のタスク（just）
├── mise.toml               # リポジトリ共通の開発ツール
└── mise.lock               # mise が解決したツールのバージョンを固定するロックファイル
```

## 開発ツール

リポジトリ共通の開発ツールは [mise](https://mise.jdx.dev/) で管理します（`mise.toml`）。

`mise install` でインストールします。バージョンは `mise.lock` で固定されるので、勝手に変わりません。ツールを追加・更新したら、`mise.toml` と `mise.lock` の差分をコミットします。

デッキで別のバージョンが必要な場合は、そのデッキのディレクトリに `mise.toml` を置いて上書きします。

## デッキの追加

`just new <deck-name>` で、`.templates/deck/` をコピーしてリポジトリ直下に `<deck-name>/` を作り、マーカーファイル `.deck` を置きます。雛形自体がデッキと誤認されないよう、`.deck` は雛形に含めていません。ツールは作成後にデッキの中で選んでセットアップします。

## デッキの規約

- デッキはリポジトリ直下に `<deck-name>/` として置く。`<deck-name>` は英小文字・数字・ハイフンのみ（例: `2026-12-team-kickoff`）。
- 各デッキの直下に空のマーカーファイル `.deck` を置く。
- 各デッキは自己完結させる。依存関係、設定ファイル、画像はすべてそのディレクトリの中に置く。
- 各デッキに `README.md` を置き、タイトル、使っているツール、ビルド・プレビュー方法を書く。
- Node 系ツールを使う場合は `package.json` に次のスクリプトを用意する。
  - `build`: 成果物を `dist/` に出力する
  - `dev`: ローカルプレビュー（任意）
