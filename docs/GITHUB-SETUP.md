# GitHub 設定

檔案放進倉庫不會自動打開設定。由維護者照順序做，回到同一頁確認後才填日期。

| 順序 | 設定 | 在哪裡 | 保護什麼 | 確認日期 |
| --- | --- | --- | --- | --- |
| 1 | 私下漏洞回報 | Settings → Security and quality → Advanced Security → Private vulnerability reporting → Enable | 沒開之前，SECURITY.md 的連結不能用 | 未開 |
| 2 | 密碼掃描與推送攔截 | 同一頁 → Secret Protection、Push protection → Enable | 金鑰在推送時就被擋下 | 未確認 |
| 3 | Actions 唯讀 | Settings → Actions → General → Workflow permissions → 選唯讀的那一項；不勾「Allow GitHub Actions to create and approve pull requests」 → Save | 自動檢查不能改倉庫 | 未確認 |
| 4 | 主分支規則 | 見下 | 原始資料的連結不會失效 | 未生效 |

## 主分支規則

第一次放入檔案、而且 `verify` 在 `main` 成功之後才做；七天內沒跑過，選單裡就找不到它。

Settings → Code, planning, and automation → Rulesets → Rulesets → New ruleset → New branch ruleset：

- Name：`Protect main`；Enforcement status：Active；Bypass list：留空。
- Target branches → Add a target → Include default branch。
- 勾選：**Restrict deletions**、**Block force pushes**。
- 勾選：**Require a pull request before merging**，Required approvals 選 0（不能核准自己的 PR，選 1 就永遠合併不了）。
- 勾選：**Require status checks to pass** → Add checks → 選 `verify`，來源要是 GitHub Actions。

其他選項不動。不要勾：Require linear history、Require signed commits、Restrict updates。要退回，刪掉這條規則即可。

## 仍然擋不住的事

- 授權對不對，機器看不出來，要人讀過。
- PR 可以連檢查一起改掉；動到 `.github/` 或 `verify.sh` 的 PR 要親自看。
- 代理和維護者用同一個帳號時，GitHub 分不出是誰按合併；「維護者同意才合併」只是約定。
- 把倉庫改成私人或刪除，網站上 GPL 成品的原始資料連結就會失效。
