## Overview

Collection of small bash scripts - some more useful than others.
These were migrated from my old repository and some of them haven't been reviewed in years.

## Contents

In this repository you will find:
- pass-migrate.sh - cli tool to move your password store to a new gnupg key
- load-passwords.sh - tiny script to unlock luks encrypted drive and load password store
- itunes-rename-by-metadata.sh - tool scanning your itunes songs and giving them sane filenames based on available metadata

## Detailed description

#### pass-migrate.sh
A simple bash script to assist with migrating your password store betweeen systems with different gpg keys that use the 'pass' password managed.

Can be used to export all of the passwords into a plaintext file from your password store.

Alternatively has the ability to take a path of the plaintext exported file and import it into an existing password store.

_Bugs/TBD:_
- The file you import should be in the same format as the one that this tool exports as.
- Your actual passwords contain a whitespace ' '.
- Your password names have a '.' symbol in their names, ex:
	The below will fail
	/.pass/pass/pass
	/pass/.pass/pass
	/pass/pass/.pass
	The below will succeed
	/pass/pass/pass

_AUTHOR:_ [tsvetkov96](https://github.com/nineteenninetysix) || June 2022

#### load-passwords.sh

Hardcoded UUID of your encrypted partition in the script - this is used to locate the device, prompts the user for their LUKS password and loads their password store.

_Bugs/TBD:_
1. Add functionality for unlocking with a key rather than passphrase so this can be added in autonomous pipelines

_AUTHOR:_ [tsvetkov96](https://github.com/nineteenninetysix) || November 2020

#### itunes-rename-by-metadata

If you ever tried to copy songs from your iPhone directly onto your filesystem (not using iTunes) then you know you will find all your songs renamed in a very weird "Apple" way.. This is regardless of what the filenames were when you were intially copying these onto your iphone as it will later on overwrite their file names.

This however is only for the actual file name. Meaning if your media had it's track title, performer or album in the metadata then this will still be there.

Using the help of the mediainfo utility you can pull metadata information from various media formats. Based on what is availbale in the metadata you can then rename your iphone songs with something that is actually human readable. This script attempts to automate this process.

Limitations:
1. This script works around the mediainfo package. It is a simple utility to get metadata info from various media types
2. This script relies on metadata in your media in order to rename your files. Depending on how you acquired your media in the first place, some metadata may be missing hence resulting in incomplete output!!
3. To mount your iphone on a Linux device, you will need libimodiledevice libraries + the ifuse package --> Ref: https://wiki.archlinux.org/title/IOS

_Bugs/TBD:_

_AUTHOR:_ [tsvetkov96](https://github.com/nineteenninetysix) || August 2021
