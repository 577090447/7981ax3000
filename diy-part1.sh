#!/bin/bash
set -e

# ========== 清理旧目录 ==========
rm -rf package/maofan
mkdir -p package/maofan

# ========== 克隆 maofan 主题仓库到临时目录 ==========
git clone --depth 1 https://github.com/guangyin53222/luci-theme-maofan.git /tmp/luci-theme-maofan

# ========== 只把 packages/ 下的四个包复制进 package/maofan/ ==========
cp -r /tmp/luci-theme-maofan/packages/* package/maofan/

# ========== 清理临时目录 ==========
rm -rf /tmp/luci-theme-maofan

# ========== 加 tcpdump（带中文翻译） ==========
rm -rf package/luci-app-tcpdump
git clone https://github.com/577090447/luci-app-tcpdump.git package/luci-app-tcpdump
sed -i '/LUCI_PKGARCH/a LUCI_PO:=tcpdump' package/luci-app-tcpdump/Makefile

# ========== 加 istore ==========
grep -q "src-git istore" feeds.conf.default || \
    echo 'src-git istore https://github.com/linkease/istore;main' >> feeds.conf.default

# ========== 加 VIKpackages ==========
grep -q "src-git VIKpackages" feeds.conf.default || \
    echo 'src-git VIKpackages https://github.com/577090447/VIKpackages.git;main' >> feeds.conf.default

# ========== 更新 feeds ==========
./scripts/feeds update -a
./scripts/feeds install -a

# ========== 生成配置 ==========
make defconfig

echo "diy-part1.sh done."
