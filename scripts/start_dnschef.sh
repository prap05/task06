#!/bin/bash
# Start DNSChef to fake DNS responses for example.com
# Edit INTERFACE and FAKEIP as necessary.
INTERFACE="192.168.56.10"
FAKEIP="192.168.56.10"
DOMAINS="example.com"
echo "Starting DNSChef on interface $INTERFACE mapping $DOMAINS -> $FAKEIP"
sudo dnschef --interface "$INTERFACE" --fakeip "$FAKEIP" --fakedomains "$DOMAINS"
