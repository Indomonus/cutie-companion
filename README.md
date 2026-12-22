# Cutie — Little AI Friend

An interactive, cel-shaded 3D sketchbook desktop-companion web game inspired by **Moopy** (**`m_o_o_p_y_33_`** / [`@moopy33_`](https://www.tiktok.com/@moopy33_))'s *Project Carousel* series.

> **Creator Credit (Repository Attribution):**  
> This is a fan-made interactive web tribute built with Three.js. All original inspiration, visual mood, and storytelling vibes behind *Project Carousel* belong to **`m_o_o_p_y_33_` (Moopy)**.
> - TikTok: [@moopy33_](https://www.tiktok.com/@moopy33_)
> - YouTube: [@moopy33](https://www.youtube.com/@moopy33)
> - Linktree: [linktr.ee/Moopy33](https://linktr.ee/Moopy33)

See [`MOOPY_NOTES.md`](MOOPY_NOTES.md) for detailed notes on all 14 TikTok videos from `@moopy33_` that inspired this project.

---

## Safe One-Click Setup & Run

When you download this repository, run the launcher for your OS:

### Windows
Double-click **`start.bat`**.

### macOS / Linux
```bash
chmod +x start.sh
./start.sh
```

Or run manually with Python 3:
```bash
python3 -m http.server 8090 --bind 127.0.0.1
```
Then open **`http://127.0.0.1:8090/cutie.html`** in Chrome or Edge.

### Safety Details
- **Zero admin permissions required** and **never auto-installs executables**.
- **Localhost only (`127.0.0.1`)** — the local server is never exposed to your network or the internet.
- **Minimal, pinned dependencies** — if `vendor/three/` is missing, the launcher only downloads the two official `three@0.169.0` ES module files (`three.module.js` and `OrbitControls.js`) over HTTPS from `cdn.jsdelivr.net`. With `vendor/three/` present, the game runs completely offline (unless you optionally click **Enable Smarter AI** to load a local WebLLM model via WebGPU).

---

## Features

- **Spacious Floating Sketchbook Island** — Wide circular floating island with a beveled underside rim and safe boundary clamping: Cutie **never** falls off, and clicking near/outside the border makes her walk to the inner rim, lean over cautiously, and peek down.
- **Unique Sun & Weather per Atmosphere** (in **Settings**):
  - **Sketch** — Crisp monochrome doodle sun (no halo), light gray clouds, and subtle gray paper motes.
  - **Bloom** — Warm golden sun with radiating halo, bright fluffy white clouds, golden pollen sparkles, and colorful butterflies.
  - **Winter** — Pale silver-blue winter sun with thin rays, cool blue-gray clouds, falling snow, glowing orange lantern with a perched bird, decorated tree, wide-brimmed hat, and gently orbiting **blue & red floating spirit orbs**.
- **Smooth Rounded Chibi Character** — Seamless curved indigo bob hair with tapered cheek-hugging locks, expressive 2D canvas anime faces (`neutral`, `annoyed`, `thinking`, `pout`, `happy`, `blush`, `smug`, `surprised`, `worried`), detached floating pom-pom hands, tiny hovering raincloud, floating hearts, and music notes.
- **Spread-Out Interactive Props**:
  - **Halftone Ball** — Click to roll & bounce it inside the island rim.
  - **Stackable Blocks & Upside-Down Bucket** — Click to stack into a 3-block tower topped by the bucket, or watch them topple.
  - **Mailbox & Letters** — Send letters from the **Journal** sidebar; envelopes appear beside the mailbox and persist in `localStorage`.
  - **Standing Mirror** — Click or ask her about her reflection.
  - **Spiral Pillar** — Click or ask about `"pillar"` / `"spiral"` / `"monolith"` / `"carousel"`; its etched spiral pulses softly blue with unique dialogues.
  - **Distant Gazebo** — Clickable quiet landmark on the horizon.
  - **Planted Flowers** — Plant colorful hand-drawn flowers with optional name labels (saved in `localStorage`).
  - **Butterflies** — Click or ask her to chase them in Bloom/Winter mode.
  - **Aligned Carousel Music Box** — Win reward with properly aligned rods, canopy trim ring, finial, ponies, rotating wind-up crank, and celesta lullaby.
- **Mini-Games & Smarter Tsundere XO Personality**:
  - **Tic-Tac-Toe (`XO`)** — Her biggest pride: live move banter, adorable dumb-logic excuses, dramatic pouts with a raincloud when losing, cheeky cheating governed by the **Mischief** slider, and smug music-note wins.
  - **Cup-and-Ball Shell Game** — Launch from **Journal** or type `"shell game"`. Smooth 3D arc shuffles with cheeky cheating.
  - **Guessing Game** — Type `"i'm thinking of something"` for a curious back-and-forth guessing game.
  - **Paper Airplane** — Launch from **Journal** or ask `"paper airplane"`.
- **Reset All From Start** — Safe two-click reset button in **Settings** clears saved flowers, letters, chat history, easel, blocks, ball, mini-games, AI session memory, camera, and resets the world back to Sketch mode.
- **Expressive Procedural Web Audio** — Emotion-shaped voice blips, cheeky smirk chuckles, tiny footsteps, surprise pops, raincloud sighs, mirror chimes, easel scribbles, block clacks, ball bounces, cup shuffles/lifts, mail chimes, flower pops, butterfly sparkles, and a music box lullaby.
- **Built-in Brain + Optional Local WebLLM AI** — Works instantly offline, or enable Qwen2.5 1.5B/3B locally via WebGPU in **Settings**.

---

## Controls

- **Type anywhere** — Talk to Cutie in the top monospace bar
- **Click grid** — Play Tic-Tac-Toe (`XO`)
- **Rub her head** — Pat her
- **Click props** — Easel, bench, ball, blocks, bucket, mailbox, letters, mirror, spiral pillar, gazebo, flowers, butterflies, music box, or the outer edge
- **Camera** — Left-drag to orbit · Right-drag or Arrow keys to pan · Scroll to zoom · `Shift+R` to reset

---

## Project Structure

```text
Cutie/
├── .gitignore         # Ignores OS, log, and editor files
├── .gitattributes     # Consistent LF/CRLF endings for scripts & source
├── cutie.html         # Main HTML entry file
├── style.css          # Sketchbook UI, bubbles, sidebars & animations
├── start.bat          # Safe Windows launcher (downloads Three.js if missing)
├── start.sh           # Safe macOS/Linux launcher (downloads Three.js if missing)
├── README.md          # Repo overview, safety notes & creator credits
├── MOOPY_NOTES.md     # Notes from all 14 @moopy33_ TikTok videos
├── vendor/
│   └── three/         # Pinned official Three.js 0.169.0 modules (offline ready)
└── js/
    ├── main.js        # Scene loop, games, raycasting, Reset All & UI wiring
    ├── world.js       # Floating island, suns, weather, props & mini-games
    ├── companion.js   # Chibi rig, curved bob hair, hat, orbs, hands & mood FX
    ├── expressions.js # Procedural 2D canvas anime facial expressions
    ├── ai.js          # Tsundere XO personality, guessing game & WebLLM brain
    └── audio.js       # Expressive procedural Web Audio & music box engine
```
