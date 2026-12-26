// 132 BPM、Amのルート音A1と5度音E2の8分音符パターン
// 前提: サーバ起動済み、technoBass.scd のSynthDef評価済み
TempoClock.default.tempo = 132 / 60;

(
Pbind(
    \instrument, \technoBass,
    \midinote, Pseq([33, 33, 33, 40, 33, 33, 40, 40], inf),  // A1, E2
    \dur, 0.5,          // 8分音符
    \detune, 0.5,       // 基音周波数に対するパーセント。0 / 0.3 / 0.6 / 1 で聴き比べ
    \amp, 0.4,
    \cutoff, 900,
    \decay, 0.14        // グルーヴの好み 0.12〜0.16 の中央
).play;
)

// 止める: Cmd+.
