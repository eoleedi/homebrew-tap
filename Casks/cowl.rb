cask "cowl" do
  version "0.1.0"
  sha256 "0a6be146d2cb8b0f72f5f35ff796e01138ff5a2505599175fd398b12c7c141c7"

  url "https://github.com/eoleedi/cowl/releases/download/v#{version}/Cowl-#{version}.zip"
  name "Cowl"
  desc "Hide unwanted HDMI and DisplayPort monitor audio outputs"
  homepage "https://github.com/eoleedi/cowl"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Cowl.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Cowl.app"]
  end

  uninstall quit: "com.eoleedi.cowl"

  caveats <<~EOS
    Open Cowl, select your monitors, then choose Start Hiding Audio.
    Use the app OR the Homebrew service, not both. Before switching to the app:
      brew services stop cowl
    For an old installation: brew services stop hide-monitor-audio

    Experimental: uses private macOS APIs and may briefly flicker displays.
    Audio-output removal is not guaranteed. Disable Launch at Login and quit
    the app before uninstalling. Preferences and EDID backups are preserved.

    This experimental app is ad-hoc signed and not notarized. This cask removes
    its quarantine attribute automatically; Developer ID verification is unavailable.
  EOS
end
