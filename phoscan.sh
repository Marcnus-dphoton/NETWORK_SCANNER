#!/bin/bash

NETWORK="172.16.1"
TIMEOUT=1

echo "scanning: $NETWORK.0/24"
echo ""

for host in {1..254}; do
IP="$NETWORK.$host"
echo -n  "Checking $IP..."
 
if ping -c 1 -W $TIMEOUT $IP > /dev/null 2>&1; then 
echo "UP"

else echo "DOWN"
 fi 

done
echo ""
echo "Scan Complete!!!"
