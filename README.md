<p align="center">
  <img src="docs/assets/logo.png" alt="Awesome AirPlay Logo" width="200"/>
</p>

<h1 align="center">Awesome AirPlay</h1>

<p align="center">
  <a href="https://awesome.re"><img src="https://awesome.re/badge.svg" alt="Awesome"/></a>
  <a href="https://creativecommons.org/publicdomain/zero/1.0/">
    <img src="https://img.shields.io/badge/License-CC0%201.0-lightgrey" alt="License">
  </a>
  <a href="https://github.com/lgg/awesome-airplay/commits/main">
    <img src="https://img.shields.io/github/last-commit/lgg/awesome-airplay" alt="Last Commit">
  </a>
  <a href="CONTRIBUTING.md">
    <img src="https://img.shields.io/badge/PRs-welcome-brightgreen" alt="PRs Welcome">
  </a>
</p>

> A curated list of AirPlay receivers, senders, bridges, libraries, protocol notes, debugging tools, and security research.

AirPlay is Apple's wireless media protocol family for audio, video, screen mirroring, and device discovery. This list focuses on practical tools for Linux, Windows, Android, Raspberry Pi, home audio, development, and defensive research.

For detailed protocol, audio, mirroring, video, multiroom and platform information, see the [Compatibility Matrix](COMPATIBILITY.md). This list uses deliberately minimal labels.

## Contents

