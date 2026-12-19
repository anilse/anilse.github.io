# Anıl Sezgin — Personal Portfolio & CV

A minimalist dark-mode portfolio website and Typst CV for Anıl Sezgin, Lead AOSP/AAOS & BSP Engineer.

## Architecture

`data.json` is the single source of truth — both the website and CV read from it.

```
├── data.json                  # All CV data (single source of truth)
├── index.html                 # Portfolio website (reads data.json)
├── styles.css                 # Static stylesheet (zero runtime CSS compiler)
├── og-image.png               # Social preview card (1200x630)
├── cv.typ                     # Typst CV source (reads data.json)
├── Anil_Sezgin_CV.pdf         # Compiled CV (no photo)
├── Anil_Sezgin_CV_Photo.pdf   # Compiled CV (with photo)
├── cv_photo_clean.jpg         # Portrait photo for CV photo variant
├── validate.py                # Validation script (JSON, HTML5, Typst, security)
├── validate.sh                # Shell wrapper (runs validate.py via uv)
├── wrangler.jsonc             # Cloudflare Workers Static Assets config
├── .githooks/                 # Shared git hooks
└── README.md
```

## Setup

After cloning, enable the shared pre-commit hooks:
```bash
git config core.hooksPath .githooks
```

### Install uv (Python package manager)

[uv](https://docs.astral.sh/uv/) powers the pre-commit validation pipeline. Dependencies (like `html5lib`) are declared inline in `validate.py` and resolved automatically — no virtualenv or `pip install` needed.

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh   # Linux / WSL / macOS
winget install --id astral-sh.uv                    # Windows
```

After installation, make sure `~/.local/bin` is in your `PATH` (the installer usually adds it to `~/.bashrc` automatically).

## Local Development

```bash
python3 -m http.server 8000
```
Then open [http://localhost:8000](http://localhost:8000).

## Compiling the CV

Install [Typst](https://typst.app):
```bash
# Linux / WSL — download binary to ~/.local/bin
curl -fsSL https://github.com/typst/typst/releases/download/v0.14.2/typst-x86_64-unknown-linux-musl.tar.xz \
  | tar -xJ --strip-components=1 -C ~/.local/bin/

# Windows
winget install --id Typst.Typst

# macOS
brew install typst
```

Compile:
```bash
typst compile cv.typ Anil_Sezgin_CV.pdf
typst compile cv.typ Anil_Sezgin_CV_Photo.pdf --input photo=true
typst compile cv.typ Anil_Sezgin_CV_US.pdf --input us=true   # US Letter, open to relocation (gitignored)
```

## Deployment

Hosted on **Cloudflare Workers** (Static Assets via `wrangler.jsonc`) at [anilsezgin.dev](https://anilsezgin.dev). Auto-deploys on push to `main`.

## Tech Stack

- **HTML5 + Static CSS + Vanilla JS** — Portfolio website (zero build step, zero FOUC)
- **Typst** — CV typesetting
- **uv** — Python script runner for validation
- **data.json** — Shared data between website and CV
