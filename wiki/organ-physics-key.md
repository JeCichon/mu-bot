# Trickno · Organ — Physics Key
*Vocabulary and functions. The chain from card to sound. Last settled: Oct 31, 2026 (Color EQ phase 2: slots) (Phase A step 4 + presets + undo audit + 4b parts 1–3). This is the only copy.*

Status tags used throughout: **BUILT** (in organ.html) · **READING** (built as a readout; does not change the sound) · **AGREED** (decided, not built) · **PARKED** (later, on purpose) · **OPEN** (undecided) · **WEDGED** (hand-picked mapping, not derived from an equation).

---

## Principles
1. **Physics as accurate as possible inside the dream.** When a real law and a convenient shortcut disagree, the law wins. Shortcuts are labelled WEDGED.
2. **Two readings of one object, both true at once:** "this particle obeys Maxwell's equations" and "this particle belongs to Fire."
3. **Gravity does gravity; atmosphere does atmosphere.** Gravity accelerates everything equally. Drag and buoyancy come from the atmosphere (air density ρ; 0 = vacuum). Galileo's falling-together is simply the ρ = 0 case, not a separate rule.
4. **Every audio change is opt-in, default OFF.** Existing songs keep their sound.
5. **A color is one vector, not three filters.** R, G, B are not separate knobs.
6. **Emphasize mass, volume, density and shape first.** The color-vector readings (length, tilt, spin) come second, and can be assigned to a feature in RGB Particle Controls (unassigned by default).

---

## The chain (zoomed out)

```
CARD  (suit · number · step)
  │
  ▼
EFFECTIVE COLOR  (r,g,b — after the channel gradient)
  │
  ├──► COLOR VECTOR  (line from black to the color)                        READING
  │      ├─ length ──► radius ──► VOLUME
  │      ├─ tilt   ──► how far off the gray diagonal
  │      └─ spin   ──► direction (= hue)
  │
  ├──► HEIGHT ON THE GRAY DIAGONAL = mean(r,g,b)/255 ──► MASS              BUILT
  ├──► MASS ÷ VOLUME ──► DENSITY                                           READING
  ├──► CMYK ──► envelope seeds  (C Attack · M Decay · Y Sustain · K Release)
  └──► HUE + LIGHTNESS ──► PITCH  (pitch class + octave)

SUIT ──► SHAPE (Platonic solid ──► Cd, k, corners)                         READING
     └─► MATERIAL FAMILY  (resonance · damping · excitation · harmonics)   PARKED

STRIKE  (the organ's charge = step velocity × channel volume)
  │
  ▼
ENERGY INTO PARTICLE ──► MOMENTUM p = √(KE² + 2·KE·m·c²)/c             READING
  │      (matter → Newton · mass 0 → light, p = KE/c · speed never passes c)
  ├──► FORCE = Δp ÷ Δt   (Δt = the attack time; F = m·Δv/Δt for matter)    READING
  └──► LAUNCH v₀ ──► FLIGHT in gravity g + atmosphere ρ                    BUILT (opt-in)
         weight (m − ρV)g · terminal v √(2|W|/ρCdA) · peak height · coast τ
         │
         │   compared with a REFERENCE particle (mid-gray cube, Earth air, struck at 0.7) that keeps your ADSR exactly:
         ├─ Resistance (decay)  = your Decay   × τ/τ_ref   (limited ×⅓ … ×3)
         ├─ Inertia (release)   = your Release × τ/τ_ref   (same limits)
         ├─ Terminal Velocity   = your Sustain × s/s_ref,  s = min(1, TV/v₀)
         └─ floater + "Floaters rise" ──► sustain swells from v₀/TV up to the peak
  │
  ▼
PARTICLE RESPONDS
  ├─ envelope     CMYK seeds + ΔtRTVI sliders  (blend · opacity)            BUILT
  ├─ gravity      pulls sustain down; mass raises lift cost, stretches release   BUILT
  ├─ atmosphere   drag + buoyancy; terminal velocity from the equation     AGREED
  └─ controls     R · G · B · length · tilt · spin → any feature (drop-downs)   BUILT
  │
  ▼
SOUND  (pitch · suit waveform · gain curve · pan)
```