- [Resource Labels](#resource-labels)
- [Audio Receivers](#audio-receivers)
- [Screen Mirroring Receivers](#screen-mirroring-receivers)
- [Senders and Desktop Clients](#senders-and-desktop-clients)
- [Android](#android)
- [Related Streaming Technologies](#related-streaming-technologies)
- [Bridges and Multiroom](#bridges-and-multiroom)
- [Commercial Receivers](#commercial-receivers)
- [Hardware and DIY](#hardware-and-diy)
- [Linux Audio Stack](#linux-audio-stack)
- [Libraries and Protocol Implementations](#libraries-and-protocol-implementations)
- [Debugging and Discovery](#debugging-and-discovery)
- [Security Research](#security-research)
- [Protocol Notes](#protocol-notes)
- [Historical Projects](#historical-projects)
- [Related Awesome Lists](#related-awesome-lists)

## Resource Labels

To keep the README scannable, use **at most three inline-code labels per resource**: licensing, pricing, and optionally **one verified protocol** (separated by a middle dot, `·`). List actual features in the description and compatibility matrix, not as additional badges.

`Open Source` — Source code with an explicit open-source license; source-available alone is insufficient.

`Free` — Meaningful ongoing core use without payment.

`Freemium` — Meaningful ongoing free use with optional paid extras.

`Paid` — Meaningful ongoing use requires payment (trial-only is not freemium).

`AirPlay 1` — Documented original AirPlay/AirTunes implementation, including RAOP.

`AirPlay 2` — Documented AirPlay 2 capabilities; **not a promise** of multiroom, mirroring, video or full protocol coverage.

`AirPlay 2 (Legacy)` — AirPlay 2-era compatibility through a legacy mode with substantial limitations.

`RAOP` — RAOP audio transport where an AirPlay version label would be misleading.

`Custom Protocol` — Related but not AirPlay-compatible streaming protocol.

Only **one protocol label** is allowed. If a project supports multiple versions or uses AirPlay 2 only for pairing/control, explain that in its description and matrix. If the version is unclear, omit the protocol badge: unknown is not unsupported. Mirroring and standalone video playback are distinct capabilities.

Licensing, pricing and availability may change. Self-hosting and hardware can have external costs. The labels apply to the linked resource, not its third-party integrations. Related Awesome Lists intentionally remain unlabelled.

## Audio Receivers

- [Shairport Sync](https://github.com/mikebrady/shairport-sync) - `Open Source` `Free` · `AirPlay 2` — AirPlay 1/2 audio receiver for Linux, FreeBSD, macOS, and OpenBSD (protocol chosen at build time); includes metadata, synchronization, MQTT, and D-Bus integrations.
- [openairplay/airplay2-receiver](https://github.com/openairplay/airplay2-receiver) - `Free` · `AirPlay 2` — Experimental Python receiver for real-time and buffered AirPlay 2 audio (ALAC, AAC, OPUS and PCM); supports latency compensation but not accurate PTP/NTP synchronization.
- [openairplay/goplay2](https://github.com/openairplay/goplay2) - `Open Source` `Free` · `AirPlay 2` — Go AirPlay 2 AAC speaker receiver with PTP and HomePod mini synchronization experiments; full multiroom audio sync and ALAC remain unfinished, and upstream development has been inactive since April 2023.
- [Airplay.App](https://github.com/natsurainko/Airplay.App) - `Open Source` `Free` — Windows-focused AirPlay receiver with audio streaming, screen mirroring, and multi-device support.

## Screen Mirroring Receivers

- [UxPlay](https://github.com/FDH2/UxPlay) - `Open Source` `Free` · `AirPlay 2 (Legacy)` — GStreamer receiver for Linux, macOS, BSD, and Windows. Supports legacy AirPlay 2 mirroring, audio, and limited YouTube HLS; not AirPlay 2 multiroom audio.
- [RPiPlay](https://github.com/FD-/RPiPlay) - `Open Source` `Free` — Legacy Raspberry Pi AirPlay H.264 mirroring receiver with AAC audio, built around older Raspbian/OpenMAX components; modern Raspberry Pi OS and newer Pi hardware need separate compatibility checks. Standalone AirPlay video is unsupported.
- [java-airplay-server](https://github.com/serezhka/java-airplay-server) - `Open Source` `Free` · `AirPlay 2` — Java AirPlay server that acts like an Apple TV for mirroring experiments.
- [airplayreceiver](https://github.com/SteeBono/airplayreceiver) - `Open Source` `Free` · `AirPlay 2` — C# implementation of AirPlay 2 mirroring and audio protocol for testing across Windows, macOS, and Linux.
- [AirPlay-Windows](https://github.com/moieric11/AirPlay-Windows) - `Open Source` `Free` · `AirPlay 2` — GPL-3.0 Windows receiver for H.264/HEVC mirroring and RAOP audio, with experimental opt-in HLS playback; no Bonjour SDK required.
- [AirGlass](https://github.com/jdkuk/AirGlass) - `Open Source` `Freemium` — GPL-3.0 AirPlay receiver for Windows 10/11 supporting screen mirroring and ALAC audio playback, with built-in mDNS discovery. Free full-screen mode; optional paid floating-window features.
- [PiP](https://github.com/amitv87/PiP) - `Open Source` `Free` — macOS picture-in-picture utility with AirPlay receiver support for multiple parallel sessions.

## Senders and Desktop Clients

- [TuneBlade](https://www.tuneblade.com/) - `Freemium` — Windows tray utility for streaming system-wide audio to AirPlay receivers, including Apple TV, AirPort Express, AirPlay speakers, and Shairport-based receivers.
- [AirSend](https://github.com/Pabldi08/AirSend) - `Open Source` `Free` · `AirPlay 2` — Windows WinUI/Rust system-audio sender with shared PTP timing, documented stereo-pair support and per-app capture on Windows 11; firmware-specific pair detection remains subject to hardware validation.
- [OwnTone](https://owntone.github.io/owntone-server/) - `Open Source` `Free` · `AirPlay 2` — Headless media server and AirPlay 1/2 sender for Linux, FreeBSD, and macOS; plays local files, Spotify, and internet radio to speakers with multiroom support.
- [WinPlay](https://github.com/dineshdhotrad/WinPlay) - `Open Source` `Free` · `AirPlay 2` — GPL-3.0 Windows 10/11 sender for system audio to HomePods, stereo pairs, and multiroom groups; also offers H.264 screen mirroring to Apple TV (project-reported features).
- [AirFlash](https://github.com/Ding-Kyoma/AirFlash) - `Open Source` `Free` · `AirPlay 2` — Windows system/per-app audio sender for HomePods, including existing stereo pairs and software multiroom groups; Windows 10 validation is still pending.
- [AirPlay Bridge](https://github.com/RiverFlowsInUUU/AirPlay-Bridge) - `Open Source` `Free` · `AirPlay 2` — Windows tray sender for system audio with legacy AirPlay 1 fallback, configurable latency, and automatic reconnection; synchronized multiroom is not documented.
- [HomePodCast](https://github.com/qiyinxi/HomePodCast) - `Open Source` `Free` · `AirPlay 2` — Windows HomePod audio sender with low-latency system capture, optional per-app routing, and experimental stereo/multi-speaker groups not yet verified on real speaker pairs.
- [WinAirPlay](https://github.com/Tjiba/WinAirPlay) - `Open Source` `Free` · `AirPlay 2` — Portable Windows tray audio sender with multiple independent speaker connections and per-speaker volume controls, but no synchronized AirPlay multiroom grouping.
- [WinPods](https://github.com/sheepy928/WinPods) - `Open Source` `Free` · `AirPlay 2` — Rust/Slint Windows tray sender with selectable target latency and reconnection, tested upstream with one HomePod mini; stereo-pair/multiroom behavior is undocumented.
- [AirToss](https://github.com/aerheriusnovus-del/AirToss) - `Open Source` `Free` · `AirPlay 2` — GPL-3.0 Windows and Android audio sender for HomePod, with Windows per-app routing, EQ and live latency control, cross-device handoff and an optional Web Hub; targets one HomePod or one stereo pair, with three-or-more multiroom groups unsupported.
- [pyatv](https://pyatv.dev/) - `Open Source` `Free` · `RAOP` — Python library and CLI for discovery, RAOP audio, and video-by-URL; AirPlay 2 is used for pairing and remote control, not full AirPlay 2 audio streaming.
- [Plays](https://github.com/velocityzen/Plays) - `Open Source` `Free` · `AirPlay 2` — macOS and Linux video and audio player that sends files to an Apple TV or AirPlay TV by URL, as they are, repackaged or re-encoded as the TV needs, and their sound to an AirPlay 2 or AirPlay 1 speaker.
- [ThrowBeam](https://github.com/juracm/throwbeam) - `Open Source` `Free` · `AirPlay 2` — Linux Wayland and PipeWire desktop app and CLI for H.264 screen mirroring, virtual display extension, and lossless ALAC audio-only casting to Apple TV, AirPlay 2 TVs, and AirPlay 2 speakers; single-receiver sessions only (no synchronized multiroom).
- [Airfoil](https://rogueamoeba.com/airfoil/mac/) - `Paid` · `AirPlay 1` — macOS audio sender using AirPlay 1 connections even with compatible AirPlay 2 receivers; synchronizes playback across multiple AirPlay, Bluetooth, Chromecast and Sonos outputs. The Windows sender was retired in 2019.
- [AirParrot](https://www.airsquirrels.com/airparrot/) - `Paid` · `AirPlay 2` — Commercial Windows/macOS app for screen mirroring and media-file playback on compatible AirPlay and Google Cast receivers; AirPlay 2 destination support does not guarantee native AirPlay 2 audio transport or synchronized multiroom.
- [Lyrebird](https://lyrebird.rootstudio.io/) - `Freemium` · `AirPlay 2` — Windows tray app that streams system audio, or only selected apps, to HomePods, HomePod stereo pairs, Apple TV and several speakers at once; offers a vendor-advertised roughly 0.15 s real-time mode and shows track info on the iPhone. Free for 30 minutes of streaming a day; Pro is a one-time purchase.
- [Unisson](https://unisson.jeremi.red/) - `Free` · `AirPlay 2` — Windows and macOS system-audio sender for HomePods, with a vendor-advertised 100 ms delay and optional cosmetic supporter features.

## Android

- [AirMusic](https://www.airmusic.app/) - `Paid` · `AirPlay 2` — Android app for streaming audio from many apps to AirPlay, DLNA, Sonos, Google Cast, HEOS, Fire TV, Roku, and other receivers. A free trial is available; uninterrupted streaming requires a paid license.
- [AirScreen](https://www.airscreen.app/) - `Freemium` — Android receiver app for AirPlay, Google Cast, Miracast, and DLNA, commonly used on Android TV boxes and Fire TV devices.
- [AirPin PRO](https://play.google.com/store/apps/details?id=com.waxrain.airplaydmr3) - `Paid` — Android AirPlay and DLNA receiver for phones, tablets, TV boxes, and projectors.
- [AirReceiver](https://play.google.com/store/apps/details?id=com.softmedia.receiver) - `Paid` — Android TV and Android box receiver for AirPlay, Google Cast, wireless display, and DLNA.
- [ScreenDock](https://github.com/tarek369/screendock) - `Open Source` `Freemium` — GPLv3 Android/Android TV receiver for screen mirroring, AirPlay audio, and video playback; streaming music is free, while the Play Store limits mirroring/video without the one-time Pro unlock.
- [AirPlay Receiver for Android](https://github.com/jqssun/android-airplay-server) - `Open Source` `Free` · `AirPlay 2 (Legacy)` — GPL-3.0 UxPlay-based Android 7.0+ and Android TV receiver with audio, screen mirroring, and HLS video. Legacy-mode limitations apply; DRM content is unsupported.
- [centuryplay](https://github.com/g8row/centuryplay) - `Open Source` `Free` · `AirPlay 2` — AGPL-3.0 Android 11+ audio sender supporting AirPlay 1 (RAOP) and AirPlay 2, ALAC streaming, per-speaker volume, and multiroom playback. Some apps block audio capture; HomePod and Sonos interoperability is not fully verified.
- [AirPulse](https://github.com/lancer1234/AirPulse) - `Open Source` `Free` · `AirPlay 2` — AirPlay 2 audio sender for Android, Android TV and Google TV, with system audio capture, TV remote volume control and automatic local speaker muting. DRM-protected audio capture is unsupported.

## Related Streaming Technologies

- [AriaCast Receiver](https://www.music-assistant.io/plugins/ariacast-receiver/) - `Open Source` `Free` · `Custom Protocol` — Experimental Music Assistant plugin for receiving AriaCast audio from Android (not AirPlay); supports only one concurrent sender.

## Bridges and Multiroom

- [AirConnect](https://github.com/philippe44/AirConnect) - `Open Source` `Free` · `AirPlay 1` — Bridge that exposes UPnP, Sonos, and Chromecast players as virtual AirPlay devices.
- [BabelPod](https://github.com/afaden/BabelPod) - `Open Source` `Free` · `AirPlay 1` — Raspberry Pi audio relay for AirPlay speakers, Chromecast, Bluetooth, and line-in; its AirPlay 2 media capabilities are unverified.
- [Music Assistant](https://github.com/music-assistant/server) - `Open Source` `Free` · `AirPlay 2` — Self-hosted music server with native AirPlay 2 and RAOP player support, coordinated multiroom playback, stereo pairs, and device metadata.
- [autostream](https://github.com/lo-tech-systems/autostream) - `Free` · `AirPlay 2` — Raspberry Pi appliance that automatically streams vinyl, CDs and other audio inputs to AirPlay speakers using an OwnTone derivative; free for personal non-commercial use.
- [owntone-mini](https://github.com/lo-tech-systems/owntone-mini) - `Free` · `AirPlay 2` — Minimal OwnTone fork for FIFO audio input and AirPlay output, with HomePod and Apple TV compatibility work; upstream describes it as personal and non-commercial.

## Commercial Receivers

- [AirServer](https://www.airserver.com/Overview) - `Paid` — Commercial receiver for AirPlay, Google Cast, and Miracast on Windows, macOS, Xbox, Surface Hub, and dedicated hardware.
- [Reflector](https://www.airsquirrels.com/reflector) - `Paid` — Commercial AirPlay, Google Cast, and Miracast receiver for macOS and Windows with recording and multi-device mirroring.
- [LonelyScreen](https://www.lonelyscreen.com/) - `Paid` — AirPlay receiver for Windows and macOS focused on iPhone and iPad screen mirroring.

## Hardware and DIY

- [rpi-audio-receiver](https://github.com/nicokaiser/rpi-audio-receiver) - `Open Source` `Free` · `AirPlay 2` — Raspberry Pi audio receiver setup with AirPlay 2, Bluetooth A2DP, and Spotify Connect.
- [airplay-esp32](https://github.com/rbouteiller/airplay-esp32) - `Free` · `AirPlay 2` — Non-commercial AirPlay 2 audio receiver firmware for ESP32, ESP32-S2, ESP32-S3 and ESP32-C5 boards, with ALAC/AAC decoding and PTP-synchronized multiroom audio.
- [raspi-play](https://github.com/N8WM/raspi-play) - `Free` · `AirPlay 2` — Raspberry Pi Zero 2 W receiver build guide based on Shairport Sync; the published step-by-step instructions are unfinished, so cross-check against current Raspberry Pi and Shairport documentation.

## Linux Audio Stack

- [PipeWire RAOP Sink](https://man.archlinux.org/man/extra/pipewire-zeroconf/libpipewire-module-raop-sink.7.en) - `Open Source` `Free` · `AirPlay 1` — PipeWire module for streaming Linux audio to AirPlay devices.
- [PipeWire RAOP Discover](https://docs.pipewire.org/page_module_raop_discover.html) - `Open Source` `Free` — PipeWire Zeroconf discovery module that finds AirPlay/RAOP devices and automatically creates RAOP sinks using the separate streaming module.
- [PipeWire AirPlay Toggle](https://extensions.gnome.org/extension/7652/pipewire-airplay-toggle/) - `Open Source` `Free` — GNOME Shell 45–50 quick-settings toggle for enabling or disabling RAOP device discovery in PipeWire (and PulseAudio since extension version 8); it does not implement AirPlay transport.
- [PulseAudio RAOP Modules](https://www.freedesktop.org/wiki/Software/PulseAudio/Documentation/User/Modules/#module-raop-discover) - `Open Source` `Free` · `AirPlay 1` — PulseAudio modules for discovering and sending audio to RAOP and AirPlay devices.

## Libraries and Protocol Implementations

- [airplay2-rs](https://github.com/lmcgartland/airplay2-rs) - `Open Source` `Free` · `AirPlay 2` — Alpha Rust audio sender library and terminal client for macOS and Linux, with AirPlay 1 fallback, PTP timing, and upstream-tested multiroom streaming; public API is unstable.
- [java-airplay-lib](https://github.com/serezhka/java-airplay-lib) - `Open Source` `Free` · `AirPlay 2` — Java library for creating AirPlay 2 servers that behave like Apple TV.
- [node-appletv](https://github.com/evandcoleman/node-appletv) - `Open Source` `Free` — Node.js library for controlling Apple TV devices over local network protocols. Remote control only; no AirPlay audio or video streaming.
- [AirPlay SDK](https://github.com/xfirefly/Airplay-SDK) - `Paid` — Commercial Android and Windows AirPlay receiver SDK and sample binaries; source-code licensing is offered for sale.
- [apsdk-public](https://github.com/air-display/apsdk-public) - `Open Source` `Free` — GPL-2.0 cross-platform C++ AirPlay receiver SDK with mirroring and video code; its required FairPlay submodule is private, so a public-source build cannot provide a working receiver on its own.
- [cliairplay](https://github.com/music-assistant/airplay-cli) - `Open Source` `Free` · `AirPlay 2` — Music Assistant's unified RAOP and native AirPlay 2 sender CLI, with HAP, real-time and buffered transport, PTP, scheduled group starts and MediaRemote metadata.
- [airplay2-rs (AirSend fork)](https://github.com/Pabldi08/airplay2-rs) - `Open Source` `Free` · `AirPlay 2` — AirSend-related fork of the Rust sender library; useful for comparing HomePod OS 27 group-ID parsing and timing fixes with upstream.

## Debugging and Discovery

- [Avahi](https://github.com/avahi/avahi) - `Open Source` `Free` — Official LGPL-2.1 Linux mDNS/DNS-SD (Bonjour-compatible) implementation for discovering AirPlay and RAOP services.
- [Discovery for macOS](https://apps.apple.com/us/app/discovery-dns-sd-browser/id1381004916) - `Free` — macOS DNS-SD browser (successor to Bonjour Browser) for inspecting AirPlay, RAOP, and other advertised network services.
- [Discovery for iPhone](https://apps.apple.com/us/app/discovery-dns-sd-browser/id305441017) - `Free` — iPhone-only App Store listing for a Bonjour/DNS-SD browser used to inspect AirPlay, RAOP and other advertised services.
- [Wireshark](https://www.wireshark.org/) - `Open Source` `Free` — Packet analyzer for inspecting mDNS, RTSP, RTP, HTTP, and TLS traffic around AirPlay sessions.
- [tcpdump](https://www.tcpdump.org/) - `Open Source` `Free` — Command-line packet capture tool for recording AirPlay discovery and streaming traffic before deeper analysis.
- [Auto Accept AirPlay Requests](https://github.com/duddu/auto-accept-airplay-requests) - `Open Source` `Free` — macOS helper that automatically accepts AirPlay receiver prompts for trusted local setups.
- [NQPTP](https://github.com/mikebrady/nqptp) - `Open Source` `Free` — PTP timing daemon used by Shairport Sync to provide clock information for AirPlay 2 audio; not a media sender or receiver.
- [python-zeroconf](https://github.com/python-zeroconf/python-zeroconf) - `Open Source` `Free` — Python mDNS and DNS-SD library for browsing and resolving AirPlay and RAOP service advertisements.
- [Home Assistant Apple TV integration](https://www.home-assistant.io/integrations/apple_tv/) - `Free` — Documentation for pyatv-based Apple TV and HomePod control, discovery and troubleshooting.

## Security Research

- [AirBorne by Oligo Security](https://www.oligo.security/blog/airborne) - `Free` — Research on vulnerabilities in AirPlay and the AirPlay SDK affecting Apple and third-party devices.
- [Apple Security Releases](https://support.apple.com/en-us/100100) - `Free` — Official Apple security update index for tracking fixes that may affect AirPlay, tvOS, HomePod, iOS, iPadOS, and macOS.
- [Apple Platform Security](https://support.apple.com/guide/security/welcome/web) - `Free` — Apple's security guide for understanding platform controls around local networking, pairing, and media services.

## Protocol Notes

- [AirPlay 2 Audio Sender Protocol — Unofficial Implementer RFC (Draft)](https://github.com/lmcgartland/airplay2-rs/blob/master/AIRPLAY_2_SPEC.md) - `Free` — Standalone, project-independent implementer guide for AirPlay 2 audio senders, covering Bonjour discovery and capabilities, pairing and authentication, control-channel setup, RTP audio, PTP timing, and multiroom. An unofficial reverse-engineering draft, not an Apple-published normative specification.

- [Emanuele Cozzi's AirPlay 2 Notes](https://emanuelecozzi.net/docs/airplay2/) - `Free` — Reverse-engineering notes covering AirPlay 2 receiver behavior and protocol details.
- [Unofficial AirPlay Protocol Specification](https://nto.github.io/AirPlay.html) - `Free` — Unofficial documentation of AirPlay and AirTunes behavior.
- [pyatv AirPlay Stream Documentation](https://pyatv.dev/development/stream/) - `Free` — Developer notes on pyatv's AirPlay and RAOP streaming support.
- [OpenAirPlay Unofficial AirPlay Specification](https://openairplay.github.io/airplay-spec/) - `Free` — Community protocol reference with discovery, capability and status bit tables, RTSP, RTP, pairing and mirroring notes; incomplete and unofficial.
- [pyatv Protocol Documentation](https://pyatv.dev/documentation/protocols/) - `Free` — Technical documentation of AirPlay, HAP, MRP and other Apple device protocols, including remote-control tunneling.
- [pyatv MRP DeviceInfoMessage schema](https://github.com/postlund/pyatv/blob/master/pyatv/protocols/mrp/protobuf/DeviceInfoMessage.proto) - `Free` — Protobuf definitions for device identity, group membership, cluster topology and tight synchronization metadata.
- [pyatv MRP UpdateOutputDeviceMessage schema](https://github.com/postlund/pyatv/blob/master/pyatv/protocols/mrp/protobuf/UpdateOutputDeviceMessage.proto) - `Free` — Protobuf definitions for output-device descriptors, parent groups, cluster composition and volume metadata.
- [Music Assistant AirPlay Provider Architecture](https://github.com/music-assistant/server/blob/dev/music_assistant/providers/airplay/README.md) - `Free` — Implementation notes for AirPlay route selection, stereo layouts, synchronized sessions, PTP and device pairing.
- [cliairplay Protocol and Architecture Reference](https://github.com/music-assistant/airplay-cli/blob/main/DESIGN.md) - `Free` — Detailed sender design covering RAOP, native AirPlay 2, encrypted RTSP, PTP, stream anchors and MediaRemote.
- [AirFlash Stereo and Audio Continuity Notes](https://github.com/Ding-Kyoma/AirFlash/blob/main/docs/audio-stereo-v3.md) - `Free` — Technical notes distinguishing native HomePod stereo from software channel mapping and documenting clock readiness, transport and recovery.
- [AirSend HomePod OS 27 Compatibility Discussion](https://github.com/Pabldi08/AirSend/issues/24) - `Free` — Developer reports on compound group identifiers, PTP timing, RTSP setup and live audio behavior on HomePod OS 27.
- [Autostream HomePod OS 27 User-Agent Compatibility](https://github.com/lo-tech-systems/autostream/issues/26) - `Free` — Public report of HomePod OS 27 connection failures resolved by changing the AirPlay User-Agent.
- [pyatv HomePod Stereo State Compatibility](https://github.com/postlund/pyatv/issues/2916) - `Free` — Public report of incorrect HomePod stereo-pair power-state metadata, including a confirmation on HomePod OS 27.2.1.
- [pyatv SRP Dependency Compatibility](https://github.com/postlund/pyatv/issues/2940) - `Free` — Public report of AirPlay remote-control tunnel failures caused by srptools 2.0.0 with pyatv 0.18.0, including a version-specific workaround.
- [Apple HomePod Stereo Pair Guide](https://support.apple.com/guide/homepod/set-up-a-homepod-stereo-pair-apd1ed62a52a/homepod) - `Free` — Official guide to creating, assigning left/right channels, and unlinking native HomePod stereo pairs.

## Historical Projects

- [Android2Apple4Music](https://github.com/MarcPelberg/android2apple4music) - `Open Source` `Free` — Archived GPL-3.0 Android sender for capturing permitted app audio (for example, Spotify) and playing it on HomePod or AirPlay-compatible receivers; Android playback-capture and DRM restrictions apply.
- [AirSonos](https://github.com/stephen/airsonos) - `Open Source` `Free` · `AirPlay 1` — Archived bridge that made Sonos speakers appear as AirPlay receivers.
- [ShairPort](https://github.com/abrasive/shairport) - `Open Source` `Free` · `AirPlay 1` — Original open-source AirPort Express emulator that influenced later AirPlay audio receivers.
- [ShairPlay](https://github.com/juhovh/shairplay) - `Open Source` `Free` · `AirPlay 1` — Early AirPlay audio server library with FairPlay-related work used by later receiver projects.
- [playfair](https://github.com/FD-/RPiPlay/tree/master/lib/playfair) - `Open Source` `Free` — FairPlay-related code bundled in RPiPlay and UxPlay lineage.

## Related Awesome Lists

- [Awesome Home Assistant](https://github.com/frenck/awesome-home-assistant) - Home automation tools and integrations that often overlap with AirPlay, Apple TV, and media routing.
- [Awesome Self Hosted](https://github.com/awesome-selfhosted/awesome-selfhosted) - Self-hosted services, including media servers and home-network tools.
- [Awesome Broadcasting](https://github.com/ebu/awesome-broadcasting) - Broadcasting, streaming, audio, and video tooling.
- [Awesome Audio Visualization](https://github.com/willianjusten/awesome-audio-visualization) - Audio analysis and visualization resources that pair well with media streaming experiments.
