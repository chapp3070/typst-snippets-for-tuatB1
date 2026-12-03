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

各スニペットの中身は、下の「[スニペットの詳細](#スニペットの詳細)」で説明しています。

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

## スニペットの詳細

展開したあと、入力欄（プレースホルダー）があるスニペットでは、`Tab` キーで次の入力欄へ移動できます。

### `typ`：本文の書式設定

ファイルの先頭で展開します。表紙テンプレートの読み込みと、レポート本文の書式をまとめて設定します。展開後、カーソルは最後の行に移ります。

| 設定 | 内容 |
| :--- | :--- |
| 表紙テンプレートの読み込み | `@local/typst-cover-for-B1:0.1.0` から `tuat-report` を読み込みます。表紙は `pro` で作ります。 |
| 本文のフォント | 欧文は Times New Roman、和文は MS Mincho、サイズは 13pt です。 |
| 見出し | `1.`、`1.1.` の形式で番号を付け、フォントを Arial と MS Gothic にします。 |
| 見出しの直後の段落 | Typst は見出しの直後の段落を字下げしないので、見出しのあとに幅0の箱を置いて字下げさせています。`v(-0.65em)` で、箱のぶん空いた行間を元に戻します。 |
| 段落 | 1行目を1文字分（1em）字下げします。 |
| 太字（`*...*`） | Arial と MS Gothic で表示します。 |
| 図 | 番号を `1`、`2`、… の形式で付け、ページの上端に配置します。キャプションは Arial と MS Gothic です。 |
| ソースコードの図 | `code` で作るソースコードの図（`kind: "code"`）は上端に動かさず、書いた位置に置きます。長いコードはページをまたいで分割します。 |
| ページ番号 | 各ページに `1`、`2`、… の形式で付けます。 |

### `pro`：プログラミング定期レポートの表紙

`typ` のあとに展開します。表紙テンプレートの `programming-report`（定期的に課される本レポート）の表紙を作ります。各項目は表紙の次の欄に入ります。

| 項目 | 表紙の欄 |
| :--- | :--- |
| `department`、`report-title` | 表紙上部のタイトル（「知能情報システム工学科　レポート」） |
| `tasks` | 課題実施記録。1行ごとに番号（`num`）、年月日（`date`）、概要（`summary`）を書きます。6行まで書けます。 |
| `submissions` | レポート提出記録。1行ごとに区分（`type`、初回提出は `"初"`、再提出は `"再"`）、提出年月日（`date`）、期限年月日（`deadline`）を書きます。5行まで書けます。 |
| `eval-instruction` | 判定・指示欄。ふつうは空のままにします。 |
| `subject`、`teacher`、`grade`、`semester`、`credits` | 科目名、テーマ担当教員、学年、学期、単位 |
| `theme-number`、`theme` | テーマ番号とテーマ名 |
| `student-id`、`author` | 学籍番号と氏名。仮の値が入っているので、自分のものに書き換えてください。 |

`subject` には「プログラミングⅡ演習」、`teacher` には仮の名前が入っています。授業に合わせて書き換えてください。毎回の演習課題や工学基礎実験の表紙は、[表紙テンプレートの README](https://github.com/chapp3070/typst-cover-for-tuatB1) を見て `cover-type` と項目を書き換えます。

### `title`：中央揃えのタイトル

20pt の文字を中央揃えで入れます。展開すると `title` が選択された状態になるので、そのままタイトルを入力します。

### `code`：ソースコードの図

ソースコードをファイルから読み込んで、行番号付きの図として載せるためのスニペットです。1つのファイルで最初の1回だけ展開します。次の3つが入ります。

1. **関数 `include_code` の定義**：ファイルを読み込み、灰色の背景（角丸）の枠に入れて図にします。図の名前は「ソースコード」で、番号は画像の図とは別に数えます（ソースコード 1、ソースコード 2、…）。
2. **コードの表示設定**：コードを Consolas（和文は MS Gothic）の 9pt で表示し、各行の左に灰色の行番号を付けます。この設定は `include_code` 以外のコードブロック（` ``` ` で書いたもの）にも効きます。
3. **最初の呼び出し**：入力欄が2つあります。1つ目はファイルのパス、2つ目はキャプションに入れるファイル名です。2つ目は初期値の `.c` が選択された状態になるので、`main.c` のように入力すると「main.c のソースコード」になります。

`include_code` には次の引数を渡せます。

| 引数 | 内容 | 省略したとき |
| :--- | :--- | :--- |
| 1つ目（パス） | 読み込むファイルのパス。`.typ` ファイルのあるフォルダからの相対パスで書きます。 | 省略できません |
| `lang` | 色分けに使う言語名（`"python"`、`"java"` など） | `"c"` |
| `caption` | 図のキャプション | キャプションなし |

パスの初期値は `../../『プログラミングI演習』/` で、2つ上のフォルダを指しています。Typst はプロジェクトのルートフォルダより外にあるファイルを読めないので、ルートの外のファイルを読むときは、`typst compile --root <フォルダ>` や Tinymist の `tinymist.rootPath` 設定でルートを広げてください。

### `inc`：`include_code` の呼び出し

2つ目以降のソースコードを載せるときに使います。入力欄はパスとキャプションの2つです。`include_code` の定義が必要なので、同じファイルで先に `code` を展開しておいてください。

```typst
#include_code("sample.py", lang: "python", caption: [sample.py のソースコード])
```

### `imagin`：画像の図

画像を「図」として載せます（図 1、図 2、…）。入力欄はないので、展開したあとでキャプション（`"9-1の出力結果"`）と画像ファイル名（`"9-1.png"`）を書き換えます。`typ` の設定により、図はページの上端に配置されます。

---

## アンインストール

インストール先のフォルダから `typst-snippets-for-tuatB1.code-snippets` を削除します。
