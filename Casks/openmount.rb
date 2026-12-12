cask "openmount" do
  version "0.6.0"
  sha256 "9d370b7e28017960b29f4c28879a907019054ca4aa8ab2c30f26b539663aae8c"
  url "https://github.com/sulthonzh/openmount/releases/download/v#{version}/OpenMount-#{version}-macos.zip"
  name "OpenMount"
  desc "Mounts Google Drive, OneDrive, Dropbox, S3 and SFTP as native /Volumes drives via rclone"
  homepage "https://github.com/sulthonzh/openmount"
  depends_on macos: :ventura

  app "OpenMount.app"

  uninstall quit: "org.openmount.app"

  caveats <<~EOS
    The release binary is ad-hoc signed; this project never enrolls in
    the Apple Developer Program. This cask removes the macOS quarantine
    attribute after install (Homebrew prints a short disclosure when it
    does), so the app launches without Gatekeeper friction. The download
    is sha256-pinned and built by public CI from fully public source.
    Anyone wanting a notarized build can fork under MIT and bring their
    own Developer ID.
  EOS

  postflight_steps do
    # Target the installed app (appdir), not the caskroom staging path:
    # postflight runs after the app artifact has moved to /Applications,
    # so the staged copy is no longer the one Gatekeeper checks. The
    # quarantine attribute only appears on browser downloads; brew's own
    # downloads do not carry it, so this step is defensive and must not
    # fail the install when the attribute is absent.
    run "/usr/bin/xattr",
        args: ["-r", "-d", "com.apple.quarantine", "{{appdir}}/OpenMount.app"],
        must_succeed: false
  end
end
