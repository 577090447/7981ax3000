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
rm -rf package/luci-app-turboacc
rm -rf package/luci-app-zwrt-turboacc
rm -rf package/luci-app-tcpdump

# ========== 添加 istore 软件源 ==========
grep -q "src-git istore" feeds.conf.default || \
echo 'src-git istore https://github.com/linkease/istore;main' >> feeds.conf.default

# ========== 先 update feeds ==========
./scripts/feeds update -a
./scripts/feeds install -a

# ========== 克隆第三方插件 ==========
git clone --depth=1 https://github.com/destan19/OpenAppFilter package/OpenAppFilter
git clone --depth=1 https://github.com/destan19/luci-app-harbor-file package/luci-app-harbor-file
git clone --depth=1 https://github.com/laipeng668/luci-app-gecoosac package/luci-app-gecoosac

# tcpdump 仅 23.05 以下用，24.10+ 建议注释掉
# git clone --depth=1 https://github.com/KFERMercer/luci-app-tcpdump.git package/luci-app-tcpdump

# 主题
git clone --depth=1 https://github.com/eamonxg/luci-theme-aurora package/luci-theme-aurora
git clone --depth=1 https://github.com/mrjoechen/luci-theme-carbon.git package/luci-theme-carbon

# --- TurboACC：二选一 ---
# 方案A：原版（推荐大多数用户）
# git clone --depth=1 https://github.com/Arthur97172/luci-app-turboacc.git package/luci-app-turboacc

# ========== TurboACC（选方案B zwrt版） ==========
git clone --depth=1 https://github.com/guangyin53222/luci-app-zwrt-turboacc package/luci-app-zwrt-turboacc

# ========== nft-fullcone 内核模块（全锥 NAT 核心！） ==========
git clone --depth=1 https://github.com/fullcone-nat-nftables/nft-fullcone package/nft-fullcone

git clone --depth=1 https://github.com/KFERMercer/luci-app-tcpdump.git package/luci-app-tcpdump

# --- luci-theme-maofan ---
git clone --depth=1 https://github.com/guangyin53222/luci-theme-maofan /tmp/op-maofan
rm -rf /tmp/op-maofan/{.git,.github,docs,scripts,tests,LICENSE,NOTICE,README.md,install.sh}
mkdir -p package/maofan
cp -rf /tmp/op-maofan/packages/* package/maofan/
rm -rf /tmp/op-maofan

# ========== 最后再 install 一次 ==========
./scripts/feeds install -a

echo "diy-part1.sh done."
