// 磯の浦の波 2026-12-29 録音解析からの再現試作
// 解析値: 20.7秒 / RMS 0.042(全サンプル) / peak 0.377
// 帯域エネルギー: 20-100Hz 31% / 100-300Hz 37% / 300-1000Hz 22%
//                 1-3kHz 9% / 3kHz以上 2%弱  -> かなり暗い(風の低域込み)
// 音量のうねり: 0.5秒RMSで最大10dB差、はっきりした周期なし(波の群れ)
// ステレオ相関 0.66
//
// brightness = 0 : 録音そのままの暗さ
// brightness = 1 : 現場で耳に聞こえた感じ寄り(泡のシャーが増える)
// 2026-12-29 聴き比べ: A(0)が近くBの高周波を足す方向で
// D(0.3)とE(0.6)の間 F(0.45)、一旦B(1)を経て、もう少し明るく
// 低域を引いた G(1.4/wind0.35)とH(1.8/wind0.2)の間
// I(brightness 1.6 / wind 0.28) を初期値にする
// 低周波が多いと大掛かりな波に聞こえる(本人の聴感)

SynthDef(\isonouraWaves, {
    arg out = 0, amp = 1.0, brightness = 1.6, swellRate = 0.09,
        wind = 0.28, seed = 1234, gate = 1, windNoise = 0;
    var swellSlow, swellMid, swell, foam, cutoff, hissGain;
    var common, indep, src, low, mid, hiss, sig, env, gust, windSig;

    RandSeed.kr(1, seed);

    // 波の群れ(約11秒周期のゆらぎ)+ 個々の波(約3秒)
    swellSlow = LFNoise2.kr(swellRate).range(0, 1);
    swellMid  = LFNoise2.kr(0.35).range(0, 1);
    swell = (swellSlow * 0.65 + swellMid * 0.35).linlin(0.15, 0.85, 0, 1).clip(0, 1).pow(1.8);
    // 泡の音は波が崩れた少し後に出る
    foam = DelayN.kr(swell, 2, 0.8);

    // うねりが大きいときほどフィルターが開く
    cutoff = (950 + (swell * 1400)) * brightness.linexp(0, 1, 1, 1.8);
    hissGain = brightness.linlin(0, 1, 0.6, 1.3);

    // 共通成分+左右独立成分でステレオ相関 約0.66 を狙う
    common = PinkNoise.ar;
    indep = { PinkNoise.ar } ! 2;
    src = (common * 0.8) + (indep * 0.55);

    low  = LPF.ar(src, 220) * (0.15 + (swell * 0.85)) * wind;
    mid  = RLPF.ar(src, cutoff, 0.7) * (0.1 + (swell * 1.5));
    hiss = LPF.ar(HPF.ar({ WhiteNoise.ar } ! 2, 2800), 9000)
        * foam * 0.22 * hissGain;

    // 風の層(windNoise > 0 で有効): 突風でうねる低域のバサバサ感
    gust = (LFNoise2.kr(0.23).range(0, 1).pow(2) * 0.7)
        + (LFNoise2.kr(0.07).range(0, 1) * 0.3);
    windSig = LPF.ar((common * 0.9) + (indep * 0.45), 380)
        * (0.25 + (gust * 1.4)) * (0.7 + (LFNoise1.kr(2.5).range(0, 1) * 0.6))
        * windNoise * 0.65;
    sig = (low * 2.0) + (mid * 2.0) + hiss + windSig;
    sig = LeakDC.ar(sig);
    env = EnvGen.kr(Env.asr(2, 1, 2), gate, doneAction: 2);
    Out.ar(out, (sig * amp).tanh * env);
}).add;

// 使い方(サーバー起動後):
// a = Synth(\isonouraWaves, [\brightness, 0]);   // 録音寄り
// a.set(\brightness, 1);                          // 現場の耳寄り
// a.set(\windNoise, 1);                           // 風オン(with Wind版)
// a.set(\windNoise, 0);                           // 風オフ(初期値、理想化した波)
// a.set(\windNoise, 0.5);                         // 間の値も可
// a.set(\gate, 0);                                // 止める
