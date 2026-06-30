---
name: kana-convert
description: Use when preparing a read-aloud manuscript for Irodori TTS and some kanji, proper nouns, alphabet/foreign words (横文字), numbers, units, or symbols may be misread by the speech model. Converts only the risky parts to kana, leaving normal kanji intact, and writes the result to a sibling .kana file.
---

# kana-convert

## Overview

Irodori TTS reads normalized text directly (no G2P / no furigana stage), so the
only way to fix a wrong reading is to rewrite the input. This skill rewrites a
manuscript so the TTS reads it as intended — **opening only the parts likely to
be misread into kana, and leaving normal kanji as-is** (kanji carries word
boundaries and accent cues; converting everything to kana flattens prosody).

## When to Use

- Preparing a script for `Irodori-TTS` (`gradio_app.py` / `gradio_app_voicedesign.py`).
- A draft contains proper nouns, alphabet/foreign words, numbers, units, or
  ambiguous-reading kanji that the model may pronounce wrong.

Not for: full romanization, full kana transcription, or pronunciation dictionaries.

## Conversion Policy

Open **only the risky parts**. Keep common, unambiguous kanji.

| Target | Action | Example |
|---|---|---|
| Alphabet / foreign words (横文字) | spell out in **katakana** | API → エーピーアイ |
| Ambiguous-reading kanji, proper nouns (人名/地名) | open to **hiragana** with the context-correct reading | 行った → おこなった |
| Numbers, counters, units, symbols | read out in kana | 3個 → さんこ、10km → じゅっキロ、% → パーセント |
| Common, unambiguous kanji | **leave as-is** | 今日、設計 stay as kanji |

- Kana choice: foreign words → katakana; Japanese readings → hiragana.
- Preserve punctuation, line breaks, dialogue brackets, and emoji — do not alter
  the manuscript's layout; only change readings.

## Workflow

1. Receive an input file path (e.g. `prompts/draft.txt`). If no path is given, ask for one.
2. Read the file. If it does not exist, report the error and stop (write nothing).
3. Apply the Conversion Policy to produce the rewritten text.
4. Determine the output path by inserting `.kana` before the extension:
   `prompts/draft.txt` → `prompts/draft.kana.txt`; `draft.md` → `draft.kana.md`.
   If the output already exists, confirm before overwriting.
5. Write the rewritten text to the output file.
6. In the chat (not the file), show a **change list** of `original → reading` so
   the user can verify. If nothing needed changing, write the file unchanged and
   report "変更なし".

Keep the file body clean (just the manuscript); the change list lives only in chat.

## Example

Input `prompts/draft.txt`:

```
今日はAPIの設計を行った。費用は3000円。
```

Output `prompts/draft.kana.txt`:

```
今日はエーピーアイの設計をおこなった。費用はさんぜんえん。
```

Change list (shown in chat):

| 元 | 読み |
|---|---|
| API | エーピーアイ |
| 行った | おこなった |
| 3000円 | さんぜんえん |

「今日」「設計」「費用」は読みが明確なので漢字のまま。

## Common Mistakes

- **Converting everything to kana.** Flattens word boundaries/accent — only open risky parts.
- **Romaji instead of katakana** for foreign words (use エーピーアイ, not API/eipiai).
- **Guessing proper-noun readings silently.** If a name's reading is genuinely
  unknown, flag it in the change list and ask rather than guessing.
- **Editing layout/punctuation.** Change readings only; keep line breaks and brackets.
- **Re-converting a `*.kana.*` file.** Warn that the input is already converted.
