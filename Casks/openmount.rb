cask "openmount" do
  version "0.8.0"
  sha256 "6c25ee6fb948ec835e0ab3ad760f69fadd5e3feb24831721355f69fa156dc65c"

  url "https://github.com/sulthonzh/openmount/releases/download/v#{version}/OpenMount-#{version}-macos.zip"
  name "OpenMount"
  desc "Mounts Google Drive, OneDrive, Dropbox, S3, SFTP as native drives via rclone"
  homepage "https://github.com/sulthonzh/openmount"

  depends_on macos: :ventura

  app "OpenMount.app"

  postflight_steps do
    # Target the installed app (appdir), not the caskroom staging path:
    # postflight runs after the app artifact has moved to /Applications,
    # so the staged copy is no longer the one Gatekeeper checks. The
    # quarantine attribute only appears on browser downloads; brew's own
    # downloads do not carry it, so this step is defensive and must not
    # fail the install when the attribute is absent.
    run "/usr/bin/xattr",
        args:         ["-r", "-d", "com.apple.quarantine", "{{appdir}}/OpenMount.app"],
        must_succeed: false
  end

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
end
