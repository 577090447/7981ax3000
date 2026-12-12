#!/bin/bash

# ========== 清理 ==========
rm -rf package/custom

# ========== 添加软件源 ==========
grep -q "src-git istore" feeds.conf.default || \
echo 'src-git istore https://github.com/linkease/istore;main' >> feeds.conf.default

grep -q "src-git VIKpackages" feeds.conf.default || \
echo 'src-git VIKpackages https://github.com/577090447/VIKpackages.git;main' >> feeds.conf.default
git clone --depth 1 https://github.com/guangyin53222/luci-theme-maofan.git
# ========== 更新 feeds ==========
./scripts/feeds update -a
./scripts/feeds install -a
./scripts/feeds install -p VIKpackages -a

# ========== 生成配置 ==========
make defconfig

echo "diy-part1.sh done."
