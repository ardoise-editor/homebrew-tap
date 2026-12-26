cask "ardoise" do
  version "2.27.1"
  # Replaced by the release job together with the version.
  sha256 "d283aee581ea411b74c9ef2b9b7ee5bcad3975edb1eefcc2bc30434d0989162d"

  url "https://github.com/ardoise-editor/ardoise/releases/download/v#{version}/ardoise-v#{version}-macos-aarch64.zip"
  name "Ardoise"
  desc "Fast, stable, cross-platform text editor with syntax highlighting"
  homepage "https://ardoise-editor.github.io/ardoise/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app replaces itself with its own updater.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "Ardoise.app"
  binary "#{appdir}/Ardoise.app/Contents/MacOS/ardoise"

  # The app is not notarized: drop the quarantine flag, or macOS can block it or run
  # it from a read-only copy that its own updater cannot replace.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Ardoise.app"]
  end

  zap trash: [
    "~/Library/Application Support/ardoise",
    "~/Library/Preferences/app.ardoise.Ardoise.plist",
    "~/Library/Saved Application State/app.ardoise.Ardoise.savedState",
  ]
end
