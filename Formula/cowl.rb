class Cowl < Formula
  desc "Hide unwanted HDMI and DisplayPort monitor audio outputs on macOS"
  homepage "https://github.com/eoleedi/cowl"
  url "https://github.com/eoleedi/cowl/releases/download/v0.1.0/cowl-0.1.0.tar.gz"
  sha256 "d9016599d267dcbf09932006a89c7e8e803807e5bbd93a2e84a6ca680fcce04b"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    system "xcrun", "swiftc", "-target", "arm64-apple-macosx13.0", "-O",
           "-framework", "Foundation", "-framework", "IOKit",
           "-framework", "CoreGraphics", "cowl.swift", "-o", "cowl"
    bin.install "cowl"
    system "/usr/bin/codesign", "--force", "--sign", "-", bin/"cowl"
    pkgshare.install "config.example.json"
    doc.install "README.md", "CHANGELOG.md"
  end

  service do
    run [opt_bin/"cowl", "--watch", "--config", "#{Dir.home}/.config/cowl/config.json"]
    keep_alive true
    throttle_interval 10
    log_path var/"log/cowl.log"
    error_log_path var/"log/cowl.error.log"
  end

  def caveats
    <<~EOS
      Choose your monitors before starting the service:
        cowl --setup
        cowl --check
        brew services start cowl

      Run as your user, not sudo. Use the app OR the service, not both.
      Stop any old watcher first: brew services stop hide-monitor-audio

      Experimental: uses private macOS APIs and may briefly flicker displays.
      Audio-output removal is not guaranteed. Some docks/adapters are unsupported.
      Stop with brew services stop cowl to request restoration; if needed,
      disconnect and reconnect the monitor. Do not use other EDID override tools.
    EOS
  end

  test do
    assert_equal "cowl #{version}\n", shell_output("#{bin}/cowl --version")
    assert_match "Self-tests passed", shell_output("#{bin}/cowl --self-test")
    assert_path_exists pkgshare/"config.example.json"
    config = testpath/"config.json"
    config.write('{"scan_interval_seconds":3,"displays":[]}')
    assert_match "Configuration is valid", shell_output("#{bin}/cowl --validate --config #{config}")
  end
end
