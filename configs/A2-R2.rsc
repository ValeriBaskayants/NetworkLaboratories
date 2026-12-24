# jan/02/1970 02:50:39 by RouterOS 6.49.23
# software id = 62S5-DGPD
#
# model = 750G
# serial number = 268D01736E78
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/ip address
add address=10.10.2.1/24 comment=LAN-B interface=ether2 network=10.10.2.0
add address=10.10.12.2/30 comment=LINK-R1-R2 interface=ether5 network=\
    10.10.12.0
/ip route
add distance=1 dst-address=10.10.1.0/24 gateway=10.10.12.1
/system identity
set name=R2
