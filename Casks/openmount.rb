cask "openmount" do
  version "0.3.2"
  sha256 "aa1dd2d9c1c79cf91c9eeeb0702edb449b1be1643af2c1e1e4362352d401a1d4"
  url "https://github.com/sulthonzh/openmount/releases/download/v#{version}/OpenMount-#{version}-macos.zip"
  name "OpenMount"
  desc "Mounts Google Drive, OneDrive, Dropbox, S3 and SFTP as native /Volumes drives via rclone"
  homepage "https://github.com/sulthonzh/openmount"
  depends_on macos: :ventura
  depends_on arch: :arm64
  app "OpenMount.app"

  caveats <<~EOS
    The release binary is ad-hoc signed (Apple Developer Program enrollment
    pending). This cask removes the macOS quarantine attribute after
    install so the app launches without Gatekeeper friction: the download
    is sha256-pinned and built by public CI from fully public source.
  EOS

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-d", "com.apple.quarantine", "/Applications/OpenMount.app"],
        must_succeed: false
  end
end
