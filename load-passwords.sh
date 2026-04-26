#!/bin/bash

uuid=<your_uuid>
# To locate the name of your encrypted drive run `lsblk -fs` and look for crypto_LUKS and what it points to
# If it points to /dev/sdb2 you can get the UUID with: `blkid /dev/sdb2`

mountpath=<your_target_mount>
# Note the mountpath should be the parent directory of the $PASSWORD_STORE_DIR envar
# So if $PASSWORD_STORE_DIR is set to: /home/mounts/.pass , then mountpath should be set to /home/mounts/

if ls /dev/disk/by-uuid/$uuid >/dev/null
then
	if dir $mountpath >/dev/null
	then
		sudo cryptsetup open /dev/disk/by-uuid/$uuid passwords
		sleep 2
		sudo mount -o nosuid,nodev,noexec /dev/mapper/passwords $mountpath
		exit 0
	else
		echo "$mountpath is not a directory"
		exit 1
	fi
else
	echo "/dev/disk/by-uuid/$uuid does not exit"
	exit 1
fi
