FROM python:3.12-slim

# ffmpeg + fonts for burned-in captions
RUN apt-get update && apt-get install -y --no-install-recommends \
    ffmpeg fonts-liberation fonts-dejavu-core ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# JavaScript runtime used by yt-dlp for YouTube
COPY --from=denoland/deno:bin /deno /usr/local/bin/deno

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Pre-download the small Whisper model (build continues if this fails)
RUN python -c "from faster_whisper import WhisperModel; WhisperModel('tiny', device='cpu', compute_type='int8')" || true

COPY app.py .
ENV HOST=0.0.0.0 PYTHONUNBUFFERED=1
EXPOSE 10000

# One worker: job state lives in memory
CMD gunicorn app:app --workers 1 --threads 8 --timeout 120 --bind 0.0.0.0:${PORT:-10000}
