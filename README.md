![eoleedi/tap banner](assets/homebrew-tap-banner.png)

# eoleedi/homebrew-tap

[![homebrew tap eoleedi](https://img.shields.io/badge/brew%20tap-eoleedi%2Ftap-orange?logo=homebrew&color=FBB040)](https://github.com/eoleedi/homebrew-tap)

[@eoleedi](https://github.com/eoleedi)'s custom formulae and casks for the [Homebrew package manager](https://brew.sh).

## What is this?

This is a [Homebrew tap](https://docs.brew.sh/Taps) containing tools that are not available in the main Homebrew repositories or are packaged here for convenience.

## How to enable this tap?

Just type:

```bash
brew tap eoleedi/tap
brew trust eoleedi/tap
```

This will allow you to install formulae and casks from this tap.

You can also install a package directly with:

```bash
brew install eoleedi/tap/<formula>
brew install --cask eoleedi/tap/<cask>
```

## Available formulae

<details>
  <summary>Formulae list</summary>
  <ul>
    <li><a href="#cowl-cli">cowl (CLI)</a></li>
    <li><a href="#mac-upkeep">mac-upkeep</a></li>
    <li><a href="#qrrs">qrrs</a></li>
    <li><a href="#soyal-logger">soyal-logger (CLI)</a></li>
    <li><a href="#timetree-exporter">timetree-exporter</a></li>
    <li><a href="#wifi-loc-control">wifi-loc-control</a></li>
  </ul>
</details>

### `cowl` (CLI)

<a id="cowl-cli"></a>

[![Source](https://img.shields.io/badge/eoleedi-cowl-grey?logo=github&color=181717)](https://github.com/eoleedi/cowl) [![Formula](https://img.shields.io/badge/Formula-cowl-grey?logo=ruby&color=FBB040&logoColor=CC342D)](Formula/cowl.rb)

Hide unwanted HDMI and DisplayPort monitor audio outputs on Apple Silicon Macs
running macOS Ventura or later. Experimental; uses private macOS APIs.
Current release: [0.1.0](https://github.com/eoleedi/cowl/releases/tag/v0.1.0).

```bash
brew install --formula eoleedi/tap/cowl
cowl --setup
cowl --check
brew services start cowl
```

Use the app or the service, not both. Stop the service with `brew services stop cowl`.
When upgrading from the old name, stop `hide-monitor-audio` first.

### `mac-upkeep`

[![Source](https://img.shields.io/badge/eoleedi-mac--upkeep-grey?logo=github&color=181717)](https://github.com/eoleedi/mac-upkeep) [![Formula](https://img.shields.io/badge/Formula-mac--upkeep-grey?logo=ruby&color=FBB040&logoColor=CC342D)](Formula/mac-upkeep.rb)

Terminal interface for running macOS maintenance tasks concurrently. Requires macOS and builds from source with Go.

```bash
brew install eoleedi/tap/mac-upkeep
mac-upkeep --version
```

Create a configuration without overwriting an existing one:

```bash
mkdir -p ~/.config/mac-upkeep
cp -n "$(brew --prefix mac-upkeep)/share/mac-upkeep/config.example.toml" ~/.config/mac-upkeep/config.toml
```

Review the configuration and disable unwanted tasks before running `mac-upkeep`: enabled tasks start immediately. Install each task's package manager separately. Existing `~/.config/mac-upkeep/config.toml` files work unchanged.

### `qrrs`

[![Source](https://img.shields.io/badge/cureforpain-qrrs-grey?logo=github&color=181717)](https://github.com/cureforpain/qrrs) [![Formula](https://img.shields.io/badge/Formula-qrrs-grey?logo=ruby&color=FBB040&logoColor=CC342D)](Formula/qrrs.rb)

CLI QR code generator and reader.

```bash
brew install eoleedi/tap/qrrs
```

### `soyal-logger` (CLI)

<a id="soyal-logger"></a>

[![Source](https://img.shields.io/badge/eoleedi-soyal--logger-grey?logo=github&color=181717)](https://github.com/eoleedi/soyal-logger) [![Formula](https://img.shields.io/badge/Formula-soyal--logger-grey?logo=ruby&color=FBB040&logoColor=CC342D)](Formula/soyal-logger.rb)

Receive SOYAL access controller attendance (打卡) events and save them as daily CSV files in a folder you choose.

```bash
brew install eoleedi/tap/soyal-logger
soyal-logger --init --output-dir ~/SoyalData
brew services start soyal-logger
```

On the controller's Network Setting page, set Message Server IP 1st to this Mac's IP address and Message Port 1st to `8031`.
For a menu bar status icon with alerts, install the [`soyal-logger` app](#soyal-logger-app).
It runs while you are logged in; `soyal-logger --start-at-boot` runs it from boot instead, also when no one is logged in.

### `timetree-exporter`

[![Source](https://img.shields.io/badge/eoleedi-TimeTree--Exporter-grey?logo=github&color=181717)](https://github.com/eoleedi/TimeTree-Exporter) [![Formula](https://img.shields.io/badge/Formula-timetree--exporter-grey?logo=ruby&color=FBB040&logoColor=CC342D)](Formula/timetree-exporter.rb)

Tool for exporting TimeTree Calendar and converting to iCal format (`.ics`).

```bash
brew install eoleedi/tap/timetree-exporter
```

### `wifi-loc-control`

[![Source](https://img.shields.io/badge/vborodulin-wifi--loc--control-grey?logo=github&color=181717)](https://github.com/vborodulin/wifi-loc-control) [![Formula](https://img.shields.io/badge/Formula-wifi--loc--control-grey?logo=ruby&color=FBB040&logoColor=CC342D)](Formula/wifi-loc-control.rb)

Change macOS network location based on the Wi-Fi network name (SSID).

```bash
brew install eoleedi/tap/wifi-loc-control
```

To start `wifi-loc-control` now and restart at login:

```bash
brew services start wifi-loc-control
```

## Available casks

<details>
  <summary>Casks list</summary>
  <ul>
    <li><a href="#cowl-app">cowl (app)</a></li>
    <li><a href="#flow-translate">flow-translate</a></li>
    <li><a href="#soyal-logger-app">soyal-logger (app)</a></li>
  </ul>
</details>

### `cowl` (app)

<a id="cowl-app"></a>

[![Source](https://img.shields.io/badge/eoleedi-cowl-grey?logo=github&color=181717)](https://github.com/eoleedi/cowl) [![Cask](https://img.shields.io/badge/Cask-cowl-grey?logo=ruby&color=FBB040&logoColor=CC342D)](Casks/cowl.rb)

Native menu-bar app for hiding unwanted monitor audio outputs. Select monitors,
pause/resume, and optionally launch at login. Apple Silicon, macOS Ventura or later.
This experimental release is ad-hoc signed, not notarized. The cask automatically
removes its quarantine attribute; Developer ID verification is unavailable.

```bash
brew install --cask eoleedi/tap/cowl
open -a Cowl
```

Do not enable the CLI service at the same time. Disable Launch at Login and quit
Cowl before uninstalling. Preferences and EDID backups are preserved.

### `flow-translate`

[![Source](https://img.shields.io/badge/huang422-EdgeAI--Flow--Translate-grey?logo=github&color=181717)](https://github.com/huang422/EdgeAI-Flow-Translate) [![Cask](https://img.shields.io/badge/Cask-flow--translate-grey?logo=ruby&color=FBB040&logoColor=CC342D)](Casks/flow-translate.rb)

Local real-time bilingual captions, transcripts, and meeting summaries.

```bash
brew install --cask eoleedi/tap/flow-translate
```

### `soyal-logger` (app)

<a id="soyal-logger-app"></a>

[![Source](https://img.shields.io/badge/eoleedi-soyal--logger-grey?logo=github&color=181717)](https://github.com/eoleedi/soyal-logger) [![Cask](https://img.shields.io/badge/Cask-soyal--logger-grey?logo=ruby&color=FBB040&logoColor=CC342D)](Casks/soyal-logger.rb)

Menu bar app for the soyal-logger service: shows whether punches are being recorded and
notifies you when the service stops, fails to start or can't save. Installs the service
too if it is missing. macOS Ventura or later. Ad-hoc signed, not notarized; the cask
removes its quarantine attribute.

```bash
brew install --cask eoleedi/tap/soyal-logger
open -a "Soyal Logger"
```

It opens at every login after the first launch (turn off with **Open at Login** in its menu).

## Credits

README Design Inspiration from [cdalvaro/homebrew-tap](https://github.com/cdalvaro/homebrew-tap)
