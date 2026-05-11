# Krüpteeritud konteiner VM-is

## Mida tehti

VM-i sisse loodi krüpteeritud LUKS konteinerifail. Konteiner avatakse käsuga `cryptsetup`, mountitakse kausta `/mnt/securedata` ning selle sisse luuakse eraldi kaustad andmebaasi ja logide jaoks.

Skeem:

- host
  - encrypted container
    - db
    - log

## Miks tehti

Töö eesmärk oli hoida andmebaasi ja logifaile krüpteeritult. Kui konteiner on suletud, ei saa selle sees olevaid faile ilma paroolita lugeda.

## Kasutatud käsud

```bash
sudo apt update
sudo apt install cryptsetup -y

sudo mkdir -p /srv/secure
sudo fallocate -l 4G /srv/secure/secure-container.img

sudo cryptsetup luksFormat /srv/secure/secure-container.img
sudo cryptsetup open /srv/secure/secure-container.img securedata

sudo mkfs.ext4 /dev/mapper/securedata
sudo mkdir -p /mnt/securedata
sudo mount /dev/mapper/securedata /mnt/securedata

sudo mkdir -p /mnt/securedata/db
sudo mkdir -p /mnt/securedata/log

echo "test database file" | sudo tee /mnt/securedata/db/test-db.txt
echo "test log file" | sudo tee /mnt/securedata/log/test-log.txt

