# HighlightAI — Automated Sports Highlight Generation Portal

![HTML5](https://img.shields.io/badge/Frontend-HTML5%20%2B%20Tailwind%20CDN-38bdf8?style=flat-square)
![Node.js](https://img.shields.io/badge/Streaming-Node%20HTTP%20Range%20206-339933?style=flat-square&logo=node.js&logoColor=white)
![Sports](https://img.shields.io/badge/Datasets-Football%20%7C%20Cricket%20%7C%20Basketball%20%7C%20Tennis-f59e0b?style=flat-square)

**HighlightAI** is an interactive sports video highlight exploration and audio-visual cue visualization portal. It pairs real local match footage across four sports with synchronized STFT acoustic waveform overlays, motion-flow peak markers, computer-vision bounding-box labels, customizable highlight reel durations, and HTTP byte-range video streaming.

---

## What It Does

- **4 Sport-Matched Real Video Datasets (`assets/js/app.js`, `assets/videos/`)**
  - **Football / Soccer** (`football.webm` / `.mp4`) — penalty goals, knee slides, saves, and stoppage-time attacks.
  - **Cricket** (`cricket.webm` / `.mp4`) — cover drives, bowler release strides, boundary saves, and direct-hit appeals.
  - **Basketball** (`basketball.webm` / `.mp4`) — fast layups, pick-and-roll assists, 3-point arcs, and chasedown blocks.
  - **Davis Cup Tennis** (`tennis.webm` / `.mp4`) — forehand winners, topspin rallies, serves, and net volleys.
- **Audio-Visual Cue Timeline & Canvas Visualizer**
  - Renders a live animated HTML5 Canvas displaying acoustic decibel spikes (`+dB`), optical motion flow curves, and glowing highlight peaks.
  - Toggle between **Original Match** and **AI Highlight** views and jump directly to ranked events with bounding-box confidence tags (`98%–99%`).
- **Configurable Highlight Duration & Match Upload**
  - Filter or synthesize highlight reels across `5m`, `10m`, `15m`, `20m`, and custom duration ranges, plus preview uploaded full-match video files locally in the browser.
- **Byte-Range Video Streaming Server (`serve.js`)**
  - Custom Node.js HTTP server supporting `206 Partial Content` (`Range` / `Content-Range`) headers so seeking across `.mp4` and `.webm` streams works smoothly.

---

## Directory Layout

```text
sports-highlight-website/
├── index.html                    # Main landing & interactive demo portal (Tailwind CDN + Lucide)
├── assets/
│   ├── css/styles.css            # Dark neon theme, radial glows & grid overlays
│   ├── js/app.js                 # Sport datasets, event timelines, Canvas waveform & video controls
│   └── videos/                   # Local .mp4 and .webm match clips (football, cricket, basketball, tennis)
├── serve.js                      # HTTP server with Range/206 video streaming (default port 8765)
├── server.js                     # Alternate HTTP server
└── run.bat / run_website.bat / RUN_ON_ANY_PC.bat
```

---

## Environment & Launch

### Environment Variable
- `PORT` (optional): HTTP listening port for `serve.js` (defaults to `8765`).

### Quick Start (Windows)
Double-click **`run.bat`** (or `run_website.bat` / `RUN_ON_ANY_PC.bat`) to launch `serve.js` on port `8765` and open:
```text
http://127.0.0.1:8765
```

### Quick Start (CLI)
```bash
node serve.js
```
Then open `http://localhost:8765` in your browser. *(Serving over HTTP rather than opening `index.html` directly via `file://` is recommended so video Range seeking and audio controls operate cleanly.)*
