# Godot 4 Console Glyphs Free (PS5 / Xbox / Switch / Keyboard)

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
