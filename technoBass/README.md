# \technoBass

A dry, percussive techno bass synth for SuperCollider.

The design keeps a sawtooth oscillator exactly on the fundamental as the core,
adds two quieter detuned saws above and below it for thickness, and layers a
sine sub-oscillator one octave down. The signal goes through a resonant lowpass
filter whose cutoff opens briefly at the attack, then a light `tanh` saturation.

基音のSawを芯として残し、上下デチューンのSawを添えた3基構成のテクノベースです。
デチューンしても音程の土台がぼやけないことを狙っています。

## Quick start

Boot the server, then evaluate `technoBass.scd` to add the SynthDef.
After that, a single note:

```supercollider
Synth(\technoBass, [\midinote, 33, \detune, 0.5]);  // A1
```

Or run the eighth-note pattern in `technoBass_pbind.scd`
(132 BPM, A1/E2 in A minor).

## Parameters

| Parameter | Default | Meaning |
|---|---|---|
| `midinote` | 33 | Note number (33 = A1, 40 = E2) |
| `detune` | 0.5 | Detune amount as a percentage of the fundamental frequency. `1` moves the side oscillators ±1% (e.g. A1: 54.4 / 55 / 55.6 Hz) |
| `drive` | 0.8 | Amount of `tanh` saturation. Higher values increase density and presence, but can soften the groove if pushed too far |
| `amp` | 0.52 | Final output amplitude after `tanh` |
| `cutoff` | 900 | RLPF cutoff; the filter envelope opens it at the attack |
| `rq` | 0.25 | Resonance (smaller = stronger) |
| `decay` | 0.2 | Amp envelope decay; the filter envelope uses `decay * 0.7` so it closes first |
| `subGain` | 0.5 | Sub-oscillator gain. 0.75–1.0 for a heavier weight |
| `pan` | 0 | Stereo position |
| `out` | 0 | Output bus |

## Design notes

- Fundamental saw at 0.5 gain, detuned saws at 0.25 each, so `detune = 0`
  sums to roughly the level of a single saw.
- Sub-oscillator `SinOsc(freq / 2)` at 0.5 gain. At A1 this is 27.5 Hz,
  so headphones or a subwoofer help when judging the weight.
- No effects: dry and centered, meant to sit in the gaps of an eighth-note pattern.

## Status / feedback

Work in progress. The detune amount is still being tuned by ear; the filter
settings (cutoff 900, rq 0.25) were chosen by phrase listening comparison. Feedback is welcome via GitHub Issues — especially:

- Does the pitch core stay clear at higher `detune` values?
- Is the sub level balanced against the saws?
- Parameter values that worked well in your own patterns.
