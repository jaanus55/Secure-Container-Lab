#!/bin/bash

sudo cryptsetup open /srv/secure/secure-container.img securedata
sudo mkdir -p /mnt/securedata
sudo mount /dev/mapper/securedata /mnt/securedata

echo "Krüpteeritud konteiner on avatud ja mountitud: /mnt/securedata"


