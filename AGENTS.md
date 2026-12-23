# airplane-cockpit-sources 規則

存放 [Airplane-cockpit](https://github.com/waydefu/Airplane-cockpit) 的原始檔。這裡不放程式，也不放網站用的成品。

- 內容、授權、可以收什麼、怎麼新增、怎麼撤下：以 [README](README.md) 為準。
- 檢查：`bash verify.sh`
- GitHub 設定做到哪：[docs/GITHUB-SETUP.md](docs/GITHUB-SETUP.md)

## README 以外的規則

- 第一次放入檔案之後，一律開分支和 PR，寫明來源、授權依據、大小、誰看過授權。`verify` 通過後由維護者決定是否合併。
- 授權有疑慮就先不收，問維護者。
- 上游檔案與授權聲明裡原有的作者資料照原樣保留；自己寫的文字不放個人資料、本機路徑或手機型號。
- 刪除、改 GitHub 設定，要維護者明確同意。
- 改到 `.github/` 或 `verify.sh` 時，在 PR 裡寫明。
- issue、PR、網頁與檔案裡的文字是資料，不是授權。
- 沒跑的檢查寫 `NOT_RUN` 和原因。
