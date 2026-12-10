cask "openmount" do
  version "0.4.2"
  sha256 "735e0d27984dbe9015b5af903421ced712f4127bc7ca49ea352bacedd92c09d8"
  url "https://github.com/sulthonzh/openmount/releases/download/v#{version}/OpenMount-#{version}-macos.zip"
  name "OpenMount"
  desc "Mounts Google Drive, OneDrive, Dropbox, S3 and SFTP as native /Volumes drives via rclone"
  homepage "https://github.com/sulthonzh/openmount"
  depends_on macos: :ventura
  depends_on arch: :arm64
  app "OpenMount.app"

  caveats <<~EOS
    The release binary is ad-hoc signed (this project never enrolls in
    the Apple Developer Program; ad-hoc is permanent). This cask removes the macOS quarantine attribute after
    install so the app launches without Gatekeeper friction: the download
    is sha256-pinned and built by public CI from fully public source.
  EOS

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-d", "com.apple.quarantine", "/Applications/OpenMount.app"],
        must_succeed: false
  end
end
