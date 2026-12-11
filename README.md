# TiviHome

**A home screen for Enigma2 in the style of Projectivy Launcher.**
واجهة رئيسية لأجهزة Enigma2 بأسلوب Projectivy Launcher.

Design & development: **OpesBoy**

---

## Features · المميزات

- Apps row (installed plugins) and a top bar of receiver shortcuts
- Movies and series from your IPTV subscription, with backdrops, ratings and plot
- Continue watching, favourite channels with the programme on now, today's matches (TiviSport)
- Three layouts: Projectivy, Glass, Cinema — and three display sizes
- Smooth, launcher-style card motion (focus growth, glide, row slide)
- Live TV box, weather, clock, idle mode with wallpapers, parental lock
- One-press install of TiviMate E2, TiviSport and TiviMate Manager from the top bar
- Automatic online update from this repository (SHA-256 verified), like the other OpesBoy plugins
- Arabic and English

- صف التطبيقات وشريط اختصارات الرسيفر
- أفلام ومسلسلات اشتراك IPTV مع الخلفيات والتقييم والقصة
- متابعة المشاهدة، القنوات المفضلة مع البرنامج الحالي، مباريات اليوم (TiviSport)
- ثلاثة أشكال: Projectivy وGlass وCinema، وثلاثة أحجام عرض
- حركة سلسة للبطاقات بأسلوب الواجهات الاحترافية
- مربع البث المباشر، الطقس، الساعة، وضع الخمول، القفل الأبوي
- تثبيت TiviMate E2 وTiviSport وTiviMate Manager بضغطة من الشريط العلوي
- تحديث تلقائي من هذا المستودع مع التحقق من بصمة SHA-256
- عربي وإنجليزي

## Compatibility · التوافق

| | |
|---|---|
| Python | 3.x and 2.7 (e.g. VTi) |
| PIL / Pillow | Pillow, old PIL 1.1.x, or none at all |
| Screens | HD, FHD, WQHD, UHD skins |
| Images | OpenATV, OpenPLi, OpenBH, OpenViX, Egami, VTi, DreamOS (deb) |

`python3-pillow` (or `python-imaging` on Python 2) is recommended for rounded posters and plugin icon colours; everything else works without it.

## Install · التثبيت

Telnet / SSH on the receiver (any image, opkg or DreamOS):

```sh
wget -q --no-check-certificate "https://raw.githubusercontent.com/opesboy/TiviHome/main/installer.sh" -O - | /bin/sh
```

The installer reads the latest version from `update.json`, picks the `.ipk` or `.deb` for the receiver,
checks its SHA-256, installs it and restarts the GUI.

Manual install (opkg):

```sh
wget -O /tmp/tivihome.ipk "https://raw.githubusercontent.com/opesboy/TiviHome/main/enigma2-plugin-extensions-tivihome_1.0.2_all.ipk" && opkg install /tmp/tivihome.ipk && killall -9 enigma2
```

Open it from the plugin browser, the main menu, or set it to start with the receiver (Settings → General).

## Files · الملفات

- `enigma2-plugin-extensions-tivihome_1.0.2_all.ipk` — OpenATV, OpenPLi, VTi and other opkg images
- `enigma2-plugin-extensions-tivihome_1.0.2_all.deb` — DreamOS
- `installer.sh` — one-line installer (see above)
- `update.json` — version, revision and SHA-256 checksum, read by the online update and the one-press installer

## Publishing an update · نشر تحديث

1. Raise `VERSION` and `REVISION` in `plugin.py`, and `Version` in the package `control` file.
2. Upload the new `.ipk` / `.deb` with the version in the file name.
3. In `update.json` set `version`, `revision` (must be higher than the installed one), the URLs and the new `sha256`.

Receivers with automatic update on are offered it within 6 hours of opening TiviHome (Settings → General → Check for update now, for at once).

## Credits

- Font: DejaVu Sans (subset) — see `fonts/DEJAVU_LICENSE.txt` inside the package
- CA list: Mozilla, via certifi (MPL-2.0) — used only to verify TMDb HTTPS on old images
