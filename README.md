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

Current release: 0.3.0 (Apple Silicon). The binary is ad-hoc signed while
the Apple Developer Program enrollment is pending; the cask clears the
macOS quarantine attribute after install (Homebrew prints a short
disclosure when it does), so the app launches without Gatekeeper
friction, and the download is sha256-pinned and built by public CI from
fully public source. Releases switch to notarized artifacts automatically
once signing is configured upstream. Building from source is always
available in the main repository.
