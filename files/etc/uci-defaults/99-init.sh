#!/bin/sh
# EC6108V9 (Hi3798MV100) 旁路由初始化
# eth0 = LAN (br-lan), IP 10.10.10.4/24, 网关 10.10.10.1

# 设置 LAN IP
uci set network.lan.ipaddr='10.10.10.4'
uci set network.lan.netmask='255.255.255.0'
uci set network.lan.gateway='10.10.10.1'
uci set network.lan.dns='10.10.10.1'

# 默认路由走主路由
uci add network route
uci set network.route.@route[-1].gateway='10.10.10.1'
uci set network.route.@route[-1].interface='lan'

# 防火墙: 旁路由模式 LAN 全放行
uci set firewall.lan.input='ACCEPT'
uci set firewall.lan.output='ACCEPT'
uci set firewall.lan.forward='ACCEPT'

# WiFi: 启用 2.4G AP
uci set wireless.default_radio0.ssid='hi3798mv100'
uci set wireless.default_radio0.encryption='aes128'
uci set wireless.default_radio0.key='Hi3798mv100'
uci set wireless.default_radio0.mode='ap'

uci commit network
uci commit firewall
uci commit wireless

exit 0
