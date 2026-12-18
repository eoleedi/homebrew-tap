class SoyalLogger < Formula
  include Language::Python::Shebang

  desc "Receive SOYAL access controller attendance events and save them as files"
  homepage "https://github.com/eoleedi/soyal-logger"
  url "https://github.com/eoleedi/soyal-logger/releases/download/v0.3.0/soyal-logger-0.3.0.tar.gz"
  sha256 "d648d8ed3fbba4e6b5e9b4477044c08955c087af9f8cde01592d1f660c5f9336"
  license "MIT"

  depends_on :macos
  depends_on "python@3.13"

  def install
    bin.install "soyal_logger.py" => "soyal-logger"
    rewrite_shebang detected_python_shebang, bin/"soyal-logger"
    pkgshare.install "config.example.json"
    doc.install "README.md", "CHANGELOG.md"
  end

  service do
    run [opt_bin/"soyal-logger", "--config", "#{Dir.home}/.config/soyal-logger/config.json"]
    keep_alive true
    throttle_interval 10
    process_type :background
    log_path var/"log/soyal-logger.log"
    error_log_path var/"log/soyal-logger.log"
  end

  def caveats
    <<~EOS
      Choose the folder for the records, then start the service:
        soyal-logger --init --output-dir ~/SoyalData
        brew services start soyal-logger

      On the controller's Network Setting page set
        Message Server IP 1st = this Mac's IP address, Message Port 1st = 8031
      and give this Mac a fixed IP address.

      To change the folder later: soyal-logger --init --output-dir <folder>
      then brew services restart soyal-logger

      Menu bar status icon with alerts when the service stops or can't save:
        brew install --cask eoleedi/tap/soyal-logger
      Check from the terminal: soyal-logger --status
    EOS
  end

  test do
    assert_equal "soyal-logger #{version}\n", shell_output("#{bin}/soyal-logger --version")
    assert_match "Self-tests passed", shell_output("#{bin}/soyal-logger --self-test")
    assert_path_exists pkgshare/"config.example.json"

    config = testpath/"config.json"
    shell_output("#{bin}/soyal-logger --config #{config} --init --output-dir #{testpath}/data --port 18031")
    assert_match "#{testpath}/data", config.read

    assert_match "has not started", shell_output("#{bin}/soyal-logger --config #{config} --status", 1)

    line = "25'01/06 08:59:30 [001.17:27](0)65535:65535     `00012` (M39)Access by FingerPrint"
    assert_match '"user_address": 12', shell_output("#{bin}/soyal-logger --text --decode #{line.shellescape}")
  end
end
