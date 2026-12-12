#!/bin/bash

# ========== 清理旧目录 ==========
rm -rf package/OpenAppFilter
rm -rf package/luci-app-store
rm -rf package/luci-app-gecoosac
rm -rf package/luci-app-harbor-file
rm -rf package/luci-app-tcpdump
rm -rf package/luci-theme-argon
rm -rf package/luci-app-argon-config
rm -rf package/luci-theme-vantage
rm -rf package/luci-app-vantage
rm -rf package/luci-theme-footstrap
rm -rf package/luci-theme-aurora
rm -rf package/luci-theme-carbon
rm -rf package/luci-theme-maofan
rm -rf package/maofan

# ========== 添加 istore 软件源 ==========
grep -q "src-git istore" feeds.conf.default || \
echo 'src-git istore https://github.com/linkease/istore;main' >> feeds.conf.default

# ========== 更新 feeds ==========
./scripts/feeds update -a
./scripts/feeds install -a


# ========== 从自己的 VIKpackages 仓库拉取所有插件 ==========
rm -rf package/custom
git clone --depth=1 https://github.com/577090447/VIKpackages.git package/custom



# ========== 生成配置 ==========
make defconfig

echo "diy-part1.sh done."
