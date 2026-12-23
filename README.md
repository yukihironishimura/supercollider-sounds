# supercollider-sounds

Synth sounds I'm building with SuperCollider, one folder per sound.
Feedback via GitHub Issues is welcome.

SuperColliderで作る音色のコード置き場。音色ごとにフォルダを分けています。
感想や改善案はGitHub Issuesへどうぞ。

## Sounds / 音色一覧

- [`technoBass/`](technoBass/) — A dry, percussive techno bass.
  Fundamental saw as the core, plus detuned saws and a sine sub, through an
  RLPF with a short filter envelope and light `tanh` saturation.
  テクノシンセベース。基音Sawを芯に上下デチューンSawを添えた3基構成＋
  サブSinOsc、RLPF、tanhサチュレーション。132 BPM・A1/E2の
  8分音符Pbind付き。

## Usage / 使い方

1. Boot the server in the SuperCollider IDE (`s.boot;`).
2. Open the `.scd` file in a sound's folder and evaluate the SynthDef.
3. Try the single-note examples or the Pbind pattern in the same folder.

Each sound's folder has its own README with parameters and design notes.
