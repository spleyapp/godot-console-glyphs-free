# Godot 4 Console Glyphs Free (PS5 / Xbox / Switch / Keyboard)

<!-- SPLEY-HERO-START -->
[![SynthJuice + GodotConsoleKit — Pure WebAudio Procedural Game SFX & Godot 4 Console-Readiness Kit](./docs/preview.png)](https://synthjuice.netlify.app)

> **Live Browser Procedural SFX Studio & Console Kit Preview:** [synthjuice.netlify.app](https://synthjuice.netlify.app) · **100% Pure DSP (ZERO itch.io AI-Generated Tag!)** · **Sibling Visual VFX Studio:** [ShaderDrop](https://shaderdrop-studio.netlify.app)
> **Technical Deep Dive:** [Zero-AI Pure-DSP WebAudio 16-Bit WAVs, Free Godot 4 Console Porting & 60fps GLSL Shaders (DEV.to)](https://dev.to/spleyapp/zero-ai-pure-dsp-webaudio-16-bit-wavs-free-godot-4-console-porting-60fps-glsl-shaders-without-342j) · **All 9 Live Spley Tools:** [spleyapp.github.io](https://spleyapp.github.io/)
<!-- SPLEY-HERO-END -->

Drop-in Godot 4.3+ `InputGlyphManager.gd` + 12 crisp vector SVG button glyphs for **PlayStation 5 DualSense, Xbox Series X|S, Nintendo Switch, and Keyboard/Mouse** — riding the Dec 2026 free Godot console porting wave!

- **Live Interactive Synth & Console Kit Preview:** https://synthjuice.netlify.app
- **Zero AI-Generated Asset Risk:** 100% hand-authored typed GDScript + clean vector SVGs.

## Upgrade to the Full Godot 4 Console-Readiness Kit ($29) or Indie Polish Bundle ($49)
Get the complete certification suite at **https://synthjuice.netlify.app**:
- `ConsoleSaveGuard.gd` — Atomic crash-safe `.tmp -> .bak -> .sav` writes + SHA-256 corruption recovery + OS suspend/focus pause guard + 1.5s TRC save spinner timer.
- `SafeAreaHudController.gd` — 90% Title-Safe & 95% Action-Safe TV overscan margin container across 720p/1080p/4K.
- `SynthJuiceAudioPool.gd` + **120 studio-grade procedural 16-bit 44.1kHz stereo WAV game SFX** (ZERO itch.io AI-generated tag!).
- Complete **PS5 TRC / Xbox XR / Switch Lotcheck Pre-Certification Checklist**.

## Quick Install
1. Copy `addons/godot_console_glyphs_free/` into `res://addons/`.
2. Add `InputGlyphManager.gd` as an Autoload singleton in Project Settings.
3. Connect `InputGlyphManager.device_family_changed` and call `InputGlyphManager.get_glyph_texture("ui_accept")`.

<!-- SPLEY-UPGRADE-START -->
---

## Full SynthJuice + Godot 4 Console-Readiness Kit Breakdown

Built for the **Dec 2026 free Godot console porting wave** (PS5 / Xbox Series X|S / Nintendo Switch) with **zero AI-generated audio** (100% seeded WebAudio DSP math -> clean 16-bit 44.1kHz stereo WAVs):

| Pack | Price | Exact Included Deliverables |
| :--- | :---: | :--- |
| **Free Browser Studio + This Repo** | **$0 (MIT)** | Unlimited single WAV synthesis (16 game SFX presets) + free 12-SFX starter ZIP + `InputGlyphManager.gd` & 12 SVGs |
| **SynthJuice Pro Bulk & 120-WAV Pack** | **$19** | 120 pre-baked 16-bit 44.1kHz stereo WAVs + 10-variation batch generator + Godot/Unity/Phaser/Three.js AudioPool scripts |
| **Godot 4 Console-Readiness Kit** | **$29** | All 5 typed GDScript modules (`InputGlyphManager`, `ConsoleSaveGuard`, `SafeAreaHudController`, `SynthJuiceAudioPool`, `console_kit_plugin`), 22 SVGs & `TRC_LOTCHECK_CHECKLIST.md` |
| **Full Indie Game Polish Bundle** | **$49** | **BOTH** SynthJuice Pro 120-WAV Pack + complete Godot 4 Console-Readiness Kit + Commercial Studio License |
| **Custom Launch Trailer & Audio Sprint** | **$199** | 30s studio launch trailer + custom audio polish ([Book via Form](https://synthjuice.netlify.app) or [or@spley.app](mailto:or@spley.app)) |

**Need matching 60fps Godot 4 / Three.js / Unity shaders too?** Customize Holo Shields, Anime Ocean Water, Plasma Dissolve & Wind Grass live at **[ShaderDrop](https://shaderdrop-studio.netlify.app)** ([spleyapp/shaderdrop-free](https://github.com/spleyapp/shaderdrop-free)).

---

## More Live Spley Ventures Tools (Dec 2026)

Browse the unified storefront & paid-kit previews at **[spleyapp.github.io](https://spleyapp.github.io)** — all scanners are **100% read-only / client-side**, with instant non-custodial USDC/SOL unlocks, PayAI `x402` Base Mainnet APIs, and card/invoice or 24h DFY sprint requests via [or@spley.app](mailto:or@spley.app).

| Category | Live Tool | Free OSS CLI / MCP |
| :--- | :--- | :--- |
| **DeFi Vault Risk** | [VaultSentinel](https://vaultsentinel.netlify.app) — Morpho & Kamino real exit-liquidity radar | `npx -y github:spleyapp/vault-sentinel-mcp` |
| **Prediction Markets** | [OracleGuard](https://oracleguard.netlify.app) — Polymarket/Limitless UMA dispute & fake-arb auditor | `npx -y github:spleyapp/oracle-guard-mcp` |
| **Polymarket Tax** | [PolyTax8949](https://polytax8949.netlify.app) — Dec 31 tax-loss harvest & IRS Form 8949 / Koinly CSV | [spleyapp/polytax-8949-mcp](https://github.com/spleyapp/polytax-8949-mcp) |
| **MoR Migration** | [MoRSwitch](https://morswitch.netlify.app) — Lemon Squeezy Mar 31, 2027 shutdown switchboard & Kit | `npx -y github:spleyapp/ls-migrate-check` |
| **Shopify Compliance** | [ShopCliff](https://shopcliff.netlify.app) — Dec 8 `allowed_sources` & Jan 1 delisting auditor + 401 simulator | `npx -y github:spleyapp/shopcliff-check` |
| **CA SaaS & AI Tax** | [SB122Ready](https://sb122ready.netlify.app) — Jan 1, 2027 California SB 122 nexus & IaaS split calculator | [spleyapp/sb122-check](https://github.com/spleyapp/sb122-check) |
| **AI & n8n Hardening** | [StackBay Fortress](https://stackbay.netlify.app) — Post-Black-October hardened n8n & OpenClaw stacks | [n8n-hardened-railway](https://github.com/spleyapp/n8n-hardened-railway) · [agent-costguard-railway](https://github.com/spleyapp/agent-costguard-railway) |
| **3D / WebGL Shaders** | [ShaderDrop](https://shaderdrop-studio.netlify.app) — 60fps interactive Three.js/R3F/Godot/Unity shader studio | [spleyapp/shaderdrop-free](https://github.com/spleyapp/shaderdrop-free) |
| **Game SFX & Console** | [SynthJuice + GodotConsoleKit](https://synthjuice.netlify.app) — Pure WebAudio DSP SFX (0 AI tag) + Godot 4 console kit | [spleyapp/godot-console-glyphs-free](https://github.com/spleyapp/godot-console-glyphs-free) |

<!-- SPLEY-UPGRADE-END -->
