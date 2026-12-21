<div align="center">

<img src="./assets/images/telegram-guide-logo.svg" width="140" alt="Telegram 繁中指南標誌">

# Telegram 繁中指南

Telegram 安裝、登入與繁體中文設定教學，並比較 LINE 與 Telegram 的免費版和付費版

[![線上瀏覽](https://img.shields.io/badge/線上瀏覽-Telegram_繁中指南-0872a3)](https://telegram-setup-zh-tw.tranquility-base.work/)
![網站語言：8 種](https://img.shields.io/badge/網站語言-8_種-24a1de)
![HTML、CSS、JavaScript](https://img.shields.io/badge/HTML_·_CSS_·_JavaScript-免建置-f59e0b)

**繁體中文** ｜ [English](./README-en.md)

</div>

## 專案簡介

Telegram 官方語言清單沒有中文，要套用社群翻譯的語言包，才能把介面切換成繁體中文，第一次使用的人常卡在這一步。這個靜態網站把下載、登入、套用語言包整理成三個步驟，也幫還在用 LINE 的人判斷該換過去，還是兩個一起用。

只想看教學的話，直接開啟[線上版本](https://telegram-setup-zh-tw.tranquility-base.work/)即可。

## 主要功能

- **安裝與登入教學**：提供 Windows、Android、iPhone／iOS 與網頁版的官方下載入口，並說明台灣 +886 手機號碼與 QR Code 的登入方式。
- **繁體中文語言包**：提供「台灣繁體」與「繁體中文 Beta」兩個套用連結，並說明適合的使用情境。
- **方案比較表**：從 12 個項目比較 LINE 免費版、LINE Premium、Telegram 免費版與 Telegram Premium，並標示查證日期。
- **比較圖下載**：每種語言都有對應的 JPG，可另開分頁查看或直接下載。
- **八種網站語言**：繁體中文、English、Bahasa Indonesia、Tiếng Việt、ภาษาไทย、日本語、한국어、简体中文。繁體中文頁的內容最完整，另有重點摘要與 7 題常見問題；其他語言頁為精簡版。
- **一鍵複製**：把下載與語言包連結一次複製起來，方便轉傳給親友。

讀者的設定流程如下：

```mermaid
flowchart LR
    A["下載 Telegram<br>或開啟網頁版"] --> B["用手機號碼<br>或 QR Code 登入"]
    B --> C{"選擇語言包"}
    C -->|"日常使用"| D["台灣繁體"]
    C -->|"優先取得新翻譯"| E["繁體中文 Beta"]
    D --> F["按下 Change 或 Apply"]
    E --> F
    F --> G["介面切換為繁體中文"]
```

## 開始使用

網站以原生 HTML、CSS 與 JavaScript 撰寫，不需要安裝套件，也沒有建置步驟。

```bash
git clone https://github.com/bruce-yang-422/telegram-setup-zh-tw.git
cd telegram-setup-zh-tw
```

用瀏覽器開啟 [index.html](./index.html) 就能預覽。瀏覽器可能會限制本機檔案存取剪貼簿，要測試複製按鈕時，建議改用靜態伺服器。例如已安裝 Python 時：

```bash
python -m http.server 8000
```

接著開啟 `http://localhost:8000/`。如果使用 VS Code 的 Live Server，專案已將連接埠設為 `5501`。

## 專案結構

```text
telegram-setup-zh-tw/
├── index.html              # 繁體中文首頁，含結構化資料
├── locales/                # 其他七種語言，每個目錄各有一份 index.html
│   ├── en/
│   ├── id/
│   ├── ja/
│   ├── ko/
│   ├── th/
│   ├── vi/
│   └── zh-CN/
├── assets/
│   ├── css/main.css        # 所有頁面共用的樣式
│   ├── js/clipboard.js     # 複製按鈕的行為與狀態提示
│   └── images/
│       ├── comparisons/    # 各語言比較圖的 SVG 原圖與 JPG
│       ├── icons/          # 比較表與介面圖示
│       ├── telegram-guide-logo.svg
│       ├── telegram-guide-logo.ico
│       ├── telegram-hero-mascot.png
│       ├── og-cover.png
│       └── apple-touch-icon.png
├── scripts/
│   ├── render-images.sh    # 產生社群分享圖與主畫面圖示
│   ├── og-cover.html
│   └── apple-touch-icon.html
├── llms.txt                # 網站重點的純文字摘要
├── robots.txt
├── sitemap.xml
└── CNAME                   # 自訂網域
```

### 複製按鈕的運作方式

各語言頁共用 [clipboard.js](./assets/js/clipboard.js)。提示文字取自按鈕的 `data-copied` 與 `data-failed` 屬性，未設定時使用繁體中文預設值。

```mermaid
stateDiagram-v2
    state "待命" as Idle
    state "寫入剪貼簿" as Writing
    state "顯示「已複製」" as Copied
    state "顯示手動複製提示" as Failed
    [*] --> Idle
    Idle --> Writing: 點擊按鈕
    Writing --> Copied: 成功
    Writing --> Failed: 失敗
    Copied --> Idle: 2 秒後還原
    Failed --> Writing: 再次點擊
```

## 維護內容

### 更新文字、價格或功能

繁體中文內容在 [index.html](./index.html)，其他語言在 [locales/](./locales/) 下對應的 `index.html`。價格或功能有變動時，請同步更新：

- 各語言頁的比較表、相關說明與查證日期
- [index.html](./index.html) 的重點摘要、常見問題，以及 `application/ld+json` 裡的 `FAQPage` 答案
- [llms.txt](./llms.txt) 的重點事實、比較表與查證日期
- [comparisons/](./assets/images/comparisons/) 內各語言的 SVG，並重新匯出同名 JPG（專案未提供匯出腳本）

繁體中文頁的內容更新後，也要一併修改這些日期：

- [index.html](./index.html) 的「最後更新」、頁尾日期、`article:modified_time` 與 `dateModified`
- [llms.txt](./llms.txt) 開頭的最後更新日期
- [sitemap.xml](./sitemap.xml) 的 `lastmod`

### 更換網站標誌

替換 [telegram-guide-logo.svg](./assets/images/telegram-guide-logo.svg) 後，執行下列指令重新產生圖片。執行環境需有 Google Chrome 與 `sh`，Windows 可使用 Git Bash。

```bash
sh scripts/render-images.sh
```

腳本預設使用 Windows 版 Chrome 的標準安裝路徑。安裝在其他位置或使用其他作業系統時，請以 `CHROME` 環境變數指定執行檔：

```bash
CHROME="/path/to/chrome" sh scripts/render-images.sh
```

```mermaid
flowchart LR
    Logo["telegram-guide-logo.svg"] --> OG["og-cover.html"]
    Logo --> Touch["apple-touch-icon.html"]
    OG --> Chrome["render-images.sh<br>Headless Chrome 截圖"]
    Touch --> Chrome
    Chrome --> Cover["og-cover.png<br>1200 × 630"]
    Chrome --> Icon["apple-touch-icon.png<br>180 × 180"]
```

瀏覽器分頁圖示 `telegram-guide-logo.ico` 不在腳本的產生範圍內，需要另外更新。

## 部署

要用 GitHub Pages 部署，請到儲存庫的 **Settings → Pages**，選擇從 `main` 分支的根目錄發布。樣式、腳本與頁面圖片都以相對路徑載入，也可以放到其他靜態網站服務。

改用自己的網域時，請一併修改 [CNAME](./CNAME)、[robots.txt](./robots.txt)、[sitemap.xml](./sitemap.xml)、[llms.txt](./llms.txt)、[og-cover.html](./scripts/og-cover.html)，以及各頁的 canonical、`hreflang`、Open Graph 與結構化資料網址。

## 取得協助

下載連結失效、操作流程改變、價格過時或翻譯有誤，歡迎到 [GitHub Issues](https://github.com/bruce-yang-422/telegram-setup-zh-tw/issues) 回報，並盡量附上畫面截圖與使用的裝置。

Telegram 本身的使用問題，請參考 [Telegram 官方常見問題](https://telegram.org/faq)。

## 維護與貢獻

本專案由 [Bruce Yang](https://github.com/bruce-yang-422) 維護，歡迎 Fork 後提出 Pull Request。送出前請確認：

- 繁體中文內容採用台灣慣用語，步驟清楚易懂
- 外部連結可以正常開啟，並優先引用官方來源
- 價格與功能標示查證日期及來源
- 頁面在桌面與手機上都能正常閱讀，複製按鈕可以使用

## 聲明

本專案為非官方教學，與 Telegram、LINE 無隸屬或合作關係。Telegram 與 LINE 的名稱及標誌屬於各自的權利人。參考來源列於[網站的資料來源](https://telegram-setup-zh-tw.tranquility-base.work/#sources)。
