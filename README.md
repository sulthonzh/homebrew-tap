# sulthonzh/homebrew-tap

Homebrew tap for [OpenMount](https://github.com/sulthonzh/openmount) - the
open-source macOS menu bar app that mounts Google Drive, OneDrive, Dropbox,
S3 and SFTP as native `/Volumes` drives via rclone (kext-less, streaming,
no full-disk sync).

## Install

The first cask ships with the first notarized release. Until then, build
from source:

```bash
xcode-select --install
make install
```

Once the tap goes live:

```bash
brew tap sulthonzh/tap
brew trust sulthonzh/tap
brew install --cask sulthonzh/tap/openmount
```

(The `brew trust` step is required by Homebrew 7's tap-trust model; older
Homebrew versions skip it.)

Apple Silicon only for the first release; a universal build is planned.
