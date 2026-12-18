cask "soyal-logger" do
  version "0.3.1"
  sha256 "1aa91d4a766b12f32c1bc3c84adde26d4546d081739872377ad24600a73bc108"

  url "https://github.com/eoleedi/soyal-logger/releases/download/v#{version}/SoyalLogger-#{version}.zip"
  name "Soyal Logger"
  desc "Menu bar status and alerts for the soyal-logger attendance service"
  homepage "https://github.com/eoleedi/soyal-logger"

  depends_on formula: "eoleedi/tap/soyal-logger"
  depends_on macos: :ventura

  app "SoyalLogger.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/SoyalLogger.app"]
  end

  uninstall quit: "io.github.eoleedi.soyallogger"

  zap trash: [
    "~/Library/Logs/soyal-logger-menubar.log",
    "~/Library/Preferences/io.github.eoleedi.soyallogger.plist",
  ]

  caveats <<~EOS
    Open Soyal Logger once; it then opens at every login (see its menu).
    Allow notifications when macOS asks.

    This app is ad-hoc signed and not notarized. This cask removes its
    quarantine attribute automatically.
  EOS
end
