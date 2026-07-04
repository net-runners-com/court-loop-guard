# court-loop-guard

Claude Code (Opus 4.8) の **malformed tool-call ループ（通称 "court-loop"）** を防ぐガードフックを、そのまま配布・再利用できるようにパッケージ化したプラグインです。

参考: https://zenn.dev/shotakada/articles/claude-code-opus48-court-loop

## 何をするか

`UserPromptSubmit` フックで、毎ターンのプロンプト送信時に短いガード指示を `additionalContext` として注入します。これにより Opus 4.8 が tool call の前に余計なトークン（`court` / `count` / `call` など）を出して壊れたツール呼び出しを繰り返すループに入るのを抑止します。

注入される指示の要点:

1. ツールを使う返信では、**まずツール呼び出しを先頭に出す**（説明は後）
2. 呼び出しの前に `court` / `count` / `call` などの余計なトークンを付けない
3. 引数が大きい・日本語を含む場合は **1ターン1ツール呼び出し**にして引数を最小に保つ

## 構成

```
court-loop-guard/
├── .claude-plugin/
│   ├── plugin.json        # プラグイン定義（hooks を参照）
│   └── marketplace.json   # このリポジトリを marketplace として使うための定義
├── hooks/
│   └── hooks.json         # UserPromptSubmit -> scripts/court-guard.sh
├── scripts/
│   └── court-guard.sh     # additionalContext を出力する本体
└── README.md
```

## インストール

### 方法A: ローカルの marketplace として追加

```
/plugin marketplace add /Users/hirotodev0622i/.superset/projects/court-loop-guard
/plugin install court-loop-guard@court-loop-guard
```

### 方法B: GitHub 公開後

```
/plugin marketplace add net-runners-com/court-loop-guard
/plugin install court-loop-guard@court-loop-guard
```

インストール後、フックはプラグインが有効なプロジェクトすべてで自動的に動きます。

## 手動での確認

```
scripts/court-guard.sh
```

を実行すると、注入される JSON がそのまま出力されます。

## アンインストール

```
/plugin uninstall court-loop-guard@court-loop-guard
```

## ライセンス

MIT
