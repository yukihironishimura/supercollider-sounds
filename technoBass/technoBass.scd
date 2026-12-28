// \technoBass: 基音＋上下デチューン Saw 3基版
// midinote: 33 = A1 (55Hz), 40 = E2 (約82.41Hz)
// detune: 基音周波数に対するパーセント。detune=1 なら基音の1%分だけ上下にずらす。
//   例) A1 55Hz・detune=1 → detuneHz 0.6Hz → 54.4Hz / 55Hz（基音）/ 55.6Hz
// 基音のSaw（0.5倍）を芯として残し、上下デチューンは各0.25倍で添える。
// detune=0 なら3基とも基音（合計1.0倍で従来のSaw 1基とほぼ同じ音量）
// subGain: サブオシレータ SinOsc(freq/2) の係数。初期値0.5、重くしたいときは0.75〜1.0
// drive: tanhへ入れる強さ（飽和量）。amp: tanh後の最終音量。
//   旧式 (sig * env * 0.4).tanh は drive=0.4, amp=1.0 と同じ。
//   聴き比べで drive=0.8 を選び、RMSを旧設定にそろえるため amp=0.52 とした。
// cutoff=900, rq=0.25 は120 BPMフレーズの聴き比べで選択（2026-12-28）。

(
SynthDef(\technoBass, {
    arg out = 0, midinote = 33, detune = 0.5, drive = 0.8, amp = 0.52,
        cutoff = 900, rq = 0.25, decay = 0.2, pan = 0, subGain = 0.5;
    var freq = midinote.midicps;
    var detuneHz = (freq * detune / 100).round(0.1);
    var osc = (Saw.ar(freq) * 0.5)
        + ((Saw.ar(freq - detuneHz) + Saw.ar(freq + detuneHz)) * 0.25)
        + (SinOsc.ar(freq / 2) * subGain);
    var env = EnvGen.kr(Env.perc(0.005, decay), doneAction: 2);
    var sig = RLPF.ar(
        osc,
        cutoff * EnvGen.kr(Env.perc(0.001, decay * 0.7), 1, 2, 1),
        rq
    );
    Out.ar(out, Pan2.ar((sig * env * drive).tanh * amp, pan));
}).add;
)

// 単音で聴き比べ（サーバ起動後、上のSynthDefを評価してから1行ずつ）
Synth(\technoBass, [\midinote, 33, \detune, 0]);    // 従来相当
Synth(\technoBass, [\midinote, 33, \detune, 0.3]);
Synth(\technoBass, [\midinote, 33, \detune, 0.6]);
Synth(\technoBass, [\midinote, 33, \detune, 1]);
Synth(\technoBass, [\midinote, 40, \detune, 1, \cutoff, 900, \decay, 0.18]);  // E2
