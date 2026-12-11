#!/bin/bash
#
# Description: OpenWrt DIY script part 2 (After Update feeds)
# Target: immortalwrt-mt798x-rebase @ 25.12
#

# ===================== 修改默认 IP → 192.168.100.1 =====================
sed -i 's/192.168.1.1/192.168.100.1/g' package/base-files/files/bin/config_generate

# ===================== 修改主机名 =====================
sed -i 's/ImmortalWrt/ARWRT/g' package/base-files/files/bin/config_generate

# ===================== 默认主题：maofan =====================
mkdir -p package/base-files/files/etc/uci-defaults
cat << 'EOF' > package/base-files/files/etc/uci-defaults/99-default-theme
#!/bin/sh
uci set luci.main.mediaurlbase='/luci-static/maofan'
uci commit luci
exit 0
EOF
chmod +x package/base-files/files/etc/uci-defaults/99-default-theme

# ===================== OpenClash 依赖处理：禁用 Rust 与 Ruby YJIT =====================
sed -i 's/^CONFIG_PACKAGE_rust=y/# CONFIG_PACKAGE_rust is not set/' .config
sed -i 's/^CONFIG_PACKAGE_librust=y/# CONFIG_PACKAGE_librust is not set/' .config
sed -i 's/^CONFIG_RUBY_ENABLE_YJIT=y/# CONFIG_RUBY_ENABLE_YJIT is not set/' .config

# ===================== Ruby 全家桶：128MB flash 空间杀手，全部禁用 =====================
sed -i '/^CONFIG_PACKAGE_ruby=y/s/=y/# & is not set/' .config
sed -i '/^CONFIG_PACKAGE_ruby-/s/=y/# & is not set/' .config

# ===================== OpenClash 强制 binary core =====================
sed -i 's/^CONFIG_OPENCLASH_CORE_TYPE=.*/CONFIG_OPENCLASH_CORE_TYPE="binary"/' .config

# ===================== 确保 nft-fullcone 和 HNAT 不被 defconfig 冲掉 =====================
# 使用 printf 避免末尾空行问题，先确保有换行再追加
if ! grep -q "CONFIG_PACKAGE_kmod-nft-fullcone=y" .config; then
  printf '\nCONFIG_PACKAGE_kmod-nft-fullcone=y\n' >> .config
fi
if ! grep -q "CONFIG_PACKAGE_kmod-mediatek_hnat=y" .config; then
  printf '\nCONFIG_PACKAGE_kmod-mediatek_hnat=y\n' >> .config
fi

# ===================== 清理 .config 末尾空行和空格（修复 missing separator） =====================
# Makefile 极其敏感，必须清理结尾的空行和空格
sed -i -e :a -e '/^\n*$/{$d;N;ba' -e '}' .config
sed -i 's/[ \t]*$//' .config

# ===================== 清理 Rust 残留缓存 =====================
rm -rf dl/rustc-* dl/cargo-* 2>/dev/null || true

# ===================== 清除同名 defconfig，避免干扰 =====================
rm -rf defconfig

echo "diy-part2.sh done."
