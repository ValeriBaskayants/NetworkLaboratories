# jan/02/1970 03:50:32 by RouterOS 6.49.23
# software id = 62S5-DGPD
#
# model = 750G
# serial number = 268D01736E78
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/ip address
add address=10.10.23.1/30 comment=to-R3 interface=ether5 network=10.10.23.0
add address=10.10.12.2/30 comment=to-R1 interface=ether4 network=10.10.12.0
/ip route
add comment=to-LAN1-via-R1 distance=1 dst-address=10.10.1.0/24 gateway=10.10.12.1
add comment=to-LAN3-via-R3 distance=1 dst-address=10.10.3.0/24 gateway=10.10.23.2
/system identity
set name=R2
