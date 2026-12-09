cask "openmount" do
  version "0.4.1"
  sha256 "3762a7b8fb2bd1af0b88aaeaf34c8b066184da06028b195ced862880bdd541be"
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
