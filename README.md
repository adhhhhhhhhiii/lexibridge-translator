# LexiBridge — Language Translation Studio

A single-file translator UI (`index.html`, no build step) matching the reference design:
header nav, Translation Tone selector (Natural / Formal / Concise), source/target language
bar with swap and Translate, side-by-side source/translated panels with Listen, Clear and
Copy, character/word counters, Sample Phrases, and a History section.

## Run

**Easiest:** double-click `start.bat` — it starts a local server on port 8199 and opens
the app in your default browser.

**Manual:**

```powershell
cd C:\Users\HP\lexibridge-translator
python serve.py 8199
# then visit http://127.0.0.1:8199/index.html
```

You can also open `index.html` directly in a browser (all features work except live
API calls, which need an `http://` origin).

## Features

- **Languages**: Auto-detect plus English, Spanish, French, German, Italian, Portuguese,
  Dutch, Russian, Japanese, Korean, Chinese, Arabic, Hindi, Tamil, Bengali, Telugu,
  Malayalam, Marathi, Urdu, Turkish, Polish and Swedish.
- **Auto-detect**: lightweight script + keyword detection; the source header shows
  “Detected: &lt;language&gt;”.
- **Translation**: live APIs (Google GTX endpoint, MyMemory fallback). The 8 sample
  phrases use a built-in phrasebook so they preview instantly and work offline;
  Formal/Concise tones change their Spanish variants.
- **Audio**: text-to-speech (Listen/Stop) on both panels via `speechSynthesis`.
- **Extras**: Ctrl+Enter to translate, 5,000-char limit with counters, copy to clipboard,
  swap languages, and history saved in `localStorage` (click to restore, delete, or clear).
- **New Translation** button resets languages, tone and text.
- **Zoom**: header control `− 125% +` (70%–200%), persisted in `localStorage`; keyboard
  `Alt +` / `Alt -` / `Alt 0`. Defaults to 125% on desktop and 100% on phones.
- **Themes**: light by default, moon toggle for dark mode (`Ctrl + D`), persisted.

## Responsive

Full-screen and edge-to-edge on desktop (tested at 1440×900 and 1920×1080 — the page
never scrolls, panels scroll internally). On tablets the header wraps to two rows and the
language fields stack; below 620px the nav collapses to icons, inputs switch to 16px
(iOS auto-zoom safe) and the page scrolls vertically. Verified with zero horizontal
overflow at 390px.
