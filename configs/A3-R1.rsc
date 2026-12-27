[admin@R1] > export 
# dec/25/2026 22:49:12 by RouterOS 6.49.23
# software id = 6F1Z-UILZ
#
# model = 750GL
# serial number = 2E1A016D44D6
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/ip address
add address=10.10.1.1/24 comment=PC-1 interface=ether2 network=10.10.1.0
add address=10.10.12.1/30 comment=to-R2 interface=ether5 network=10.10.12.0
add address=10.10.13.1/30 comment=to-R3 interface=ether4 network=10.10.13.0
/ip route
add comment=primary-via-R3 distance=1 dst-address=10.10.3.0/24 gateway=10.10.13.2
add comment=backup-via-R2 distance=10 dst-address=10.10.3.0/24 gateway=10.10.12.2
/ip service
set telnet disabled=yes
set ftp disabled=yes
set www disabled=yes
set ssh address=10.10.0.0/16
set api disabled=yes
set winbox address=10.10.0.0/16
set api-ssl disabled=yes
/system clock
set time-zone-autodetect=no time-zone-name=Asia/Yerevan
/system identity
set name=R1
[admin@R1] > 



/


