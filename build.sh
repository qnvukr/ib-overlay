#!/bin/sh

# ============ EC6108V9 (Hi3798MV100 / HiWiFi HC56A5) 专用构建 ============
# 架构: sunxi/cortexa7 (ARMv7, arm_cortex-a7_neon-vfpv4)
# 先执行 prepare-packages.sh 此脚本用于拷贝所有自定义ipk到packages目录
sh prepare-packages.sh
# 以下是仓库内的包名 你可以在openwrt官网仓库查询插件名称
# 你的盒子架构对应的源:
# https://mirrors.aliyun.com/openwrt/releases/24.10.2/targets/sunxi/cortexa7/packages
# https://mirrors.aliyun.com/openwrt/releases/24.10.2/packages/arm_cortex-a7_neon-vfpv4/luci/

# === 基础包 ===
BASE_PACKAGES=""
BASE_PACKAGES="$BASE_PACKAGES curl"
BASE_PACKAGES="$BASE_PACKAGES -dnsmasq"
# 此处为什么勾选完整版dnsmasq-full 因为openclash需要该依赖 由于dnsmasq和dnsmasq-full 在安装上互斥 因此只能保留一个 减号代表去除
BASE_PACKAGES="$BASE_PACKAGES dnsmasq-full"
BASE_PACKAGES="$BASE_PACKAGES luci"
BASE_PACKAGES="$BASE_PACKAGES bash"
BASE_PACKAGES="$BASE_PACKAGES luci-i18n-ttyd-zh-cn"
BASE_PACKAGES="$BASE_PACKAGES openssh-sftp-server"
BASE_PACKAGES="$BASE_PACKAGES openssh-client"
BASE_PACKAGES="$BASE_PACKAGES openssh-keygen"
BASE_PACKAGES="$BASE_PACKAGES luci-i18n-package-manager-zh-cn"
BASE_PACKAGES="$BASE_PACKAGES luci-compat"
BASE_PACKAGES="$BASE_PACKAGES luci-i18n-firewall-zh-cn"
BASE_PACKAGES="$BASE_PACKAGES luci-i18n-base-zh-cn"
# 如果勾选了docker 务必保证软件包大小ROOTFS_PARTSIZE至少大于512 目前1024
BASE_PACKAGES="$BASE_PACKAGES luci-i18n-dockerman-zh-cn"
# 文件管理器
BASE_PACKAGES="$BASE_PACKAGES luci-i18n-filemanager-zh-cn"
# openlist用来平替alist 目前阿里云镜像仓库也有了
#BASE_PACKAGES="$BASE_PACKAGES luci-i18n-openlist-zh-cn"

#打印机相关
BASE_PACKAGES="$BASE_PACKAGES luci-i18n-p910nd-zh-cn"
#BASE_PACKAGES="$BASE_PACKAGES luci-i18n-openvpn-zh-cn"

# === WiFi 驱动 (MT7915 双频 + USB WiFi) ===
BASE_PACKAGES="$BASE_PACKAGES kmod-mt76"
BASE_PACKAGES="$BASE_PACKAGES kmod-mt76-connac"
BASE_PACKAGES="$BASE_PACKAGES kmod-mt7915e"
BASE_PACKAGES="$BASE_PACKAGES kmod-mt7921e"
BASE_PACKAGES="$BASE_PACKAGES kmod-mt7921u"
BASE_PACKAGES="$BASE_PACKAGES kmod-rtl8812au"
BASE_PACKAGES="$BASE_PACKAGES kmod-rtl8821cu"
BASE_PACKAGES="$BASE_PACKAGES kmod-rtl8822bu"
BASE_PACKAGES="$BASE_PACKAGES kmod-rtl8822ce"
BASE_PACKAGES="$BASE_PACKAGES kmod-rtl8852ae"
BASE_PACKAGES="$BASE_PACKAGES kmod-brcmfmac"
BASE_PACKAGES="$BASE_PACKAGES hostapd"
BASE_PACKAGES="$BASE_PACKAGES iw"
BASE_PACKAGES="$BASE_PACKAGES iwinfo"
BASE_PACKAGES="$BASE_PACKAGES wireless-regdb"
BASE_PACKAGES="$BASE_PACKAGES luci-app-wireless"
BASE_PACKAGES="$BASE_PACKAGES luci-i18n-wireless-zh-cn"
# === WiFi 驱动结束 ===

