# Typst レポート用 VS Code スニペット (東京農工大学 知能情報システム工学科向け)

東京農工大学（TUAT）知能情報システム工学科の実験・演習レポートを Typst で書くための、VS Code 用スニペット集です。

`typ` と `pro` が入れるコードは、[Typst 表紙テンプレート](https://github.com/chapp3070/typst-cover-for-tuatB1)（`@local/typst-cover-for-B1:0.1.0`）を使います。先に表紙テンプレートをインストールしてください。

---

## スニペット一覧

| プレフィックス | 内容 |
| :--- | :--- |
| `typ` | 表紙テンプレートの読み込みと本文の書式設定（フォント、見出し番号、図の配置、段落の字下げ、ページ番号） |
| `pro` | プログラミング定期レポートの表紙（`cover-type: "programming-report"`） |
| `title` | 中央揃えのタイトル |
| `code` | ソースコードを図として載せる関数 `include_code` の定義、コードブロックに行番号を付ける設定、最初の呼び出し |
| `inc` | `include_code` の呼び出し |
| `imagin` | 画像の図（`9-1.png` を載せる例） |

---

## インストール（OS別・Git不要）

VS Code と Typst の拡張機能（Tinymist Typst など）を入れたうえで、環境に合ったコマンドを実行してください。Git のインストールは不要です。

### Linux、macOS

ターミナルで次のコマンドを実行します。

```bash
curl -fsSL https://raw.githubusercontent.com/chapp3070/typst-snippets-for-tuatB1/main/scripts/install.sh | sh
```

### Windows (PowerShell)

PowerShell で次のコマンドを実行します。

```powershell
iwr -useb https://raw.githubusercontent.com/chapp3070/typst-snippets-for-tuatB1/main/scripts/install.ps1 | iex
```

WSL 上のフォルダを Windows の VS Code で開いて作業する場合も、Windows の PowerShell でこのコマンドを実行してください。

### インストール先

インストーラーは、VS Code のユーザースニペットフォルダに `typst-snippets-for-tuatB1.code-snippets` を保存します。既存の `typst.json` などのファイルは変更しません。もう一度実行すると、このファイルを最新版で上書きします。

| OS | フォルダ |
| :--- | :--- |
| Windows | `%APPDATA%\Code\User\snippets` |
| macOS | `~/Library/Application Support/Code/User/snippets` |
| Linux | `~/.config/Code/User/snippets`（`XDG_CONFIG_HOME` を設定している場合は `$XDG_CONFIG_HOME/Code/User/snippets`） |

コマンドを使わずに入れる場合は、`typst-snippets-for-tuatB1.code-snippets` をダウンロードして上のフォルダに置きます。`typst.json` に同じプレフィックスのスニペットがあると、候補が重複して表示されます。

---

## 使い方

VS Code で `.typ` ファイルを開き、プレフィックスを入力して候補から選びます。

1. ファイルの先頭で `typ` を展開します。
2. 続けて `pro` を展開し、表紙の各項目を書き換えます。`student-id` と `author` には仮の値（`12345678`、`農工 太郎`）が入っているので、自分の学籍番号と氏名に書き換えてください。
3. ソースコードを載せるときは、最初の1つを `code` で入れ、2つ目以降は `inc` で入れます。
4. 図を入れるときは `imagin` を展開し、キャプションと画像ファイル名を書き換えます。

`typ` と `code` のフォント指定は、Windows に標準で入っているフォント（Times New Roman、MS Mincho、Arial、MS Gothic、Consolas など）を前提にしています。

---

## アンインストール

インストール先のフォルダから `typst-snippets-for-tuatB1.code-snippets` を削除します。
