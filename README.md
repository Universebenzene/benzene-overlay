# benzene-overlay
Universebenzene's personal Gentoo overlay.

Including some old software that no longer supported by official portage.

Alternative building of astropy related packages (more improvement for the doc building and testing, though some of them only work when the `network-sandbox` FEATURE is disabled. See the USE descriptions for details. [(more information)](https://github.com/Universebenzene/benzene-overlay/tree/master/dev-python#information-for-astropy-related-packages))

Related overlay: [benzene-testlay](https://github.com/Universebenzene/benzene-testlay), with some packages testing. You can add it for interest.

This overlay is available on [Gentoo repositories](https://overlays.gentoo.org). You can add it simply through several tools (e.g.: `layman -a benzene-overlay` or `eselect repository enable benzene-overlay`).

It's recommended to mask the whole overlay and then unmask just the packages you need, in order not to get mixed up with other overlays with same packages. (e.g. for using wps-office: `echo "*/*::benzene-overlay" > /etc/portage/package.mask/benzene-overlay; echo "app-office/wps-office::benzene-overlay" >> /etc/portage/package.unmask/benzene-overlay`)

### Available packages (some dependencies are not listed here)

Some science related miscellaneous python package are listed in a separate table [below](https://github.com/Universebenzene/benzene-overlay#some-science-related-miscellaneous-python-packages), in order to simplify the main table.

Doc/sphinx and Doc/MkDocs related packages are listed in separate tables [here](https://github.com/Universebenzene/benzene-overlay#docsphinx-related-packages) and [here](https://github.com/Universebenzene/benzene-overlay#docmkdocs-related-packages)

Package name | Available version | Additional information
------------ | :---------------: | ----------------------
[app-editors/formiko](https://github.com/ondratu/formiko)                            | 1.5.0; [2.0.0](app-editors/formiko/formiko-2.0.0.ebuild); (live)                                                                                           |
app-i18n/fcitx                                                                       | 4.2.9.8-r1                                                                                                                                        | Slot 4 with modified icon name in order to be able to install along with fcitx:5. For more support for installing fcitx4 along with 5, try [benzene-testlay](https://github.com/Universebenzene/benzene-testlay).
app-i18n/fcitx-configtool                                                            | 0.4.10                                                                                                                                            | Slot 4 dropped by official portage
app-i18n/fcitx-qt5                                                                   | 1.2.5                                                                                                                                             | Dropped by official portage
app-i18n/fcitx-table-extra                                                           | 0.3.8-r1                                                                                                                                          | Slot 4 with modified icon name in order to be able to install along with fcitx:5. For more support for installing fcitx4 along with 5, try [benzene-testlay](https://github.com/Universebenzene/benzene-testlay).
app-i18n/fcitx-table-other                                                           | 0.2.4-r1                                                                                                                                          | Slot 4 with modified icon name in order to be able to install along with fcitx:5. For more support for installing fcitx4 along with 5, try [benzene-testlay](https://github.com/Universebenzene/benzene-testlay).
app-i18n/mozc                                                                        | 2.28.5029.102-r{5,6}                                                                                                                              | Include fcitx4 support that dropped by official portage
app-office/wps-office                                                                | 11.1.0.11711-r3; [11.1.0.11723](https://github.com/Universebenzene/benzene-overlay/blob/master/app-office/wps-office/wps-office-11.1.0.11723.ebuild)       | Add CN version and more language support (encouraged by [AUR](https://aur.archlinux.org/packages/?O=0&SeB=nd&K=wps-office&outdated=&SB=n&SO=a&PP=50&do_Search=Go)). From `11.1.0.10702` you need to set locale outside to get multi-language support. **Please focus on the output after merging the package**. Dependency `media-libs/freetype-wps:2` like [AUR](https://aur.archlinux.org/packages/freetype2-wps) can be included without `system-freetype` USE flag to fix the bold font issue, which is provided by [@123485k](https://github.com/123485k)
[app-pda/i4tools](https://www.i4.cn/pro_pc.html)                                     | 3.09.002; [9.02.009](https://github.com/Universebenzene/benzene-overlay/blob/master/app-pda/i4tools/i4tools-9.02.009.ebuild)                               | 爱思助手 <!--`net-nds/openldap-compat` is included in this overlay for fixing the `libldap_r-2.4.so.2` issue-->
app-text/{[de](https://www.eudic.net/v4/de/app/download),[es](https://www.eudic.net/v4/es/app/download),[fr](https://www.eudic.net/v4/fr/app/download)}helper | [12.7.1](https://github.com/Universebenzene/benzene-overlay/tree/master/app-text) | Converted from [AUR](https://aur.archlinux.org/packages/frhelper) （欧路德语/西语/法语助手）
[app-text/eudic](https://www.eudic.net/v4/en/app/download)                           | [12.7.1](https://github.com/Universebenzene/benzene-overlay/blob/master/app-text/eudic/eudic-12.7.1.ebuild)                                                | Converted from [AUR](https://aur.archlinux.org/packages/eudic) （欧路词典）
[app-text/gimagereader](https://github.com/manisandro/gImageReader)                  | [3.4.5](https://github.com/Universebenzene/benzene-overlay/blob/master/app-text/gimagereader/gimagereader-3.4.5.ebuild)                                    | <!--Dropped by [salfter](https://gitlab.com/salfter/portage/-/commit/f7d8d5dd1c0a9b89a49c97369a1585cfdb0e1b6a) overlay-->
[app-text/goldendict](http://goldendict.org)                                         | [1.5.1](https://github.com/Universebenzene/benzene-overlay/blob/master/app-text/goldendict/goldendict-1.5.1.ebuild); [(\*\*22.12.02\_p20230924104339)](https://github.com/Universebenzene/benzene-overlay/blob/master/app-text/goldendict/goldendict-22.12.02_p20230924104339.ebuild); (live){,-r22} | Dropped by official portage. Fix the ebuild for [pg\_overlay](https://gitlab.com/Perfect_Gentleman/PG_Overlay/-/blob/master/app-text/goldendict/goldendict-9999.ebuild). Version above `22` and `9999-r22` are forked versions from [here](https://github.com/goldendict/goldendict/pull/1542) which can use `qtwebengine` instead of `qtwebkit`, but keywords are removed due to `qtwebengine:5` dropped by official portage
[app-text/powerword](http://www.iciba.com)                                           | [1.2](https://github.com/Universebenzene/benzene-overlay/blob/master/app-text/powerword/powerword-1.2.ebuild)                                              | Encouraged by [AUR](https://aur.archlinux.org/packages/powerword-bin) （金山词霸）
app-text/qtspell                                                                     | 1.0.2                                                                                                                                                      | Dependency for gimagereader[qt5,qt6]
[app-text/ydcv](https://github.com/felixonmars/ydcv)                                 | [0.7](https://github.com/Universebenzene/benzene-overlay/blob/master/app-text/ydcv/ydcv-0.7.ebuild); (live)                                                | Need other overlays (like [guru](https://wiki.gentoo.org/wiki/Project:GURU) or [HomeAssistantRepository](https://git.edevau.net/onkelbeh/HomeAssistantRepository)) if you enable `pkg-info` use. Some other issues [here](https://forums.gentoo.org/viewtopic-p-8352006.html) （有道词典命令行-python版）
[app-text/ydcv-rs](https://github.com/farseerfc/ydcv-rs)                             | [0.6.3](https://github.com/Universebenzene/benzene-overlay/blob/master/app-text/ydcv-rs/ydcv-rs-0.6.3.ebuild); (live)                                      |
[app-text/ydgo](https://github.com/boypt/ydgo)                                       | [0.6.3](https://github.com/Universebenzene/benzene-overlay/blob/master/app-text/ydgo/ydgo-0.6.3.ebuild); (live)                                            | **Needs interactive inputing during merging process. PAY ATTENTION TO THE OUTPUT MESSAGES** （有道词典命令行-go版）
[app-text/youdao-dict](https://cidian.youdao.com/multi.html#linuxAll)                | [6.0.0-r3](https://github.com/Universebenzene/benzene-overlay/blob/master/app-text/youdao-dict/youdao-dict-6.0.0-r3.ebuild)                                | Converted from [AUR](https://aur.archlinux.org/packages/youdao-dict). In order to use this you **must use the patched QtWebkit and PyQt5 with `webkit` USE flag in this overlay INSTEAD OF THE OFFICIAL ONE** （有道词典）
[app-vim/indentLine](https://github.com/Yggdroot/indentLine)                         | 2.0; (live)                                                                                                                                       | Live version is recommended
[app-vim/vim-indent-guides](https://github.com/preservim/vim-indent-guides)          | 1.6; (live)                                                                                                                                       |
dev-cpp/gtkspellmm                                                                   | 3.0.5                                                                                                                                             | Dependency for gimagereader[gtk]
dev-lang/gdl                                                                         | 1.0.4-r4; 1.0.6; 1.1.3                                                                                                                            | Allow `gdl` and the python module installed at the same time
dev-libs/libappindicator:3                                                           | 12.10.1\_p202007060                                                                                                                               | Dropped by official portage but required by several packages like SunloginClient, ToDesk and Icalingua
dev-libs/liblzf                                                                      | 3.6                                                                                                                                               |
dev-python/aioftp                                                                    | 0.28.3                                                                                                                                            |
dev-python/bokeh                                                                     | 3.9.1                                                                                                                                             |
dev-python/corner                                                                    | 2.2.2; 2.3.0                                                                                                                                      |
dev-python/dask                                                                      | 2024.4.1; 2025.10.0; 2026.8.0                                                                                                                     | Dropped by official portage
dev-python/dask-image                                                                | 2026.5.0                                                                                                                                          |
dev-python/dropbox                                                                   | 12.2.0; 12.2.5                                                                                                                                    |
dev-python/exifread                                                                  | 3.5.1                                                                                                                                             |
dev-python/fs                                                                        | 2.4.16                                                                                                                                            | Dropped by official portage. Dependency for pyfatfs
dev-python/glfw                                                                      | 2.11.0                                                                                                                                            | Dependency for glue-vispy-viewer>=1.2.0
dev-python/glymur                                                                    | 0.12.0; 0.12.9\_p1; 0.13.2\_p1; 0.13.8; 0.14.0\_p2; 0.14.8                                                                                        |
dev-python/hsluv                                                                     | 5.0.5                                                                                                                                             |
[dev-python/memray](https://bloomberg.github.io/memray)                              | [1.21.0](dev-python/memray/memray-1.21.0.ebuild)                                                                                                  | **BINARY WHEEL VERSIONS** are used to avoid npm building
dev-python/nose                                                                      | 1.3.7\_p20221026-{r1,r2}                                                                                                                          | Dropped by official portage
dev-python/oldest-supported-numpy                                                    | 2023.12.21                                                                                                                                        | The numpy version limitations are changed from `==` into `>=`. If you have better solution, just bring issues or pull requests.
dev-python/py-cpuinfo:2                                                              | 10.1.1                                                                                                                                            |
dev-python/parfive                                                                   | 2.3.1                                                                                                                                             |
dev-python/poetry-dynamic-versioning                                                 | 1.10.0                                                                                                                                            |
dev-python/pycryptodomex                                                             | 3.24.2                                                                                                                                            |
dev-python/pyqt5                                                                     | 5.15.11{,-r1}                                                                                                                                     | Dropped by official portage. Add `webkit` USE flag to get **youdao-dict** in this overlay work. Dependency pyqt5-sip (also dropped by Gentoo) is included but not listed here
dev-python/pytest-benchmark                                                          | 4.0.0; 5.2.3; 5.3.1                                                                                                                               |
dev-python/pytest-cython                                                             | 0.2.2; 0.3.1; 0.4.0                                                                                                                               |
dev-python/pytest-dependency                                                         | 0.6.1                                                                                                                                             |
dev-python/pytest-run-parallel                                                       | 0.10.0                                                                                                                                            |
dev-python/pyx                                                                       | 0.18                                                                                                                                              | Dropped by official portage
dev-python/api4jenkins                                                               | 2.2.0                                                                                                                                             |
dev-python/python-jenkins                                                            | 1.8.3; (live)                                                                                                                                     | Dependency multi\_key\_dict is also included but not listed here
dev-python/vispy                                                                     | 0.13.0; 0.16.2                                                                                                                                    |
dev-python/yt                                                                        | 4.0.5; 4.1.4; 4.2.2; 4.3.0; 4.4.2                                                                                                                 | Full doc building needs huge amount of data, so cannot complete locally.
dev-python/zarr                                                                      | 2.18.4; 2.18.7; 3.0.10; 3.4.2                                                                                                                     |
dev-qt/qt{help,sensors,webchannel}:5                                                 | 5.15.17; 5.15.18                                                                                                                                  | Optional for `dev-qt/qtwebkit`, dropped by official portage
dev-qt/qtwebkit                                                                      | 5.212.0\_pre20200309-{r1,r2}                                                                                                                      | Add [patch](https://github.com/Universebenzene/benzene-overlay/blob/master/dev-qt/qtwebkit/files/qtwebkit-5.212.0_pre20200309-position.patch) to get **youdao-dict** in this overlay work (the -r2 is a test for upgrade EAPI to 8, and might be a little buggy with youdao-dict.)
[dev-util/micromamba{,-bin}](https://mamba.readthedocs.io)                           | [1.5.6](https://github.com/Universebenzene/benzene-overlay/blob/master/dev-util/micromamba/micromamba-1.5.6.ebuild)                                        | `dev-util/mamba[micromamba]` in [gentoo-zh](https://github.com/microcai/gentoo-zh) is **recommended** if you want source version and don't care about testing. Also need [gentoo-zh](https://github.com/microcai/gentoo-zh) to provide dependency `dev-cpp/reproc`, `dev-cpp/tl-expected` and `sys-libs/libsolv` .
gnome-base/gconf                                                                     | 3.2.6-r6                                                                                                                                          | Dropped by official portage but required by `net-misc/oss-browser-bin`. Copied from [KBrown-pub](https://git.softwarelibre.mx/KBrown/gentoo-overlay/-/blob/KBrown-pub/gnome-base/gconf) and [kzd](https://gitlab.com/kzdixon/kzd-ebuilds/-/blob/master/gnome-base/gconf) overlays but fix dependency `dev-util/gtk-doc-am` → `dev-build/gtk-doc-am`
[gui-apps/regreet](https://github.com/rharish101/ReGreet)                            | [0.1.1](https://github.com/Universebenzene/benzene-overlay/blob/master/gui-apps/regreet/regreet-0.1.1.ebuild); (live)                                      | Encouraged by [guru](https://gitweb.gentoo.org/repo/proj/guru.git/tree/gui-apps/ReGreet) but better naming and packaging. Needs enabling the guru overlay if you enable the `cage` flag.
[kde-plasma/ksysguard:6](https://github.com/zvova7890/ksysguard6)                    | [(live)](https://github.com/Universebenzene/benzene-overlay/blob/master/kde-plasma/ksysguard/ksysguard-6.9999.ebuild)                                      | KSysGuard port for KDE 6
[media-fonts/monaco](https://github.com/cstrap/monaco-font)                          | [6.1](https://github.com/Universebenzene/benzene-overlay/blob/master/media-fonts/monaco/monaco-6.1.ebuild)                                                 |
media-fonts/wps-office-fonts                                                         | [1.0](https://github.com/Universebenzene/benzene-overlay/blob/master/media-fonts/wps-office-fonts/wps-office-fonts-1.0.ebuild)                             | WPS Linux旧版自带方正系字体
[media-gfx/gpaint](https://savannah.gnu.org/projects/gpaint)                         | [0.3.3](https://github.com/Universebenzene/benzene-overlay/blob/master/media-gfx/gpaint/gpaint-0.3.3.ebuild)                                               | With patches from Debian
[media-gfx/fontweak](https://github.com/guoyunhe/fontweak)                           | [1.3.1](https://github.com/Universebenzene/benzene-overlay/blob/master/media-gfx/fontweak/fontweak-1.3.1.ebuild)                                           | GUI for fontconfig
media-libs/gmtk                                                                      | 1.0.9                                                                                                                                             | Dropped by official portage. Dependency of media-video/gnome-mplayer
[media-video/bcwc\_pcie](https://github.com/patjak/bcwc_pcie)                        | [(live version)](https://github.com/Universebenzene/benzene-overlay/blob/master/media-video/bcwc_pcie/bcwc_pcie-9999.ebuild)                               | Slightly edited from [menelkir's overlay](https://gitlab.com/menelkir/gentoo-overlay/-/blob/master/media-video/bcwc_pcie/bcwc_pcie-9999.ebuild). If you have any problems about enabling kernel options, take a look at [this](https://asciinema.org/a/YMmYygzctHvKKq7pB97sSHwRu).
[media-video/facetimehd-firmware](https://github.com/patjak/facetimehd-firmware)     | [(live version)](https://github.com/Universebenzene/benzene-overlay/blob/master/media-video/facetimehd-firmware/facetimehd-firmware-9999.ebuild)           | Converted from [AUR](https://aur.archlinux.org/packages/facetimehd-firmware). `9999` indicates the git repo of the downloading tool, not the real version of the firmware (1.43.0 right now).
[media-video/gnome-mplayer](https://sites.google.com/site/kdekorte2/gnomemplayer)    | [1.0.9-r1](https://github.com/Universebenzene/benzene-overlay/blob/master/media-video/gnome-mplayer/gnome-mplayer-1.0.9-r1.ebuild)                         | Dropped by official portage
media-sound/ting-{[de](https://www.eudic.net/v4/de/app/ting),[en](https://www.eudic.net/v4/en/app/ting),[es](https://www.eudic.net/v4/es/app/ting),[fr](https://www.eudic.net/v4/fr/app/ting)}}-bin | [9.4.1](https://github.com/Universebenzene/benzene-overlay/tree/master/media-sound) | 欧路每日德语/英语/西语/法语听力
net-im/electron-qq-bin (masked)                                                      | 1.5.7; 2.1.4                                                                                                                                      | Already deprecated and renamed as Icalingua (also in this overlay)
[net-fs/ossfs](https://github.com/aliyun/ossfs)                                      | [1.91.12](https://github.com/Universebenzene/benzene-overlay/blob/master/net-fs/ossfs/ossfs-1.91.12.ebuild); [2.0.6](https://github.com/Universebenzene/benzene-overlay/blob/master/net-fs/ossfs/ossfs-2.0.6.ebuild) | 阿里云对象存储OSS Bucket挂载工具
[net-im/electron-wechat-bin](https://github.com/eNkru/freechat)                      | [1.0.0](https://github.com/Universebenzene/benzene-overlay/blob/master/net-im/electron-wechat-bin/electron-wechat-bin-1.0.0.ebuild)                        | Newer project of Electron-built WeChat, a.k.a. Freechat
[net-im/electronic-wechat-bin](https://github.com/Riceneeder/electronic-wechat)      | [2.3.1](https://github.com/Universebenzene/benzene-overlay/blob/master/net-im/electronic-wechat-bin/electronic-wechat-bin-2.3.1.ebuild); 2.3.2 (masked)    | Version 2.3.2 is a fixed version by UOS header. However **Tencent will limit your account if you use this version**, so it's masked now. See [here](https://aur.archlinux.org/packages/electronic-wechat-uos-bin) for more information.
[net-im/icalingua++-bin](https://github.com/Icalingua-plus-plus/Icalingua-plus-plus) | 2.7.7; 2.9.13; [2.12.28](https://github.com/Universebenzene/benzene-overlay/blob/master/net-im/icalingua++-bin/icalingua++-bin-2.12.28.ebuild)             | Previously called Electron QQ. A branch of previous deleted repo, with limited support.
[net-im/wemeet](https://source.meeting.qq.com/download-center.html)                  | 2.8.0.3; 3.10.0.401; [3.19.1.401](https://github.com/Universebenzene/benzene-overlay/blob/master/net-im/wemeet/wemeet-3.19.0.401.ebuild) | Encouraged by [AUR](https://aur.archlinux.org/packages/wemeet-bin) （腾讯会议）
[net-libs/libaxon-bin](https://codeberg.org/goodspeed/axon)                          | [1.0.2](https://github.com/Universebenzene/benzene-overlay/blob/master/net-libs/libaxon-bin/libaxon-bin-1.0.2.ebuild)                                      | Backend for Purple OICQ
[net-misc/baidunetdisk](https://pan.baidu.com/download)                              | 3.0.1; 4.3.0; [4.17.8](https://github.com/Universebenzene/benzene-overlay/blob/master/net-misc/baidunetdisk/baidunetdisk-4.17.8.ebuild)                    | Converted from [AUR](https://aur.archlinux.org/packages/baidunetdisk-bin) and encouraged by [fixing](https://github.com/microcai/gentoo-zh/pull/3633) from @vowstar (Also in [gentoo-zh](https://github.com/microcai/gentoo-zh) overlay, while upgrade will be faster here) （百度网盘）
[net-misc/baidupcs-go](https://github.com/qjfoidnh/BaiduPCS-Go)                      | 3.6.2; 3.8.1; 3.9.5\_beta(template); [4.0.2](https://github.com/Universebenzene/benzene-overlay/blob/master/net-misc/baidupcs-go/baidupcs-go-4.0.2.ebuild); [(live)](https://github.com/Universebenzene/benzene-overlay/blob/master/net-misc/baidupcs-go/baidupcs-go-9999.ebuild) | Also in [gentoo-zh](https://github.com/microcai/gentoo-zh) overlay, while upgrade will be faster here. **Proxy may needed if you use the `9999` version**, as the [proxy.golang.org](https://proxy.golang.org) is banned in some regions
net-misc/baidupcs-go-bin                                                             | 3.6.2; 3.9.5\_beta(template); 3.9.9 |
[net-misc/landrop](https://landrop.app)                                              | [0.4.0](https://github.com/Universebenzene/benzene-overlay/blob/master/net-misc/landrop/landrop-0.4.0.ebuild); (live)                                      |
[net-misc/oss-browser-bin](https://github.com/aliyun/oss-browser)                    | [1.18.0](https://github.com/Universebenzene/benzene-overlay/blob/master/net-misc/oss-browser-bin/oss-browser-bin-1.18.0.ebuild)                            | Encouraged by [AUR](https://aur.archlinux.org/packages/oss-browser-bin) （阿里云对象存储OSS图形化管理工具）
[net-misc/ossutil](https://github.com/aliyun/ossutil)                                | [1.7.19](https://github.com/Universebenzene/benzene-overlay/blob/master/net-misc/ossutil/ossutil-1.7.19.ebuild); (live)                                    | 阿里云对象存储OSS命令行工具
[net-misc/sunloginclient](https://sunlogin.oray.com/download)                        | [10.0.2.24779](https://github.com/Universebenzene/benzene-overlay/blob/master/net-misc/sunloginclient/sunloginclient-10.0.2.24779.ebuild); [11.0.0.36662-r1](https://github.com/Universebenzene/benzene-overlay/blob/master/net-misc/sunloginclient/sunloginclient-11.0.0.36662-r1.ebuild); [15.2.0.63064](https://github.com/Universebenzene/benzene-overlay/blob/master/net-misc/sunloginclient/sunloginclient-15.2.0.63064.ebuild); [16.6.0.32198](https://github.com/Universebenzene/benzene-overlay/blob/master/net-misc/sunloginclient/sunloginclient-16.6.0.32198.ebuild) | Converted from [AUR](https://aur.archlinux.org/packages/sunloginclient), but **versions ABOVE `10.0.2.24779` may have some problem with OpenRC users** (needs libsystemd). See [here](https://github.com/Universebenzene/benzene-overlay/tree/master/net-misc/sunloginclient#note-for-sunloginclient) for details and solutions（向日葵远程控制）
[net-misc/todesk](https://www.todesk.com/download.html)                              | 4.1.0-r4; 4.3.1.0; 4.7.2.0; [4.9.6.0](https://github.com/Universebenzene/benzene-overlay/blob/master/net-misc/todesk/todesk-4.9.6.0.ebuild)                | Encouraged by [AUR](https://aur.archlinux.org/packages?O=0&SeB=nd&K=todesk-&outdated=&SB=n&SO=a&PP=50&submit=Go) （ToDesk远程控制）
[net-misc/xunlei-download](https://www.xunlei.com)                                   | [1.0.0.5-r1](https://github.com/Universebenzene/benzene-overlay/blob/master/net-misc/xunlei-download/xunlei-download-1.0.0.5-r1.ebuild)                    | Converted from [AUR](https://aur.archlinux.org/packages/xunlei-bin) （迅雷Linux）
[net-news/quiterss](https://quiterss.org)                                            | [0.19.4](https://github.com/Universebenzene/benzene-overlay/blob/master/net-news/quiterss/quiterss-0.19.4.ebuild); (live)                                  | Dropped by official portage along with qtwebkit. [stuff](https://github.com/istitov/stuff) overlay is recommended for other qt5 dependencies.
[net-proxy/gg](https://github.com/mzz2017/gg)                                        | 0.2.13; [0.2.19](https://github.com/Universebenzene/benzene-overlay/blob/master/net-proxy/gg/gg-0.2.19.ebuild)                                             |
[net-proxy/v2raya-bin](https://v2raya.org)                                           | 1.5.1698.1; [2.2.7.5](https://github.com/Universebenzene/benzene-overlay/blob/master/net-proxy/v2raya-bin/v2raya-bin-2.2.7.5.ebuild); [2.4.25](https://github.com/Universebenzene/benzene-overlay/blob/master/net-proxy/v2raya-bin/v2raya-bin-2.4.25.ebuild); [2.5.16](https://github.com/Universebenzene/benzene-overlay/blob/master/net-proxy/v2raya-bin/v2raya-bin-2.5.16.ebuild) | Converted from [AUR](https://aur.archlinux.org/packages/v2raya-bin). Needs other overlays like [gentoo-zh](https://github.com/microcai/gentoo-zh). From 2.2.1 only armv7 source is used for arm KEYWORD. If you need armv6 one, try editing the `SRC_URI` yourself.
[sci-astronomy/aladin-bin](https://aladin.u-strasbg.fr/aladin.gml)                   | [12.060](https://github.com/Universebenzene/benzene-overlay/blob/master/sci-astronomy/aladin-bin/aladin-bin-12.060.ebuild)                                 |
[sci-astronomy/astrometry](https://astrometry.net)                                   | 0.78; 0.80; 0.85; [0.98](https://github.com/Universebenzene/benzene-overlay/blob/master/sci-astronomy/astrometry/astrometry-0.98.ebuild)                   | Add USE for switching the netpbm support
[sci-astronomy/ds9](https://sites.google.com/cfa.harvard.edu/saoimageds9)            | [8.7](https://github.com/Universebenzene/benzene-overlay/blob/master/sci-astronomy/ds9/ds9-8.7.ebuild)                                                     |
[sci-astronomy/healpix](https://healpix.jpl.nasa.gov)                                | [3.83\_pre20240419](https://github.com/Universebenzene/benzene-overlay/blob/master/sci-astronomy/healpix/healpix-3.83_pre20240419.ebuild) [3.83](https://github.com/Universebenzene/benzene-overlay/blob/master/sci-astronomy/healpix/healpix-3.83.ebuild) | [sci-libs/libsharp](https://github.com/Universebenzene/benzene-overlay/tree/master/sci-libs/libsharp) needed for the `cxx` USE flag is also in this overlay but not listed in this table directly
[sci-astronomy/topcat](http://www.star.bris.ac.uk/~mbt/topcat)                       | 4.8; 4.9.1; [4.10.7](https://github.com/Universebenzene/benzene-overlay/blob/master/sci-astronomy/topcat/topcat-4.10.7.ebuild); [4.10.8](https://github.com/Universebenzene/benzene-overlay/blob/master/sci-astronomy/topcat/topcat-4.10.8.ebuild) |
[sys-block/diskus](https://github.com/sharkdp/diskus)                                | [0.9.0](https://github.com/Universebenzene/benzene-overlay/blob/master/sys-block/diskus/diskus-0.9.0.ebuild); (live)                                       |
sys-libs/libsystemd                                                                  | 259.4-r2; 260.1-r2; 260.2-r1; 260.4; 261-r1; 261.1; 261.2; 261.3; 262\_rc1; 262; 262.1; (live)                                                    | A standalone package to provide `libsystemd.so` for packages depend on the lib on non-systemd system. [Still on trial](https://github.com/Universebenzene/benzene-overlay/tree/master/sys-libs/libsystemd). **IF YOU HAVE ANY IDEA TO IMPROVE THIS PACKAGE JUST BRING ISSUES OR PULL REQUESTS.**
sys-libs/elogind-libsystemd                                                          | 0{,-r1}                                                                                                                                           | An alternative way to provide standalone `libsystemd.so` by just linking `libelogind.so`. **Does not support multilib yet due to elogind itself.**
www-plugins/adobe-flash                                                              | [32.0.0.465](https://github.com/Universebenzene/benzene-overlay/blob/master/www-plugins/adobe-flash/adobe-flash-32.0.0.465.ebuild)                         | Dropped by official portage
[x11-libs/lain](https://github.com/lcpz/lain)                                        | [(live version)](https://github.com/Universebenzene/benzene-overlay/blob/master/x11-libs/lain/lain-9999-r100.ebuild)                                       | 9999 for old ebuild without lua targets support (masked); 9999-r100 with the new `lua-single` eclass
[x11-plugins/purple-oicq](https://codeberg.org/goodspeed/purple-oicq)                | [1.0.2](https://github.com/Universebenzene/benzene-overlay/blob/master/x11-plugins/purple-oicq/purple-oicq-1.0.2.ebuild); (live)                           | OICQ plugin (Tencent QQ support) for Pidgin/libpurple.
virtual/libsystemd                                                                   | 0                                                                                                                                                 | A virtual package for choosing `libsystemd.so` packages

Information for some of the astropy related packages are listed [here](https://github.com/Universebenzene/benzene-overlay/tree/master/dev-python#information-for-astropy-related-packages).

### Some science related miscellaneous python packages

Packages in this table might just be pulled in as dependencies by some sciense related python packages.

<!--<details>
<summary>(Click to unfold)</summary>-->

Package name | Available version | Additional information
------------ | :---------------: | ----------------------
dev-python/adal                    | 1.2.7                                                      | SunPy, h5pyd related
dev-python/abg-python              | 1.1.5                                                      | Optional for yt
dev-python/aggdraw                 | 1.3.16; 1.4.1                                              | Optional for ginga
dev-python/aiobotocore             | 3.3.0; 3.9.2                                               | Pulled in by s3fs
dev-python/aiohttp-retry           | 2.9.1                                                      | Optional for new ratarmount{,core} <- ipfsspec
dev-python/arviz                   | 0.17.1; 0.23.4; 1.3.0                                      | Optional for corner.py. Dependency arviz-{base,stats,plots} are included but not listed in the table
dev-python/asciitree               | 0.3.3; 1.0.0                                               | Pulled in by zarr
dev-python/aspectlib               | 2.0.0                                                      | Optional for pytest-benchmark
dev-python/azure-core              | 1.26.3; 1.41.0                                             | Required by new msrest
dev-python/bidict                  | 0.22.0; 0.24.1                                             | Optional for yt
dev-python/check-manifest          | 0.49; 0.51                                                 | Dropped by official portage. Build dependency for xarray-datatree
dev-python/cmdstanpy               | 1.0.8; 1.3.2                                               | Test dependency for arviz. Dependency stanio is included but not listed in the table
dev-python/dag-cbor                | 0.3.3                                                      | Optional for new ratarmount{,core} <- ipfsspec
dev-python/distributed             | 2024.4.1; 2025.10.0; 2026.8.0                              | Optional for arviz and spectral-cube
dev-python/dm-tree                 | 0.1.10                                                     | Required by new arviz
dev-python/donfig                  | 0.8.1\_p1                                                  | Pulled in by zarr v3
dev-python/dropboxdrivefs          | 1.4.1                                                      | Optional for new ratarmount{,core}
dev-python/eventlet                | 0.33.3; 0.41.3                                             | Dropped by official portage. Required by firefly{,-viz}
dev-python/ext4                    | 1.2.4; 1.4.1{,-r1}                                         | Optional for new ratarmount{,core} <- ipfsspec.  `-r1` for patched version building without `dev-python/nuitka`
dev-python/f90nml                  | 1.5                                                        | Optional for yt
dev-python/fastcache               | 1.1.0                                                      | Optional for yt
dev-python/fast-zip-decryption     | 3.0.0                                                      | Optional for new ratarmount{,core}
dev-python/fields                  | 5.0.0-r3                                                   | Dropped by official portage. Required by aspectlib
dev-python/firefly-viz             | 2.0.4                                                      | Optional for yt
dev-python/firefly                 | 3.6.0                                                      | Optional for new yt
dev-python/flask-socketio          | 5.7.2                                                      | Optional for yt
dev-python/fusepy                  | 3.0.1                                                      | Optional for old ratarmount
dev-python/google-crc32c           | 1.9.0                                                      | Required by new numcodecs, zarr
dev-python/mfusepy                 | 3.0.0; 3.1.1; 3.2.0                                        | Optional for new ratarmount
dev-python/heapdict                | 1.0.1                                                      | Pulled in by zict and distributed
dev-python/indexed\-{bzip2,zstd}   | 1.7.0 / 1.6.1; 1.7.2                                       | Optional for yt (ratarmount{,core})
dev-python/inflate64               | 1.0.4                                                      | Optional for new ratarmount{,core} <- py7zr
dev-python/ipfsspec                | 0.6.0                                                      | Optional for new ratarmount{,core}
dev-python/rapidgzip               | 0.16.2                                                     | Optional for new ratarmount{,core}
dev-python/libconf                 | 2.0.1                                                      | Optional for yt
dev-python/locket                  | 1.0.0                                                      | Dropped by official portage. Required by partd
dev-python/memory-profiler         | 0.61                                                       | Dropped by official portage. Test dependency for ccdproc
dev-python/markdownify             | 1.2.4                                                      | Required by mkdocs-llmstxt
dev-python/mdformat{,-tables}      | 1.0.0 / 1.0.0                                              | Required by mkdocs-llmstxt
dev-python/miniballcpp             | 0.2.3                                                      | Optional for yt
dev-python/msrest                  | 0.7.1                                                      | SunPy, h5pyd related
dev-python/msrestazure             | 0.6.4\_p1                                                  | SunPy, h5pyd related
dev-python/multiformats            | 0.3.1\_p4                                                  | Optional for new ratarmount{,core} <- ipfsspec. Dependencies like bases(base58) and multiformats-config are not included in this table. <!--For more functions with pycryptodomex you need to add [parona-overlay](https://gitlab.com/Parona/parona-overlay)-->
dev-python/multivolumefile         | 0.2.3                                                      | Optional for new ratarmount{,core} <- py7zr
dev-python/numcodecs               | 0.13.1; 0.15.2; 0.16.6; 0.17.1                             | Pulled in by zarr
dev-python/optimagic               | 0.5.4                                                      | Optional for new sherpa
dev-python/oscrypto                | 1.3.0                                                      | Test dependency for old python-pkcs11
dev-python/partd                   | 1.4.2                                                      | Dropped by official portage. Required by dask
dev-python/pathlib-abc             | 0.5.1; 0.5.2                                               | Pulled in by new upath
dev-python/pims                    | 0.7                                                        | Required by dask-image <- new reproject
dev-python/py7zr                   | 1.0.0; 1.1.4                                               | Optional for new ratarmount{,core}
dev-python/pybaum                  | 0.1.3                                                      | Optional for new sherpa <- optimagic
dev-python/pybcj                   | 1.0.8                                                      | Optional for new ratarmount{,core} <- py7zr
dev-python/pyfatfs                 | 1.1.0                                                      | Optional for new ratarmount{,core}
dev-python/pygaljs                 | 1.0.2                                                      | Optional for pytest-benchmark
dev-python/pykdtree                | 1.4.3                                                      | Optional for yt
dev-python/pysquashfsimage         | 0.9.0\_p20240421181514                                     | Optional for new ratarmount{,core}
dev-python/pytest-examples         | 0.0.18                                                     | Test dependency for pydantic-settings
dev-python/pytest-skip-slow        | 1.1.0                                                      | Dependency for new pytest-astropy
dev-python/pytest-textual-snapshot | 1.1.0-r1                                                   | Test dependency for new memray. Dependency syrupy is included but not listed in the table
dev-python/python-lzf              | 0.2.6                                                      | Test dependency for pyfive (optional by new h5netcdf)
dev-python/python-neo-lzf          | 0.3.5                                                      | Test dependency for new pyfive (optional by new h5netcdf)
dev-python/python-socketio         | 5.9.0; 5.18.1                                              | Optional for yt
dev-python/python-xz               | 0.7.0                                                      | Optional for yt
dev-python/pyppmd                  | 1.2.0                                                      | Optional for new ratarmount{,core} <- py7zr
dev-python/pure-protobuf           | 2.3.0; 3.1.5                                               | Optional for new ratarmount{,core} <- ipfsspec
dev-python/rasterio                | 1.3.8\_p2; 1.5.2                                           | Optional for photutils. Dependencies are not all listed in the table
dev-python/ratarmount              | 0.8.1; 0.14.2; 0.15.2; 1.0.0; 1.3.0                        | Optional for yt. Dependency ratarmountcore is also included in this overlay but not listed in the table
dev-python/rcssmin                 | 1.3.0                                                      | Test dependency for sphinx-design
dev-python/s3fs                    | 2026.6.0; 2026.7.0; 2026.9.0                               | Test dependency for zarr and astropy>=5.2
dev-python/siosocks                | 0.3.0                                                      | Optional for aioftp
dev-python/slicerator              | 1.1.0                                                      | Required by pims <- dask-image <- new reproject
dev-python/smbprotocol             | 1.17.0                                                     | Optional for new ratarmount{,core}
dev-python/sortedcollections       | 2.1.0                                                      | Test dependency for bidict>=0.23.0
dev-python/spur                    | 0.3.23                                                     | Dropped by official portage. Test dependency for locket
dev-python/sqlcipher3              | 0.5.4; 0.6.0                                               | Optional for new ratarmount{,core}
dev-python/sshfs                   | 2026.8.0; 2026.11.0                                        | Optional for new ratarmount{,core}. <!--For running test, you need to forcely unmask paramiko[server], e.g. `echo "dev-python/paramiko -server" >> /etc/portage/profile/package.use.mask"`-->
dev-python/stone                   | 3.3.9; 3.5.5                                               | Required by python dropbox
dev-python/textual                 | 8.2.8                                                      | Pulled in by memray>=1.11. Dependency tree-sitter-languages is included but not listed in the table
dev-python/typing-validation       | 1.2.12; 2.3.0                                              | Optional for new ratarmount{,core} <- ipfsspec
dev-python/colorspacious           | 1.1.2                                                      | Pulled in by cmyt. Dropped by official portage
dev-python/cmyt                    | 2.0.0; 2.0.4                                               | Pulled in by yt
dev-python/unyt                    | 2.9.5; 3.0.4; 3.2.0                                        | Pulled in by yt
dev-python/uncompresspy            | 0.4.1                                                      | Optional for astropy>=7.1
dev-python/universal-pathlib       | 0.3.11                                                     | Test dependency for zarr
dev-python/webdav4                 | 0.11.0                                                     | Optional for new ratarmount{,core}
dev-python/wsgidav                 | 4.4.0                                                      | Test dependency for webdav4
dev-python/zict                    | 2.2.0; 3.0.0                                               | Pulled in by distributed

<!--</details>-->

### Doc/sphinx related packages

<!--<details>
<summary>(Click to unfold)</summary>-->

Package name | Available version | Additional information
------------ | :---------------: | ----------------------
dev-python/sphinx                        | 5.1.1; 7.1.2; 8.2.3-r2            | 5 for old myst-parser and myst-nb; 7.1 for glue-qt doc <!-- sphinx>=6 <- copybutton <-doc- sphinx-thebe -doc-> myst-nb -> myst-parser(oldver needs sphinx<6) -->
dev-python/ablog                         | 0.11.13                           |
dev-python/autodocsumm                   | 0.2.15                            |
dev-python/jupyter-cache                 | 0.6.1; 1.0.1                      |
dev-python/jupyter-sphinx                | 0.5.3                             |
dev-python/jupytext                      | 1.19.7                            | Build with wheel source to include Jupyter Lab Extenstion
dev-python/myst-nb                       | 0.17.2; 1.4.0                     |
dev-python/myst-parser                   | 0.18.1-r1                         | Only for myst-nb that depends on old version
dev-python/nbsphinx                      | 0.9.8                             | Added here as PYTHON\_COMPAT in main tree is old
dev-python/runnotebook                   | 0.3.1; (live)                     |
dev-python/sphinx-astropy                | 1.11                              | See [here](https://github.com/Universebenzene/benzene-overlay/tree/master/dev-python#information-for-astropy-related-packages) for more information.
dev-python/sphinx-asdf                   | 0.1.3; 0.1.4; 0.3.0; 0.5.0        |
dev-python/sphinx-autobuild              | 2021.3.14; 2024.4.16; 2025.8.25   |
dev-python/sphinx-autosummary-accessors  | 2026.10.0                         |
dev-python/sphinx-book-theme             | 1.0.1; 1.4.0                      | `network-sandbox` FEATURE will be disabled if you enable `doc` flag for newest version.
dev-python/sphinx-changelog              | 1.6.0                             |
dev-python/sphinx-click                  | 6.0.0; 6.2.0                      |
dev-python/sphinx-codeautolink           | 0.20.0                            |
dev-python/sphinx-collections            | 0.3.2                             | Doc building and testing behave strangly in sandbox (can't find sphinx plugins), so can't complete while merging
dev-python/sphinx-design                 | 0.8.0                             |
dev-python/sphinx-documatt-theme         | 0.0.6                             |
dev-python/sphinx-documattcom-theme      | 1.1.1                             |
dev-python/sphinx-examples               | 0.0.5                             |
dev-python/sphinx-hoverxref              | 1.5.0                             |
dev-python/sphinx-readable-theme         | 1.3.0                             |
dev-python/sphinx-remove-toctrees        | 1.0.0\_p1                         |
dev-python/sphinx-thebe                  | 0.2.1; 0.3.1                      |
dev-python/sphinx-togglebutton           | 0.4.5                             |
dev-python/sphinx-contributors           | 0.3.0                             |
dev-python/sphinx-last-updated-by-git    | 0.3.8                             | Required by new sphinx-sitemap
dev-python/sphinx-mdinclude              | 0.6.2                             |
dev-python/sphinx-reredirects            | 1.0.0; 1.1.0                      |
dev-python/sphinx-selective-exclude      | 1.0.3-r2                          | Doc & test dep for pyx
dev-python/sphinx-sitemap                | 2.6.0; 2.9.0                      |
dev-python/sphinx-py3doc-enhanced-theme  | 2.4.0                             |
dev-python/sphinxcontrib-globalsubs      | 0.1.2; 1.1.0                      |
dev-python/sphinxcontrib-googleanalytics | 0.6                               |
dev-python/sphinxcontrib-srclink         | 0.2.4                             |
dev-python/sphinxcontrib-youtube         | 1.2.0; 1.5.0                      | `network-sandbox` FEATURE will be disabled if you enable demo videos for doc building in version 1.2.0.
dev-python/sphinxext-opengraph           | 0.13.0                            |
dev-python/dask-sphinx-theme             | 4.0.0                             |
dev-python/sunpy-sphinx-theme            | 1.2.42; 2.0.2; 2.3.0; 2.4.0 2.5.0 |
dev-python/pydata-sphinx-theme           | 0.13.3-r1                         | Old version dropped by official portage, required by sunpy-sphinx-theme
dev-python/mistune                       | 0.8.4-r1; 2.0.5                   | For sphinx-asdf and sphinx-mdinclude that depend on old version
dev-python/nbconvert                     | 6.4.5                             | Depends on old mistune

<!--</details>-->

<!--dev-python/bsddb3                  | 6.2.9-r1                                                   | Dropped by official portage. Test dependency for zarr-->

### Doc/MkDocs related packages

<!--<details>
<summary>(Click to unfold)</summary>-->

Package name | Available version        | Additional information
------------ | :---------------:        | ----------------------
dev-python/docstring-parser             | 0.18.0          | Optional dependency of pytkdocs
dev-python/markdown-callouts            | 0.3.0; 0.4.0    | mkdocstrings related (should be test depend)
dev-python/mkdocs-click                 | 0.9.0           |
dev-python/mkdocs-coverage              | 2.0.0           | mkdocstrings related (should be test depend)
dev-python/mkdocs-git-committers-plugin | 2.5.0           | mkdocstrings related (should be test depend)
dev-python/mkdocs-jupyter               | 0.25.1          |
dev-python/mkdocs-literate-nav          | 0.6.3           | mkdocstrings related (should be test depend)
dev-python/mkdocs-llmstxt               | 0.5.0           | Doc/test dependency for mkdocs-coverage
dev-python/mkdocs-section-index         | 0.3.11          | mkdocstrings related (should be test depend)
dev-python/mkdocstrings-crystal         | 0.3.5; 0.3.9    |
dev-python/mkdocstrings-python-legacy   | 0.2.4; 0.2.7    |
dev-python/pytkdocs                     | 0.16.5          | Dependency of mkdocstrings-python-legacy
dev-python/properdocs                   | 1.6.7           | Two theme packages (mkdocs, readthedocs) are also included but not listed here

<!--</details>-->
