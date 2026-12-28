// 132 BPM、Amのルート音A1と5度音E2の8分音符パターン
// 前提: サーバ起動済み、technoBass.scd のSynthDef評価済み
TempoClock.default.tempo = 132 / 60;

(
Pbind(
    \instrument, \technoBass,
    \midinote, Pseq([33, 33, 33, 40, 33, 33, 40, 40], inf),  // A1, E2
    \dur, 0.5,          // 8分音符
    \detune, 0.5,       // 基音周波数に対するパーセント。0 / 0.3 / 0.6 / 1 で聴き比べ
    \drive, 0.8,        // tanhの飽和量。聴き比べで選択
    \amp, 0.52,         // tanh後の最終音量（旧設定とRMSをそろえた値）
    \cutoff, 900,       // 聴き比べで選択
    \rq, 0.25,          // レゾナンス。聴き比べで選択
    \decay, 0.14        // グルーヴの好み 0.12〜0.16 の中央
).play;
)

// 止める: Cmd+.
