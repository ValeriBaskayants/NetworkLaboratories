# jan/02/1970 05:04:52 by RouterOS 6.48.3
# software id = C5WW-6DW8
#
# model = 750GL
# serial number = 2E1A016D44EB
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/ip address
add address=10.10.3.1/24 comment=to-PC3 interface=ether2 network=10.10.3.0
add address=10.10.13.2/30 comment=to-R1 interface=ether4 network=10.10.13.0
add address=10.10.23.2/30 comment=to-R2 interface=ether5 network=10.10.23.0
/ip route
add comment=primary-via-R1 distance=1 dst-address=10.10.1.0/24 gateway=10.10.13.1
add comment=backup-via-R2 distance=10 dst-address=10.10.1.0/24 gateway=10.10.23.1
/system identity
set name=R3
