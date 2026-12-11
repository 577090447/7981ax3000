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
rm -rf package/nft-fullcone
rm -rf package/fullconenat-sonic 2>/dev/null
rm -rf package/luci-app-fullconenat-sonic 2>/dev/null

# ========== 添加 istore 软件源 ==========
grep -q "src-git istore" feeds.conf.default || \
echo 'src-git istore https://github.com/linkease/istore;main' >> feeds.conf.default

# ========== 更新 feeds（sonic-fullcone 的 LuCI 补丁依赖这个） ==========
./scripts/feeds update -a
./scripts/feeds install -a

# ========== 克隆第三方插件 ==========
git clone --depth=1 https://github.com/destan19/OpenAppFilter package/OpenAppFilter
git clone --depth=1 https://github.com/destan19/luci-app-harbor-file package/luci-app-harbor-file
git clone --depth=1 https://github.com/laipeng668/luci-app-gecoosac package/luci-app-gecoosac
git clone --depth=1 https://github.com/KFERMercer/luci-app-tcpdump.git package/luci-app-tcpdump

# ========== 主题 ==========
git clone --depth=1 https://github.com/mrjoechen/luci-theme-carbon.git package/luci-theme-carbon

# ========== TurboACC：zwrt版 ==========
git clone --depth=1 https://github.com/guangyin53222/luci-app-zwrt-turboacc package/luci-app-zwrt-turboacc

# ========== luci-theme-maofan ==========
git clone --depth=1 https://github.com/guangyin53222/luci-theme-maofan /tmp/op-maofan
rm -rf /tmp/op-maofan/{.git,.github,docs,scripts,tests,LICENSE,NOTICE,README.md,install.sh}
mkdir -p package/maofan
cp -rf /tmp/op-maofan/packages/* package/maofan/
rm -rf /tmp/op-maofan

# ========== Full Cone NAT：sonic-fullcone（替换 nft-fullcone） ==========
# 不再 clone nft-fullcone（独立内核模块，6.6+ 编不过）
# sonic-fullcone 直接给内核打补丁，编进现有 nft_masq.ko，无需额外内核模块
# 脚本自动 clone 仓库 → 检测内核版本 → 复制补丁 → 自动清理
curl -sSL https://raw.githubusercontent.com/mufeng05/openwrt-sonic-fullcone/master/add_sonic_fullcone.sh | bash

# ========== 生成配置 ==========
make defconfig

echo "diy-part1.sh done."
