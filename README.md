# Shorts Maker

Turn a YouTube link into vertical shorts. Paste a link, and the app picks the most-replayed moments, cuts them, adds a blurred background and (optionally) auto captions.

## Features

- **Best moments first:** uses YouTube's "most replayed" heatmap to pick the clips (falls back to evenly spaced clips when there is no heatmap).
- **Platform presets:** YouTube Shorts (9:16), Instagram Reels (9:16, captions placed higher) and Instagram Feed (4:5).
- **Blur background or center crop** for 16:9 sources.
- **Auto captions** with Whisper (`faster-whisper`, runs on CPU).
- **Fast and light:** downloads only the needed segments, burns captions and layout in a single ffmpeg pass, runs one job at a time.
- Simple web UI with live preview, progress, and cancel.
- Optional `uploader.py` posts one short from a folder to your YouTube channel on a schedule.

## Requirements

- Python 3.9+
- [ffmpeg](https://ffmpeg.org/) available in your PATH

## Install

```bash
pip install -r requirements.txt
```

## Run

```bash
python app.py
```

Open http://localhost:5000, paste a YouTube link, pick a platform and style, and click **Generate shorts**. Clips are saved in the `output/` folder.

Use a bigger Whisper model for better captions (slower):

```bash
# Windows PowerShell
$env:WHISPER_MODEL="base"; python app.py

# macOS / Linux
WHISPER_MODEL=base python app.py
```

The first run with captions enabled downloads the Whisper model (about 75 MB for `tiny`).

## Auto upload to YouTube (optional)

`uploader.py` uploads the oldest video from a folder every N hours.

1. Create an OAuth client (Desktop app) in Google Cloud, enable **YouTube Data API v3**, and save the JSON as `client_secret.json` next to the script.
2. `pip install -r requirements-uploader.txt`
3. `python uploader.py` (the first run opens a browser to sign in).

Environment variables: `SHORTS_DIR`, `INTERVAL_HOURS`, `PRIVACY`, `ANTHROPIC_API_KEY` (AI-written titles), `CAPTION_LANG`, `USE_WHISPER`.
Never commit `client_secret.json`, `token.json` or API keys. They are already in `.gitignore`.

## Notes

- Only use videos you own or have permission to reuse. You are responsible for following YouTube's and Instagram's terms and copyright rules.
- YouTube may restrict API uploads from unaudited projects to private until the project passes an audit.
