from scapy.all import *
ip=IP(dst='127.0.0.1')
message="Dear Steel Cat! This is no attack, it's my humster Pinkie you should track"
PUSH=TCP(dport=12345, flags='PA')
send(ip/PUSH/message)
