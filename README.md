# sulthonzh/homebrew-tap

Homebrew tap for [OpenMount](https://github.com/sulthonzh/openmount) - the
open-source macOS menu bar app that mounts Google Drive, OneDrive, Dropbox,
S3 and SFTP as native `/Volumes` drives via rclone (kext-less, streaming,
no full-disk sync).

## Install

```bash
brew tap sulthonzh/tap
brew trust sulthonzh/tap
brew install --cask sulthonzh/tap/openmount
```

(The `brew trust` step is required by Homebrew 7's tap-trust model; older
Homebrew versions skip it.)

Current release: 0.8.0 (universal binary, Apple Silicon + Intel). The startup orphan sweep now retires stray rclone processes from dead sessions at every launch.
The binary is ad-hoc signed;
the project deliberately never enrolls in the Apple Developer Program,
and the cask clears the macOS quarantine attribute after install
(Homebrew prints a short disclosure when it does), so the app launches
without Gatekeeper friction. The download is sha256-pinned and built
by public CI from fully public source. Anyone who wants a notarized
build can fork under MIT and bring their own Developer ID. The
universal binary runs on both Apple Silicon and Intel Macs. Building
from source is always available in the main repository.
