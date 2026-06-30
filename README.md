# irodori-tts-sample

[Irodori TTS](https://github.com/Aratako/Irodori-TTS)（ローカル実行できる日本語特化の音声合成 AI）を試すための、自分用の作業リポジトリです。

エンジン本体（`Irodori-TTS/`）はこのリポジトリには含めず、外部依存として `scripts/setup.sh` で取得します。ここで管理するのは、セットアップ/起動スクリプトや自分の実験メモ・プロンプト集だけです。

- 本家リポジトリ: https://github.com/Aratako/Irodori-TTS （MIT License）
- 参考記事: https://gigazine.net/news/20260607-irodori-tts-v3/

## 前提ツール

- Python / Git / [uv](https://docs.astral.sh/uv/)（Python パッケージ管理）

## セットアップ

```bash
./scripts/setup.sh
```

`Irodori-TTS/` を clone し、macOS（Apple Silicon）向けに `uv sync --extra cpu` を実行します。
CPU/MPS 用の標準 PyTorch wheel が入り、Apple GPU（MPS）が利用可能になります。

> 他環境では extra を変更してください: NVIDIA=`cu128` / AMD=`rocm` / Intel=`xpu` / CPU・macOS=`cpu`

## 起動

```bash
# 通常版（参考音声で声色指定）  -> http://localhost:7860
./scripts/run.sh

# VoiceDesign 版（説明文で声色指定） -> http://localhost:7861
./scripts/run.sh voicedesign
```

ブラウザを開いたら **Load Model** を押すとモデルがダウンロードされます（初回のみ）。

| モデル | サイズ | 用途 |
|---|---|---|
| `Aratako/Irodori-TTS-500M-v3` | 約 2.0GB | 通常版（参考音声で声色指定） |
| `Aratako/Irodori-TTS-600M-v3-VoiceDesign` | 約 2.5GB | VoiceDesign 版（説明文で声色指定） |

### 設定（macOS / Apple Silicon）

すべてデフォルトのままで OK。

- Model/Codec Device: `mps`（Apple GPU）
- Model/Codec Precision: `fp32`（MPS は fp32 のみ）

### 必須項目

- 通常版: **Text** のみ（参考音声アップロードは任意。無指定ならランダムな声）
- VoiceDesign 版: **Text** のみ（**Caption** に「落ち着いた低い男性の声」等の説明文で声色指定可。任意）

## ディレクトリ

```
irodori-tts-sample/
├── scripts/        # セットアップ・起動スクリプト
├── prompts/        # 自分の実験用テキスト・Caption 集
└── Irodori-TTS/    # エンジン本体（gitignore 済み・scripts/setup.sh で取得）
```