**Dollars and cents.** Mass = K + cents. **K** = `1 − max(r,g,b)/255` is the whole dollar: the weight a color is guaranteed from how far it sits from white. The **cents** = `max − mean` are the extra weight saturation adds, the texture of the mass. Pure grays have no cents. K stays the CMYK reading (and Inertia's envelope slot); mass is the diagonal height, and mass ≥ K always.

---

## Vocabulary

**Particle and color**
| Term | Meaning | Status |
|---|---|---|
| Sound particle | One triggered card note | BUILT |
| Effective color | The card's color at that step, after the channel gradient | BUILT |
| Color vector | Line from black (0,0,0) to the effective color | READING |
| Length | Vector length as a 0–1 sphere radius: distance from black ÷ 441.7. Scales the shape. Any further job undecided | READING |
| Tilt | Angle between the vector and the gray diagonal, in degrees. 0° = pure gray. Black has none | READING |
| Spin | Angle around the gray diagonal, 0–360°. Red 0 · yellow 60 · green 120 · cyan 180 · blue 240 · magenta 300. Pure grays have none. Within ~1.1° of ordinary HSV hue everywhere | READING |
| CMYK reading | Subtractive, matter: what the particle **is** | BUILT |
| RGB reading | Additive, spirit: what the particle is **doing** | BUILT (as RGB Particle Controls) |

**Properties**
| Term | Meaning | Status |
|---|---|---|
| Mass | `1 − mean(r,g,b)/255`, the height down the gray diagonal. Black 1, white 0 (only white; deck has 1 zero-mass card, 56 distinct masses) | BUILT (shapes Gravity) |
| K | `1 − max(r,g,b)/255`. The whole-dollar part of mass; the CMYK black. `mass = K + cents` | BUILT |
| Cents | `max − mean`. The extra mass from saturation | READING |
| Volume | `k × (R / circ)³`, sphere model. Unit sphere: radius 1 at white. Biggest possible = white Major, 2.785 | READING |
| Density | `mass ÷ volume`. Infinite at pure black, 0 at white | READING |
| Shape | The suit's Platonic solid, with its corner count, Cd and how much of its sphere it fills | READING |
| Cd | Drag coefficient of the shape | AGREED |
| Material | Suit's material family | PARKED |

**Forces and envelope**
| Term | Meaning | Status |
|---|---|---|
| Strike | The organ's charge into the particle, like a piano hammer. Size = `vol` (velocity × channel volume) | BUILT |
| Strike energy (KE) | Energy the strike delivers, from `vol`, floor 0.05 | BUILT (feeds Gravity lift) · READING |
| c | The organ's speed of light. `c² = 1000` organ units, a tuning constant. Nothing moves faster | READING |
| Momentum (p) | `√(KE² + 2·KE·m·c²) / c`. One equation for matter and light | READING |
| Δt | The Attack slider. How long the organ takes to push the particle (ms). Replaces the old "Force" label | BUILT (label) |
| Force (F) | **Derived, not a control.** `F = Δp ÷ Δt`. For matter `F = m·Δv/Δt`; for light `F = E/(c·Δt)`. Shown in the ΔtRTVI pane and the Physics table | READING |
| Regime | Matter-like (v ≪ c) or light-like (v/c ≥ 0.5). White is light; the rest of the deck is matter | READING |
| Height | How high the strike lifts the particle. In vacuum `h = E/(mg)` | AGREED |
| Gravity (g) | Same acceleration for everything. Presets Moon / Mars / Earth / Jupiter / Sun | BUILT |
| Atmosphere (ρ) | Air density, its own tile under Physics Engine. Vacuum 0 · Mars 0.02 · Jupiter 0.16 · Earth 1.225 · Titan 5.3 · Venus 65 kg/m³. Its controls: ρ · Physics Depth · Mass Unit · Floaters Rise | BUILT (default OFF) |
| World | Preset that sets gravity and air together: Earth · Moon · Mars · Jupiter (1 bar) · Titan (g 1.352, ρ 5.3) · Venus. Either can still be edited alone (shows as Mixed) | BUILT |
| Physics Depth | Atmosphere's strength, like ΔtRTVI opacity. 0% = exactly the sound without it; 100% = your ADSR fully scaled by the flight ratios; between = breakpoints mixed | BUILT |
| Reference particle | Mid-gray cube at strike 0.7 in Earth air, mass unit 1. It keeps your ADSR exactly; every other card is scaled by how its flight differs from it | BUILT |
| Flight plot | Height (or speed) over time for each card, integrated from `m·dv/dt = −mg + ρVg − ½ρCdA·v|v|`. Analysis only; it matches the closed-form vacuum peak to 0.01% | BUILT (reading) |
| Mass Unit | Multiplies every card's mass against the air (log slider, default 1). Moves the sink / float line without changing the atmosphere. Does not touch Gravity layer 1 | BUILT |
| Floaters Rise | ON: a card lighter than the air starts at launch speed and accelerates up to terminal velocity, so its sustain swells. OFF: it sustains at that speed | BUILT (default OFF) |
| Buoyancy | `ρ·V·g` upward. A card less dense than the air floats (30 of 78 on Earth at mass unit 1) | BUILT (via flight) |
| Net weight | `W = (m − ρV)·g` | READING |
| Peak height | vacuum `v₀²/2g`; with air `(TV²/2g′)·ln(1+v₀²/TV²)`, `g′ = |W|/m` | READING |
| Coast time τ | `2m/(ρ·Cd·A·v₀)`. Quadratic drag: `v = v₀/(1+t/τ)`. (The exponential in older notes is the slow-speed, linear-drag case) | READING |
| Drag | `F = ½ρ·Cd·A·v²`, with A = π·R² (the particle's sphere silhouette) | READING |
| Resistance | Decay. Fluid drag opposing motion | BUILT |
| Terminal Velocity | Sustain. Where drive = drag. `TV = sqrt(2F / ρCdA)` | BUILT as a slider · equation AGREED |
| Inertia | Release. Momentum after the drive stops | BUILT |
| Lift cost | What mass and gravity charge the strike: `mass · gNorm · depth · 0.6` | BUILT (tuning constant) |
| Release stretch | Heavier rings longer: `R × (1 + mass · 1.2)` | BUILT (tuning constant) |
| Sag | Gravity pulling the sustain down: `gNorm · depth · 0.22` | BUILT, WEDGED |
| Opacity | ΔtRTVI strength. 100% = full blend · 0% = exactly as if ΔtRTVI were off | BUILT |
| Blend | How ΔtRTVI mixes with the card's own envelope: normal / multiply / screen / overlay | BUILT |
| RGB Particle Controls | The old RGB Particle, opened up. Six numbers read from each card's color (R, G, B, length, tilt, spin), each with a drop-down for the feature it drives and its own amount; Influence scales all. Defaults: R→Peak, G→Pan, B→Sustain, the rest unassigned. Features: Peak · Sustain · Pan · Attack (Δt) · Decay · Release · Pitch (detune). Above the middle of a range pushes one way, below the other. No graph: you hear it | BUILT, WEDGED strengths (±30% peak, +35% sustain, ±0.2 pan, ×½…×2 times, ±50¢) |
| Effects Lab | Only one channel's Lab is open at a time. Lab background `#0f0f13` | BUILT |
| Physics Engine | Master switch for physics. Its pane shows each card's particle readout | BUILT |

**Interface**
Effects Lab (button + list) · effect tile · pane · graph · particle readout · **+** add · **×** remove.

---

## Functions (the machine's parts)
| Stage | Function | Does | Status |
|---|---|---|---|
| Color | `getEffectiveColor(track,n,si,stepCount)` | card + step → color after gradient | BUILT |
| Color | `toCMYK(r,g,b)` | color → C, M, Y, K | BUILT |
| Mass | `cardMass(col)` | `1 − mean(r,g,b)/255` | BUILT |
| Flight | `flightProps(col,suit,vol,channel,g,rho,massUnit)` | → net weight, launch speed, peaks, terminal v, coast τ, floats/sinks/light | BUILT |
| Flight | `flightEnvelope(f,rise,base)` | flight ratios vs the reference → your sustain, decay, release scaled (and whether it swells) | BUILT |
| Flight | `flightTrajectory(f,g,rho,T)` · `buildFlightPlot` | RK4 motion of one card; the Atmosphere pane's height/speed plot | READING |
| **Shape** | `noteShape(...)` wraps `noteShapeBase(...)` | applies the atmosphere on top of the usual envelope; `force.suit` carries the card's suit, `force.flight` isolates it for graphs | BUILT |
| Strike | `strikeKinematics(col,vol,channel)` | → mass, KE, momentum p, v/c, Δt (the real attack), Force, light/matter | READING |
| Vector | `colorVector(col)` | → length (0–1), tilt, spin | READING |
| Volume | `particleVolume(col,suit)` | sphere model → volume of the suit's solid | READING |
| Particle | `particleProps(col,suit)` | → mass, volume, density, length, tilt, spin, shape | READING |
| Shape | `SUIT_SOLID` | per suit: solid name, corners, Cd, k, circumradius | READING |
| Pitch | `activeRgbToFreq` → `rgbToFreq` / `rgbToFreqMultiOctave` | hue → pitch class, lightness → octave → Hz | BUILT |
| Envelope | `getCmykAdsr(col)` | CMYK → the card's own envelope (ΔtRTVI on) | BUILT |
| Envelope | `blendAdsr(cmyk,user,mode)` | card's envelope × the four sliders | BUILT |
| **Shape** | `noteShape(col,vol,channel,force)` | **the one envelope calculation**: opacity, blend, gravity, RGB wedge | BUILT |
| Shape | `noteGainPoints(s,dur,t0)` | shape → four `[time, gain]` points | BUILT |
| Play | `scheduleCardNote(...)` | plays those points | BUILT |
| Graphs | `buildFxGraph(channel,ci,kind)` | draws from `noteShape`, so the picture is the sound | BUILT |
| Readout | `fxBlockParticle(channel,ci)` | the Physics Engine pane's per-card table (particle · strike · color vector) | READING |
| Readout | `fxBlockFrtvi` force line | the ΔtRTVI pane's Force range across the channel's cards | READING |
| Safety | `ensureFx(channel)` | fills missing settings so old songs still load | BUILT |
| Strike | strike → energy → height; atmosphere; drag; terminal velocity | | AGREED |

---

## Status board

**BUILT**
RGB Particle Controls (six assignable color numbers; songs saved before it keep R→Peak and B→Sustain, with G→Pan at 0 because the old pan never reached the sound; new ones start with G→Pan live) · Atmosphere → sound (Phase 3b): your ADSR scaled by flight ratios against a reference card (decay and release × τ/τ_ref, sustain × s/s_ref), vacuum stretches the most, floaters swell (opt-in), white keeps its envelope · Flight plot (height / speed per card) · Atmosphere replaces the Gravity sag for sustain, but Gravity still lowers the peak (lift cost) · Color → pitch · suit → waveform · CMYK → envelope · ΔtRTVI sliders, blend, opacity · mass in Gravity (lift cost, release stretch) · Gravity sag (WEDGED) · Physics Engine switch · RGB Particle (WEDGED: R → peak, B → sustain, G → pan, and the pan part never reached the sound) · Effects Lab with + / × · live graphs · Physics Engine readout (mass, volume, density, shape, Δt, Force, regime, length, tilt, spin per card) · Attack relabelled Δt.

**BUILT, tools (not physics): Phase A step 1, Oct 21.** Every channel now plugs into its own *level bus* (a gain of exactly 1), and all buses meet at one *master bus*; analysers listen in but never touch the sound (offline render with and without them differs by about 4e-8, inaudible; exports still go straight to the speakers). Per-channel meter under each volume slider (−60 to 0 dBFS, peak hold). Master meter in the header: L/R peak bars, PEAK (sample peak since Play), LUFS short-term and integrated (K-weighted, BS.1770 gating; matched ffmpeg's EBU R128 on a test song within 0.1 LU). Volume sliders keep the stored 0–1 value, step 0.01, with a dB readout (1.0 = 0 dB); Shift-drag = 0.1 dB per pixel; double-click the number to type `-12`, `-12.5`, `40%` or `off`.

**BUILT, tools: Phase A step 2, Oct 21.** The pattern bar now carries a *monitor* (mini live spectrum + the master meter) and the pattern blocks wrap to two rows (scroll beyond that). Click the mini spectrum to open the **Analyzer** panel: a floating window inside the page, draggable by its title, resizable from the corner, remembered between sessions (its own key `trico_analyzer_ui`, never inside songs). Log-frequency spectrum 20 Hz–20 kHz (8192-point FFT, loudest bin per pixel column), dB grid, band zones, a falling peak-hold line (HOLD / CLEAR), and a hover readout giving frequency, nearest note and level. Underneath, the **energy share per band** (SUB 20–60, BASS 60–250, LOW MID 250–500, MID 500–2k, HI MID 2–4k, PRES 4–8k, AIR 8k+), which is the direct answer to "how bass-heavy is this?". Left and right are summed to one mix for the picture; the dB scale is calibrated so a full-scale sine reads 0 dB (WEDGED only in the sense of a measured offset, +13.8 dB). Listening does not touch the sound (6,000 + 3,000 random-note recordings identical).

**BUILT, tools: Phase A step 3, Oct 22.** The Analyzer panel has two tabs, SPECTRUM and SCOPE, both reading the **master mix** (so Solo on a channel shows only that channel, the way a meter on Ableton's master follows soloed tracks). SCOPE: **WAVE** (the last 5–100 ms, held still by a rising zero-crossing trigger; left in gold, right in blue), **X–Y** (left against right, with a phosphor-style fading trail; mono = a diagonal line, a 90° phase offset = a circle, inverted = the other diagonal), **BOTH** side by side, a **45°** toggle (mid/side: a centered sound is a vertical line), **GAIN** 1×/2×/4×/8×/AUTO (AUTO drops at once on a peak and rises slowly, so quiet mixes still fill the screen; the readout shows the peak in dB so absolute level is never hidden), and a **stereo correlation meter** (+1 mono, 0 wide, −1 out of phase). Tested with known signals (mono, quadrature, inverted) and 3,000 random-note recordings (identical).

**BUILT, tools: Phase A step 4 (EQ, first pass), Oct 22.** An 8-band master EQ in the manner of Ableton's EQ Eight, on a third tab of the Analyzer. It sits between the master bus and the speakers and is **part of the song** (`masterEq` is saved with the song, in the cloud payload and in the local save, and exported with it); a song without one loads with the EQ OFF, and while it is off the signal takes the dry path only (nothing in it). Each band: on/off, a type (LOW CUT 48 or 12 dB/oct, LOW SHELF, PEAK, NOTCH, HIGH SHELF, HIGH CUT 12 or 48 dB/oct), frequency 20 Hz–20 kHz, gain ±15 dB (shelves and peak), Q 0.1–18 (cuts, peak, notch; shelves have no Q because Web Audio's shelf has a fixed slope). A 48 dB cut is four 2nd-order 8th-order-Butterworth sections in a row (Qs 0.5098, 0.6013, 0.9, 2.5629). Defaults (all off): 1 low cut 40 Hz, 2 low shelf 100, 3 peak 250, 4 peak 800, 5 peak 2k, 6 peak 5k, 7 high shelf 8k, 8 high cut 16k. Plus a **master trim** (−36 to +12 dB, 0 = unchanged). Drag a dot: across = frequency, up/down = gain (Q on cuts/notch); Alt-drag or scroll = Q; Shift = fine; number buttons 1–8 switch bands on/off (Shift-click selects only); typed fields for the selected band; RESET. The EQ curve is drawn with the same filter formulas Web Audio uses (checked against the browser's own response to under 0.001 dB), over the live spectrum; EQ scale is ±12 dB on the right, spectrum dBFS on the left. Switching a band or type briefly ducks the wet path (about 20 ms) while it rewires; moving a value is smoothed. **All meters, the spectrum, the scope and the loudness now read the output after the EQ.** Measured: a +6 dB peak at 1 kHz gives ×1.995, −12 dB gives ×0.251, trim −6 dB gives ×0.501, live and in the export path. Not yet (step 4b): Audition, Adaptive Q, Scale, Mid/Side and Left/Right modes, oversampling.

**EQ direction (research, Oct 22; Ableton Live 11 manual).** EQ Eight: up to 8 parametric bands per channel; each band picks 48 or 12 dB/oct low cut, low shelf, peak, notch, high shelf, 12 or 48 dB/oct high cut; dragging a dot sets frequency (across) and gain (up/down), Alt-drag sets Q; **Stereo / L-R / M-S** modes with an Edit switch between the two curves; **Audition** (hold a dot to hear only that band's effect); **Adaptive Q** (Q rises with boost or cut so level stays steady); **Scale** (one knob scales every band's gain); global Gain; band on/off to save CPU; oversampling; the analyzer sits behind the curve (block size 8192 or 16384, averaging); drag-enclose to move several dots at once. Channel EQ: HP 80 Hz toggle, low shelf 100 Hz ±15, sweepable mid peak 120 Hz–7.5 kHz ±12, high shelf ±15, output gain. EQ Three: three bands, each can be cut to −∞, adjustable crossovers, signal LEDs. For our step 4 the likely first set: a few parametric bands drawn over the spectrum, filter-type chooser, drag to set frequency and gain, Q, per-band on/off, an Audition button, master trim, and a Reset. Later (per-track EQ in the Effects Lab, like Ableton's per-track device): the same EQ, scope and spectrum as effects on a single layer.

**ROADMAP (agreed Oct 21; superseded by the Nov 2 change below for Phase B order).** Phase A (eyes and ears): step 1 levels ✔ → step 2 mini-analyzer + floating panel + two-row pattern blocks ✔ → step 3 oscilloscope with X–Y and stereo correlation ✔ → step 4 master EQ ✔ first pass (8 bands, trim; 4b: Audition, Adaptive Q, Scale, Mid/Side, oversampling). Phase B (time): note length (default one step, so old songs are unchanged) → piano-roll mode over the same notes (rows in card order by default, button for pitch order) → multiple timeline layers. Phase C: drums as their own phase, with the striker idea. Later: suits combining waveforms (needs the scope first); Material is on hold. A true separate pop-out window for a second monitor may come after the in-page one.

**AGREED, not built**
- Particle cloud with voices is an **effect**, later, outside the Physics Engine.

**Direction, not decided**
- More features for the controls to drive (filter, resonance, vibrato…) as those effects arrive. Possible later: lock a control to one fixed job.

**PARKED**
scope "SELF" mode (plot the signal against a delayed copy of itself, so one track's waveform makes a closed shape) · RGB cube visualizer (each playing card as a point in R-G-B space; the vector from black) · spectrum color mode (a colored line per playing card at its pitch, card color = line color) · scope / spectrum / EQ as per-layer effects in the Effects Lab (after the master versions settle) · channel picker for the scope (Solo already does it) · Material (list to be pulled from the cards) · striker (surface area, hardness) and ADSR labels in front · cutoff / resonance / modulation as offsets from the card's material · photon energy (E = h·f from pitch; white stays on strike energy for now) · Planck-scale constants · Gravity layers 2 and 3 · bounce `vy = −vy·e`.

**OPEN**
- (Settled Oct 16: the attack slider is Δt, and Force is derived: F = Δp ÷ Δt. Nothing double-booked.)
- Mass scale: organ mass 0–1 against real air makes 30 of 78 cards balloons on Earth. Keep, or add a mass-unit constant?
- Whether the Force reading should later feed the sound (peak or attack shape), and how.
- The value of c: only white reads light-like at c² = 1000. Tune by ear.
- What length, tilt and spin should drive.
- Spin already sets pitch class, so any pan by spin would pin each pitch class to a place on the stage.
- Which hues sit left or right would be a convention, not a derivation.
- Element ↔ color beyond the five suit tints (magenta = plasma? cyan?).
- Meaning of "negative space" and the curved gaps between a solid and its sphere.
- Whether the CMYK ↔ ADSR pairing stays (origin: both have four slots).

---

## Reference numbers

```
mass  = 1 − mean(r,g,b)/255       K = 1 − max(r,g,b)/255      mass = K + cents,  cents = max − mean
p     = √(KE² + 2·KE·m·c²)/c      F = p/Δt                    c² = 1000 (organ units)
dist  = distance of (r,g,b) from (0,0,0)
R     = dist / (255·√3)           length / sphere radius, 0 to 1
edge  = R / circ                  suit's solid scaled so its corners sit on the sphere
volume = k × edge³                density = mass / volume
tilt  = acos((r+g+b) / (√3·dist))
spin  = atan2(√3·(g−b), 2r−g−b)
```

| Suit | Element | Solid | Corners | Cd | k | Fills its sphere |
|---|---|---|---|---|---|---|
| Wands | Fire | Tetrahedron | 4 | ≈ 0.55 | √2⁄12 | 12.3% |
| Cups | Water | Icosahedron | 12 | ≈ 0.45 | 5(3+√5)⁄12 | 60.5% |
| Swords | Air | Octahedron | 6 | ≈ 0.50 | √2⁄3 | 31.8% |
| Disks | Earth | Cube | 8 | ≈ 1.05 | 1 | 36.8% |
| Major | Aether | Dodecahedron | 20 | ≈ 0.48 | (15+7√5)⁄4 | 66.5% |

Densest suit (Wands) to lightest (Major) at the same color: 5.43×.
Suit waveforms: Wands triangle · Cups sine · Swords sawtooth · Disks square · Major sine + triangle overtone at 2×.

**WEDGED in 3b:** the ratio limits `PHYS_RATIO_MIN = ⅓`, `PHYS_RATIO_MAX = 3` · the choice of reference particle (mid-gray cube, Earth air, strike 0.7). The ratios themselves τ/τ_ref and s/s_ref are the physics. On Earth the release ratio across the deck: median ×1.6, a quarter of cards at ×1 or below, a quarter at the ×3 limit.

**Fixed Oct 18 (older than 3b):** short notes with a long decay put the release breakpoint before the decay one, and RGB Particle could push a peak a hair over 1.0. Breakpoints are now always returned in time order (Web Audio had been re-sorting them silently, but the note's stop time followed the wrong point, so tails could be cut). Peak is capped at 1. In 6,000 random notes: 5,822 identical, 176 re-ordered, 2 capped.

**Constants:** c² = 1000 · light-like at v/c ≥ 0.5 · ρ = 1.225 kg/m³ (sea level) · g = 9.81 m/s² · peak 0.70×vol (ΔtRTVI off), 0.90×vol (ΔtRTVI on) · `GRAV_LIFT_K = 0.6` · `GRAV_INERTIA_K = 1.2` · sag factor 0.22.

**Semantic layer** (Mu's card text → embeddings → 2D plot) stays separate. Its "gravity" has nothing to do with the Organ's gravity.

### BUILT Oct 24, 2026: EQ presets and the undo audit
- **EQ presets** (dropdown in the EQ footer): Starting points, band sketches (Boards of Canada, Autechre, Death Grips, Deerhunter x3, Radiohead, Tortoise, Scott Walker), Games (16-bit console, Metroid), Tape (worn reel), plus **your own** (SAVE/DEL, kept in this browser under `trico_eq_presets`). Choosing one fills the eight bands and switches the EQ on; trim is untouched. Shows "custom" once you nudge a band. **WEDGED / sketches, not measurements:** I cannot listen to recordings, so these come from how each sound is commonly described; to make one real, attach a clip and measure its spectrum.
- **Undo now covers:** master EQ (every drag, typed field, band toggle, type menu, power, reset, preset), Effects Lab sliders/number boxes/menus/buttons (one slider drag = one step), group and pattern renames, and the octave mode. A gesture that changes nothing leaves no undo step; identical pictures are never filed twice.
- **Deliberately not undoable:** loop and play-mode toggles, switching pattern view (view state, not song content). Offer: include them if wanted.
- **Band toggle without a dropout (Oct 24):** the EQ keeps two identical wet paths; a band on/off or filter-type change is built on the idle path and crossfaded (~30 ms), so the song never mutes. Measured on a live tone: old build dipped to ~0, new build holds 0.249–0.252. Dragging frequency/gain/Q still glides on the live path.

### BUILT Oct 24, 2026: Step 4b part 1 (Audition and Scale)
- **Scale** (footer, 0–200%): multiplies every band's gain at once (`eqEg(b)` = stored gain × scale). 100% = as drawn, 0% = flat. The curve, dots, live sound and exports all use the scaled gain; dragging a dot edits the stored gain so the dot stays under the pointer. Saved with the song (`masterEq.scale`), undoable, scroll over the box to nudge (Shift = 1%).
- **Audition** (footer toggle, never saved): while lit, holding a dot plays only what that band works on: bandpass at its frequency and Q for bells/notches; the part a cut removes (low cut → lowpass, high cut → highpass); the lifted or dropped region for shelves. Releasing restores the normal sound. WEDGED: audition bandpass uses the band's Q directly, cuts/shelves use Q 0.707.
- Still to build in 4b: oversampling (see below).

### BUILT Oct 25, 2026: Step 4b part 2 (Mid/Side and Left/Right)
- **MODE** (footer): STEREO (default, everything as before), MID / SIDE, LEFT / RIGHT. One mode for the whole EQ (as in Ableton), and **each band picks its lane** with a lane button next to Q (Mid or Side; Left or Right). The whole EQ lives in one mode, so the two lanes are truly independent and each curve is exact.
- **Mid** = (L+R)/2, what both speakers share (center). **Side** = (L−R)/2, what differs between them (width). Decode is L = Mid+Side, R = Mid−Side, unity when nothing filters. Checked: a tone on the left only, +6 dB on Mid gives L .374 / R .124; on Right lane leaves L untouched; M/S with no gain is identical. Offline export matches live.
- **Display:** the lane of the selected band is the bold curve; the other lane is a thin blue curve; dots of the other lane are dimmed (still draggable). Mode and lanes are saved with the song, undoable, and presets work in any mode (they set bands on lane 0).
- **Audition** follows the lane: a Side band plays only the Side signal (a centered sound gives silence), Mid plays only the Mid, Left/Right play that channel alone.

### BUILT Oct 25, 2026: Step 4b part 3 (Adaptive Q) · oversampling PARKED
- **ADAPT Q** (footer toggle, off by default, saved with the song, undoable): a bell's Q is multiplied by 1 + 0.08 × |gain in dB| (15 dB → about 2.2×), so big boosts and cuts get narrower. At 0 dB nothing changes. **WEDGED:** `EQ_ADAPT_K = 0.08` is hand-picked, not a published curve. Measured: a +12 dB bell's −3 dB width dropped from 31 to 15 columns.
- **Oversampling: not built, on purpose.** Web Audio's built-in filters cannot run faster than the context's sample rate, so true oversampling needs an AudioWorklet with our own filters (a new engine, not a switch). The cost of not having it is cramping near the top of the spectrum: vs the ideal analog bell at 44.1 kHz, worst-case error is 0.02 dB for 1 kHz +6 dB, 1.1 dB for 5 kHz +12 dB, 3.8 dB for 10 kHz +12 dB, 7.9 dB for 16 kHz +12 dB. The drawn curve is the exact digital response, so what you see is what you hear. Parked as an optional "Phase 4c: AudioWorklet EQ" (also the natural home for true analog-matched shelves).

### IDEAS (not built), Oct 25, 2026: physical pictures for the EQ and the limiter
- **EQ band = a damped resonator** (a mass on a spring with friction; an RLC circuit; a bell, a string, a room). Frequency = stiffness over mass (f0 = √(k/m)/2π), **Q = how little friction** (Q = √(k·m)/c, so Q behaves like the inverse of **Resistance** in ΔtRTVI). Gain = how strongly the resonator is coupled into the sound. This is literally what a biquad filter is, so the picture is true physics, not a wedge. Adaptive Q = a bigger push on the spring rings narrower.
- **Atmosphere already is an EQ in nature:** air absorbs highs with distance and density. A future "air absorption" high shelf driven by the Atmosphere (rho) and distance would make the Physics Engine and the EQ the same object.
- **Suits on the spectrum (proposal, not fact):** Earth/Disks low end, Water/Cups low-mids, Fire/Wands the biting mids and presence, Air/Swords the top, Aether/Major the whole (the Scale and trim knobs). Mid/Side = the core of a sound vs its halo.
- **Limiter wall:** three different walls. Hard clip = a brick wall that flattens the waveform. **Limiter** = a very fast compressor with infinite ratio and look-ahead: g = min(1, ceiling/peak), smoothed, applied to a slightly delayed signal; the shape of the wave survives, the level is pulled down. **Soft wall / "black hole"** = a saturator curve such as y = x/(1+|x|) or tanh: inputs 1, 3, 7, 15 land at 0.5, 0.75, 0.875, 0.9375, so each step covers half of the remaining distance to the wall and never touches it (a Zeno wall). It bends the wave (adds harmonics), so it is a color as well as a safety. A future "Wall" control could offer Hard (limiter) or Soft (asymptotic). Not on the deferred list as a limiter specifically; the compressor/sidechain item stays deferred.

### BUILT Oct 28, 2026: presets in every mode · ROADMAP decision
- **Every preset now has three versions** (Stereo, Mid/Side, Left/Right). The dropdown applies the version for the MODE you are in and never changes the mode. A preset of your own remembers the mode it was saved in and restores it. Character rules (judgement, not measurement, all WEDGED): in Mid/Side the Side lane gets a low cut (bass stays centered) and carries the width, haze or dullness; in Left/Right the two channels get small mismatches (frequency or amount) so the sound spreads; utility presets (Kick click, De-mud, Presence lift, 16-bit, Metroid) stay identical left and right.
- **ROADMAP (Oct 28):** Limiter (master only, small, uses the existing true-peak meter; Hard limiter and Soft "asymptotic wall" options) → Phase B (note length, piano roll, timeline layers) → Compressor with sidechain, after layers exist so the sidechain picker lists the real layer units. Reorderable if Justin wants.
- **PROPOSAL, awaiting design answers:** Color EQ in the analyzer. Source: the Color Lab's "Color EQ · Spectral Filters" (`eqBump` cosine bumps: R = bass bump centered at 0 with half-width .62, G = mid bump at .5 width .42, B = treble bump at 1 width .62; C, M, Y = 1 − R, G, B; a color's curve = min(1, r·R + g·G + b·B) on an axis that is log-even from 60 Hz to 16 kHz). A wheel (with the Lab's lightness slider) picks a color, and its curve drives the eight bands.

### BUILT Oct 30, 2026: COLOR VIEW (sound → color), Step 1 of the Color EQ
- **One road, two directions.** The Color Lab turns a color into a filter shape (color → sound). Color View runs the same road backward: any EQ curve becomes the color of glass that best imitates it (sound → color). Nothing about the audio changes; it is a visualizer.
- **The translation (from the Lab, `eqBump`):** axis log-even from 60 Hz to 16 kHz; R = bass bump (center 0, half-width .62), G = mid bump (.5, .42), B = treble bump (1, .62); a color's curve = min(1, r·R + g·G + b·B), read as transmission (1 passes, 0 blocked). White = everything passes = flat EQ. The EQ's dB curve is read as transmission T = 1 + (dB − loudest dB) / 12, clamped to 0..1, and the color is found by search (coarse grid, then refinement). Checked: pure R, G, B, magenta and white come back as themselves (98–100%).
- **WEDGED (hand-picked):** `COL_DEPTH` = 12 dB for "0 to 1", the 60 Hz–16 kHz axis (the Lab's labels are approximate: 60, 250, 1k, 4k, 16k), and the match % (100 × (1 − RMS error / 0.25)). A single color can only imitate smooth, broad shapes (bass/mid/treble tilts and scoops), so surgical bells score low; the % says how well.
- **Where it shows:** a swatch chip with hex and match % in the EQ band row (two chips, with M/S or L/R, in split modes); a COLOR button that tints the curve and draws the color's own glass shape as a dashed line; a colored dot before every preset name (the color of that preset in the current mode).
- **Examples (stereo):** Boards of Canada #ffbf66 (warm: bass and mids kept, highs dimmed), Presence lift #b3a5f7 (blue-violet: treble), De-mud #e9bdff (pink-magenta: mids scooped), Autechre #af8dff.
- **NEXT (Color EQ phases, agreed Oct 30):** Phase 1 = COLOR mode (color → sound): wheel + lightness, GLASS / TINT, DEPTH, MID/SIDE/BOTH picker, six basis shapes. Phase 2 = 8 color slots with amount and ADD (RGB, light adds) / MULTIPLY (CMY, glass stacks) blending. Realized as a smooth graphic-EQ bank fitted to the mixed curve. Additive here mixes magnitude curves (not literal parallel signal paths, since phases would interfere).

### BUILT Oct 30, 2026: COLOR FILTER (color → sound), Color EQ Phase 1
- **VIEW: BANDS / COLOR** (footer). COLOR view swaps the band buttons for a wheel (angle = hue, distance = saturation), a LIGHTNESS slider, a HEX box with RGB readout, a tray (R G B C M Y W K), COLOR FILTER on/off, GLASS / TINT, DEPTH (0–24 dB, default 12), and in Mid/Side or Left/Right modes a TARGET picker (BOTH / lane 1 / lane 2). It is a **separate stage after the eight bands**, off by default (old songs unchanged), works with the EQ power button, saved with the song (`masterEq.color`), undoable.
- **GLASS** target = −DEPTH × (1 − curve): only cuts; white = flat; black = flat drop of DEPTH. **TINT** target = DEPTH × (curve − its average). `curve` = the Color Lab's min(1, r·R + g·G + b·B) on the 60 Hz–16 kHz log axis.
- **Engine:** a fixed bank of 16 filters (low shelf, 14 bells, high shelf; 80 Hz–12 kHz, ~half an octave apart, bell Q 0.7); gains solved by least squares (3 refinement passes) so the cascade matches the target. Only gains change when the wheel moves, so it glides (no clicks). Switching the stage or the target crossfades like a band toggle. **Accuracy:** worst error 0.28 dB (60 Hz–16 kHz) across test colors in both modes. Live check: red glass, depth 12 → 120 Hz −1.1 dB, 1 kHz −11.0 dB, 9 kHz −12.2 dB, matching the target (−1.0, −10.9, −12) within 0.2 dB; a Side-only target leaves a centered tone untouched.
- **WEDGED:** bank layout and Q (found by sweeping: Q 2.8 gave 4 dB error, Q 0.7 gave 0.28 dB), DEPTH default and ceiling, the tray's black and white, wheel starts at mid lightness when the color is white.
- **Display:** in COLOR view the wheel color tints the curve and its glass/tint target is drawn dashed over the real curve. The COLOR VIEW chip still reads the combined EQ (bands + color stage) back into a color.
- **NEXT (Phase 2):** 8 color slots, each with amount and ADD (RGB) / MULTIPLY (CMY) blending, feeding the same bank.

### BUILT Oct 31, 2026: COLOR FILTER Phase 2 (8 color slots, ADD and MULTIPLY)
- **Eight color slots** (a row of chips on top of the COLOR view). Click a slot to select it (and switch it on); the wheel, lightness, hex and tray edit the selected slot. Each slot has **AMOUNT** (0–100%, like layer opacity), an on/off, and a **blend** (MULTIPLY or ADD). The first slot that is on is the **BASE**; the others are blended into it in order, bottom to top (like image layers).
- **The mix** (per frequency u on the 60 Hz–16 kHz axis, C = the slot's Color Lab curve): BASE X = 1 − amount·(1 − C). MULTIPLY: X ← X · (1 − amount·(1 − C)) (glass stacks: transmissions multiply, in dB they add, the same law as EQ bands in series). ADD: X ← min(1, X + amount·C) (light adds, capped at 1). The result X goes through GLASS (−DEPTH·(1 − X)) or TINT (DEPTH·(X − average)) exactly as in Phase 1 and feeds the same 16-filter bank. Old single-color saves load as slot 1.
- **Quick sets (the lesson buttons):** RGB LIGHT + = R (base), G add, B add → X ≈ 1 everywhere → the target is flat (white light = everything passes); measured −0.0 dB at 1 kHz, −0.8 and −0.65 dB at 120 Hz and 9 kHz. CMY GLASS × = C (base), M, Y multiplied → X ≈ 0.2 or less → a deep cut; measured −11.7, −9.8 and −12.1 dB at 120 Hz, 1 kHz and 9 kHz (depth 12). CLEAR = one white base.
- **Honest limit (WEDGED idea):** additive here mixes magnitude curves into one target. Real parallel filter paths would interfere through their phases, so this is the Lab's picture of light, not literal parallel wiring.
- **Display:** with COLOR VIEW on, each active layer's own glass shape is drawn dotted (selected one brighter) under the dashed mix target; the curve tint is the single best-fit color of the whole mix. The analyzer window grows to at least 560 px tall when you first enter COLOR view.
- **Checked:** slot-mix math, fit error across mixed stacks 0.28 dB worst, undo/redo, save/reload, legacy single-color save; with the color stage off, the EQ renders identically to the previous version.
- **NEXT:** let Justin explore. Candidate follow-ups (not started): per-channel Effects Lab placement of the EQ/color stage (his Oct 31 note: the color filter fits channels well), a color-of-the-whole-mix readout in the transport bar, saving a slot stack as a preset.

### ROADMAP CHANGE Nov 2, 2026: Phase B first, limiter/compressor later
Justin holds the limiter and compressor until the layer system and a Master track exist, so effects live on the Master track (Ableton style) and stop going into the visualizer section. Phase B order: **B0** timeline repair (playhead seek fix, drag with ghost, seek while playing, loop section) ✔ built → **B1** piano inline under the cards (one open at a time), remove "add pattern" chips, draggable patterns (re-arrange; drop in song mode; insert vs replace shown clearly; pattern name becomes a type-to-filter dropdown to swap) → **B-Gradient** many-stop gradient A→x→n→…→B plus a ribbon along the group's card slots (click the line to add a stop; each slot takes the color at its position; the old A→B system stays as the functional mapping) → **B2** note length (default one step) then piano roll → **B3** multi-layer timeline + Master track (volume, pan, meter, EQ, color filter first; rack for more effects) → then Limiter → Compressor with sidechain. Performance notes: scheduler is already look-ahead on the audio clock; AudioWorklet is not needed for the timeline (only for Phase 4c oversampled EQ). Watch: per-note native nodes × layers (build a voice-count stress test), full DOM rebuilds in renderTimeline, playhead math uses global bpm.

### BUILT Nov 2, 2026: B0 timeline repair
- **Seek bug:** ruler click added the scroll offset twice (the ruler already scrolls inside the wrap). Fixed with `tlXToStep` (uses #tl-inner's own rect).
- **Drag:** press on the ruler, drag (a dashed ghost playhead with a step/clock label follows the mouse, edge auto-scroll), release to jump. Positions snap to whole steps.
- **While playing:** allowed in Song mode. Notes already queued (under 0.1 s) finish, then playback continues from the new spot (WEDGED/pragmatic: native nodes can't be recalled).
- **Loop section:** thin bar under the ruler. Drag to make a region (auto ON), drag the body to move, edges to resize, double-press to clear. "⟲ SECTION" button toggles on/off (or marks steps 0–16 if none). When ON, Play starts at the loop start and the scheduler jumps from end to start. Default OFF, so old songs are unchanged. Saved in localStorage, song payload (`tracks.loopSection`) and undo. Distinct from the existing "↻ LOOP" (whole-song loop).

### BUILT Nov 2, 2026: B1a piano inline · B1b patterns on the timeline
- **Piano (card picker):** opens inline under the clicked channel's cards (one at a time, `#card-picker` is moved into that row; parked in `<body>` when closed). The step being edited stays outlined in gold. Clicking the same step again closes it. Controls order: suit · step · FX · PREVIEW VOL · Close · Clear step. **FX** toggle (global, default OFF): preview plays a one-shot note through `scheduleCardNote` with the channel's envelope/particle controls, pan and step-aware color; slider mid position = the channel's true level (WEDGED ×2 scale).
- **Add-pattern chips removed.** Empty timeline hint: "drag a pattern here".
- **Drag patterns:** Pattern bar chips drag to re-order (`movePattern` re-points clips, active/pending pattern; pattern numbers stay with their pattern). Drag a chip onto the timeline: outer quarters of a clip = INSERT (gold line), middle half = REPLACE (dashed highlight). Replace resets the clip's trims to the new pattern, keeps repeats/tempo/opacity.
- **Replace by name:** click a clip's name (or right-click → "Replace pattern…") for a type-to-filter list (number or name, arrows + Enter). Replaces the selected clip only. All undoable.
- Fixed: clip-drag insert position double-counted scroll (same bug as the old ruler).

### BUILT Nov 3, 2026: G1 gradient stops + MIX modes (and the Mixing Lab)
- **"Multi-node gradient" is no longer deferred** (Justin raised it). Plan: G1 stops/mix/opacity ✔ → G2 step ribbon over the card slots for groups and ungrouped channels (stops snap to slot centres by default, Alt = free; a step's position along a ribbon is p = step/(steps−1), so slot centres sit at multiples of 1/(steps−1); snapped stops re-snap when the step count changes) → G3 ribbon over the piano for the card axis (chips become step-aware) → G4 per-pattern ribbon overrides (replace the channel/group ribbon in that pattern; patterns inherit by default; duplicate copies). A timeline Animate phase (lanes for colour, volume, pan…) comes after layers + Master track; a ribbon is a colour-over-a-line, so it reuses the same stop list.
- **Data:** a grad is `{on,start,end,blend,opacity}` plus optional `stops:[{p,c,a}]` and `mix`. `stops` is the truth when present; `start`/`end` mirror the first/last stop so old songs and old code still work. Old songs have no `stops` and sound **identical** (verified on 1,872 colour cases).
- **Sampling:** `gradAt(grad,t)` → colour + stop opacity; effective opacity = ribbon opacity × stop opacity. Blend mode and ribbon opacity stay per gradient. Stack order is unchanged: card → channel (card axis) → group (step axis).
- **MIX modes** (per gradient, default RGB): **RGB** `C=(1−t)A+tB` (spirit, light); **Hue path** `hue=hA+t·Δhue`, Δhue the short arc, saturation/lightness blend straight (the wheel); **Hue path, long way** (flipped arc); **Pigment** = Spectral.js v3.0.0 (Ronald van Wijnen, MIT, embedded with its licence): reflectance curve R(λ) 380–750 nm → `K/S=(1−R)²/(2R)` → weighted mix → `R=1+K/S−√((K/S)²+2K/S)` → sRGB (matter). Midpoint examples: green→red RGB #776600, hue #dddd00, pigment #6d3e11; blue→yellow RGB #807777, hue #f70083, pigment #37894f (green).
- **Popup:** stops bar (click to add, drag, double-click to remove, POS %, STOP OPACITY, ✕), MIX menu. Swap reverses the stops.
- **WEDGED:** pigment weights come from Spectral.js (not ours); the 0.5 % minimum gap between stops; the stop-bar look.
- **Mixing Lab** (`mixing-lab.html`, wiki folder): pick two colours, compare the four mixes with the note each swatch makes, and the maths with live numbers.


### BUILT Nov 4, 2026: G2 step ribbon
- **Group ribbon:** a strip in each group header, one slot per step, lined up exactly over the card slots (beat gaps included). Each slot shows the colour the ribbon hands that step; stops are tabs on the strip. Click an empty slot = add a stop there (turns the ribbon on if off) and open the gradient popup on it; click a stop = select/open; drag an inner stop = it snaps slot to slot (**Alt-drag = slide freely**); double-press an inner stop = delete. Colour, per-stop opacity, MIX mode and blend all live in the existing popup (same stops model as G1). End stops stay at the first/last slot.
- **Per-channel ribbon (grouped or not):** new per-channel `stepGrad` (same shape as a gradient) + `ribbonOpen` flag. A small ▬▬ button next to the gradient swatch shows/hides a thin ribbon strip under the cards — available inside groups too (changed Nov 4 after Justin's note). Stack: card colour → channel card-axis gradient → **channel ribbon → group ribbon on top**. A group ribbon at Normal blend / 100% opacity covers the channel ribbon; lower its opacity or use Hue/Color blend to let both show.
- **Maths unchanged:** step i of n samples the ribbon at t = i/(n−1); stack is card colour → channel (card-axis) gradient → ribbon (group's, or the ungrouped channel's own). Verified identical to the pre-G2 build for every existing gradient combination.
- **Step-count changes are non-destructive:** stop positions are stored as fractions of the line, so a pattern with a different step count keeps the same sweep; a stop that no longer lands on a slot centre just shows between slots (next drag snaps it). (Earlier plan said "re-snap"; changed so switching patterns never rewrites the data.)
- Popup placement: opens below the ribbon, above it if there is no room, otherwise beside the click so the ribbon stays reachable.
- Next: G3 (ribbon over the piano for the card axis, step-aware chips), G4 (per-pattern overrides).


### BUILT Nov 5, 2026: G3 piano ribbon + step-aware chips
- **Card ribbon over the piano:** the card picker now has a ribbon lane above the chips, one slot per card in the suit, centred over each chip. It edits the channel's existing card-axis gradient (`channel.grad`, t = card index/(cards−1)) with the same click-to-add / drag-to-snap (Alt = free) / double-press-delete / popup behaviour as G2. The header swatch and the piano stay in sync.
- **Chips are step-aware:** each chip shows the colour that card will have at the step being edited — card colour → card-axis gradient → channel ribbon → group ribbon, sampled at that step (t = step/(steps−1)). What you see on the chip is what you hear when it lands. Preview already used the step; now the picture matches.
- The piano rebuilds live while a ribbon is edited and keeps its horizontal scroll position.
- `buildRibbon` is now generic (`opts`: n, slotX, slotW, labels…), ready for G4.
- Next: G4 per-pattern ribbon overrides (replace the channel/group ribbon in that pattern; inherit by default; duplicates copy).


### BUILT Nov 5, 2026: G4 per-pattern ribbon overrides
- **Decisions (Justin):** an override **replaces** the shared ribbon in that pattern (not layered); edits stay **shared** unless the pattern is switched to its own; scope = **step ribbons for channels and groups** (the piano's card ribbon stays shared).
- **UI:** every step ribbon (group header, channel strip) has a small switch at its right end: **"this pattern only"** makes a private copy of the shared ribbon for the open pattern (edits then touch only that pattern; a gold underline marks the ribbon); **"THIS PATTERN · ↺ shared"** deletes the copy and returns to the shared ribbon.
- **Data:** `pattern.ribbons = { 'ch:<channelId>': gradient, 'gr:<groupId>': gradient }` (absent when empty). Resolution: `ribbonOf(pat,kind,obj)` = override if present else shared (`channel.stepGrad` / `group.grad`). `getEffectiveColor(track,n,si,stepCount,pat)` now takes the pattern, so playback in song mode uses each clip's own pattern; callers without a pattern default to the active one.
- **Copies:** duplicating a pattern copies its overrides; duplicating a channel copies that channel's overrides in every pattern. Overrides save/load with the song and undo/redo with the rest.
- Songs without overrides are unchanged (same colours as before).
- Next: whatever Justin picks — B2 note length, B3 layers/Master track, the Circle visualizer overhaul, or the Animate phase.


### FINDING Nov 9, 2026: exact pitches from colour (the "Sunbeam → Underground" test song)
- **The colour→pitch map is a smooth glide, not 12 fixed bands.** In multi-octave mode pitch = (the hue's note on the F4–F5 table, interpolated continuously) × 2^((L−0.5)·4), L = HSL lightness. So any frequency is reachable; "exact notes" means choosing the colour whose glide position lands on it.
- **Vivid colours that land on each note (found by search over all 16.7 M RGB values, error ≤ 0.21 cent against the system's own table):** F5 (140,0,255) · F#4 (255,0,22) · G4 (254,1,46) · G#4 (255,0,70) · **A4 (255,0,0) pure red** · A#4 (255,238,0) · B4 (153,255,0) · C5 (38,255,0) · C#5 (0,255,234) · D5 (255,0,252) · D#5 (221,0,255) · E5 (82,0,254). Octaves are then set with step/channel octave shifts (integer shifts keep it exact; lightness-based octaves would round to ~5 cents because L moves in steps of 1/510).
- **A channel can be re-tuned to any 14 notes** by giving its card gradient 14 stops, one per card, each stop a note colour (mix = RGB, opacity 100, Normal). Card i then plays exactly that note. The test song uses a major-first layout (C D E F G A B then the five sharps/flats) on the melodic channels and a minor-first layout on the underground channels.
- **A ribbon can be a melody.** One repeated card + a step ribbon with Hue mix from #8c00ff to #00ffea glides F5 → C#5 across 16 steps in non-equal-tempered, microtonal pitches (698 → 554 Hz). Pitch lives in the colour, not the card.
- **Test song:** original, 140 BPM, 7 channels (square lead, sine harmony, triangle bass, drums, saw + sine "underground" voices, ribbon-glide), 9 patterns (32-step bars in 4/4, a 32-step chromatic slide, three 12-step 3/4 patterns with roots C#→C→B, a 16-step colour glide), master EQ in Mid/Side (Mid: low shelf 70 Hz +3, dip 350 Hz −3, presence 2.6 kHz +3, high cut 16 kHz; Side: low cut 120 Hz, dip 250 Hz −2, presence 4.8 kHz +3.5, high shelf 9 kHz +3; trim −1). Offline render: 42 s, peak −1.9 dBFS, no NaNs. All 227 composed notes verified against intended pitches (0 mismatches). Delivered as `sunbeam-underground.sql` (+ `sunbeam-underground-tracks.json`).
- **sequences table (Supabase):** columns id, name, bpm, step_count, tracks jsonb, created_at, updated_at, sort_order, published, author_id (text), author_name, user_id (→ auth.users), song_group_id, version, song_family_id (NOT NULL, no default). Unique index: one published row per song_family_id. `tracks` holds {channels, patterns, multiOctave, arrangementClips, playMode, songLoop, loopSection, patternCounter, channelGroups, masterEq}.


### BUILT Nov 9, 2026: N1 note row (Phase 1 of the note tools)
- **What:** a ♪ button on every melodic channel (next to ▬▬) shows a **note row** above that channel's cards: for every step with a card, the nearest standard note and how many cents it sits from it (e.g. `C5 0¢`, `E5 −26¢`). Always shows cents, in the same neutral gold as everything else — microtonal is a feature, so it informs and does not warn. Tooltip adds the exact cents (one decimal) and Hz. Empty steps show a dim dot.
- **Honest to the sound:** the pitch is computed exactly as playback does — card colour → card gradient → channel ribbon → group ribbon (this pattern's override if any) → channel + step octave shifts → RGB-particle pitch detune if assigned. A = 440 Hz, equal temperament, standard octave naming (the number steps up at C).
- **Plan (Justin, Nov 9):** notes live as **colour marks on the ribbon**; the note row tells you when you've left a defined note. Phase 2 (parked until he's lived with the row): click a step's label and type a note (e.g. F#4) → writes an exact-colour stop on this pattern's override ribbon and drops a card there, so the mark can still be dragged by hand. Phase 3 (also parked): paste-a-list box for a whole pattern (`E5 E5 _ E5 …`, one token per step). The Super Mario theme stays out; he can enter his own transcriptions that way.
- Songs unchanged (display only; `channel.notesOpen` flag, default off).


### BUILT Nov 10, 2026: movable colour editor
- The gradient/colour popup now has a **grab bar** (⠿⠿⠿) with **FLOAT / PINNED** and **✕**, modelled on the pattern-settings menu. Floating (default): opens next to where you clicked and closes when you click elsewhere. **Pinned** (press FLOAT, or simply drag the bar — moving it pins it): it stays where you parked it; opening another ribbon, gradient swatch or stop **reuses that spot and just retargets** (title changes), and clicking elsewhere does **not** close it. ✕ closes and returns to floating. Position is clamped to the window.
- Undo/redo and loading a song close the editor (it points at objects those replace). Old behaviour is unchanged unless you pin.

### BUILT Nov 3, 2026: colour-picker round 2 (Hue/Color blends, Stepped mix, one-octave chooser)
- **Hue and Color blend modes** (gradient popup): non-separable blends using the W3C compositing definitions (`Lum=0.3R+0.59G+0.11B`; **Hue** = SetLum(SetSat(blend, Sat(base)), Lum(base)); **Color** = SetLum(blend, Lum(base))). Verified against an independent reference. Not added to the ΔtRTVI/ADSR blend menu: that menu blends four plain numbers (attack, decay, sustain, release), and hue/colour have no meaning for a number. The existing four (Normal/Multiply/Screen/Overlay) stay. Old songs are untouched (blend path verified identical on 1,872 cases).
- **Stepped mix** (5th MIX option): no mixing; a stop's colour AND opacity hold until the next stop's position, then jump (the wall sits exactly at the next stop; a snapped stop will change colour on its own slot).
- **Frequency chooser, multi-octave mode:** shows one octave at a time. The window is the octave of the colour being edited (octave = 4 + (L−0.5)·4, rounded). Inside a window, lightness is fixed at that octave's value (L = (k−2)/4), so the bar is the familiar F4–F5 rainbow, darker or lighter; dragging sets the pitch class (hue) only. **− / +** transposes the colour by exactly one octave (0.25 of lightness). Single-octave mode is unchanged (buttons hidden). WEDGED/limit: octave windows 2 and 6 are clamped (lightness can't reach pure black/white: L limited to 0.04–0.97), so they sit slightly off the F–F grid.
- Removed the old 🎹 Piano link (the earlier standalone card piano; not connected to the organ).
- **Note labels (fixed Nov 4):** multi-octave names now follow standard naming — the octave number steps up at C (523 Hz = C5, 261.6 Hz = C4, 349 Hz = F4). Pitches unchanged; labels only. Same table in Mixing Lab.
- **Circle visualizer (assessed, NOT changed — parked for the visualizer phase):** (1) in multi-octave mode radius encodes octave (≈6 − 4r/195) but nothing labels it, and rings at 110/162/218 are arbitrary; (2) ring labels are letters only at source-chart hues that differ from where the mapping actually switches notes; (3) red zone takes pitch class from HSV brightness V while octave comes from HSL lightness L, so radius double-counts for reds; (4) tooltip shows no note/Hz; (5) dots sit between rings because lightness is continuous. Candidate design: true pitch-class ring + separate octave axis.

---

## N2 — Fine-tune drag on the note row (Nov 11)
- Note row text enlarged +6px (name 17px, cents 14px).
- A small colour box sits right of each note name (shows the step's effective colour). Drag it: right = cents up, left = down. 0.1¢/px normal, **Alt** 0.02¢/px (fine), **Shift** 1¢/px (coarse). Snaps to a 0.02¢ grid. Double-click the box = reset to the colour's own pitch.
- It stops at ±49.98¢ around the note the drag began on — never crosses into the neighbouring note.
- Storage: fractional part of `stepOctaves[si]` (whole part = octave shift, fraction = cents/1200). Helpers `octWhole`, `octFine`. Octave menu/badge preserve the fraction.
- Physics: colour is the COARSE dial (RGB can't resolve 0.02¢ — L moves in 1/510 steps ≈ 5¢); the fine tune is a separate offset riding on top. Not WEDGED: pure 2^(cents/1200).
- Default OFF in effect: existing songs have integer stepOctaves → unchanged.
- Observation (Justin): two colours can give the same note with different cents, landing on different envelope/mass values.

---

## N3 — Tune ⇄ Colour mode on the note row (Nov 11)
- Per-channel switch (`channel.noteMode` = 'tune' | 'color'); a small ▮/◆ button beside ♪ when the note row is open. Right-click a note box flips the mode too. Colour mode shows the box as a diamond (visible cue).
- **Tune** = fine tuner (N2): pitch only, colour/envelope/mass untouched.
- **Colour** = the peg: drag re-pitches the COLOUR the way the frequency bar does — same saturation and lightness, hue moves to whichever hue sings the target pitch. The colour can jump far for a tiny pitch move (the wheel is not monotonic — Tricknologic Bridge). Because colour changes, mass/envelope change with it. 1¢/px, Alt 0.2¢, Shift 5¢; stays within the home note (±49¢); double-click resets.
- Storage: `pd.stepShift[si]` (cents, per step; rides with copy/move/paste/rotate/step-count like stepOctaves). Applied LAST in `getEffectiveColor` (after card, channel gradient, channel + group ribbons), via `shiftColorCents(col,cents)`. Missing array = 0 → old songs unchanged.
- Resolution is limited by 8-bit RGB (roughly 1¢ steps); the label shows the pitch actually reached. Tune fine offset still rides on top of the shifted colour's pitch.
- True physics vs WEDGED: no new constants; the hue→pitch map is the existing Color-of-Sound table.

---

## N4 — Type a note (Nov 12)
- Click a note name in the note row → a small box opens; type `C#5`, `Eb4`, `a3`… Enter commits, Esc cancels, a bad entry turns the box red. No octave typed = the copy of that note nearest to what the step sounds now. Works in Tune and Colour mode alike.
- What it writes (all on the STEP, nothing on the ribbons, so neighbours are untouched): `stepShift` moves the colour's hue to the pitch class (N3 mechanism), `stepOctaves` whole part picks the octave (±2 from the colour's own), and the tune fine-offset absorbs the leftover so the label reads exactly 0¢. Verified exact for all 12 notes × octaves 3–5 on every channel.
- Why not a ribbon stop: a stop bends every step between it and the next stop; a per-step mark does not. (A "write to ribbon" variant is possible later if wanted.)
- Caveats: the colour changes (so mass/envelope follow it, as in Colour mode); the shift is relative to the step's colour from card + ribbons, so changing a ribbon afterwards will re-pitch the step; notes beyond ±2 octaves of the colour are refused with a message.
- No new constants — WEDGED count unchanged.

---

## N5 — Note keyboard (Nov 13)
- Click a note name → a one-octave piano pops up beside it (replaces typing as the main way; the typing box stays underneath as "or type: C#5" so Justin can test how it feels having both — he is leaning toward dropping it).
- Gold key = the note the step is on now (only shown when that octave is on screen). Red = the key under the mouse. ◀ OCT n ▶ changes the octave shown (does NOT change the step); click a key = retune the step to exactly that note (same N4 machinery, `nlApplyMidi(ci,si,midi)`) and play it. 🔊 toggles the click sound (preview is the step's real one-shot through `previewCardFx`, so its envelope/physics are heard). Popup stays open so notes can be auditioned; closes with ×, Esc in the box, or a click outside.
- Out-of-reach notes (beyond ±2 octaves of the step's colour) show a red message in the popup.
- Parked idea (Justin): a pass where the colour picker lets you hear the sound you are picking.
- No new constants.

---

## N6 — Live sound in the colour editor (Nov 13) · Phase 1 of 3
- A row under the editor title: 🔊 HEAR · FX · VOL. While a colour (any stop/end, any popup — channel gradient, step ribbon, group ribbon) is changed, it sings. Every colour change funnels through `applySoundColor`, so wheel, frequency bar, sliders, RGB/HSL boxes all sound. Clicking a stop/end also plays it.
- Plain tone (FX off): one sustained oscillator in the channel's suit waveform that glides to each new pitch; fades 0.4 s after the last change. Pitch = `activeRgbToFreq(colour)` × channel octave (so it matches the note label).
- FX on (shared with the card pianos, `pianoFx`): the channel's real one-shot via `scheduleCardNote` (envelope, physics, Effects Lab), re-struck as the pitch moves (≥130 ms apart, ≥2¢ movement) — "continuous" as repeated strikes, not a sustained glide. Uses the first card in the channel's active pattern (else the suit's first card).
- VOL = `pianoVol`, shared with the card pianos. HEAR default ON (per session, not saved). For ribbon popups the owner channel is resolved from the ribbon (channel ribbon → its channel; group ribbon → first melodic member).
- Not yet: the note keyboard inside the editor (Phase 2) and note labels above ribbon stops (Phase 3). Design agreed with Justin: clicking a key sets the node to the EXACT vivid colour for that note (table in `pcolors`, ≤0.21¢) as a starting "tube of tone paint" — he can then desaturate/adjust freely; only that node changes.
- No new constants.

---

## N7 — Note keyboard in the colour editor (Nov 13) · Phase 2 of 3
- A ♫ KEYS button in the editor's sound row lays a 3-octave keyboard over the editor; press again (or ×) to put it away. ◀ ▶ slide the octaves shown (range label e.g. OCT 4–6). Gold = the note the selected colour sings now (the header also shows its name and cents); red = hover.
- Click a key → ONLY the selected node becomes the exact vivid colour for that note ("tube of tone paint"). After that it is an ordinary colour: desaturate, lighten, nudge freely (the note then drifts, and the header shows the cents). It plays through the live sound (N6).
- How the colour is found (`gpVividForFreq`): multi-octave pitch = hue pitch × 2^((L−0.5)·4) and lightness moves in ~5¢ steps, so for each target pitch the search takes the vivid-edge colours (one channel at 0 or 255) with lightness near that octave's window and picks the one whose pitch is closest — the hue makes up what lightness can't. Result: every reachable note lands within ~0.02¢ (checked for octaves 3–6). Notes in octave 2 (below ~B2) can't be reached by a colour (lightness would be near black) — the editor says so.
- The note shown includes the channel's own octave setting, so it matches the note row. Single-octave songs show one octave (F–E).
- Pitch only comes from the colour here — no stepOctaves/shift exist at a ribbon node, so there is no tune offset; exactness comes from the search.
- Still to do: Phase 3 — note labels above every ribbon stop.

## Finding — "yellow sounds quiet" (Nov 13, measured)
- Plain tone (editor HEAR with FX off): gain is constant for every colour — mass, gravity, RGB Particle and envelope do not touch it.
- With FX on and the Physics Engine/RGB Particle on in a channel: yellow (high R, high G, zero B) has the highest peak but the SHORTEST release (K=0 → release ≈0.25 s vs ≈1.8 s for red/green/blue), and Blue→Sustain gives it no sustain lift. So it is not mass fighting gravity (yellow is light: mass ≈0.33, so gravity damps it least) — it is the CMYK envelope (K→Release) plus RGB Blue→Sustain: yellow notes are loud-but-brief.

---

## N8 — Dockable keyboard + keys painted in the colour they make (Nov 16)
- The editor's keyboard is now its own small window (`#gk-pop`) belonging to the colour editor: opens docked above it, snaps to the editor's top / right / bottom / left when you drag its grab bar near an edge (gold outline shows the snap), floats freely when dropped elsewhere, FOLLOWS the editor when the editor is moved, and closes with the editor. If the chosen side has no room it flips to the opposite side. Clicking on it does not close a floating editor.
- Every key (editor keyboard AND the small step-editor piano) is painted with the colour it will make: hover = the key fills with that colour; the current note = that colour with a gold ring, glow and gold tint (replaces red-hover / gold). Keys that can't be reached are dimmed.
- Editor keys: the exact vivid colour for that note (`gpVividForFreq`, cached). Step piano keys: the step's colour after a press (`nlPlanMidi` — the same plan `nlApplyMidi` now uses, so what is shown is what is written).
- No new constants.

---

## N9 — Note on rollover for colour stops (Nov 16) · Phase 3 of 3
- Decision (Justin): no permanent note labels above ribbons (too crowded). Instead, hovering ANY colour stop — on a ribbon (channel, group, card/step) or in the editor's stop bar — shows a small tag: colour swatch · note name · cents · Hz. It is the pitch of that stop's colour alone (`activeRgbToFreq` × the owning channel's octave), i.e. the same number the editor's note display and the keyboards use; what a step actually plays is that colour after the ribbons blend it.
- Owner channel for a ribbon is resolved by `gpOwnerChannel(g,ti)` (channel ribbon → its channel; group ribbon → first melodic member).
- This completes the 3-phase note-tool plan (live sound N6, keyboard N7/N8, rollover N9). Parked: paste-a-list importer.
- No new constants.

## N9b — Selected stop keeps its note on show (Nov 16)
- In the colour editor, the selected stop (or end) carries a persistent tag above the stop bar: swatch · note · cents. It updates live as the colour changes, moves when you select another stop, and nudges inward at the left/right ends so it never clips. The hover tag skips the selected stop so the two don't overlap. Ribbon stops still use hover only.

---

## N10 — Palettes (Nov 16) · Phases 1 + 2 of 3
- **▦ PALETTES** button in the colour editor's sound row opens a dockable window (`#pal-pop`), default docked right of the editor; same dock/snap/follow/close-with-editor behaviour as the keyboard (drag the grab bar near an edge to snap, away to float).
- **Image → palette:** ⤒ IMAGE (file picker), drag-and-drop onto the window, or paste an image while it is open. The image is shrunk to ≤160 px in a canvas (never uploaded), clustered with k-means (k=12, k-means++ start, seeded so results are repeatable) in Lab colour space, and each cluster is replaced by the real pixel nearest its centre. Ordered by how much of the image each colour covers; near-duplicates (ΔE<4) are merged so you may get fewer than 12. Becomes a new palette "Palette from <file>" and the active one.
- **Palettes:** any number; each holds up to 30 colours in a 10×3 grid (Procreate-style). ＋ = new blank palette. ✓ circle = active palette. ••• menu: Rename, Duplicate, Add current colour, Clear swatches, Delete (two clicks to confirm). Click the name to rename.
- **Using colours:** click a swatch → the selected colour in the editor becomes it (plays through live sound, one undo step). Click an empty slot → saves the editor's current colour there. Right-click a swatch → removes it. RECENT COLOURS strip at the top fills as you settle on colours (30 max, "clear" to reset).
- Hovering a swatch shows its note (same tag as the stops).
- **Storage:** `localStorage` key `trico_palettes_v1` — global across songs, per browser (so per person on their own machine). NOT saved inside songs. Goal (Justin): Supabase, per user, with a later publish/share system → needs a table + RLS; Justin will supply SQL access when we get there.
- **Phase 3 (agreed, not built):** "snap to nearest exact note" (after-import, reversible toggle that keeps the original colours so it can be undone), "apply palette as stops" (one click turns a palette into ribbon stops = an image becomes a melody), Supabase sync/sharing.

## N11 — Palettes, Phase 3 (Nov 21): snap to notes + apply as stops
- Palette ••• menu gains:
  - **Apply as stops** — replaces the stops of the gradient/ribbon being edited with the palette's colours, evenly spaced (one undo step). **Apply as stops, low→high** — same, sorted by pitch (an image becomes a scale). Stops are spread across the whole ribbon by position, not locked to steps, so between stops the colour glides.
  - **♪ Snap to notes · keep the look** — every swatch moves to its nearest 12-ET note; saturation and lightness stay, the hue slides (uses the Colour-mode `shiftColorCents`). Lands within ~3¢ (checked: ≤2.9¢ on a test image); a colour that can't hold it that way falls back to the exact colour. NOTE: hue→pitch is not monotonic (red zone), so a colour near red/orange can jump far in hue — "keep the look" keeps S and L only.
  - **♪ Snap to notes · exact colours** — each swatch becomes the vivid colour that sings its nearest note (≤0.02¢ on test; fully saturated).
  - **↺ Restore original colours** — snapping is reversible: the originals are kept on the palette (`orig`) and a ♪ marks a snapped palette. Adding or removing swatches while snapped updates both lists; Clear drops the snap.
- Saved in the same localStorage entry (`trico_palettes_v1`): `snap`, `orig` per palette.
- Still open: Supabase per-user palette storage + publish/share (needs a table + RLS; Justin will provide SQL access).

## N12 — Palettes in Supabase (Nov 22)
- Table `public.palettes` (file `palettes-table.sql`, run once in the Supabase SQL editor): one row per palette — `id` uuid, `owner_id` (→ auth.users, default auth.uid()), `owner_name`, `name`, `colors` jsonb (≤30 hex), `snap` ('keep'|'vivid'|null), `orig` jsonb, `sort_order`, `published` (reserved for the future share system), `created_at`, `updated_at`. RLS: owners have full access to their own rows; anyone may SELECT rows with `published = true` (nothing sets it yet).
- Behaviour (signed in with Discord): palettes are pulled on sign-in and when the window is opened (if >60 s since the last pull) and pushed 0.8 s after any change (create / edit / rename / reorder / delete). Last write wins per palette by timestamp (`u` locally, `updated_at` in the cloud); a palette that exists only on this device is uploaded; an untouched empty "Untitled" starter is dropped if the account already has palettes. localStorage stays as a cache. Signed out = local only (status line says so).
- Privacy: the local cache remembers which account it belonged to (`palData.owner`); signing in as a different account starts clean and never uploads the other account's palettes.
- Old short palette ids were migrated to UUIDs. Recent colours and the active-palette tick are NOT synced (they stay per browser).
- Status line in the Palettes window: ☁ saved to your account / saving… / local only / ⚠ error (a missing table is reported plainly).
- Not built: publish/share UI, multi-device live updates (a refresh or reopening the window pulls).

## N13 — Play ribbon + Cards in a row (Nov 22)
Two buttons in a row above the ribbon in the colour editor. Both are opt-in actions; nothing changes existing songs unless you press them. No new physics: both use the existing colour→pitch chain.
- **▶ PLAY RIBBON** — runs the ribbon's colours end to end, sampled with `gradAt`, each colour sung through `gpLiveSound` (plain tone, or the channel's real one-shot when FX is on; volume = the shared piano volume). Works even if HEAR is off. Length is **tempo-timed: one bar = 4 beats = 240/bpm s**. A white playhead runs along the bar; ■ STOP (or closing the editor) ends it. **~ GLIDE** (default) slides continuously; **▮ STEP** plays one note per colour stop, one beat each (toggle button beside it; switching mid-play restarts).
- **▤ CARDS IN A ROW** — writes the channel's suit onto its steps in piano order (BASE_CARDS order: Ace…10 then courts for a minor suit; the majors for Major), one card per step from step 1, stopping when the steps run out. **Replaces** the channel's notes: steps beyond the suit are emptied, and per-step octave, colour shift and velocity on every step are reset. One undo step (`pushHistory`) brings everything back. It acts on the channel that owns the open ribbon (for a group ribbon: the first melodic channel in the group). It doesn't start playback; the pattern plays like any other, so leave it on loop and tune the ribbon stops. The button flashes "✓ n CARDS PLACED". **Safety (Nov 26):** if the channel already has notes, the first press turns the button into "⚠ REPLACE n NOTES? CLICK AGAIN" (3 s window, closing the editor disarms); the second press does it. An empty channel fills at once.
- Why the row button lives in the ribbon editor, not the piano: the piano is about one step; this is about the whole channel + ribbon, so it shouldn't depend on which step you last selected.

## N14 — Export: choose how many times it loops (Dec 5)
- The Export window has a **LOOPS** stepper (− / typed number / +) between the info line and the WAV/MP3 buttons. In Song mode it reads **SONG LOOPS** and lays the whole arrangement end to end N times (default 1 = the song as it is); in Pattern mode it is the number of times the current pattern repeats (default 4, as before). Each mode remembers its own number (localStorage `trico_export_loops`, per browser).
- The info line shows the length of one pass, the total duration and the WAV/MP3 sizes, updating as you change the number. Loops chain sample-accurately in one render (not copies of a finished file), so a reverb or delay tail from the last notes of one pass rings into the start of the next, the same as live looping; the tail is added once at the very end.
- **WEDGED:** one export is capped at 20 minutes (the offline render holds the whole song as 32-bit stereo in memory, ~0.5 GB at 20 min). If the number asked for would go over, it is lowered to the most that fits and the window says so.
- Fix alongside: the duration estimate now follows the same tempo rule as the renderer (a clip's own tempo, otherwise the song tempo; it no longer carries one clip's tempo into the next clip's estimate), so the file length always matches what is scheduled.
- Not changed: the song's loop section (B0) is still ignored by export; export always renders the full arrangement.

## N15 — B2 Phase 1: note length (Dec 12)
**Status: B1 ✔ (piano inline under the cards, add-pattern chips gone, patterns dragged from their slots into the timeline: confirmed by Justin Dec 8).**
- **Idea:** a card is held for N steps instead of always one. Length decides when the release begins; everything else in the envelope (ΔtRTVI, RGB particle, effects) shapes the sound around that moment. Non-extended envelopes fit their release inside the hold; extended ones add it after.
- **Data:** `pd.stepLen[si]` (whole steps, ≥1). Sparse and opt-in: the array only exists once a note has been stretched; missing or 1 means the old behaviour. Helpers `stepLenOf(pd,si)`, `setLen(pd,si,n,sc)`. It travels with the card like octave and velocity: drag-move/copy, step-selection copy/paste, channel copy/paste, melody copy/paste, ‹ › row shift, pattern resize, flatten, and Cards in a row (resets to 1). An emptied step forgets its length and a length is trimmed to the pattern end (`lenSanitize`, run at every `render()`).
- **Sound:** `fireStep(step,t,bpm,endStep)`: hold time = (N − 1 + NOTE_FACTOR) × step. **WEDGED:** NOTE_FACTOR = 0.75 is the old hand-picked one-step length, so the same ¼-step breath of silence closes every note and N = 1 is bit-identical to before (checked: 1.000×). A note never runs past the end of its pattern (live and export), nor past a clip's trim end in the timeline. Export uses the same path, so exported audio holds the notes too.
- **Overlap (Justin, Dec 8):** held notes may overlap whatever sits in the steps they cover; those cards play on top, tails overlapping, like release tails do today. No blocking, no cutting.
- **Pattern end (Justin, Dec 8):** clip at the pattern's end (patterns stay self-contained when dragged into the timeline).
- **UI:** a filled one-step card shows a ◢ grip at its corner on hover; drag it right along the row (snaps to whole steps, small "held N steps" label). A longer note draws a bar in the card's own colour along the bottom of the cells it covers, with a handle at its end; drag it to change the length, double-click it for one step. Right-click a card → HOLD (STEPS): 1 2 3 4 6 8. One undo step per drag.
- **Not yet:** half steps (needs the clock divider, deferred); piano roll = Phase 2 (one channel at a time, card order by default, inline under its channel); pitch-order toggle, keyboard strip and cents offset = Phase 3.
- **Parked (Justin, Dec 8): voice modes** — retrigger, legato, voice stealing, portamento, mono/poly-phonic, unison, possibly paraphonic (several oscillators sharing one filter and envelope). Next to this phase's length; to be designed as its own "mode" phase. **Combine patterns:** select 2+ patterns → a new combined pattern (originals kept) that replaces them on the timeline; a way to make one long melody out of several short patterns, and a remedy if the pattern-end clip ever limits a phrase.
- **Visualizer idea (Justin, Dec 8):** show played notes on piano keys, and show how many cents each tone is from the note; Justin plays by ear and remembers music as hand shapes on keys, so the keyboard strip in Phase 3 is the first step of this.

## N16 — B2 Phase 2: the piano roll (Dec 13)
- **What:** a ♫ button in a channel's header (beside ▬▬ and ♪) opens a **piano roll under that channel's cards**; one channel at a time (`rollCi`, not saved with the song). × or pressing ♫ again closes it. Melodic channels only.
- **Layout:** rows = the suit's cards in piano order (the card picker's order; first card at the bottom: Ace … 10, then the courts; the 22 majors for Major), labelled at the left edge. Columns = the steps, built with the same cell width, gap and beat gaps as the card row so they line up exactly; the playing step is lit down the whole column. Each note is a bar in its **effective colour** (card → ribbons, as it will really sound), as long as its hold. Tall rolls (Major) scroll inside the panel.
- **A channel holds one card per step**, so each column carries one note. Rolls can overlap notes in time but not stack two in a column; stacking needs another channel (or the parked voice modes).
- **Editing (every action is one undo step):** click an empty cell = add the note there and hear it (drag sideways while pressing to set its hold); click a column that already has a card = **replace** it, keeping that step's hold, octave and volume (Justin, Dec 13); drag a note = move it (sideways changes step, up/down changes card; it lands via the same `dropCard` the grid uses, so hold, octave, colour shift and volume travel with it; dropping onto an occupied column replaces that card); drag a note's right-edge handle = stretch (whole steps, stops at the pattern end); click a note = hear it; right-click a note = delete (and its octave/shift/hold/volume reset, like Clear). Hearing uses the piano's HEAR/FX setting (plain tone, or the channel's real one-shot).
- **Not in Phase 2 (by choice):** velocity lane = **Phase 2b** (a strip under the roll, a bar per note, 0–127, like Ableton; Justin wants it, split off so the note drawing could be felt first); pitch-order rows, keyboard strip, cents offset = Phase 3.
- **Header layout (Dec 13):** the channel's tool buttons (colour ribbon swatch, ▬▬ step ribbon, ♪ note row, ♫ roll, and the ◆/▮ tune⇄colour mode when the note row is open) moved from the octave line onto their own row under the octave shift (`.chan-tools`), with more room between them; the row wraps if it ever needs to.

## N18 — B2 Phase 2b: velocity lane in the roll (Dec 13)
- **What:** a **VELOCITY** strip under the piano roll, one bar per note, columns lined up with the steps above. A bar's height is that step's velocity 0–127 (`pd.stepVelocities`, the same value the card's `v##` badge and the right-click VELOCITY slider use), drawn in the note's effective colour with the number on top; a dashed line marks the usual level, 100. Only steps that hold a note have a bar.
- **Editing:** press or drag a bar to set its height (undo = one step per gesture); drag sideways across bars to paint each to the pointer's height; press the same bar twice quickly to return it to 100 (a true double-click isn't possible because the first press rebuilds the lane). Velocity scales the note's volume exactly as before (`channel.vol × velocity/127`), so nothing about existing songs changes.
- **Not in the lane:** hearing the note at the dragged velocity (the roll's preview still plays at the piano's level); Phase 3 = pitch-order toggle, keyboard strip, cents offset.

## B3 — layers + Master track: plan and decisions (Dec 19)
**Phase 3 of the roll (pitch order, keyboard strip, cents offset) is paused by Justin; B3 comes first.**
- **Picture:** layers are sheets of tracing paper stacked on the timeline, each carrying its own run of whole patterns, all played together; the Master track is the room every sheet passes through.
- **Decisions (Justin, Dec 19):** (1) a layer = **whole patterns, stacked** (not one lane per channel); (2) first version of a layer = **name, volume, mute, solo** (no per-layer pan, meter or effects bus yet; effects live on the Master track); (3) later starts via **rest blocks** (stretchable silent clips), so every lane stays a back-to-back sequence like today and insert/replace dragging keeps working; (4) **tempo lives on the Master track** as one tempo line for everything (replacing per-clip tempo).
- **Order:** **B3a** under the hood, no visible change: the player and the exporter play any pattern they are handed (today `fireStep` reads `patterns[activePatternIndex]`), the current timeline stays as **Layer 1** with extra layers stored beside it (the 71 uses of `arrangementClips` keep working, old songs load and play identically), and a **tempo map** (step → BPM) is built from the old clip tempos so playback and export are identical. → **B3b** stacked lanes: shared ruler and playhead, lane headers (name, M, S, volume), add/remove layer, drag patterns into any lane, rest blocks. → **B3c** all layers play and export together; voice-count stress test (every layer multiplies the notes sounding at once). → **B3d** Master track strip: volume, pan, meter, the existing master EQ and colour filter moved onto it, the **tempo line** (tempo flags at steps, editable), and an empty rack for what follows. → **Limiter** (hard, and the asymptotic "wall" soft option) → **Compressor with sidechain** (its picker lists the real layers).
- **Tempo notes:** old per-clip tempos are migrated on load into tempo flags at each clip's start step (nothing audible changes). The header BPM box stays as the tempo at step 0. First version = tempo jumps at a flag (ramps/ritardando later). Open for Justin: flags as jumps only, or ramps from the start?
- **Watch:** scheduler and playhead math use the global `bpm` today (they need the tempo map); full DOM rebuilds in `renderTimeline`; per-note native nodes × layers.

### B3 tempo update (Dec 20)
- Justin confirmed: no existing song varies its tempo (each song holds one tempo; different songs differ). Migration is therefore trivial: old clip tempos become flags, and in practice a song has at most one distinct tempo.
- Tempo flags: JUMPS ONLY in the first version. The tempo map is built so RAMPS (ritardando / accelerando between two flags) are easy to add later. Ramps are not wanted now.

## N19 — B3a: under the hood for layers (Dec 20) · no visible change
- **What changed (nothing you can see or hear):** the player and the exporter now play whichever pattern they are handed, not "the active pattern". `fireStep(step,t,clipBpm,endStep,pat)` takes the pattern as its last argument (default = the active pattern, so every old caller is unchanged). A new `songSlotsAt(step)` lists everything that sounds at one timeline step across all layers; the scheduler fires each slot. `getClipAtStep(step,clips)` takes an optional clip list (default Layer 1).
- **Layers are stored, not shown yet:** Layer 1 is still `arrangementClips` (all ~71 uses untouched). Layers 2+ live in `extraLayers` = `[{id,name,vol,mute,solo,clips}]`, empty for every existing song. Saved in the cloud payload (`tracks.extraLayers`), the local save, and undo snapshots; old songs load with none (`layersNormalize`). Deleting, inserting or re-ordering patterns re-points the clips in every layer (`allClipLists()`). The song length is the longest layer (`getTotalTimelineSteps`). In this step extra layers have no volume/mute/solo effect yet (B3c) and no UI (B3b).
- **Tempo map:** `tempoAtStep(step,base)` = BPM at a timeline step, read from Layer 1's clip tempos (a clip with none follows the song tempo; past Layer 1's end the last tempo carries on). **Deviation from the Dec 19 plan:** old clip tempos are *read as* the map for now rather than migrated into stored flags; the stored flags (and their editor) arrive with the Master track in B3d, when there is a place to show them. Songs sound the same either way. The playhead now uses the tempo of the step actually sounding (it used the song BPM, so it drifted if a clip had its own tempo; identical when tempos match).
- **Export:** song mode now walks the timeline step by step (all layers together, tempo from the map) instead of clip by clip; pattern mode unchanged. Duration estimate adds the overflow when a layer runs longer than Layer 1.
- **Checked (headless Chromium):** same test song (3 clips, repeats, trims, a 12-step pattern, a velocity, a held note, drums; 2 loops) rendered with the old and the new build: max sample difference 3e-8 = exactly the difference between two renders of the *old* build against each other (~−150 dB, an existing run-to-run noise floor), with one tempo and with three different clip tempos; same length and duration estimate. Live playback: 22 of 22 note events at the same time, card and length. Two identical layers render exactly 2× one layer (difference 0, drums muted since drum noise is random); a longer second layer extends the render (23.0 s = the estimate). Save → reload, undo snapshot and pattern delete all carry the layers.
- **WEDGED:** nothing new.
- **Next:** B3b — stacked lanes in the timeline (lane headers: name, M, S, volume; add/remove layer; drag patterns into any lane; rest blocks).

## N20 — B3b: layers you can see (Dec 20)
- **Lanes:** the timeline is now a stack of **lanes**, one per layer, on one shared ruler, loop bar and playhead (the playhead and the drag ghost reach through every lane). Layer 1 gets a header like every other (Justin, Dec 20: "all layers look alike"). A fixed **header column** (not scrolling sideways) sits left of the lanes: **name** (click to rename), **M** mute, **S** solo, a **volume** slider with a dB readout (double-click it = 0 dB), and **×** to remove (layers 2+ only; asks first if it holds clips; undo brings it back). **+ LAYER** under the headers adds a layer. A muted (or un-soloed) lane dims.
- **Layers really sound:** the layer's **volume is a real fader** (a gain on the way into the channel's bus, so channel meters and the master chain are unchanged); **mute/solo** work like channel mute/solo, separately (a layer solo means "hear only soloed layers"). A layer fader left at 0 dB uses the exact old path, so every existing song is bit-identical. Layer settings apply in **Song mode** only (Pattern mode plays one pattern and ignores layers). Saved with the song (`tracks.layer1`, `tracks.extraLayers`), local save and undo.
- **Dragging:** drag a pattern chip from the Pattern bar onto any lane (outer quarters of a clip = insert, middle = replace, as before); drag a clip by its bar **within its lane to re-order, or down/up into another lane** (gold insert marker shows where); one undo step. Selection, copy/paste, resize and the ⚙ settings popup all act on the lane you last touched (`tlLayer`); touching another lane clears the selection first. Right-click a lane's background to paste at its end.
- **Rest blocks:** a rest is a silent clip (`rest:true`, length = `trimEnd − trimStart`), drawn hatched with a dashed edge, labelled "REST · n steps". Right-click a lane or a clip → **Rest before / after / at end** with 4, 8, 16 or 32 steps; stretch or shorten it with its edge handles (no pattern limit); drag it like any clip. Dropping a pattern on a rest (or "Fill with a pattern…") turns it into that pattern. This is how a layer starts later. Rests count in the song length, the tempo line, and the export estimate; a rest has no ⚙ popup.
- **Plan change:** layer volume/mute/solo were planned for B3c; they were folded into B3b because lanes whose M/S/volume did nothing would mislead. B3c is now only the **voice-count stress test** (many layers × many channels at once) and any fixes it finds.
- **Checked (headless Chromium):** old vs new build renders identical to the noise floor (3e-8) on the standard song, with and without clip tempos; lanes and header rows equal height; + LAYER, chip drop into lane 2, clip moved across lanes with the mouse and undone exactly; rest added from the menu and stretched (8 → 19 steps); rename; mute / solo / volume checked on rendered audio: both layers = 2× one, one layer at ×0.5 adds exactly half, mute and solo leave the other layer alone, layer volume 0.25 gives exactly 0.25; save → reload keeps names, volume, mute and rests; deleting a pattern re-points clips in every layer; a 32-step rest at the start of Layer 1 lengthens the render by exactly 32 steps and the estimate agrees; a layer that starts with a 16-step rest sounds exactly 16 steps late.
- **WEDGED:** nothing new. (Header 136 px wide, lane height 62 px: layout choices.)
- **Not yet:** re-ordering layers by drag; per-layer pan/meter/effects (effects live on the Master track, B3d); Ctrl+C/Ctrl+V of clips could not be exercised by the headless keyboard (the same on the old build), though the copy/paste functions themselves were checked across lanes.
- **Next:** B3c (voice-count stress test, done: see N21), then B3d Master track strip.

## N21 — B3c: the voice-count stress test (Dec 20)
- **Test:** headless Chromium, 2 CPU cores, no sound card. A 16-step pattern with every step filled on 8 melodic channels plus drums (and a heavy variant: ΔtRTVI on, 1.5 s release, 2-step holds, 160 BPM), the same pattern in 1, 4, 8 or 16 layers; also 16 layers × 16 channels. Live playback (scheduler timing, notes sounding at once) and offline export (render time).
- **Finding 1, the scheduler (fixed):** the work done on the main thread at each step grew with layers × channels, and most of it was the **drum hits**: each hit allocated a new noise buffer and filled it sample by sample with random numbers. The slowest 1% of steps took 8 / 27 / 60 / 90 ms at 1 / 4 / 8 / 16 layers; the scheduler looks ~100 ms ahead, so 90 ms is the edge. **Fix:** one shared 3-second bank of white noise per audio context; each hit starts from a random spot in it (`DRUM_NOISE_POOL = true`; set false to go back to a fresh buffer per hit). Same kind of sound, each hit still different. Slowest 1% now 4 / 9 / 15 / 32 ms; total scheduling work for 16 layers fell to ~28% of before. **Checked:** drum-only render old vs new: RMS 0.1195 vs 0.1195, six band energies within 0.2 dB, same length, hits differ from each other. Drums were never bit-reproducible (random), so only the character can be compared. Melodic audio untouched (layer tests as in N20 unchanged).
- **Finding 2, the audio engine itself (not a bug, a ceiling):** every note is 1 oscillator + gain + panner (Major also a second oscillator). Notes sounding at once: 24 (1 layer) → 96 → 192 → 384 (16 layers) in the plain test; the heavy test reached 848, 1,696 and 3,280. In this sandbox 384 simultaneous notes played cleanly; at about 1,700 and above the audio clock fell behind (the speaker thread could not keep up). Export render time grows with layers: 8.5 s of music took 1.8 s (1 layer), 8 s (4), 31 s (8), 76 s (16) here. Your own computer is likely faster; a realistic song (a few layers × ~9 channels, ~100 notes at once) is nowhere near these limits. No fix needed; a **voices-now readout** on the Master track (B3d) would show the load as it happens.
- **WEDGED:** the noise bank length (3 s, longer than any drum hit) only.
- **Next:** B3d, the Master track strip (N22).

## N22 — B3d part 1: the Master strip (Dec 21)
**Plan for B3d (Justin's choices, Dec 21):** (1) the Master track lives in the **top header, always in view** (it does not scroll away with the timeline); (2) the master EQ and colour filter stay in the Analyzer and the strip **opens** them (nothing about the EQ was moved, so songs are unchanged); (3) the tempo line = **flags on a lane** (jumps only, ramps later); (4) extras: **voices-now readout** and **empty rack slots**. Part 1 (this entry) = the strip. Part 2 = the tempo lane + stored flags.
- **Where:** a third row in the sticky header, under the pattern bar: **MASTER · VOL · PAN · M · RACK [EQ] [COLOR] [LIMITER] [COMP] · VOICES n**. The header grew by about 27 px.
- **VOL** −60 … +6 dB (bottom = off), double-click = 0 dB. **PAN** is a **balance**: moving right turns the left side down by cos(pan·π/2) (nothing is moved or mixed, left and right keep their own sound); at full right the left side is silent. Double-click = centre. **M** mutes everything at the speakers; the meters, spectrum and scope read what leaves the Master, so they go quiet too.
- **Where it sits in the sound:** layers → channel buses → master bus → EQ (+trim) → **Master fader** → speakers. The fader is one gain, then a split, one gain per side, a merge. At 0 dB, centre, unmuted every gain is exactly 1, so **the sound is bit-for-bit the old sound** (checked: maximum sample difference 0 against the build before, on the standard song, with the EQ + trim + a band on, and with a second layer). It is part of export too (the offline path goes through the same fader). Saved with the song (`tracks.masterTrack` = {vol, pan, mute}), local save, undo (one step per slider drag; reset by double-click, mute and loading a song are steps too); old songs load with the default.
- **RACK:** **EQ** and **COLOR** light up when that stage is on; clicking opens the Analyzer on the EQ tab (COLOR also switches to the colour view). **LIMITER** and **COMP** are dashed, disabled slots waiting for their phases.
- **VOICES:** the number of oscillators and noise bursts sounding right now (live only; export is not counted). A card note is one (Major two); a drum hit is one or two.
- **Checked (headless Chromium):** offline render: vol 0.5 → ×0.5 exactly; mute → silence; pan +0.5 → left ×0.7071, right ×1; pan −1 → right silent; live meters show the same moves (vol 0.5 reads about half, pan +1 empties the left, mute reads zero); save/reload keeps the values; undo steps; rack buttons open the right tab/view; header stays pinned on scroll.
- **WEDGED:** the balance law cos(pan·π/2) (a common mixer choice, not derived); the +6 dB top; 130 px slider widths.
- **Next:** B3d part 2 (N23): the tempo lane.

## N23 — B3d part 2: the tempo line (Dec 21)
- **Picture:** a conductor's baton marking where the pulse changes. The **TEMPO** lane sits under the ruler and loop bar (it must line up with the steps, so it lives on the timeline, not in the header strip). The dashed chip at the left is the song tempo (the **BPM box in the header**). Each **flag** is a gold line with a chip: from that step on, the tempo **jumps** to the flag's BPM and holds until the next flag. Past the end of the song the last tempo carries on.
- **Editing:** click an empty spot on the lane = drop a flag at that step (snaps to whole steps; its BPM starts as the tempo already there) and the BPM box opens: type it, Enter. Click a chip = edit its BPM. Drag a chip = move it (stops one step short of its neighbours; never onto step 0). Remove with the chip's **×** (on hover) or right-click. Allowed range 20–400 BPM, one decimal. Every action is one undo step. **Deviation from what I first described:** removing is × or right-click, not double-click, because a click already opens the BPM box and the two would fight.
- **Data:** `tempoFlags = [{step,bpm}]`, sorted, saved with the song (`tracks.tempoFlags`), the local save and undo. A ramp (ritardando / accelerando) can later be one more field on a flag; the map is read in one place (`tempoAtStep`), as planned. **Not built:** ramps; flags are absolute song steps, so moving a clip does not carry its flag.
- **Old songs:** a song with no `tempoFlags` is converted once on load: each Layer-1 clip tempo becomes a flag at that clip's first step (only where the tempo changes) and the clip's own tempo is cleared. Checked: a song with clip tempos 96 and 150 renders **exactly the same** (maximum sample difference 0) before and after conversion; a one-tempo song also renders identically. Justin's songs have a single tempo, so they carry no flags.
- **Clip settings box (BPM):** now writes or clears a flag at that clip's start step (one source of truth).
- **Follows the line:** playback (step spacing checked live: with flags at steps 8 and 20, 113.6 ms per step before step 8, 56.8 ms at 264 BPM, then 227.3 ms at 66 BPM), the playhead, the export render, the export length estimate (it walks the song step by step along the line; estimate = rendered length for flagged songs), and the **clock labels** on the ruler and ghost (they add up the real time across tempo changes). Pattern mode ignores flags (it plays one pattern at the BPM box).
- **Header "N BPM" label** by the pattern still shows the song tempo, not the tempo at the playhead.
- **WEDGED:** nothing new.
- **Next:** B3 is complete. Limiter (hard + asymptotic soft wall) in the empty rack, then Compressor with sidechain. Housekeeping Justin asked for: decide what to do with the Project's copy of this key (use only the wiki version, split into two files, or condense).

## N24 — B3e: the Wall, the limiter (Dec 24)
- **Where:** the last stage of the sound: layers → channel buses → master bus → EQ → Master fader → **WALL** → speakers. The meters, spectrum and loudness now read what leaves the Wall. In the Master strip the **LIMITER** slot is live (lit = on), a small **GR −x.x** readout appears next to it while it works, and clicking it opens **THE WALL** panel.
- **Off = a plain wire.** The wall is **off by default**; with it off the sound is bit-for-bit what it was (checked: maximum sample difference 0 against the build before, on the standard song, with the EQ + trim + a band on, and with a second layer).
- **Two walls, one switch (MODE):**
  - **SOFT** — a curve that bends the wave as it nears the ceiling; zero delay. **LAW c** (default): y = C·tanh(g·x / C). **LAW ZENO**: y = C·u/(1+|u|) with u = g·x / C. (C = ceiling as a linear amplitude, g = drive as a linear gain.) Both have slope 1 at zero, so quiet sounds pass almost untouched (a quiet test song stayed within 64 dB under its own level), and both approach C without reaching it; the ceiling is the asymptote, so in SOFT the peaks stay below it. Checked: output = the formula to within 5e-7 for both laws.
  - **LIMIT** — a look-ahead hand on the fader (an AudioWorklet): it reads both channels together (the stereo picture does not lean), looks 5 ms ahead, finds the lowest gain any sample in that window needs (a sliding minimum), averages it over the same 5 ms so the level eases down in time, and lets go with a one-pole **RELEASE**. The wave keeps its shape; only its level moves. Checked: a loud 4-layer mix with peak 1.555 came out with peak exactly 0.89125 (the −1 dB ceiling); with a quiet song nothing was touched (difference 0).
- **Knobs:** CEILING −12…0 dB (default −1.0) · DRIVE 0…+18 dB (pushes the mix into the wall; default 0) · RELEASE 10…1000 ms (LIMIT only; default 120) · a **TAKING OFF** bar (dB removed right now; LIMIT reads the hand's own gain, SOFT compares peak in against peak out) · a picture of the curve (in across, out up) · ON/OFF. Double-click a slider to reset it. Every change is an undo step (a drag is one).
- **Timeline:** LIMIT holds the sound back by 5 ms (240 samples at 48 kHz). **Live**, the sound is 5 ms behind the playhead while LIMIT is on (nobody can hear 5 ms, but it is not zero); **export** is trimmed by exactly that much, so the file is perfectly aligned with the song, and its length equals the estimate. SOFT has **no delay**. (WaveShaper's 4× oversampling would add ~4.4 ms of delay, so I turned oversampling off. The price: at very heavy DRIVE the SOFT curve can add a little high-frequency fizz that oversampling would hide. A cleaner version with the delay compensated can come later if it is ever heard.)
- **Presets:** built in (SOFT: Gentle shelf, Warm push, Zeno wall · LIMIT: Safety net, Loud and clean, Slow breath) and **your own** (SAVE / DEL), kept in this browser under `trico_wall_presets` and usable by any song, like the EQ presets. The song itself always carries its wall settings (`tracks.masterWall` = {on, mode, law, ceil, drive, rel}), in the local save and in undo too.
- **The physics, plainly (WEDGED analogy):** relativity says speed v = c·tanh(rapidity): push a particle harder and its speed approaches c but never reaches it. SOFT 'c' uses exactly that curve with the ceiling playing c and the push (g·x) playing rapidity. The tanh is exact; calling amplitude a "velocity" is an analogy, so it stays flagged WEDGED. ZENO is the same wall approached more slowly (half the remaining distance each time). At a push equal to the ceiling (g·x = C) the 'c' curve gives 0.76·C (−2.4 dB), ZENO gives 0.50·C (−6.0 dB); at twice the ceiling, 0.96·C against 0.67·C. **Justin asked (Dec 24) to hear both and to be reminded of this choice: bring it up again after he has listened.**
- **Fallbacks:** if a browser cannot run AudioWorklets (or its page is opened in a way that blocks them), LIMIT quietly uses SOFT instead and the panel says so. The worklet is loaded from a data: address, which works from a page opened straight from disk as well as from a web address.
- **WEDGED:** the 5 ms look-ahead; the 12 ms switch fade; the 8× curve range; the preset values; the 3-second drum-noise bank (N21) unchanged.
- **Next:** Compressor with sidechain (the COMP slot). It will use the same worklet pattern; the picker should list real layers as sidechain sources.

---

## N25 · B3f — The Compressor (Dec 24)

**Metaphor.** A hand on a volume knob that turns the level down when the sound it *watches* gets loud. Normally it watches the mix itself. With a **sidechain** it watches something else (a channel or a layer) while turning down the whole mix, so a pad can breathe with the kick.

**Where it sits.** EQ → **COMPRESSOR** → Master fader → Wall (fixed order, the classic EQ → comp → limiter). Master only for now. Justin's plan (Dec 24): after this phase, every channel gets its own EQ + compressor + limiter by default. Off = a plain wire (bit-for-bit identical to before; verified offline, also with EQ + limiter on).

**Law.** Detector = max(|L|,|R|) per sample, in dB. Static curve with soft knee (standard quadratic knee). Gain reduction `g` moves toward its target with one pole: attack time when the target rises, release time when it falls (dG/dt = (target − G)/τ, the ΔtRTVI drag law, τ = inertia ÷ resistance). No look-ahead → **no delay**, timeline stays exact. AUTO makeup = loudness match (see N26). MIX blends dry and compressed (parallel). SC LOW-CUT is a 2nd-order high-pass on the watched signal only.

**WEDGED (hand-picked):** every default and preset value; the 1-pole detector smoothing; the AUTO makeup rule; the slider ranges. The *reading* of attack/release as inertia ÷ resistance is an analogy (WEDGED), not a derivation.

**Build.** AudioWorklet `trickno-comp` (same pattern as the Wall: data: URL, `processorOptions`, GR over the port, offline `__compReady`). Two inputs: the signal, and the watched signal. `masterComp={on,src,silent,thr,ratio,att,rel,knee,makeup,auto,mix,low}`; source `'mix'`, `'ch:<id>'` or `'ly:<id>'`. Every note routes through `compRoute(a,panner,channel)`, which also feeds the sidechain bus `C.sc` when the note belongs to the watched channel or layer; **SILENT TRIGGER** stops the watched source being heard in the mix. If the source is deleted the compressor quietly watches the mix again and the panel says so. UI: `#comp-panel` (shares `.mpanel` style with the Wall), `#ms-comp` button, GR text `#ms-cgr`. Presets: built-in (Glue, Punch, Parallel squeeze, Breathe, Hard duck) + user presets in localStorage `trico_comp_presets`. Saved with the song (`tracks.masterComp`), local save, undo, reset.

**Checks (headless).** Off = diff 0 vs the build before. Sine at −10 dB, thr −20, ratio 4, no knee → 0.1393 peak (ideal steady 0.1334; the rest is the detector following the wave's ripple). Below threshold = untouched (0.0500). Sidechain: tone under threshold stays 0.1000 after the trigger, drops to 0.0209 during it. Song render: peak 0.311 → 0.233, same length. Live: worklet node present, GR readout moves, off restores. Panel, presets, undo, lost-source fallback and reload persistence all work; no page errors.

**Not yet:** NOTES ducker (reads the score, zero lag), kick-only source, per-layer / per-channel compressors, rack drag-reorder.

**Open:** Justin asked (N24) to hear SOFT `c` vs `ZENO` and be reminded.

## N26 · B3f fixes (Dec 25)
- **Rack order on the strip** now reads EQ · COLOR · **COMP** · **LIMITER**, matching the audio order (it already was EQ → comp → fader → wall). The GR readouts have fixed-width slots (and VOICES a minimum width), so no button moves while numbers change (Justin's video showed COMP jumping).
- **AUTO makeup is now a loudness match.** Old rule gave back −thr·(1−1/ratio) dB (Glue: +9 dB) to everything, which made Glue about 8 dB louder on the test song while barely compressing (crest 14.6 → 15.1 dB). New rule: the worklet gives back the *average* gain reduction with a 2 s memory (WEDGED: the 2 s). Glue on the test song: rms −24.7 dB → −25.0 dB. Manual makeup is unchanged; the panel shows "auto"; the curve picture draws auto as 0.
- Justin's note: he is not sure how to judge compressor/limiter sound; wants patience and plain explanations. Open ideas from him: should the comp/limiter stay on while composing (answer given: build with them off or on as an effect, judge with level-matched A/B); a per-band list for comp/limiter like the EQ's band list (multiband) — ask what he means before building.

## N27 · Character presets set EQ + COMP + LIMITER (Dec 25)
Picking a built-in musician / game / tape preset in the EQ preset list now also sets the compressor and the wall (`CHAR_DYN`, `charApplyDynamics`): comp on with AUTO makeup, watching the mix; wall on, SOFT or LIMIT per preset. One undo step covers all three. Afterwards each can be changed alone. "Starting points" (Flat, Feel the floor…) and "Yours" (user EQ presets) set only the EQ. The wall's LAW (c / zeno) is left as the user has it, so he can compare. **All values WEDGED**: rough sketches of the general character of those records, not their real settings (Justin: fine, "this is how I learn"; later he will develop his own). Loudness vs dry on the test song: 0 to +3 dB for most, Death Grips +4.9 dB (drive 9, intended).
Idea parked from Justin: a visualization phase that draws what the physics equations are doing (the comp's gain trace with attack/release drag, the wall's c / zeno curves live).

## N28 · Version tag, Death Grips eased (Dec 26)
- **Version tag** beside the title ("N28 · Dec 26"). Rule: bump it on every change to organ.html; the number is the key section and the commit-message number. Justin uses it to see he has the latest file.
- Death Grips dynamics eased (comp thr −22, ratio 6; wall drive 6) after he found it too extreme; Radiohead's combo "nearly perfect" (comp and limiter made it, EQ alone was boring).
- Justin's notes (Dec 26): sidechain works and he wants it on channels and layers. Wants a master "character" above EQ / comp / limiter so he can mix, e.g., Death Grips EQ with the Radiohead comp+limiter. Wants a plumbing / blueprint-style signal-flow view later (UI/UX phase), where the order EQ → comp → limiter is obvious. Fear: setting up each channel's chain will overwhelm new songs, and he loses the phat-synth sound when he noodles with EQ/comp/limiter in Ableton; wants a "crutch" that does not limit others. After this, the drum system upgrade.
- AUTO makeup is on by default in code (`masterComp.auto=true`, `compNormalize`); with it off and makeup 0 the song is quieter, so the effect is heard less.

## N29 · Per-channel compressor + soft wall (Dec 26) — Phase A of the channel chains
**What.** Every channel now has its own compressor and its own SOFT wall, stored in `channel.dyn={comp,wall}` (saved with the channel, so with the song, undo and local save). Same engines and panels as the Master: the COMP / LIMIT buttons in each channel's header open the same two panels, retargeted to that channel (panel title says which). Master is unchanged and still has its own.
**Defaults (Justin's rule: do not make him "set up the lights").** New channels start with a *gentle* chain ON: comp thr −18, ratio 2, attack 20, release 200, knee 8, AUTO makeup (loudness-matched); wall SOFT c, ceiling −1 dB, drive 0. On the test song that changes the level by about −0.5 dB. Old songs have no `dyn` and stay exactly as they were (offline render diff 0 with all chains off). All values WEDGED.
**Why SOFT only on channels.** The look-ahead LIMIT delays the sound by 5 ms. On the Master that is fine (the whole mix moves, trimmed in export). On a channel it would delay only that channel and misalign it against the others. Soft = zero delay. A LIMIT per channel would need every channel delayed equally (latency compensation): parked.
**Sidechain on channels.** Each channel comp can WATCH the mix of its own channel ("THIS CHANNEL") or any other channel or layer, with SILENT TRIGGER. `compRoute` feeds every note to the sidechain of every compressor watching its channel/layer. Instances live in `ctx.__comps`; per-channel state is looked up by channel id (`chStFns`), so deleted or reloaded channels do not break the graph. Live: channel bus → compressor → soft wall → master bus (all channel buses are built when the engine starts so sidechains find their sources). Export: chains are built up front for channels that have something on (`chOfflineBuild`).
**Checks (headless).** Chains off: diff 0 vs the build before; same length and estimate. Gentle default: −0.47 dB rms, same length. Channel sidechain and channel wall change the sound as expected. Live: all channel comps have a worklet node; panel opens per channel; edits touch only that channel, not the Master; GR meter reads the channel; undo and reload keep it; Master presets (musician list) still set the Master chain.
**Not yet:** per-channel EQ (Phase B; the Analyzer must learn to edit "Master or channel X"); the chain *character* picker above all three (mix Death Grips EQ with Radiohead comp+limiter); the one-knob BODY macro; role presets (Bass, Pad, Lead, Drums, Vocal-like Lead, Fx); chain bypass A/B; the plumbing / blueprint signal-flow view. Note: the EQ musician list currently sets only the Master chain, as before.

## N30 · Limiter flavour switch for the musician presets (Dec 26)
Next to the EQ preset picker: **LIMITER: as written / classic / light c / light Zeno** (`#eq-flavor`, `CHAR_FLAVOR`, `charWall`). The musician / game / tape presets keep their ceiling and drive and swap only the limiter type: classic = look-ahead LIMIT; light c / light Zeno = SOFT with that law. Changing the switch re-applies the limiter of the last musician picked (`CHAR_LAST`), one undo step, so the same character can be heard three ways. Master chain only. Not saved with the song (a session setting). Version tag now N30.
**Which presets use physics (Dec 26 audit):** SOFT = Gentle shelf, Warm push, Zeno wall, Boards of Canada, 3× Deerhunter, Tape loop, new-channel default. LIMIT = the other musician presets and Safety net / Loud and clean / Slow breath. The compressor has no physics version yet (attack / release are the drag-law analogy only).
**Ideas parked (Justin, Dec 26):** (1) use a compressor to emulate **buoyancy** from the sound's physics mapping; (2) plumbing-style signal-flow view (source → EQ filter → compressor valve → fader tap → limiter ceiling → speakers), sidechain as a second pipe's pressure sensor on the first pipe's valve (his image: a watering pot with a thumb over the hole); (3) visualizers driven by the real equations.
**Teaching note:** Justin treats resistance / voltage / current like three separate plates; the plumbing picture (voltage = pressure, current = flow, resistance = how narrow the pipe) is the bridge to ΔtRTVI. Expect him to ask again; repeat gently.

## N31 · Chain CHARACTER picker, per-device musician lists, BODY knob (Dec 26)
**Why the physics (SOFT) versions sounded dirtier.** The soft wall bends the wave (a waveshaper), and any bend adds harmonics: that *is* distortion, by design (WEDGED taste, not an error). On top of that, a limiter preset's DRIVE only raises level (the look-ahead limiter guards the ceiling), but in the soft curve the same drive pushes into the bend. So when a limiter-type musician preset is flipped to light c / Zeno, **drive is now halved** (`charSoftFrom`). Other levers, parked: 4× oversampling for the soft curve (cleaner at high drive, but adds ~4 ms delay that would need compensating).
**CHARACTER picker** (Master strip, left of RACK): sets EQ + compressor + limiter together (obeys the LIMITER flavour switch). The EQ preset list now sets the EQ bands only. Each device panel also has a "Musicians" group that sets only that device (comp panel: compressor only; limiter panel: limiter only; for a channel the limiter stays soft). So "Death Grips EQ with the Radiohead comp + limiter" = CHARACTER → Radiohead, then EQ list → Death Grips.
**BODY knob** (each channel header, above Effects Lab): one slider 0–100 that writes the *real* compressor and soft-wall settings (nothing hidden; open COMP / LIMIT to see them). `bodyParams(b)`: thr = −10 − 20·b dB, ratio = 1.2 + 2·b, wall drive = 0 up to b = 0.4 then rising to +4 dB at b = 1; attack 20, release 200, knee 8, AUTO makeup, soft c ceiling −1 (all WEDGED). **40 = exactly the gentle new-channel default.** Reads `off` for channels with no chain (old songs; moving it turns the chain on), and `custom` once a setting is edited by hand (`bodyState`). Double-click = back to 40. Saved as `channel.dyn.body`. EQ is not part of BODY yet (comes with the per-channel EQ, Phase B).
Version tag N31.
**Next candidates:** role presets (Bass, Pad, Lead, Drums, Vocal-like Lead, Fx), a chain bypass for loudness-matched A/B, per-channel EQ (Phase B), the plumbing view.

## N32 · A/B bypass with loudness match (Dec 26)
**What.** A listening aid: hear the song without the compressors and limiters, at the same loudness. Master strip button **A/B** (bypasses the Master compressor + limiter and every channel's chain) and an **A/B** button in each channel's chain row (that channel only). Lit amber = bypassed. Nothing in the settings changes, nothing is saved, and an **export always uses the real settings** (offline instances ignore bypass). EQ has its own on/off and is not part of A/B yet.
**How the match works.** Each compressor and wall has a meter on each side (`bypMeasure`): average power of its output over its input, ~1 s memory, updated only while the chain is actually working. When bypassed, the plain signal passes through the old dry path with gain = that measured ratio (`match`, clamped −24 dB … +12 dB), so the bypassed sound has the same average loudness as the processed one. Test: heavy Master chain that cuts 17 dB: bypass unmatched +17.3 dB louder, matched −0.3 dB. WEDGED: the 1 s memory and the clamps. The match is average loudness only (RMS), not perceived loudness (LUFS) or peaks; transient-heavy material can still feel different.
Version tag N32.
**Next candidates:** role presets, per-channel EQ (Phase B) with EQ in A/B and BODY, plumbing view, visualizers, drum upgrade.

## N33 · Names and colours everywhere (Dec 27)
- **Header:** version tag is now the size and colour of the song title (14 px Garamond, gold at 60%); the song title is a touch bigger (16 px). Version "N33 · Dec 27".
- **Lists:** option text in the CHARACTER, EQ, compressor and limiter lists is 2 px bigger (14 px).
- **Colours.** A musician has ONE colour everywhere: the colour its EQ curve fits to (`eqPresetHex`, same dot the EQ list shows). The CHARACTER picker, the compressor "Musicians" list and the limiter "Musicians" list all use it. Built-in comp / limiter presets have family colours (`COMP_COL`, `WALL_COL`; plain hand-picked, WEDGED).
- **Names.** Comp and wall states carry `pv` (which preset was applied) and `ps` (a signature of its settings at that moment); the name shows only while the settings still equal the preset's, so it disappears the moment you edit by hand. The CHARACTER picker shows the name when EQ + comp + limiter all match one musician, otherwise "mixed: EQ Death Grips · COMP+LIM Radiohead", and its text takes the musician's colour. The comp / limiter panels and the EQ list show the active preset name in its colour. Strip buttons: EQ takes the colour of the live EQ curve; COMP / LIMITER take the preset colour when a named preset is active (tooltip says "Now: name"), else stay gold.
- **Bug fixed:** with a channel's panel open, the Master COMP / LIMITER buttons were lighting by that channel's state; they now always show the Master.
- **Open design talk (Justin wants to think it through): a colour for compressor / limiter *settings* themselves.** The EQ colour is an RGB fit of its curve across frequency. The same trick works across *loudness*: sample how much the device acts at quiet / middle / loud input levels and fit a colour (loud ↔ red, matching "heat"). A limiter then is pure red (acts only at the top), a gentle compressor orange, a deep one yellow-white; makeup and drive could drive brightness. Alternatives: heat map of squeeze strength; speed (attack / release) as saturation; live glow tied to gain reduction. Decide, then build.

**Gentle reminder (Dec 28, Justin):** the colour system for compressor and limiter is "close enough for this phase". Revisit later: the loudness-fit colour (RGB fit across quiet / middle / loud, like the EQ's fit across frequency), speed as saturation, a live glow tied to gain reduction. Not built yet; today's colours come only from the named preset.
**Scoping note (Dec 28) for the per-channel EQ:** the Master EQ is ~90 references deep (dual-path crossfade rebuilds, Mid/Side and L/R lanes, colour stage, audition, adaptive mode, the Analyzer UI). A full per-channel copy means making all of it take "which EQ" as a parameter. Proposed Phase B1 instead: a compact 4-band channel EQ (low shelf, two bells, high shelf; same band record `[type,Hz,dB,Q]` as the Master so it can be opened in the full Analyzer later), plain biquads, stored in `channel.dyn.eq`, default off.

---

## N34 · Dec 28 — Channel EQ (Phase B1) and ROLE presets
**Chain on every channel is now:** EQ → compressor → soft wall. All three are off for old songs; new channels get the gentle comp + wall as before, EQ off.
- **Channel EQ** — five fixed filters: LOW CUT (12 dB/oct), LOW shelf, BELL 1, BELL 2, HIGH shelf. Same band record as the Master EQ (`{on,type,f,g,q,lane}`), so a channel EQ can open in the full Analyzer later (Phase B2). Stored in `channel.dyn.eq`. Off = a plain wire (bit-identical to before, tested).
- **Popover** (EQ button in the channel's chain row): curve with draggable dots, band chips, FREQ / GAIN / Q sliders, ON/OFF. Moving anything switches the EQ on. EQ button takes the live curve colour (RGB fit, same as the musicians list).
- **ROLE picker** in each channel header: Bass, Pad, Lead, Drums, Vocal-like Lead, Fx. One pick sets EQ + compressor + soft wall (+ clears BODY → reads "custom"). Every value is **WEDGED** (hand-picked sketches, not physics). The role name shows only while EQ+comp+wall still match it; a hand edit drops the name ("ROLE: custom"). Colour = the role's EQ fit.
- A/B bypass includes the channel EQ (loudness matched). Exports always use the real settings.
- Drum channels have no Effects Lab header, so they show no ROLE/EQ buttons yet (parked with the drum system upgrade). The Drums role is available on any melodic channel.
- **On hold:** colour-wheel control of the channel EQ (Justin's idea) — cheap stand-in is the colour on the EQ button.
- Tests (headless): EQ off identical to N33; +15 dB low shelf @400 Hz → low band +11.7 dB, highs +0.2 dB; low cut 300 Hz → lows −5.6 dB; role/undo/reload/A-B all work; no page errors.

---

## N35 · Dec 29 — Drums join the channel chain (Drum Phase 1)
- Drum channels now show the same chain row as melodic channels under their header: **EQ · COMP · LIMIT · A/B, ROLE, BODY** (no Effects Lab yet). The audio already ran through the channel bus (new drum channels were getting the gentle comp + wall with no way to see it); now it is visible and editable.
- A channel switched to Drums via the instrument picker, if untouched (no role, BODY 40, EQ off), starts with the **Drums** role. Old songs stay off.
- Soft wall flavour (c / ZENO) is already per channel in the LIMIT panel.
- Test: chains off = bit-identical to N34; picker → role Drums with EQ on; panel title "THE WALL · DRUMS"; live drum bus has EQ + comp + wall; no page errors.

### Justin's soft vs Zeno listening (drums, warm push, 'c' +6 dB drive)
- Kick: **c** = harder, thumpier, scratchier front edge; **Zeno** = rounder, adds a "woomp" that sounds like a small pitch rise. He leans c, wants Zeno at times.
- Snare / hats: nearly the same; c hits a little harder. At drive 14 both get louder; Zeno has "more space". Quiet bits stay put in both.
- Conclusion: flavour is a kick / low-end choice → keep both, let the role pick the default.

### Drum families and reference songs (Justin's picks; WEDGED sketches for Phase 2 roles)
| Family | Idea | Reference |
|---|---|---|
| Storm | fast, dense; quick release; c wall, harder drive | Serpents Unleashed — Skeletonwitch |
| Ceremony | skin/wood/hands; slower attack so the strike speaks; Zeno, gentle | 細雪 — WagakkiBand |
| Room | air and silence; very light touch, almost no drive | Gemini (Birthday Song) — WHY? |
| Machine | designed objects; pumping and hard limiting allowed; c wall | Glaze — Container |
Phasing: Phase 2 = the four family roles; Phase 3 = per-drum chains + kick sidechain ducking the bass (one-click). Parked: circular / ring step view (one ring per drum, ring length = step count; clock-face / tree-ring metaphor; polyrhythm visible as gears).

---

## N36 · Dec 30 — Drum family roles (Drum Phase 2) + first "ears" session
- Four new roles in the ROLE picker: **Storm, Ceremony, Room, Machine**. Each sets EQ + compressor + soft wall (including the wall flavour c / Zeno) in one pick. All values are **WEDGED** sketches from Justin's words and reference songs.
  - Storm (double-bass roll, distorted lead): comp att 3 ms, rel 55 ms (recovers inside a roll gap), ratio 4; wall c, drive 6.
  - Ceremony (high-speed precision, cutting): att 28 ms so the strike speaks first, rel 130, ratio 2.5; wall Zeno, drive 2; bright EQ.
  - Room (gentle, thoughtful): ratio 1.5, att 40, rel 300, knee 12; wall Zeno, ceil −2, drive 0.
  - Machine (destructive, oppressive): thr −28, ratio 8, att 1, rel 90 (pump allowed); wall c, drive 10; low shelf +3.5.
- Role colours come from the EQ fit and come out as near neighbours (lavender); the names tell them apart. Revisit with the colour-system work.

### Claudio (ears) — `wiki\Claudio\`
- `listen.py` turns an mp3 into numbers and pictures (loudness, band shares, beat grid, per-4s table, spectrogram). It measures; Justin's ears decide. Detuning is deliberate (do not "correct" pitch).
- Claude's check of `drawn.mp3` (matches the other chat's notes): −12.4 LUFS, true peak −0.55 dBTP, 93% of energy under 250 Hz (60–120 Hz alone 55%), crest 12–13 dB in the main section vs 7–8 dB in the finale (the finale is wall-limited; the main section is set by its spikes). Beat-synced dips are visible in the sub bands, but a kick's own decay looks the same, so signal alone cannot prove ducking.
- Justin's vision: "a volcano of noise… beautiful sounds struggle their way out. Not in desperation but calm and patient listening bring out more details." Idea to test: slow sidechain ducking of the wash from the sounds that should surface (channel COMP SOURCE = the hidden channel; attack ~400 ms, release ~1.5 s, ratio 2, few dB).

---

## N37 · Dec 30 — BODY is now a non-destructive nudge
- **Bug (Justin's report):** BODY overwrote attack, release, knee, makeup and ceiling with fixed numbers the first time it moved, so a role's or a hand-tuned sound never came back by moving the slider back (only Undo did).
- **Now:** the first touch records your current compressor/wall as BODY's *home* (home = the slider position you saw; role-set or hand-edited channels read "custom" and home = 40). The slider then shifts only threshold (−20 dB per full slider), ratio (+2 per full slider) and wall drive (up only, above 40) *from that home*. Everything else is untouched. Back at home = exactly the old settings (tested: Storm role → 70 → 10 → 90 → 40 gives Storm back, label included). A hand edit re-anchors BODY next time. Double-click returns to home. A chain that is off still switches on the gentle chain at the picked position (as before).
- Stored in `dyn.bb` (home) and `dyn.ba` (last applied); older saves without them fall back to the old formula check.
- **Exports ignore A/B by design** (measured: `drawn_A_B_bypassed.mp3` = `drawn.mp3`, same bands/loudness to 0.0 dB, differences only noise-hat randomness and mp3 coding). To compare dry vs chain in an export we need a deliberate "export dry" option (see the bridge ideas).

---

## N38 · Dec 30 — Export bridge ("ears" folder per song)
Export popup gets two checkboxes (remembered): **Save with settings in a song folder** and **Also export a dry version**.
- **Folder:** `Claudio/<song-name>/<YYYY-MM-DD_HHMM>/` (a new dated folder every export, nothing overwritten). First time the browser asks you to pick the Claudio folder; it remembers (Chrome asks to re-allow once per session). Without folder access (other browsers) it downloads one zip with the same folder layout inside.
- **Contents:** the song (`<song>.mp3|wav`), `<song>_dry.*` (if ticked), `settings.json` (master + every channel: role, EQ bands, compressor, limiter, BODY, effects; arrangement; patterns), `score_map.json` (every note/drum hit: seconds, channel, n/d, card or drum, held steps, layer), `gr_trace.csv` (gain reduction in dB ≈21×/s for the master and every channel compressor, plus the master limiter in LIMIT mode; channel soft walls have no reading), `README.md`.
- **Dry** = all EQ, compressors, limiters off (master and channels), master fader and effects kept. Exports use a fixed random seed, so wet and dry (and repeat exports) line up sample for sample (tested: reproducible).
- Exports still ignore the A/B button on purpose.
- Bug found on the way: offline channel compressors had no id, so their gain-reduction readings would have been filed under "master"; fixed.
- Tested headless: wet/dry render, mock folder write (all 6 files), zip fallback opens cleanly. Not tested: the real Chrome folder picker (needs your click), MP3 encoding (the CDN is blocked here).

---

## N39 · Dec 30 — gain-reduction trace gets true timestamps
- Found by reading Justin's first real export (`drawn_2026-12-30_1358`): a channel compressor only reports while sound passes through it, so for channels that go quiet the CSV's time axis slid out of step and the means were biased high. Now every reading carries the audio clock time, the CSV is laid on a fixed grid (0 where nothing passed), and the summary reports the mean over the whole song, `% of time over 1/3/6 dB` and `% of time sound was passing`. Live meters unchanged (tested).
- Not reproducible in the test song (it never goes silent), so the gap handling is verified by logic, not by a real gap. First real check: Justin's next export.

### First "ears" reading of drawn (export 2026-12-30_1358, WETTED by Machine on the main kick channel)
- Wet vs dry: −12.5 vs −15.4 LUFS (+2.6 dB main section, +7.1 dB finale). Dry peaks at 0 dBFS (all raw channels summed), so use dry for relative comparison only.
- Band change (wet − dry): 20–60 Hz +8.3, 60–120 +6.8, 120–500 ~+0.3, **500–2k −5.2**, 2–6k +6.0, 6–16k +8.9 dB.
- Kick-synced: wet 30–60 Hz falls ≈19 dB about 0.2 s after each kick and recovers by ≈0.6 s (dry: steady). That is the "breathing".
- Settings: 8 channel compressors are sidechained from a layer; several act as ducks (max gain reduction 30–37 dB on two channels). Master comp (Death Grips · abrasive) averages ≈8 dB of reduction, 64 % of the time over 6 dB.