# === USB 网络驱动 (千兆 USB 网卡 rtl8153 / ax88179) ===
BASE_PACKAGES="$BASE_PACKAGES kmod-usb-net-rtl8152"
BASE_PACKAGES="$BASE_PACKAGES kmod-usb-net-ax88179_172a"
BASE_PACKAGES="$BASE_PACKAGES kmod-usb-core"
BASE_PACKAGES="$BASE_PACKAGES kmod-usb-ehci"
BASE_PACKAGES="$BASE_PACKAGES kmod-usb-ohci"
# === USB 网络驱动结束 ===



# 下面是自定义的包 你可以用#注释掉不需要的包 也可以添加更多的包 
# ⚠️ 注意: extra-packages 下的 .run 文件必须是 arm_cortex-a7 架构的
#    原项目的 .run 都是 x86_64，你的 ARM 盒子用不了，需要找对应架构版本
#    或者去掉 CUSTOM_PACKAGES 里的引用，只用官方仓库的包
CUSTOM_PACKAGES=""
# 第三方插件 文件传输 (需要对应架构的 ipk)
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-lib-fs"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-lua-runtime"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-filetransfer"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-i18n-filetransfer-zh-cn"
# 第三方插件 argon主题 (需要对应架构的 ipk)
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-theme-argon"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-i18n-argon-config-zh-cn"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-argon-config"

# 第三方插件 istore 应用商店 (需 ARM 版)
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-store"
# 第三方插件 首页和网络向导
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-quickstart"
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-i18n-quickstart-zh-cn"

# 第三方插件 luci-app-adguardhome 去广告 (需 ARM 版二进制)
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-adguardhome"
# 第三方插件 openclash (需 ARM 版内核)
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-openclash"
# 第三方插件 luci-app-passwall
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-passwall"
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-i18n-passwall-zh-cn"
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES geoview"
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES xray-core"
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES sing-box"
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES hysteria"
# 第三方插件 luci-app-ssr-plus
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-ssr-plus"
# 第三方插件 luci-app-homeproxy
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-i18n-homeproxy-zh-cn"
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-homeproxy"
# 第三方插件 luci-app-nikki
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-i18n-nikki-zh-cn"

# ✅ 校验 CUSTOM_PACKAGES 中的包是否都存在于 packages_names.txt
package_file="packages_names.txt"
for pkg in $CUSTOM_PACKAGES; do
  if ! grep -qx "$pkg" "$package_file"; then
    echo "❌ 错误：包 $pkg 不存在于 $package_file 中 请检查自定义包名是否正确!"
    exit 1
  fi
done

# 拼接
PACKAGES="$BASE_PACKAGES $CUSTOM_PACKAGES"

# 若构建openclash 则添加内核
if echo "$PACKAGES" | grep -q "luci-app-openclash"; then
    echo "✅ [构建逻辑] 已选择 luci-app-openclash，添加 openclash core"
    mkdir -p files/etc/openclash/core
    if [ -f extra-packages/temp-unpack/clash_meta ]; then
        cp extra-packages/temp-unpack/clash_meta files/etc/openclash/core/clash_meta
    else
        echo "⚠️ [警告] 缺少 clash_meta 内核,跳过复制,你应该确保extra-packages目录下有相关run文件"
    fi
else
    echo "⚪️ [构建逻辑] 未选择 luci-app-openclash"
    [ -d files/etc/openclash ] && rm -rf files/etc/openclash
fi


# 若构建luci-app-adguardhome 则添加内核
if echo "$PACKAGES" | grep -q "luci-app-adguardhome"; then
    echo "✅ [构建逻辑] 已选择 luci-app-adguardhome，添加 AdGuardHome core"
    if [ -f extra-packages/temp-unpack/AdGuardHome/AdGuardHome ]; then
        cp extra-packages/temp-unpack/AdGuardHome/AdGuardHome files/usr/bin/AdGuardHome
    else
        echo "⚠️ [警告] 缺少 AdGuardHome内核,跳过复制,你应该确保extra-packages目录下有相关run文件"
    fi
else
    echo "⚪️ [构建逻辑] 未选择 luci-app-adguardhome"
    [ -f files/usr/bin/AdGuardHome ] && rm -f files/usr/bin/AdGuardHome
fi


# 开始构建 软件包大小1024代表1GB 
# 可选参数FILES=files 代表files目录中若有文件 则覆盖openwrt的根目录 原样注入  
# 例如files/etc对应覆盖openwrt系统/etc目录中的文件 
# 例如files/mnt对应覆盖openwrt系统/mnt目录中的文件 
OUTPUT_DIR=$(pwd)/output
mkdir -p $OUTPUT_DIR
make image PROFILE=generic PACKAGES="$PACKAGES"  FILES=files ROOTFS_PARTSIZE=1024 BIN_DIR=$OUTPUT_DIR
ls -lah $OUTPUT_DIR
