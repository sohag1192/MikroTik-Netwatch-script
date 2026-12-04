# 📡 MikroTik Netwatch Telegram Script Generator (v2.1)

<p align="center">
  <img src="https://img.shields.io/badge/MikroTik-RouterOS%20v7%20%26%20v6-00599C?style=for-the-badge&logo=mikrotik&logoColor=white" alt="MikroTik RouterOS" />
  <img src="https://img.shields.io/badge/Telegram-Bot%20API-2CA5E0?style=for-the-badge&logo=telegram&logoColor=white" alt="Telegram Bot API" />
  <img src="https://img.shields.io/badge/Version-v2.1-10B981?style=for-the-badge" alt="Version v2.1" />
  <img src="https://img.shields.io/badge/Language-HTML5%20%2F%20JS-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black" alt="HTML5 & JS" />
  <br/>
  <a href="https://hits.sh/github.com/sohag1192/MikroTik-Netwatch-script/">
    <img src="https://hits.sh/github.com/sohag1192/MikroTik-Netwatch-script.svg?view=today-total&style=flat-square&label=Total+Hits&color=2563eb" alt="Total Hits" />
  </a>
  <img src="https://img.shields.io/github/v/release/sohag1192/MikroTik-Netwatch-script?style=flat-square&color=10b981" alt="Latest Release" />
  <img src="https://img.shields.io/github/stars/sohag1192/MikroTik-Netwatch-script?style=flat-square&color=yellow" alt="Stars" />
  <img src="https://img.shields.io/github/forks/sohag1192/MikroTik-Netwatch-script?style=flat-square&color=blue" alt="Forks" />
  <img src="https://img.shields.io/github/license/sohag1192/MikroTik-Netwatch-script?style=flat-square" alt="License" />
</p>

<p align="center">
  <b>🚀 Live Web App:</b> <a href="https://sohag1192.github.io/MikroTik-Netwatch-script/">https://sohag1192.github.io/MikroTik-Netwatch-script/</a>
  <br/>
  <sub>🌐 Language / ভাষা: <a href="#-overview">English</a> | <a href="#-পরিচিতি">বাংলা</a></sub>
</p>

---

## 🌟 Overview

**MikroTik Netwatch Telegram Script Generator** is a modern, browser-based NOC utility built for ISPs, network engineers, and system administrators. It generates ready-to-paste **MikroTik RouterOS v7 & v6** Netwatch scripts that send instant, cleanly formatted **Bengali (UTF-8) Telegram alerts** whenever a monitored link goes **UP** 🟢 or **DOWN** 🔴.

### ✨ What's New in v2.1
- 💬 **Dual SMS Format Support (`Modern v2` & `Classic v1`)**
  - **Modern v2:** Structured NOC alert cards with visual dividers, status indicators, and Bengali-digit fiber distance.
  - **Classic v1:** Compact alert format — now updated with `📌 দ্রষ্টব্য:` notes on **both** `✅ লিংক আপ` and `❌ লিংক ডাউন` messages.
- ⚙️ **RouterOS v7 & v6 Switch:** Toggle between `type=icmp` (`$host`) for v7 and `type=simple` (`$"host"`) for v6 with customizable `Interval`, `Timeout`, and `Startup Delay`.
- 👀 **Real-Time Telegram Preview:** Inspect exact **UP** and **DOWN** Bengali messages before generating the script.
- 📑 **Full / Up-Only / Down-Only Tabs:** Copy the complete `/tool netwatch` terminal command or individual `up-script` / `down-script` blocks for Winbox GUI.
- ⬇️ **One-Click `.rsc` Export & Copy:** Download `netwatch-<ip>.rsc` for direct MikroTik import or copy to clipboard.
- 💾 **Browser Auto-Save:** Remembers your `Bot Token` and `Chat ID` locally in `localStorage`.
- 📦 **Auto Package & Release:** GitHub Actions (`.github/workflows/release.yml`) automatically builds `.zip` / `.tar.gz` packages and publishes GitHub Releases on updates, alongside `upload.bat` for 1-click local packaging and push.

---

## 💬 Telegram Alert Formats

### 1. Modern v2 Format *(Default)*

<table>
<tr>
<th width="50%">🟢 Link UP Alert</th>
<th width="50%">🔴 Link DOWN Alert</th>
</tr>
<tr>
<td>

