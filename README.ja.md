# FS-A1MK2 KEYチェッカー

[English](README.md) | **日本語**

バージョン 1.0 — ディスクイメージは [Releases](https://github.com/MisoRamenMan/a1mk2-keychecker/releases) からダウンロードできます。

Panasonic FS-A1MK2 向けの、キーボードとジョイパッドの入力チェッカーです。
[HB-F1XV KEYチェッカー](https://github.com/MisoRamenMan/hbf1xv-keychecker) v1.0 をもとにしています。

FS-A1MK2 の実機で動作を確認しています。

![FS-A1MK2 KEYチェッカーの画面](docs/screenshot.png)

（画像はテスト用エミュレータの画面です。文字の形は実機と少し違います）

## 対応機種

| 機種 | 対応 |
|---|---|
| Panasonic FS-A1MK2 | 実機で確認済み |
| Panasonic FS-A1F | おそらく動きます（キー配置が同じと思われるため。実機を持っていないので未確認です） |

## できること

- **キーボード:** FS-A1MK2 の配置どおりに 88 キーを表示します。押している間は**赤**、一度でも押したキーは**緑**です。
  - 左右の SHIFT は中で同じ信号なので区別できません。1 回目の SHIFT で左、2 回目で右が緑になります（数は 1 キー）。
  - 幅の都合で SELECT は `SEL`、GRAPH は `GRP`、CAPS は `CAP` と書いています。`LAST:` には略さない名前が出ます。
- **入力文字の欄:** 押したキーの文字を画面下に表示します（SHIFT・CAPS 対応、BS で消去、RETURN で改行）。
- **ジョイパッド:** ジョイポート 1 / 2 の上下左右と A / B。
- **音:** 押すたびに PSG で音が鳴ります。
- **LED:** CAPS・かなキーで本体の LED が切り替わります。画面左下の赤い点は電源ランプの飾りです。
- **PAUSE:** 2 秒以上止めてから解除すると緑になります。PAUSE で CPU が止まり、時計 IC は動き続けることを前提にしています（88 キーの数と合格の条件には入りません）。
- **合格:** 全キーで `ALL KEYS OK`、パッドごとに `JOY1 OK` / `JOY2 OK`、全部で `ALL KEYS AND PADS OK` と出て、PSG 3 声のファンファーレが鳴ります。
- **終了:** CTRL+STOP を 1 秒ほど押し続けると BASIC に戻ります（LED・画面モードを戻し、パレットは標準の色にします）。

## 使い方

FS-A1MK2 にはディスクドライブがないので、外付けドライブや ESERAMair などのディスク環境が必要です。

- `a1keychk.dsk`（720KB）から起動すると自動で始まります。
- ファイルで使うときは `A1KEYCHK.BIN` と `A1KEYCHK.BAS` をディスクに置き、BASIC で `RUN"A1KEYCHK.BAS"` を実行します。

## ビルド

```powershell
.\build.ps1 -Test
```

`build\A1KEYCHK.BIN` と `build\a1keychk.dsk` ができます。`-Test` を付けるとエミュレータで確認し、画面を `build\preview-*.png` に描き出します。
ESERAMair へは `.\tools\upload-eseram.ps1` で書き込みます（MSX は BASIC の Ok で止めておくこと）。

## ライセンス

MIT ライセンスです（[LICENSE](LICENSE)）。同梱しているアセンブラ sjasmplus は BSD 3-Clause です（[THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md)）。
