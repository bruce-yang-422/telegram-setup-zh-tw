<div align="center">

<img src="./assets/images/telegram-guide-logo.svg" width="140" alt="Telegram guide logo">

# Telegram Guide for Traditional Chinese Users

Install Telegram, switch it to Traditional Chinese, and see how its free and paid plans compare with LINE's

[![Live site](https://img.shields.io/badge/live_site-Telegram_guide-0872a3)](https://telegram-setup-zh-tw.tranquility-base.work/locales/en/)
![Site languages: 8](https://img.shields.io/badge/site_languages-8-24a1de)
![HTML, CSS, JavaScript](https://img.shields.io/badge/HTML_·_CSS_·_JavaScript-no_build-f59e0b)

[繁體中文](./README.md) | **English**

</div>

## About

Telegram's official language list doesn't include Chinese. To get a Traditional Chinese interface, you have to apply a community language pack, and that step often trips up new users. This static site walks readers through downloading Telegram, signing in, and applying a pack. It also helps LINE users decide whether to switch or use both apps.

If you just want the guide, read it [online in English](https://telegram-setup-zh-tw.tranquility-base.work/locales/en/).

## Features

- **Installation and sign-in:** Official download links for Windows, Android, and iPhone/iOS, plus Telegram Web. Covers signing in with a Taiwan (+886) number or a QR code.
- **Traditional Chinese language packs:** Links to the Taiwan Traditional Chinese and Traditional Chinese Beta packs, with advice on which to choose.
- **Plan comparison:** LINE Free, LINE Premium, Telegram Free, and Telegram Premium compared across 12 features, using Taiwan pricing and showing the date the information was checked.
- **Downloadable comparison charts:** A JPG in each site language to open in a new tab or download.
- **Eight site languages:** Traditional Chinese, English, Indonesian, Vietnamese, Thai, Japanese, Korean, and Simplified Chinese. The Traditional Chinese page is the most complete, with a summary and a seven-question FAQ. The other pages are shorter.
- **One-click sharing:** A button that copies all the download and language pack links.

Here is the setup process readers follow:

```mermaid
flowchart LR
    A["Download Telegram<br>or open Telegram Web"] --> B["Sign in with a phone number<br>or QR code"]
    B --> C{"Choose a pack"}
    C -->|"Everyday use"| D["Taiwan Traditional Chinese"]
    C -->|"Newer translations"| E["Traditional Chinese Beta"]
    D --> F["Tap Change or Apply"]
    E --> F
    F --> G["Interface switches to<br>Traditional Chinese"]
```

## Getting started

The site is plain HTML, CSS, and JavaScript. There are no packages to install and no build step.

```bash
git clone https://github.com/bruce-yang-422/telegram-setup-zh-tw.git
cd telegram-setup-zh-tw
```

Open [index.html](./index.html) in a browser to preview the site. Browsers may restrict clipboard access for local files, so use a static server to test the copy button. For example, if you have Python installed:

```bash
python -m http.server 8000
```

Then go to `http://localhost:8000/`. If you use Live Server in VS Code, the workspace settings set its port to `5501`.

## Project structure

```text
telegram-setup-zh-tw/
├── index.html              # Traditional Chinese home page and structured data
├── locales/                # Seven other languages, each with its own index.html
│   ├── en/
│   ├── id/
│   ├── ja/
│   ├── ko/
│   ├── th/
│   ├── vi/
│   └── zh-CN/
├── assets/
│   ├── css/main.css        # Styles shared by every page
│   ├── js/clipboard.js     # Copy button behavior and status messages
│   └── images/
│       ├── comparisons/    # Comparison charts: SVG sources and JPGs
│       ├── icons/          # Comparison table and interface icons
│       ├── telegram-guide-logo.svg
│       ├── telegram-guide-logo.ico
│       ├── telegram-hero-mascot.png
│       ├── og-cover.png
│       └── apple-touch-icon.png
├── scripts/
│   ├── render-images.sh    # Renders the social preview and touch icon
│   ├── og-cover.html
│   └── apple-touch-icon.html
├── llms.txt                # Plain-text summary of the site
├── robots.txt
├── sitemap.xml
└── CNAME                   # Custom domain
```

### How the copy button works

Every page uses [clipboard.js](./assets/js/clipboard.js). Status messages come from the button's `data-copied` and `data-failed` attributes, falling back to Traditional Chinese when those aren't set.

```mermaid
stateDiagram-v2
    state "Idle" as Idle
    state "Writing to clipboard" as Writing
    state "Showing success message" as Copied
    state "Showing manual copy prompt" as Failed
    [*] --> Idle
    Idle --> Writing: Click button
    Writing --> Copied: Success
    Writing --> Failed: Failure
    Copied --> Idle: Reset after 2 seconds
    Failed --> Writing: Click again
```

## Maintaining the site

### Update text, prices, or features

Edit [index.html](./index.html) for Traditional Chinese, or the matching `index.html` under [locales/](./locales/) for another language. When a price or feature changes, update all of the following:

- The comparison table, related copy, and checked date on every language page
- The summary, FAQ, and `FAQPage` answers in the `application/ld+json` block in [index.html](./index.html)
- The key facts, comparison table, and checked date in [llms.txt](./llms.txt)
- The SVG for each language in [comparisons/](./assets/images/comparisons/), then re-export the JPG under the same name (the repository doesn't include an export script)

After changing the Traditional Chinese page, update these dates too:

- The visible "last updated" and footer dates, `article:modified_time`, and `dateModified` in [index.html](./index.html)
- The last updated date at the top of [llms.txt](./llms.txt)
- `lastmod` in [sitemap.xml](./sitemap.xml)

### Change the logo

Replace [telegram-guide-logo.svg](./assets/images/telegram-guide-logo.svg), then run the script below to regenerate the images that use it. You need Google Chrome and `sh`; on Windows, Git Bash works.

```bash
sh scripts/render-images.sh
```

The script looks for Chrome in its standard Windows install location. If yours is elsewhere, or you're on another operating system, set `CHROME` to the path of the executable:

```bash
CHROME="/path/to/chrome" sh scripts/render-images.sh
```

```mermaid
flowchart LR
    Logo["telegram-guide-logo.svg"] --> OG["og-cover.html"]
    Logo --> Touch["apple-touch-icon.html"]
    OG --> Chrome["render-images.sh<br>Headless Chrome screenshots"]
    Touch --> Chrome
    Chrome --> Cover["og-cover.png<br>1200 × 630"]
    Chrome --> Icon["apple-touch-icon.png<br>180 × 180"]
```

The script doesn't generate the favicon, `telegram-guide-logo.ico`, so update that file separately.

## Deployment

To deploy with GitHub Pages, go to **Settings → Pages** in the repository and publish from the root of the `main` branch. Stylesheets, scripts, and on-page images use relative paths, so other static hosts work too.

If you use your own domain, update [CNAME](./CNAME), [robots.txt](./robots.txt), [sitemap.xml](./sitemap.xml), [llms.txt](./llms.txt), and [og-cover.html](./scripts/og-cover.html), along with the canonical, `hreflang`, Open Graph, and structured data URLs in the pages.

## Getting help

Found a broken download link, an outdated step or price, or a translation error? [Open an issue](https://github.com/bruce-yang-422/telegram-setup-zh-tw/issues) and, if you can, include a screenshot and the device you're using.

For help with Telegram itself, see the [official Telegram FAQ](https://telegram.org/faq).

## Contributing

[Bruce Yang](https://github.com/bruce-yang-422) maintains this project. Contributions are welcome: fork the repository and open a pull request. Before submitting, check that:

- Traditional Chinese text uses wording natural to readers in Taiwan, and the steps are easy to follow
- External links work and point to official sources where possible
- Prices and features include a source and the date they were checked
- Pages read well on desktop and mobile, and the copy button works

## Disclaimer

This is an unofficial guide and is not affiliated with Telegram or LINE. Their names and logos belong to their respective owners. References are listed in the [Sources section of the site](https://telegram-setup-zh-tw.tranquility-base.work/locales/en/#sources).
