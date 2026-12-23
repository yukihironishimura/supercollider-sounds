# supercollider-sounds

SuperColliderで作る音色のコード置き場。音色ごとにフォルダを分ける。

## 音色一覧

- `technoBass/` — テクノシンセベース。Amのルート音A1と5度音E2を132 BPMの8分音符で刻む。基音Sawを芯に上下デチューンSawを添えた3基構成＋サブSinOsc、RLPF、tanhサチュレーション。

## 使い方

1. SuperCollider IDEでサーバを起動する（`s.boot;`）。
2. 音色フォルダの `.scd` ファイルを開き、SynthDefを評価する。
3. 単音テストやPbindのファイルで鳴らして確認する。

## 運用

- コードの正本はこのリポジトリ。相談でコードが変わったらここにコミットし、手元では `git pull` して取り込む。
- WBS・進捗・試聴メモはMuseのSpace「SuperCollider音色開発」で管理する。
