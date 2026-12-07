# Telegram 繁中指南

![Telegram 安裝與繁體中文設定教學](./assets/images/og-cover.png)

用一頁繁體中文說明 Telegram 的安裝、登入與中文化，並比較 LINE 與 Telegram 的免費版、付費版功能。想從 LINE 換過去、或兩個並用的人，看完這一頁就能完成設定。

**線上瀏覽：** [bruce-yang-422.github.io/telegram-setup-zh-tw](https://bruce-yang-422.github.io/telegram-setup-zh-tw/)

## 這個專案做什麼

Telegram 官方沒有中文介面，需透過社群翻譯的語言包切換成繁體中文，第一次使用的人常卡在這一步。本網站把整個流程整理成三個步驟，並附上親友可直接轉傳的安裝資訊。

網頁內容包括：

- **LINE 與 Telegram 功能對照表**：LINE 免費版、LINE Premium、Telegram 免費版、Telegram Premium 四個方案，比較費用、雲端空間、換機、畫質、訊息功能與多帳號等 12 個項目
- **安裝與登入**：Windows、Android、iPhone／iOS 與網頁版的官方下載入口，以及台灣 +886 手機號碼和 QR Code 的登入方式
- **繁體中文設定**：「台灣繁體」穩定版與「繁體中文 Beta」兩種語言包，點一下就能套用
- **常見問題**：語言包連結沒反應、換手機會不會遺失紀錄、Premium 價格等 7 個問題
- **一鍵複製分享文字**：把所有下載與語言包連結複製給親友

## 為什麼有用

- **一頁搞定**：不用在官網、商店與 Telegram 頻道之間來回找連結
- **來源可靠**：下載連結皆指向官方網站或官方應用程式商店，比較表標示查證日期與資料來源
- **好分享**：手機與電腦都能順暢閱讀，分享文字可直接貼到聊天室

## 開始使用

只想閱讀教學，開啟[線上版本](https://bruce-yang-422.github.io/telegram-setup-zh-tw/)即可。

要在本機瀏覽或修改，先複製儲存庫：

```bash
git clone https://github.com/bruce-yang-422/telegram-setup-zh-tw.git
cd telegram-setup-zh-tw
```

網站只使用原生 HTML、CSS 與 JavaScript，不需要安裝套件或建置。直接用瀏覽器開啟 [index.html](./index.html) 就能瀏覽。

瀏覽器可能會擋下本機檔案的剪貼簿功能。要測試「複製到剪貼簿」按鈕，請用靜態伺服器開啟，例如：

```bash
python -m http.server 8000
```

再前往 `http://localhost:8000/`。

### 檔案說明

| 路徑 | 用途 |
| --- | --- |
| [index.html](./index.html) | 教學內容、比較表與常見問題 |
| [assets/css/main.css](./assets/css/main.css) | 版面、元件樣式與響應式設定 |
| [assets/js/clipboard.js](./assets/js/clipboard.js) | 分享文字的複製功能與操作回饋 |
| [assets/images/](./assets/images/) | 網站標誌、比較表圖示、社群分享圖與主畫面圖示 |
| [line-vs-telegram-free-and-premium-comparison.svg](./assets/images/comparisons/line-vs-telegram-free-and-premium-comparison.svg) | 功能比較原圖 |
| [llms.txt](./llms.txt) | 網站重點摘要與比較表的純文字版 |
| [sitemap.xml](./sitemap.xml) | 網站地圖 |
| [scripts/](./scripts/) | 產生社群分享圖與主畫面圖示的版型和腳本 |

### 修改內容

- **教學文字**：編輯 [index.html](./index.html)，儲存後重新整理頁面即可看到變更。
- **價格或功能變動**：下列位置的內容要一起更新，並修改查證日期：
  - [index.html](./index.html) 的比較表、重點摘要與常見問題
  - [index.html](./index.html) `<head>` 內結構化資料（`application/ld+json`）的 FAQPage 答案
  - [llms.txt](./llms.txt) 的重點事實與比較表
- **更新日期**：每次修改內容後，更新下列日期：
  - [index.html](./index.html) 頁面上的「最後更新」與頁尾日期
  - [index.html](./index.html) `<head>` 的 `article:modified_time`，以及結構化資料的 `dateModified`
  - [llms.txt](./llms.txt) 開頭的最後更新日期
  - [sitemap.xml](./sitemap.xml) 的 `lastmod`
- **網站標誌**：替換 `assets/images/telegram-guide-logo.svg` 後，執行下列指令重新產生分享圖與主畫面圖示。需要先安裝 Google Chrome，也可以用 `CHROME` 環境變數指定 Chrome 的路徑。

  ```bash
  sh scripts/render-images.sh
  ```

### 部署

推送到 GitHub 後，在儲存庫的 **Settings → Pages** 選擇從 `main` 分支部署即可。所有資源都以相對路徑載入，也能部署在其他靜態網站服務。

## 取得協助

發現下載連結失效、Telegram 操作流程改變、價格過時或翻譯有誤，請到 [GitHub Issues](https://github.com/bruce-yang-422/telegram-setup-zh-tw/issues) 回報，並盡量附上畫面截圖與使用的裝置。

Telegram 本身的使用問題，請參考 [Telegram 官方常見問題](https://telegram.org/faq)。

## 維護與貢獻

本專案由 [Bruce Yang](https://github.com/bruce-yang-422) 維護。歡迎 Fork 後修改並提出 Pull Request。送出前請確認：

- 內容使用台灣慣用的繁體中文，步驟清楚易懂
- 外部連結可以正常開啟，並以官方來源為優先
- 價格與功能有標示查證日期與來源
- 頁面在桌面與手機上都能正常閱讀，複製按鈕仍可使用

## 資料來源

- [Telegram 官方網站](https://telegram.org/)
- [Telegram 官方常見問題](https://telegram.org/faq)
- [Telegram Desktop 官方下載頁](https://desktop.telegram.org/)
- [Telegram Desktop 原始碼](https://github.com/telegramdesktop/tdesktop)
- [台灣繁體語言包](https://t.me/setlanguage/taiwan)
- [繁體中文 Beta 語言包](https://t.me/setlanguage/zh-hant-beta)
- [LINE 官方網站](https://line.me/)

本專案為非官方教學資源，與 Telegram、LINE 無隸屬或合作關係。Telegram 與 LINE 的名稱及標誌屬於各自的權利人。
