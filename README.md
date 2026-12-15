# 修士・博士論文の LaTeX テンプレート

初期設定は**修士論文・日本語・Results & Discussion を1章にまとめる形式**です。表紙と章構成は `main.tex`、本文は `chapters/` の中で編集します。

## 1. PDF を作る

[Overleaf](#overleaf) か [自分の PC](#local) のどちらかを選びます。表紙と目次が表示されたら「2. 表紙を作る」に進んでください。

<a id="overleaf"></a>
### Overleaf を使う

1. [Overleaf](https://www.overleaf.com/project) で **New Project → Upload Project** を選び、ZIP を解凍せずにアップロードします。
2. **Settings → Compiler** で **LuaLaTeX** を選びます。**Main document** は `main.tex` です。
3. **Recompile** を押します。

<a id="local"></a>
### 自分の PC で書く（VS Code）

**ZIP を解凍**して、次の手順で準備します。

1. 下の表から自分の OS に合った LaTeX 環境をインストールします。
2. [VS Code](https://code.visualstudio.com/) に拡張機能 [LaTeX Workshop](https://marketplace.visualstudio.com/items?itemName=James-Yu.latex-workshop) を入れます。
3. VS Code の **ファイル → フォルダーを開く** で、`main.tex` が入っているフォルダを開きます。フォルダごと開くと、同梱の `.vscode/settings.json` が読み込まれます。
4. `main.tex` を開き、`F1` で **LaTeX Workshop: Build with recipe** を検索し、**LuaLaTeX (latexmk)** を選びます。
5. 同じフォルダにできた `main.pdf` を開きます。次回からは `main.tex` を開いて `Ctrl + Alt + B` でビルド、`Ctrl + Alt + V` で PDF を表示できます（Windows・Linux）。

| OS | インストールするもの |
|---|---|
| Windows | [TeX Live](https://tug.org/texlive/windows.html) のフル版 |
| macOS | [MacTeX](https://tug.org/mactex/) のフル版 |
| Ubuntu・Debian（WSL を含む） | ターミナルで `sudo apt update && sudo apt install texlive-full` を実行 |

すでに環境がある方は、LuaLaTeX、LuaTeX-ja、原ノ味フォント、TeX Gyre、latexmk、BibTeX が使えるか確認してください。WSL でビルドする場合は、[WSL 拡張機能](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-wsl) でフォルダを開き、LaTeX Workshop も WSL 側に入れます。

**ターミナルからビルドする場合**は、`main.tex` のあるフォルダで次のコマンドを実行します。他のエディタで書く場合も同じです。

```sh
latexmk -lualatex main.tex
```

**Docker を使う場合**は、PC に TeX Live を入れずに同梱の Dev Container を使えます。Docker を起動し、VS Code に [Dev Containers](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers) を入れます。手順3のあとに `F1` → **Dev Containers: Reopen in Container** を実行し、起動したら手順4に進みます。

## 2. 表紙を作る

`main.tex` の先頭行で学位・言語・章構成を選びます。初期設定のままなら変更は不要です。

```latex
\documentclass[master,japanese,combined]{thesis}
```

- 博士論文なら `master` を `doctoral` に変更します。
- 英語で書くなら `japanese` を `english` に変更します。
- Results と Discussion を別々の章にするなら `,combined` を削除します。

続いて、同じファイルの `{ }` の中を自分の情報に書き換えます。

```latex
\title{和文の論文題目}
\englishtitle{English Thesis Title}
\author{山田　太郎}
\admissionyear{令和7}
\laboratory{〇〇研究室}
\supervisor{〇〇　〇〇　教授}
```

修士の表紙には選択した言語の題目が載ります。「年度入学」は自動で付くので、入学年だけを入力します。博士の表紙には英文題目・和文題目・氏名を使います。

## 3. 本文を書く

例えば「材料と方法」は `chapters/09-materials-and-methods.tex` に書きます。先頭の章見出しを残し、**`\field{材料と方法を記入}{Insert materials and methods here.}` は丸ごと消して**本文に置き換えます。

```latex
\thesischapter{Materials and Methods}

\topic{使用したデータ}
本研究では、以下のデータを使用した。

\subtopic{選定基準}
解析対象は次の基準で選定した。
```

`\topic` は「(1)」、`\subtopic` は「(1-1)」のように自動で番号が付きます。見本の `\topic{\bodytext{［節見出し］}{[Section heading]}}` も、上の例のように短く書き換えてください。段落を分けるには空行を入れます。

| 書きたい内容 | `chapters/` 内のファイル |
|---|---|
| Results & Discussion（`combined` あり） | `05-results-and-discussion.tex` |
| Results と Discussion（`combined` なし） | `05-results.tex` と `06-discussion.tex` |
| 図・表 | `08-figures-and-tables.tex` |
| 材料と方法 | `09-materials-and-methods.tex` |

結果と考察は選んだ形式のファイルだけが PDF に反映されます。

## 4. Paperpile から文献を引用する

**ローカルの場合**は、[Paperpile から BibTeX 形式で書き出し](https://paperpile.com/h/export-bibtex-files/)、`main.tex` と同じフォルダに `references.bib` として保存します。文献を追加したら再度書き出して差し替えます。

**Overleaf の場合**は、次の手順で連携します。

1. Paperpile の **Workflows and Integrations → Overleaf Integration** で **Add** を押します。
2. 論文用のフォルダやラベルを選び、**Finish** を押して生成された URL をコピーします。
3. Overleaf の **New File → From External URL** に貼り付け、**`main.tex` と同じ階層に `references.bib`** という名前で追加します。

どちらの環境でも、本文で `\cite{` まで入力し、候補から文献を選びます。候補が出ないときは **Ctrl + Space** を押します。

```latex
先行研究で報告されている\cite{Smith2025}。
複数の報告がある\cite{Smith2025,Lee2024,Tanaka2023}。
```

例のキーは実際の引用キーに置き換えます。引用は句読点の前に置きます。番号は上付きになり、連続する3件以上は「1–3」のようにまとまります。

引用した文献だけが **References** に引用順で並びます。`11-references.tex` の編集は不要です。Paperpile で追加した文献が見つからない場合は、Overleaf で `references.bib` を開き、**Refresh** して再コンパイルします。

[Paperpile 公式の画像付き手順](https://paperpile.com/h/overleaf/)

## 5. 図を貼って本文から参照する

`main.tex` と同じ階層に `figures` フォルダを作り、画像を入れます。例えば `result.pdf` を貼るには、`08-figures-and-tables.tex` の図の見本を次のように書き換えます。

```latex
\begin{figure}[htbp]
  \centering
  \figimage[0.8\linewidth]{figures/result.pdf}
  \caption{条件ごとの測定結果}
  \label{fig:result}
\end{figure}
```

`0.8\linewidth` は本文幅の80%です。幅を省略すると行幅いっぱいに表示します。`\label` は `\caption` の後に置き、図ごとに違う名前を付けます。

本文のどの章からでも `\figref{fig:result}に示す。` と書けば「Fig. 1に示す。」と表示されます。図を追加しても番号は自動で更新されます。

### 2枚の画像を横に並べる

```latex
\begin{figure}[htbp]
  \centering
  \imagepanel{figures/a.pdf}{条件A}{fig:pair-a}\hfill
  \imagepanel{figures/b.pdf}{条件B}{fig:pair-b}
  \caption{条件の比較。\paneltag{fig:pair-a} 処理前。\paneltag{fig:pair-b} 処理後。}
  \label{fig:pair}
\end{figure}
```

`\imagepanel` の引数は順に「画像ファイル」「子図の説明」「子図のラベル」です。3枚並べる場合は各画像に `\imagepanel[0.31\linewidth]{...}{...}{...}` と幅を指定します。画像以外の内容を子図にする場合は `\figpanel{内容}{説明}{ラベル}` を使います。

| 書き方 | 表示例 |
|---|---|
| `\figref{fig:pair}` | Fig. 1 |
| `\figref{fig:pair-a}` | Fig. 1a |
| `\panelref{fig:pair}{fig:pair-a,fig:pair-b}` | Fig. 1a, b |
| `\paneltag{fig:pair-a}` | (a) |
| `\tabref{tab:one}` | Table 1 |
| `\eqref{eq:one}` | (1) |

「図1」「表1」と表示するには、`main.tex` の `% \japanesefigures` の先頭の `%` を消します。

## 6. その他の便利な書き方

**何度も使う名前**は、`main.tex` の `\begin{document}` より前で定義します。

```latex
\newmodel{\baselineModel}{Baseline-A}
```

本文では `\baselineModel{}` と書くと *Baseline-A* と表示されます。名称を変更するときは定義の1か所だけ直せば済みます。

| 書き方 | 表示例 |
|---|---|
| `\modelname{Variant-B}` | *Variant-B* |
| `\valrange{101}{200}` | 101 ∼ 200 |
| `\til 100` | ∼100 |

**補足資料**を付ける場合は、`main.tex` の `% \input{chapters/supplement}` の先頭の `%` を消し、`chapters/supplement.tex` に書きます。冒頭の `\thesissupplement` が図と表の番号をそれぞれ S1 から振り直します。
