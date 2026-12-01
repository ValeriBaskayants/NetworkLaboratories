# dec/01/2026 01:49:39 by RouterOS 6.49.23
# software id = 6F1Z-UILZ
#
# model = 750GL
# serial number = 2E1A016D44D6
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/ip address
add address=10.10.1.1/24 comment=LAN-A interface=ether1 network=10.10.1.0
/system clock
set time-zone-autodetect=no time-zone-name=Asia/Yerevan
/system identity
set name=R1
