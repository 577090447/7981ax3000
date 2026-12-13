#!/bin/bash
set -e

# ========== maofan ==========
rm -rf package/maofan
mkdir -p package/maofan
git clone --depth 1 https://github.com/guangyin53222/luci-theme-maofan.git /tmp/luci-theme-maofan
if [ -d "/tmp/luci-theme-maofan/packages" ]; then
    cp -r /tmp/luci-theme-maofan/packages/* package/maofan/
fi
rm -rf /tmp/luci-theme-maofan

# ========== luci-app-tcpdump ==========
rm -rf package/luci-app-tcpdump
git clone --depth 1 https://github.com/577090447/luci-app-tcpdump.git package/luci-app-tcpdump
if [ -f package/luci-app-tcpdump/Makefile ]; then
    sed -i '/LUCI_PKGARCH/a LUCI_PO:=tcpdump' package/luci-app-tcpdump/Makefile
fi

# ========== 新增 fanchmwrt-packages feed ==========
add_feed() {
    local line="$1"
    grep -xFq "$line" feeds.conf.default || echo "$line" >> feeds.conf.default
}
add_feed "src-git istore https://github.com/linkease/istore;main"
add_feed "src-git VIKpackages https://github.com/577090447/VIKpackages.git;main"
add_feed "src-git fanchmwrt_pkgs https://github.com/fanchmwrt/fanchmwrt-packages.git"

# ========== feeds ==========
./scripts/feeds update -a
./scripts/feeds install -a

make defconfig
echo "diy-part1.sh done."