```text
🟢 লিংক চালু হয়েছে

━━━━━━━━━━━━━━━━━━

📡 হোস্ট আইপি: 192.168.13.46
🌐 লিংকের নাম: ঢাকা টু গাজীপুর অফিস

🟢 বর্তমান অবস্থা: লিংক সচল

🕒 চালু হওয়ার সময়: 11:30:25
📅 তারিখ: 2026-12-04

📏 লিংকের দূরত্ব: ১৫০০ মিটার

✅ নেটওয়ার্ক সংযোগ স্বাভাবিক হয়েছে।
📶 হোস্ট থেকে সাড়া পাওয়া যাচ্ছে।

━━━━━━━━━━━━━━━━━━
🤖 স্বয়ংক্রিয় নেটওয়ার্ক পর্যবেক্ষণ
```

</td>
<td>

```text
🔴 জরুরি লিংক ডাউন অ্যালার্ট

━━━━━━━━━━━━━━━━━━

📡 হোস্ট আইপি: 192.168.13.46
🌐 লিংকের নাম: ঢাকা টু গাজীপুর অফিস

🔴 বর্তমান অবস্থা: লিংক বন্ধ

🕒 বন্ধ হওয়ার সময়: 11:30:25
📅 তারিখ: 2026-12-04

📏 লিংকের দূরত্ব: ১৫০০ মিটার

⚠️ সমস্যার বিবরণ:
নেটওয়ার্ক থেকে কোনো সাড়া পাওয়া যাচ্ছে না।

📌 পর্যবেক্ষণ:
নির্ধারিত সময়ে হোস্টের সাড়া না পাওয়ায়
লিংক ডাউন হিসেবে শনাক্ত হয়েছে।

━━━━━━━━━━━━━━━━━━
🤖 স্বয়ংক্রিয় নেটওয়ার্ক পর্যবেক্ষণ
```

</td>
</tr>
</table>

### 2. Classic v1 Format

<table>
<tr>
<th width="50%">✅ Link UP Alert</th>
<th width="50%">❌ Link DOWN Alert</th>
</tr>
<tr>
<td>

```text
হোস্ট: 192.168.13.46
অবস্থা: ✅ লিংক আপ

ঢাকা টু গাজীপুর অফিস

সময়: 11:55:12 Dec 04, 2026

📌 দ্রষ্টব্য: সংযোগ পুনরায় চালু হয়েছে, নেটওয়ার্ক এখন স্বাভাবিক।
📏 লিঙ্ক দূরত্ব: 1500 মিটার
```

</td>
<td>

```text
হোস্ট: 192.168.13.46
অবস্থা: ❌ লিংক ডাউন

ঢাকা টু গাজীপুর অফিস

সময়: 11:53:59 Dec 04, 2026

📌 দ্রষ্টব্য: ১ থেকে ৫ মিনিট এসএমএস আসছে না, তারপর লিংকটি ডাউন হয়ে গেছে।
📏 লিঙ্ক দূরত্ব: 1500 মিটার
```

</td>
</tr>
</table>

---

## 🤖 Telegram Bot Setup (Step-by-Step)

