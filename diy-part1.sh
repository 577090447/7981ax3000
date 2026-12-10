#!/bin/bash

# 清理旧目录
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

# 添加 istore 软件源
grep -q "src-git istore" feeds.conf.default || \
echo 'src-git istore https://github.com/linkease/istore;main' >> feeds.conf.default

# ★ 补上这步
./scripts/feeds update -a
./scripts/feeds install -a

# 克隆第三方插件
git clone --depth=1 https://github.com/destan19/OpenAppFilter package/OpenAppFilter
git clone --depth=1 https://github.com/destan19/luci-app-harbor-file package/luci-app-harbor-file
git clone --depth=1 https://github.com/laipeng668/luci-app-gecoosac package/luci-app-gecoosac
git clone --depth=1 https://github.com/KFERMercer/luci-app-tcpdump.git package/luci-app-tcpdump
# git clone --depth=1 https://github.com/anothaDev/luci-theme-vantage package/luci-theme-vantage
git clone --depth=1 https://github.com/eamonxg/luci-theme-aurora package/luci-theme-aurora
git clone --depth=1 https://github.com/577090447/luci-theme-carbon.git package/luci-theme-carbon
# --- luci-app-zwrt-turboacc (turboacc 加速插件) ---
git clone --depth=1 https://github.com/guangyin53222/luci-app-zwrt-turboacc package/luci-app-zwrt-turboacc
git clone https://github.com/Arthur97172/luci-app-turboacc.git package/luci-app-turboacc
# --- luci-theme-maofan (guangyin53222 修改版，含 app/data/stun) ---
git clone --depth=1 https://github.com/guangyin53222/luci-theme-maofan /tmp/op-maofan
rm -rf /tmp/op-maofan/{.git,.github,docs,scripts,tests,LICENSE,NOTICE,README.md,install.sh}
mkdir -p package/maofan
cp -rf /tmp/op-maofan/packages/* package/maofan/
rm -rf /tmp/op-maofan

echo "diy-part1.sh done."
