# isonouraWaves

Ocean waves modeled from a field recording at Isonoura beach, Wakayama,
Japan (2026-12-29). Pink noise is split into three layers — a low rumble,
the body of the waves, and the hiss of foam after a wave breaks — driven
by two slow random swells (wave groups and individual waves).

和歌山・磯の浦で撮った波の動画の音を解析して、SuperColliderで
再現した音色。ピンクノイズを低域のうなり・波の胴体・崩れたあとの
泡のシャーの3層に分け、波の群れと個々の波の2段のうねりで動かす。

## Usage / 使い方

Boot the server (`s.boot;`), evaluate the SynthDef in
`isonouraWaves.scd`, then:

```supercollider
a = Synth(\isonouraWaves);        // default: brightness 1.6, wind 0.28
a.set(\brightness, 0);            // dark, close to the raw recording
a.set(\brightness, 1);            // brighter, more foam hiss
a.set(\wind, 0.5);                // more low-frequency wind rumble
a.set(\windNoise, 1);             // wind on: "with Wind" gusting layer
a.set(\windNoise, 0);             // wind off: idealized waves (default)
a.set(\windNoise, 0.5);           // values in between work too
a.set(\gate, 0);                  // stop
```

## Parameters / パラメータ

- `brightness` (default 1.6) — opens the filter and raises the foam
  hiss. 0 is the dark recording itself; higher values sound closer to
  the shoreline. 明るさ。0が録音そのままの暗さ、上げるほど泡の
  シャーが増えて波打ち際に近づく。
- `wind` (default 0.28) — amount of low-frequency rumble. More low end
  makes the waves sound larger in scale. 風の低域の量。多いと
  大掛かりな波に聞こえる。
- `windNoise` (default 0) — gusting wind layer, like wind buffeting a
  phone microphone. The default is an idealized wave sound without
  wind; set to 1 for the "with Wind" version, closer to the raw
  recording. 突風の風の層。初期値は風なしの理想化した波の音で、
  1にすると録音に近い風入りになる。
- `swellRate` (default 0.09) — speed of the slow wave-group swell.
  波の群れのうねりの速さ。
- `foamAmt` (default 1) — amount of foam hiss after a wave breaks.
  泡のシャーの量。波が崩れた後の高音。
- `swellDepth` (default 1) — depth of the swell. 0 is constant,
  higher values make the waves surge and recede more strongly.
  うねりの深さ。0で一定、大きいほど寄せ引きが強い。
- `width` (default 1) — stereo width. 0 is close to mono.
  ステレオの広がり。0でモノラル寄り。
- `amp`, `seed`, `gate`, `out` — level, random seed, start/stop, bus.

See `DESIGN_NOTES.md` for the recording analysis and the listening
comparisons behind the default values.
