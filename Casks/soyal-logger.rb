cask "soyal-logger" do
  version "0.3.0"
  sha256 "453dcc77619d64636bf07c1ee274fc03ca3a9d0f9dcc6634b77a23c048f4392b"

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