### Step 1 — Create a Bot & Get Token
1. Open Telegram and message **[@BotFather](https://t.me/BotFather)**.
2. Send `/newbot` and follow the prompts.
3. Copy the **HTTP API Token** (e.g. `719600063280:AAFhAgYxnKcOl7_yW7a0IfYBifwqZDdTkQRI`).
> ⚠️ Keep your Bot Token private!

### Step 2 — Get Your Chat ID
- **Personal Chat:** Message **[@userinfobot](https://t.me/userinfobot)** to get your numeric ID, then send `/start` to your bot.
- **Group / Channel (Recommended for NOC Teams):**
  1. Create a group/channel (e.g. `NOC Alerts`) and add your bot as **Admin**.
  2. Send any test message in the group.
  3. Open in your browser:
     ```text
     https://api.telegram.org/bot<YOUR_BOT_TOKEN>/getUpdates
     ```
  4. Copy the `"chat":{"id": -100xxxxxxxxxx}` value (including the `-` sign).

---

## 💻 Apply Script in MikroTik RouterOS

### Method 1 — Winbox Terminal *(Fastest)*
1. Connect to your MikroTik router via **Winbox** and open **New Terminal**.
2. In the web generator, keep the **Full Script** tab selected and click **Copy Code**.
3. Paste into New Terminal and press `Enter`.

### Method 2 — Winbox GUI
1. Go to **Tools → Netwatch → + (Add)**.
2. Set **Host**, **Type** (`icmp` for v7 / `simple` for v6), **Interval**, **Timeout**, and **Comment**.
3. Switch to **Up Only** in the generator and paste into the **Up** tab.
4. Switch to **Down Only** in the generator and paste into the **Down** tab.
5. Click **Apply → OK**.

---

## 📦 Local Packaging & Auto-Upload (`upload.bat`)

For maintainers updating this repository on Windows:
- Double-click **`upload.bat`** (interactive) or run **`upload.bat --auto`** (unattended):
  1. Packages release files into `dist\MikroTik-Netwatch-script-v<VERSION>.zip`.
  2. Stages & commits local changes (and detects unpushed commits).
  3. Runs `git pull --rebase origin main` and pushes to `origin main`.
  4. Triggers GitHub Actions to deploy **GitHub Pages** and publish a **GitHub Release** with `.zip` & `.tar.gz` assets.

---

## ❓ FAQ

<details>
<summary><b>1. Why does MikroTik fail to send raw Bengali text in URLs?</b></summary>
RouterOS <code>/tool fetch</code> does not accept raw non-ASCII Unicode characters in URLs. This tool pre-encodes all Bengali text and emojis into valid percent-encoded UTF-8 (<code>%E0%A6...</code>) while keeping RouterOS variables (<code>$NetHost</code>, <code>$CurTime</code>, <code>$CurDate</code>) intact.
</details>

<details>
<summary><b>2. Do I need SSL certificates on MikroTik?</b></summary>
No. The generated <code>/tool fetch</code> command uses <code>check-certificate=no</code>, so no certificate import is required.
</details>

<details>
<summary><b>3. Which RouterOS versions are supported?</b></summary>
Both <strong>RouterOS v7</strong> (<code>type=icmp</code>, <code>$host</code>, <code>startup-delay</code>) and <strong>RouterOS v6</strong> (<code>type=simple</code>, <code>$"host"</code>) are supported via the top toggle.
</details>

---
---

## 🌟 পরিচিতি

**MikroTik Netwatch Telegram Script Generator** হলো ISP, নেটওয়ার্ক ইঞ্জিনিয়ার এবং সিস্টেম অ্যাডমিনদের জন্য তৈরি একটি আধুনিক ওয়েব টুল। এটি স্বয়ংক্রিয়ভাবে **MikroTik RouterOS v7 ও v6** Netwatch স্ক্রিপ্ট তৈরি করে, যা কোনো লিংক **আপ** 🟢 বা **ডাউন** 🔴 হলে সাথে সাথে **বাংলায় Telegram অ্যালার্ট** পাঠায়।

### ✨ বিশেষ সুবিধা (v2.1)
- 💬 **দুটি SMS ফরম্যাট (`Modern v2` ও `Classic v1`)**
  - **Modern v2:** সুন্দর বর্ডার, স্ট্যাটাস আইকন ও বাংলা সংখ্যায় দূরত্বসহ আধুনিক NOC অ্যালার্ট।
  - **Classic v1:** সহজ ও সংক্ষিপ্ত ফরম্যাট — এখন `✅ লিংক আপ` এবং `❌ লিংক ডাউন` **উভয় মেসেজেই** `📌 দ্রষ্টব্য:` নোট যুক্ত করা হয়েছে।
- ⚙️ **RouterOS v7 ও v6 সাপোর্ট:** এক ক্লিকে `type=icmp` (v7) এবং `type=simple` (v6) নির্বাচন ও `Interval`, `Timeout`, `Startup Delay` কাস্টমাইজ করুন।
- 👀 **লাইভ Telegram প্রিভিউ:** স্ক্রিপ্ট জেনারেট করার আগেই **UP** ও **DOWN** বাংলা মেসেজ কেমন দেখাবে তা লাইভ দেখুন।
- 📑 **Full / Up-Only / Down-Only ট্যাব:** সম্পূর্ণ টার্মিনাল কমান্ড অথবা Winbox GUI-এর জন্য আলাদা `up-script` / `down-script` কপি করুন।
- ⬇️ **`.rsc` ফাইল ডাউনলোড ও কপি:** সরাসরি MikroTik-এ ইম্পোর্টের জন্য `.rsc` ফাইল ডাউনলোড বা ক্লিপবোর্ডে কপি করুন।
- 💾 **ব্রাউজার অটো-সেভ:** আপনার `Bot Token` এবং `Chat ID` ব্রাউজারে স্বয়ংক্রিয়ভাবে সেভ থাকে।

### 🚀 লাইভ ব্যবহার করুন
🔗 **[https://sohag1192.github.io/MikroTik-Netwatch-script/](https://sohag1192.github.io/MikroTik-Netwatch-script/)**

---

## 📄 License

This project is open-source and maintained by [@sohag1192](https://github.com/sohag1192). Feel free to use, customize, and share.
