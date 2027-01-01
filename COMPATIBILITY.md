# AirPlay Compatibility Matrix

[Back to Awesome AirPlay](README.md) · [Contribution rules](CONTRIBUTING.md)

This companion catalog covers **every resource listed in the README**. Capabilities below are based on linked upstream descriptions and are **not independently tested interoperability guarantees**. Editorial review: November 2026.

## How to read the matrix

- **✓** — capability documented or advertised upstream, not necessarily tested by this catalog.
- **◐** — partial, experimental, or limited functionality; see Notes.
- **?** — not documented or not verified; **not equivalent to unsupported**.
- **—** — not offered in the documented role or not applicable; not an exhaustive negative test.
- **Audio** is media-stream audio; **Mirroring** is real-time screen sharing; **Video** is standalone/HLS media playback, not mirroring. **Multiroom** requires coordinated playback across devices, not merely several independent streams.
- **AirPlay 2** can mean audio, mirroring, pairing, or remote control. RAOP audio and AirPlay 2 pairing alone do *not* establish AirPlay 2 synchronized audio. Compatibility varies with OS, hardware, receiver, firmware and build options.

## Streaming software, hardware and implementations

### Audio receivers

| Project | Platform | Protocol / mode | Audio | Mirroring | Video | Multiroom | Notes |
| --- | --- | --- | :---: | :---: | :---: | :---: | --- |
| [Shairport Sync](https://github.com/mikebrady/shairport-sync) | Linux / FreeBSD / macOS / OpenBSD | AirPlay 1 or 2 (build-dependent) | ✓ | — | — | ✓ | Audio receiver; AirPlay 2 mode and multiroom require the appropriate build and timing support. |
| [openairplay/airplay2-receiver](https://github.com/openairplay/airplay2-receiver) | Python (experimental) | AirPlay 2 realtime and buffered audio | ◐ | — | — | ◐ | Receives ALAC/AAC/OPUS/PCM and compensates output latency, but accurate PTP/NTP synchronization and FairPlay v2 are not implemented. Multiple connections are not proof of synchronized multiroom. |
| [openairplay/goplay2](https://github.com/openairplay/goplay2) | Go / Linux and macOS builds | AirPlay 2 buffered AAC, PTP | ✓ | — | — | ◐ | Upstream documents working AAC playback, PTP and HomePod mini synchronization; full multiroom audio alignment is unfinished. ALAC/Spotify not supported. Last repository push: April 2023; current OS compatibility unverified. |
| [Airplay.App](https://github.com/natsurainko/Airplay.App) | Windows | AirPlay (version unverified) | ✓ | ✓ | ? | ? | Version-specific behavior has not been independently verified. |

### Screen mirroring receivers

| Project | Platform | Protocol / mode | Audio | Mirroring | Video | Multiroom | Notes |
| --- | --- | --- | :---: | :---: | :---: | :---: | --- |
| [UxPlay](https://github.com/FDH2/UxPlay) | Linux / macOS / BSD / Windows | AirPlay 2 (legacy) | ✓ | ✓ | ◐ | — | YouTube HLS only; no AirPlay 2 multiroom audio. |
| [RPiPlay](https://github.com/FD-/RPiPlay) | Raspberry Pi / older Raspbian; desktop GStreamer builds | Legacy AirPlay mirroring | ✓ | ✓ | — | — | Upstream's Pi build guidance targets Raspbian Stretch/Buster and Broadcom OpenMAX/ilclient. Modern Pi OS and Pi 5 compatibility are not established; mirrored AAC/H.264 work on legacy setups, but standalone video-by-URL is not implemented. |
| [java-airplay-server](https://github.com/serezhka/java-airplay-server) | Java / cross-platform | AirPlay 2 (project claim) | ✓ | ✓ | ? | — | Emulates an Apple TV for development and mirroring. |
| [airplayreceiver](https://github.com/SteeBono/airplayreceiver) | C# / cross-platform | AirPlay 2 (project claim) | ✓ | ✓ | ? | — | Experimental AirPlay 2 mirroring and audio. |
| [AirPlay-Windows](https://github.com/moieric11/AirPlay-Windows) | Windows 10/11 x64 | AirPlay 2 mirroring, RAOP audio | ✓ | ✓ | ◐ | — | Standalone HLS is experimental and opt-in with `--hls-proxy-playback`; protected/DRM media unsupported. Audio uses RAOP AAC/ALAC. |
| [AirGlass](https://github.com/jdkuk/AirGlass) | Windows | AirPlay (version unverified) | ✓ | ✓ | ? | — | Free full-screen viewing; paid floating window. |
| [PiP](https://github.com/amitv87/PiP) | macOS | AirPlay (version unverified) | ? | ◐ | ? | — | Picture-in-picture AirPlay receiver; up to ten separate sessions does not equal synchronized multiroom. |

### Senders and desktop clients

| Project | Platform | Protocol / mode | Audio | Mirroring | Video | Multiroom | Notes |
| --- | --- | --- | :---: | :---: | :---: | :---: | --- |
| [TuneBlade](https://www.tuneblade.com/) | Windows | AirPlay (version unverified) | ✓ | — | — | ? | System-wide audio sender; trial/free version may have restrictions. |
| [AirSend](https://github.com/Pabldi08/AirSend) | Windows x64 | AirPlay 2 native audio | ✓ | — | — | ◐ | Release 0.3.0 includes WinUI 3 and shared PTP playback for compatible HomePods; native stereo discovery and acoustic synchronization across firmware versions still require hardware validation. Per-app capture on Windows 11. |
| [OwnTone](https://owntone.github.io/owntone-server/) | Linux / FreeBSD / macOS | AirPlay 1 / 2 | ✓ | — | — | ✓ | Media server **sending** to AirPlay 1/2 speakers; supports synchronized multiroom playback. |
| [WinPlay](https://github.com/dineshdhotrad/WinPlay) | Windows 10/11 | AirPlay 2 (project claim) | ✓ | ✓ | — | ✓ | Upstream claims ALAC system audio, stereo groups and H.264 mirroring to Apple TV. |
| [AirFlash](https://github.com/Ding-Kyoma/AirFlash) | Windows 10/11 x64 | AirPlay 2 native audio sender | ✓ | — | — | ✓ | Upstream documents existing two-HomePod stereo pairs and software stereo/multiroom groups, but mixed hardware acceptance and Windows 10 qualification remain incomplete. Specific-app capture requires Windows build 20348+. |
| [AirPlay Bridge](https://github.com/RiverFlowsInUUU/AirPlay-Bridge) | Windows 10/11 x64 | AirPlay 2 audio; legacy AirPlay 1 | ✓ | — | — | ? | Tray-based system-audio streaming; configurable 100–300 ms target latency and reconnect behavior. No documented synchronized multiroom or native HomePod stereo-pair verification. |
| [HomePodCast](https://github.com/qiyinxi/HomePodCast) | Windows 10/11 x64 | AirPlay 2 realtime audio; experimental AirPlay 1 compatibility | ✓ | — | — | ◐ | Upstream tested a single HomePod 2 on hardware; stereo pairs and multi-speaker synchronization remain experimental and unverified on real groups. Per-app routing requires Windows 10 2004+. |
| [WinAirPlay](https://github.com/Tjiba/WinAirPlay) | Windows 10/11 x64 | AirPlay 2 audio sender | ✓ | — | — | — | Can stream to multiple devices through independent connections, but upstream explicitly warns this is not a synchronized AirPlay group; legacy AirPlay 1 and PIN pairing are unsupported. |
| [WinPods](https://github.com/sheepy928/WinPods) | Windows 10/11 x64 | AirPlay 2 audio sender | ✓ | — | — | ? | Upstream reports testing with a single HomePod mini and adjustable latency targets as low as 75 ms, not measured end-to-end delay. Stereo-pair and coordinated multiroom behavior are not documented. |
| [AirToss](https://github.com/aerheriusnovus-del/AirToss) | Windows 10 2004+ x64; Android 10+ arm64 | AirPlay 2 native audio sender | ✓ | — | — | — | Streams to one HomePod or one existing stereo pair (up to two speaker peers); three-or-more multiroom groups and non-HomePod receivers are not guaranteed. Windows offers per-app routing, EQ, live latency adjustment and handoff to Android; Android applies target latency on next connect and lacks per-app routing. Android capture depends on app policies (Shizuku fallback available); unsigned binaries trigger SmartScreen. |
| [pyatv](https://pyatv.dev/) | Python / CLI | RAOP for audio; AirPlay 2 control | ✓ | — | ✓ | — | Video by URL, not mirroring. Pairing/control is not AirPlay 2 audio transport. |
| [Plays](https://github.com/velocityzen/Plays) | macOS / Linux | AirPlay 2 realtime audio and video by URL; RAOP for AirPlay 1 speakers | ✓ | — | ✓ | — | Video player sending files to a TV by URL from its own server, with HDR10, HLG and Dolby Vision to TVs that show them; sound goes to one speaker at a time. Upstream checked an AirPlay 2 speaker, an Apple TV and another make's AirPlay TV on macOS; Linux and AirPlay 1 speakers are not yet checked on hardware. Speakers with a password and speaker groups are unsupported. |
| [ThrowBeam](https://github.com/juracm/throwbeam) | Linux (Wayland / PipeWire; .deb & Flatpak) | AirPlay 2 mirroring, virtual display & realtime ALAC audio (NTP/PTP) | ✓ | ✓ | — | — | Tested daily by the author on Ubuntu GNOME Wayland with Apple TV; Audio-Only mode uses an isolated PipeWire virtual sink and skips ScreenCast. Third-party AirPlay 2 TVs, HomePods, and ARM64 builds are supported via protocol specs and compatibility tests and still need wider hardware validation; X11 screen capture and synchronized multiroom are unsupported. |
| [Airfoil](https://rogueamoeba.com/airfoil/mac/) | macOS 14.4+ (v5.13); Windows sender retired | AirPlay 1 streaming to compatible AirPlay 2 hardware | ✓ | — | — | ✓ | Vendor documents AirPlay 1 connections and synchronized output to multiple devices (also Bluetooth/Chromecast); not native AirPlay 2 sender transport. macOS v5.13 fixed tvOS 27/HomePod OS 27 compatibility. Windows Airfoil Satellite is receiver-only. |
| [AirParrot](https://www.airsquirrels.com/airparrot/) | Windows / macOS | AirPlay and AirPlay 2 destinations | ✓ | ✓ | ◐ | ? | Vendor documents media-file streaming to compatible AirPlay receivers as well as mirroring; standalone video support varies by destination. Simultaneous connections do not demonstrate synchronized AirPlay 2 multiroom. |
| [Lyrebird](https://lyrebird.rootstudio.io/) | Windows | AirPlay 2 native audio | ✓ | — | — | ◐ | Vendor documents stereo pairs on one clock, playback to several speakers at once, and a roughly 0.15 s real-time mode; latency and synchronization across separate speakers are not independently verified. Free tier limited to 30 minutes of streaming a day. |
| [Unisson](https://unisson.jeremi.red/) | Windows 10/11 / macOS 14+ | AirPlay 2 (vendor claim) | ✓ | — | — | ? | Free core streaming; advertised latency is not independently measured, and native stereo-pair interoperability is not established here. |

### Android apps

| Project | Platform | Protocol / mode | Audio | Mirroring | Video | Multiroom | Notes |
| --- | --- | --- | :---: | :---: | :---: | :---: | --- |
| [AirMusic](https://www.airmusic.app/) | Android 10+ | AirPlay 1 / 2 | ✓ | — | — | ✓ | Vendor documents synchronized AirPlay 2 multiroom and HomePod stereo pairs. Trial inserts a test signal after 10 minutes; app capture and mixed-protocol sync have limitations. |
| [AirScreen](https://www.airscreen.app/) | Android / Android TV | AirPlay (version unverified) | ✓ | ✓ | ? | — | Also supports Cast, Miracast, DLNA; free limits may apply. |
| [AirPin PRO](https://play.google.com/store/apps/details?id=com.waxrain.airplaydmr3) | Android / Android TV | AirPlay (version unverified) | ✓ | ✓ | ? | — | Commercial receiver also supporting DLNA. |
| [AirReceiver](https://play.google.com/store/apps/details?id=com.softmedia.receiver) | Android TV / boxes | AirPlay (version unverified) | ✓ | ✓ | ? | — | Also supports other wireless-display technologies. |
| [ScreenDock](https://github.com/tarek369/screendock) | Android / Android TV | AirPlay (version unverified) | ✓ | ✓ | ✓ | — | Upstream documents web/YouTube AirPlay video; free music, limited Play Store mirroring/video; DRM and AirPlay 2 multiroom unavailable. |
| [AirPlay Receiver for Android](https://github.com/jqssun/android-airplay-server) | Android 7+ / Android TV | AirPlay 2 (UxPlay legacy) | ✓ | ✓ | ◐ | — | HLS available; no DRM; UxPlay legacy restrictions apply. |
| [centuryplay](https://github.com/g8row/centuryplay) | Android 11+ | AirPlay 1 (RAOP); AirPlay 2 realtime (upstream claim) | ✓ | — | — | ✓ | ALAC audio; multiroom verified upstream with Shairport Sync, while HomePod/Sonos AirPlay 2 playback is mostly expected rather than device-verified. App capture restrictions and FairPlay-only receiver limitations apply. |
| [AirPulse](https://github.com/lancer1234/AirPulse) | Android / Android TV / Google TV | AirPlay 2 audio sender | ✓ | — | — | ? | Tested upstream with HomePod mini; playback capture depends on the source app and Android capture permissions. DRM-protected audio capture is unsupported. TV remote volume control, automatic local speaker muting; coordinated multiroom behavior is not documented. |

### Related, non-AirPlay streaming

| Project | Platform | Protocol / mode | Audio | Mirroring | Video | Multiroom | Notes |
| --- | --- | --- | :---: | :---: | :---: | :---: | --- |
| [AriaCast Receiver](https://www.music-assistant.io/plugins/ariacast-receiver/) | Android / Music Assistant | AriaCast (not AirPlay) | ✓ | — | — | ? | Early-stage Music Assistant plugin using a distinct protocol; only one connected Android sender at a time; functionality may be limited. |

### Bridges and relays

| Project | Platform | Protocol / mode | Audio | Mirroring | Video | Multiroom | Notes |
| --- | --- | --- | :---: | :---: | :---: | :---: | --- |
| [AirConnect](https://github.com/philippe44/AirConnect) | Cross-platform bridge | AirPlay 1 / RAOP | ✓ | — | — | ◐ | Can target existing Sonos/Chromecast groups, but is not an AirPlay 2 synchronized-audio implementation. |
| [BabelPod](https://github.com/afaden/BabelPod) | Raspberry Pi | AirTunes / RAOP; AP2 not verified | ✓ | — | — | ? | Audio relay. Pinned dependencies do not prove complete AirPlay 2 support. |
| [Music Assistant](https://github.com/music-assistant/server) | Self-hosted server / Linux / containers | AirPlay 1 / native AirPlay 2 | ✓ | — | — | ✓ | Provider documents PTP-based synchronization, device-specific fallback routes and stereo-pair support; individual firmware compatibility varies. |
| [autostream](https://github.com/lo-tech-systems/autostream) | Raspberry Pi OS Lite 64-bit | AirPlay 1 / 2 via OwnTone derivative | ✓ | — | — | ✓ | Upstream advertises stereo-paired HomePods and multiroom; proprietary/non-commercial terms mean no open-source badge for the appliance. |
| [owntone-mini](https://github.com/lo-tech-systems/owntone-mini) | Linux / C | AirPlay 1 / 2 | ✓ | — | — | ? | Focused audio relay used by autostream; separate multiroom behavior not independently established. Upstream describes personal non-commercial use. |

### Commercial receivers

| Project | Platform | Protocol / mode | Audio | Mirroring | Video | Multiroom | Notes |
| --- | --- | --- | :---: | :---: | :---: | :---: | --- |
| [AirServer](https://www.airserver.com/Overview) | Windows / macOS / Xbox / hardware | AirPlay (version unverified) | ✓ | ✓ | ? | ? | Commercial receiver; features depend on platform. |
| [Reflector](https://www.airsquirrels.com/reflector) | Windows / macOS | AirPlay (version unverified) | ✓ | ✓ | ? | — | Emphasis on mirroring, recording and several simultaneous displays. |
| [LonelyScreen](https://www.lonelyscreen.com/) | Windows / macOS | AirPlay (version unverified) | ? | ✓ | — | — | iPhone and iPad mirroring. |

### Hardware and DIY

| Project | Platform | Protocol / mode | Audio | Mirroring | Video | Multiroom | Notes |
| --- | --- | --- | :---: | :---: | :---: | :---: | --- |
| [rpi-audio-receiver](https://github.com/nicokaiser/rpi-audio-receiver) | Raspberry Pi / Linux | AirPlay 2 (Shairport Sync) | ✓ | — | — | ? | DIY installer for AirPlay 2, Bluetooth and Spotify Connect. Upstream explicitly says in-place upgrades are unsupported; use a clean Raspberry Pi OS installation. |
| [airplay-esp32](https://github.com/rbouteiller/airplay-esp32) | ESP32 / ESP32-S2 / ESP32-S3 / ESP32-C5 | AirPlay 2 (upstream claim) | ✓ | — | — | ✓ | Upstream documents ALAC/AAC and PTP-synchronized multiroom; these are advertised capabilities, not independently tested here. Non-commercial-use license; Bluetooth A2DP is ESP32-board-specific. |
| [raspi-play](https://github.com/N8WM/raspi-play) | Raspberry Pi Zero 2 W | AirPlay 2 via Shairport Sync (tutorial) | ✓ | — | — | ? | Incomplete upstream build guide (ends with 'to be continued'); Shairport Sync and NQPTP must be installed separately. Not a ready-to-install image or tested installer. |

### Linux audio integration

| Project | Platform | Protocol / mode | Audio | Mirroring | Video | Multiroom | Notes |
| --- | --- | --- | :---: | :---: | :---: | :---: | --- |
| [PipeWire RAOP Sink](https://man.archlinux.org/man/extra/pipewire-zeroconf/libpipewire-module-raop-sink.7.en) | Linux / PipeWire | AirPlay 1 / RAOP | ✓ | — | — | — | Linux module that sends RAOP audio. |
| [PipeWire RAOP Discover](https://docs.pipewire.org/page_module_raop_discover.html) | Linux / PipeWire | RAOP discovery (loads RAOP sink) | — | — | — | — | Discovers Zeroconf services and creates the separate libpipewire-module-raop-sink for each matching receiver; this module alone is not an audio transport implementation. |
| [PipeWire AirPlay Toggle](https://extensions.gnome.org/extension/7652/pipewire-airplay-toggle/) | Linux / GNOME 45–50 | RAOP discovery controls (not transport) | — | — | — | — | Quick-settings UI for toggling RAOP device discovery; PulseAudio supported since extension v8. Provides no AirPlay audio transmission itself. |
| [PulseAudio RAOP Modules](https://www.freedesktop.org/wiki/Software/PulseAudio/Documentation/User/Modules/#module-raop-discover) | Linux / PulseAudio | AirPlay 1 / RAOP | ✓ | — | — | — | RAOP sink and discovery modules. |

### Libraries and protocol implementations

| Project | Platform | Protocol / mode | Audio | Mirroring | Video | Multiroom | Notes |
| --- | --- | --- | :---: | :---: | :---: | :---: | --- |
| [airplay2-rs](https://github.com/lmcgartland/airplay2-rs) | Rust / macOS / Linux / Raspberry Pi | AirPlay 1 / RAOP; AirPlay 2 audio (NTP/PTP) | ✓ | — | — | ✓ | Alpha GPL-3.0 sender with terminal UI and unstable library API. Upstream tested PTP group playback with HomePod mini and Samsung TV; individual stereo-pair members cannot be targeted. Windows support is not documented. |
| [java-airplay-lib](https://github.com/serezhka/java-airplay-lib) | Java / cross-platform | AirPlay 2 (project claim) | ✓ | ✓ | ? | — | Library for building receivers; not a ready-to-run app. |
| [node-appletv](https://github.com/evandcoleman/node-appletv) | Node.js | Apple TV control (not streaming) | — | — | — | — | Media Remote Protocol and control operations. |
| [AirPlay SDK](https://github.com/xfirefly/Airplay-SDK) | Android / Windows SDK | AirPlay (version unverified) | ✓ | ✓ | ? | ? | Commercial SDK; licensing determines source availability. |
| [apsdk-public](https://github.com/air-display/apsdk-public) | C++ / Windows, macOS, Linux, Android, iOS | AirPlay receiver (version unverified) | ? | ◐ | ◐ | — | Upstream advertises screen mirroring and standalone video, but the required FairPlay submodule is private. A build without it compiles but is nonfunctional; do not treat this as a complete public-source receiver. |
| [cliairplay](https://github.com/music-assistant/airplay-cli) | CLI / Linux / macOS | RAOP / AirPlay 2 native and compatibility modes | ✓ | — | — | ✓ | Reads PCM from stdin; shared PTP daemon coordinates group starts. Hardware-specific compatibility varies. |
| [airplay2-rs (AirSend fork)](https://github.com/Pabldi08/airplay2-rs) | Rust | AirPlay 1 / 2 sender | ✓ | — | — | ◐ | Fork-specific development and hardware validation vary; inspect the exact revision and its license before reuse. |

### Historical implementations

| Project | Platform | Protocol / mode | Audio | Mirroring | Video | Multiroom | Notes |
| --- | --- | --- | :---: | :---: | :---: | :---: | --- |
| [Android2Apple4Music](https://github.com/MarcPelberg/android2apple4music) | Android (archived project) | AirPlay audio sender (version not specified) | ✓ | — | — | ? | Android playback capture only from apps that permit it; no screen mirroring or DRM bypass. Upstream tested a HomePod 2nd gen; project repository is archived. |
| [AirSonos](https://github.com/stephen/airsonos) | Node.js / Sonos | AirPlay 1 / RAOP | ✓ | — | — | — | Maintainer-archived legacy Sonos-to-AirPlay bridge, not for new installations. |
| [ShairPort](https://github.com/abrasive/shairport) | Legacy cross-platform | AirPlay 1 / RAOP | ✓ | — | — | — | Historical AirPort Express emulator. |
| [ShairPlay](https://github.com/juhovh/shairplay) | Legacy library | AirPlay 1 | ✓ | ? | ? | — | Early protocol implementation, not actively developed. |
| [playfair](https://github.com/FD-/RPiPlay/tree/master/lib/playfair) | C library | FairPlay component, not streaming | — | — | — | — | Cryptographic building block, not an audio/video endpoint. |

## Discovery, research, and other references

These README entries are not themselves general-purpose streaming senders/receivers. Including them here ensures the main list and this reference stay synchronized without giving troubleshooting or documentation resources misleading media capability ticks.

| Resource | README section | Why it is here |
| --- | --- | --- |
| [Avahi](https://github.com/avahi/avahi) | Debugging and Discovery | Maintained LGPL-2.1 mDNS/DNS-SD discovery suite, not an AirPlay media endpoint. |
| [Discovery for macOS](https://apps.apple.com/us/app/discovery-dns-sd-browser/id1381004916) | Debugging and Discovery | macOS Bonjour/DNS-SD browser, formerly Bonjour Browser. |
| [Discovery for iPhone](https://apps.apple.com/us/app/discovery-dns-sd-browser/id305441017) | Debugging and Discovery | App Store lists this DNS-SD browser for iPhone only; the macOS version is a separate app. |
| [Wireshark](https://www.wireshark.org/) | Debugging and Discovery | Packet analyzer for discovering AirPlay protocol issues. |
| [tcpdump](https://www.tcpdump.org/) | Debugging and Discovery | Command-line packet capture for debugging. |
| [Auto Accept AirPlay Requests](https://github.com/duddu/auto-accept-airplay-requests) | Debugging and Discovery | Trusted-local-network helper for receiver permission dialogs. |
| [AirBorne by Oligo Security](https://www.oligo.security/blog/airborne) | Security Research | AirPlay vulnerability research and defensive analysis. |
| [Apple Security Releases](https://support.apple.com/en-us/100100) | Security Research | Official vulnerability and patch tracking. |
| [Apple Platform Security](https://support.apple.com/guide/security/welcome/web) | Security Research | Apple platform security documentation. |
| [AirPlay 2 Audio Sender Protocol — Unofficial Implementer RFC (Draft)](https://github.com/lmcgartland/airplay2-rs/blob/master/AIRPLAY_2_SPEC.md) | Protocol Notes | Standalone, project-independent sender implementation guide covering discovery, capabilities, pairing, control, RTP audio, PTP timing and multiroom; unofficial reverse-engineering draft, not an Apple-published normative specification. |
| [Emanuele Cozzi's AirPlay 2 Notes](https://emanuelecozzi.net/docs/airplay2/) | Protocol Notes | Unpublished-protocol reverse-engineering notes. |
| [Unofficial AirPlay Protocol Specification](https://nto.github.io/AirPlay.html) | Protocol Notes | AirPlay and AirTunes specification reference. |
| [pyatv AirPlay Stream Documentation](https://pyatv.dev/development/stream/) | Protocol Notes | Development documentation for streaming in pyatv. |
| [Awesome Home Assistant](https://github.com/frenck/awesome-home-assistant) | Related Awesome Lists | Related resource collection, not a single receiver. |
| [Awesome Self Hosted](https://github.com/awesome-selfhosted/awesome-selfhosted) | Related Awesome Lists | Related resource collection, not a single receiver. |
| [Awesome Broadcasting](https://github.com/ebu/awesome-broadcasting) | Related Awesome Lists | Related resource collection, not a single receiver. |
| [Awesome Audio Visualization](https://github.com/willianjusten/awesome-audio-visualization) | Related Awesome Lists | Related resource collection, not a single receiver. |
| [NQPTP](https://github.com/mikebrady/nqptp) | Debugging and Discovery | PTP monitoring and shared clock data for Shairport Sync; requires exclusive access to UDP 319 and 320. |
| [python-zeroconf](https://github.com/python-zeroconf/python-zeroconf) | Debugging and Discovery | LGPL-2.1-or-later discovery library; does not implement AirPlay media transport. |
| [Home Assistant Apple TV integration](https://www.home-assistant.io/integrations/apple_tv/) | Debugging and Discovery | Integration guide for local control and diagnostics; not a standalone AirPlay 2 audio sender. |
| [OpenAirPlay Unofficial AirPlay Specification](https://openairplay.github.io/airplay-spec/) | Protocol Notes | Reverse-engineered protocol reference; unknown feature bits should not be treated as established capabilities. |
| [pyatv Protocol Documentation](https://pyatv.dev/documentation/protocols/) | Protocol Notes | Protocol walkthroughs and example messages; not a guarantee of current firmware behavior. |
| [pyatv MRP DeviceInfoMessage schema](https://github.com/postlund/pyatv/blob/master/pyatv/protocols/mrp/protobuf/DeviceInfoMessage.proto) | Protocol Notes | Schema reference for MRP topology; optional fields and undocumented enum values are not proof of native stereo. |
| [pyatv MRP UpdateOutputDeviceMessage schema](https://github.com/postlund/pyatv/blob/master/pyatv/protocols/mrp/protobuf/UpdateOutputDeviceMessage.proto) | Protocol Notes | Useful for comparing logical output groups with physical device membership. |
| [Music Assistant AirPlay Provider Architecture](https://github.com/music-assistant/server/blob/dev/music_assistant/providers/airplay/README.md) | Protocol Notes | Developer documentation for the AirPlay provider; describes current upstream implementation rather than an Apple specification. |
| [cliairplay Protocol and Architecture Reference](https://github.com/music-assistant/airplay-cli/blob/main/DESIGN.md) | Protocol Notes | Implementation-specific protocol and architecture guide; complements general AirPlay specifications. |
| [AirFlash Stereo and Audio Continuity Notes](https://github.com/Ding-Kyoma/AirFlash/blob/main/docs/audio-stereo-v3.md) | Protocol Notes | Describes native full-stereo delivery versus software left/right mapping; experimental paths require hardware validation. |
| [AirSend HomePod OS 27 Compatibility Discussion](https://github.com/Pabldi08/AirSend/issues/24) | Protocol Notes | Public upstream troubleshooting discussion; observations depend on firmware and tested hardware. |
| [Autostream HomePod OS 27 User-Agent Compatibility](https://github.com/lo-tech-systems/autostream/issues/26) | Protocol Notes | Specific upstream compatibility report; does not imply all HTTP 403 responses have the same cause. |
| [pyatv HomePod Stereo State Compatibility](https://github.com/postlund/pyatv/issues/2916) | Protocol Notes | Firmware-specific MRP behavior report; useful for distinguishing control-state issues from playback failures. |
| [pyatv SRP Dependency Compatibility](https://github.com/postlund/pyatv/issues/2940) | Protocol Notes | Dependency compatibility reference; check current pyatv releases before using older dependency versions. |
| [Apple HomePod Stereo Pair Guide](https://support.apple.com/guide/homepod/set-up-a-homepod-stereo-pair-apd1ed62a52a/homepod) | Protocol Notes | Apple user-facing reference for stereo configuration; not a wire-protocol specification. |

## Maintenance

**In every PR that adds, removes, renames, or changes a resource in the README, update this file in the same PR.** Add streaming software/hardware to the corresponding table with its documented protocol, platform, feature columns and known limitations. Non-streaming documentation, tools, security research, and related lists belong in the reference table.

Consult primary documentation, license and releases where possible. Record limitations such as legacy modes, HLS-only video, DRM restrictions, build flags, and no multiroom. If unsure, use **?**; never infer the full AirPlay 2 feature set from a logo, product name, pairing support, or a claim of compatibility with an AirPlay 2 device.

Run `node scripts/check-compatibility.mjs` and `node --test tests/check-compatibility.test.mjs` after editing. They verify index coverage, section alignment, table shape, feature-flag syntax, and tag limits, **not** actual upstream feature claims or live link reachability.
