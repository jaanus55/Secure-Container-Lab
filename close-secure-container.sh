#!/bin/bash

sudo umount /mnt/securedata
sudo cryptsetup close securedata

echo "Krüpteeritud konteiner on suletud."

