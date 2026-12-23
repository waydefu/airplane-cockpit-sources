# airplane-cockpit-sources

[A320neo 網頁駕駛艙](https://github.com/waydefu/Airplane-cockpit)的**原始檔**：聲音與地形的輸入資料，保持收到時的樣子，一個位元組都不改。網站載入的成品、所有程式與建置腳本都在主專案。

這裡沒有可以執行的東西。它**不是航空訓練教材**，也不是飛航資料；高程不可用於導航。本專案與 Airbus、CFM、FlightGear 或任何航空公司無關，也未經其認可。

**English.** This repository keeps the untouched originals (inputs) of the web cockpit [waydefu/Airplane-cockpit](https://github.com/waydefu/Airplane-cockpit): five sounds of the GPL-2.0 FlightGear A320-family and the official 20 m heights of Taiwan. The originals of the aircraft model and of the sounds that are on the website today are in the main repository, folder `public/assets/a320/`. It is not a training tool and not for navigation. There is no single licence: each folder has a `NOTICE.txt` with origin, authors, licence and attribution, and a `SHA256SUMS`. Run `bash verify.sh` to check everything. The build scripts are in the main repository; the commits that belong together are in the table below.

## 內容

一個來源一個資料夾。來源網址、作者、授權、日期與必須附上的署名寫在各資料夾的 `NOTICE.txt`，校驗值寫在 `SHA256SUMS`。

| 資料夾 | 是什麼 | 授權 | 大小 | 對應的主專案版本 |
| --- | --- | --- | ---: | --- |
| [`a320-sound/`](a320-sound/NOTICE.txt) | FlightGear A320-family 的五個聲音，上游版本 `fec1ecba767c8fffd145337b27012e89c01e3ade` | [GPL-2.0-only](LICENSES/GPL-2.0-only.txt)；其中 `button2.wav` 為 [CC0](LICENSES/CC0-1.0.txt) | 0.3 MB | 還沒有：新版音效尚未進入 main |
| [`terrain/moi-dtm-2026/`](terrain/moi-dtm-2026/NOTICE.txt) | 內政部 2026 年版 20 公尺高程，七個縣市 | [政府資料開放授權條款－第1版](LICENSES/OGDL-Taiwan-1.0.txt) | 235.5 MB | 還沒有：真實地面尚未進入 main |
| [`fetched/`](fetched/NOTICE.txt) | 建置時自動下載的資料：**只有**網址與校驗值，沒有檔案 | 清單為 GPL-2.0-only；資料各有授權 | 0.2 MB | 語音與山景：`a8da27f42493e92d232aa82f5ace5502a0993bca`；其餘還沒有 |

表中「還沒有」是 2026-12-23 的狀態。主專案開始引用這裡的檔案之後，會寫明這個儲存庫的完整 commit 編號，那才是準確的對應。

本專案自行撰寫的文字、清單與 `verify.sh` 為 GPL-2.0-only。GPL 與開放資料條款只涉及著作權，不包含商標。

## 檢查

```bash
git clone https://github.com/waydefu/airplane-cockpit-sources
cd airplane-cockpit-sources
bash verify.sh
```

每次推送時，GitHub Actions 也會執行同一支腳本（只有讀取權限）。

## 重建

從這個儲存庫的目錄開始，需要 Node 22。五個聲音還沒有建置腳本使用；要等新版音效進入主專案。

**松山機場周圍的真實地面**：現在只用臺北、新北、基隆三個壓縮檔，解到**同一個**資料夾。不要加入其他縣市，否則幅數與校驗值不符，建置會停止。

```bash
mkdir ../heights
for c in taipei new-taipei keelung; do unzip -n -q terrain/moi-dtm-2026/$c.zip -d ../heights; done
```

再於主專案執行（這支腳本尚未進入 main；其餘資料由它自己下載到暫存目錄）：

```bash
node scripts/build-land.mjs --tools 含 node_modules 的目錄 --cache 暫存目錄 --moi 上面的 heights 資料夾
```

`--tools` 的目錄要先裝好 sharp 0.35.6 與 ktx2-encoder 0.6.0（製作現有檔案時的版本）。用到哪些圖幅寫在 `terrain/moi-dtm-2026/NOTICE.txt`。

## 沒有放進來的東西

- FlightGear 的模型來源包 `flightgear-source.tar.gz`、`cockpit.glb` 與 `cockpit-manifest.json`：在主專案的 `public/assets/a320/`。
- 建置會自己下載的衛星影像、土地覆蓋、高程圖磚與語音模型：只記在 `fetched/`。
- 沒有獨立原始檔的素材（地勤車輛與人員、機場、城市、合成音）：主專案的腳本就是來源。
- 廠商手冊、航圖、他人的照片、OpenStreetMap 與 Google 的資料，以及授權不清楚的任何檔案。這些一律不收。

## 規則

- 公開版本引用的檔案與歷史**不刪除、不改寫**：主專案開始引用之後，網站的 GPL 對應來源就靠這裡的連結。要撤下某個來源，就還原（`git revert`）加入它的那一筆提交，並改掉上面的表格（舊版本仍留在歷史裡）；仍在網站上使用的 GPL 來源不能撤。
- 引用時用完整的 commit 編號，不用 `main`。資料夾與檔名定了就不改。
- 新增來源：確定授權允許再散布；新資料夾放未修改的檔案、`NOTICE.txt` 與 `SHA256SUMS`；授權全文放進 `LICENSES/`；一個來源一筆提交。
- 單檔不超過 95 MB，全部不超過 600 MB，不用 Git LFS。
- 不放個人資料、信箱、電話、私人連結或本機路徑。
- 檔案或授權有問題請開 issue；個人資料、金鑰或惡意檔案請照 [SECURITY.md](SECURITY.md) 私下回報。
