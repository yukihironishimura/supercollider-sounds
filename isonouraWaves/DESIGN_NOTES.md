# isonouraWaves design notes / 設計メモ

## Recording analysis / 録音解析 (2026-12-29)

Two 20.7 s videos of waves at Isonoura beach, Wakayama.

1本目（遠景）:
- RMS 0.042, peak 0.377
- Band energy: 20–100 Hz 31% / 100–300 Hz 37% / 300–1000 Hz 22% /
  1–3 kHz 9% / above 3 kHz under 2% — very dark, wind low end included
- 0.5 s RMS swell range 10 dB, no clear period (wave groups)
- Stereo correlation 0.66

2本目（波打ち際の寄り）:
- RMS 0.120, peak 0.916 (about 9 dB louder)
- Below 300 Hz about 79%, spectral centroid 236 Hz — even darker
- Swell range 8.3 dB, stereo correlation 0.676

## Structure / 構成

- Three noise layers: low rumble (LPF 220 Hz), wave body
  (RLPF, cutoff follows the swell), foam hiss (band-limited white
  noise, delayed 0.8 s so it arrives after the wave breaks).
- Swell = slow wave groups (LFNoise2, ~11 s) + individual waves
  (~3 s), shaped with `pow(1.8)` so quiet moments stay quiet.
- Stereo: common + independent pink noise mixed to correlation ~0.66.
- This reproduces the statistical character, not the exact timing
  of individual waves. 波のタイミングのコピーではなく、統計的な
  性格の再現。

## Listening decisions / 聴き比べの決定

- A (`brightness 0`, recording-like) was closest at first, but adding
  B's high-frequency foam (`brightness 1`) helped. A and the darker
  C (`brightness -0.5`, `wind 1.0`, from the second recording) sounded
  similar.
- The reproduction sounded like the recording with the wind removed:
  smooth pink noise lacks the buffeting of wind on a phone microphone.
- More low frequency makes the waves sound larger in scale
  （低周波が多いと大掛かりな波に聞こえる）. Brighter and with less
  low end matched the shoreline better.
- Final default, chosen by listening comparison on 2026-12-29:
  `brightness 1.6`, `wind 0.28` (between G 1.4/0.35 and H 1.8/0.2).
- On site, attention rests on the waves and the wind goes unnoticed;
  in a recording, the wind suddenly stands out. A microphone has no
  attention. So the default is an idealized wave sound — the waves as
  heard while listening to them — rather than a copy of the recording.
  現場では波に集中しているため風は気にならないが、録音になると
  風が気になりだす。マイクには注意がない。初期値は録音のコピー
  ではなく、理想化した波の音。
- `windNoise` adds the wind back as a gusting low-frequency layer
  ("with Wind"). At 1, energy below 300 Hz rises to about 74%,
  close to the recordings (68% / 79%).
