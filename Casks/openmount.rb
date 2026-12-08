cask "openmount" do
  version "0.3.1"
  sha256 "4a4bd96cbe3f3d70cf1d9b7e4b6d17f0099147f646840342eaf0aeb930ae867a"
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
