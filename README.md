<div align="center">

<img src="crates/torchio/assets/icon-128.png" alt="Torchio" width="96" height="96">

# Torchio

**Shrinks comic archives for e-readers and tablets. Windows and Linux, built on [cbz-tools-optimizer](https://github.com/cbz-tools/cbz-tools-optimizer).**

[![Release](https://img.shields.io/github/v/release/echidistanti/torchio?color=7c4dff)](https://github.com/echidistanti/torchio/releases/latest)
[![CI](https://github.com/echidistanti/torchio/actions/workflows/ci.yml/badge.svg)](https://github.com/echidistanti/torchio/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Platform: Windows and Linux](https://img.shields.io/badge/platform-Windows%20%C2%B7%20Linux-2b2d31.svg)](#install)

<img src="docs/window.png" alt="Torchio with four comics in the list: one done, one in progress, two waiting" width="760">

</div>

Drop in a pile of CBZ, CBR or EPUB files, pick the device you read on, press Optimize: every page is scaled down to fit that screen and re-encoded, and a new, smaller archive is written next to the original. How much smaller depends on the scans; the original project reports a 9.0 GB library going down to 588 MB.

The work is done by the engine of [cbz-tools-optimizer](https://github.com/cbz-tools/cbz-tools-optimizer), a fast, careful Rust library by cbz-tools; Torchio is its desktop window. The look follows my other apps, [Camallo](https://github.com/echidistanti/camallo) and [Stiva](https://github.com/echidistanti/stiva), and the layout follows Apple's Human Interface Guidelines on usability.

## Based on cbz-tools-optimizer

This repository is a fork of [cbz-tools/cbz-tools-optimizer](https://github.com/cbz-tools/cbz-tools-optimizer) (MIT), forked at version 0.3.2.

- **From the original:** the engine (`crates/core`) and the command-line tool (`crates/cli`). Every resize, encode and archive rule is theirs, and so is the credit for its speed. The original's own documentation of formats and options is in [its README](https://github.com/cbz-tools/cbz-tools-optimizer#readme).
- **Changed in the engine:** one addition, lossy WebP output at the common quality setting (`--output-format webp-lossy` in the command-line tool). The original writes WebP only lossless.
- **Removed:** the original Windows GUI (GPUI Kit) and its launcher, which existed to unpack `dav1d.dll` at run time.
- **Added:** `crates/torchio`, a new window in egui that runs on Windows and Linux (macOS later); dav1d linked into the program, so it is one file with no DLL; a Linux AppImage; a Windows installer.

Changes to the engine are kept small so that new versions of the original can be merged in.

## Features

- **Input:** ZIP, CBZ, RAR, CBR and image EPUB. RAR, CBR and EPUB come out as CBZ.
- **Page size:** iPad, iPad Air, iPad Pro, Kindle, HD, Full HD, 4K, a custom box, or Original (no resizing, format conversion only). Pages are only ever scaled down.
- **Image format:** JPEG or WebP with a quality setting, WebP lossless, AVIF, PNG, or Keep (each page keeps its format). On a 30-page test comic at quality 85, WebP came out at 3.2 MB against JPEG's 5.7 MB, as fast. Animated GIF and WebP pages become animated WebP with their timing kept.
- **A list, not a wizard.** Add files, folders (with subfolders) or pasted paths; each row shows its pages as they are done, then the size before and after. Stop at any time: finished files stay, unfinished ones are cleaned up.
- **The originals are never touched.** The new file gets an ending (`_new` by default) or goes to another folder; if one with that name is already there it is skipped, replaced or kept beside, as you choose. Torchio refuses a setting that would write over the original.
- Everything else (resize filter, processor cores, animated pages) is under *Customize*. Settings are remembered.

## Install

Download from the [latest release](https://github.com/echidistanti/torchio/releases/latest):

- **`torchio-<version>-windows-x64-setup.exe`**: installs for your user only, no administrator rights. On uninstall it asks whether to remove the settings too; it never touches your comics.
- **`torchio-<version>-windows-x64.7z`**: portable, `torchio.exe` and the license texts.
- **`torchio-<version>-linux-x86_64.AppImage`**: one file for Linux x86-64. `chmod +x` it and run it. It carries its update information (`gh-releases-zsync`), so Gear Lever, AppImageUpdate and similar tools see new releases and fetch only what changed.

**Requirements.** Windows 11, 64-bit (Windows 10 may work; not checked). Linux x86-64 with glibc 2.35 or newer (Ubuntu 22.04, Debian 12, Fedora 36 or later), X11 or Wayland, OpenGL 3.3, and `xdg-desktop-portal` for the file dialogs, which every mainstream desktop has. AppImages need FUSE 2 (`libfuse2`), or start it with `--appimage-extract-and-run`.

Torchio is not code signed: SmartScreen may ask you to confirm (*More info → Run anyway*).

## Using it

1. Add comics: *Add Files…* (`Ctrl+O`), *Add Folder…* (`Ctrl+Shift+O`), paste paths copied from a file manager (`Ctrl+V`), drop them on the window (not under native Wayland, see below), or pass them on the command line.
2. Choose a **Page Size** and an **Image Format**. JPEG at 85 is the original project's default and a good start; WebP makes smaller files if your reader opens it. Ticking *Lossless* under WebP keeps the pages exact.
3. *Optimize* (`Ctrl+Enter`). *Stop* (`Esc`) ends the run after the pages in progress.

`Ctrl +` and `Ctrl −` make the whole window larger or smaller; the size is remembered.

**About the boxes.** The sizes are the original project's, and they are boxes a page must fit inside, width × height. iPad, iPad Air, iPad Pro, HD, Full HD and 4K are landscape boxes, so a portrait page is limited by the height: an iPad box makes a tall page 1536 pixels high. Kindle is a portrait box. For anything else, use *Custom*.

## Data and privacy

The settings are one file: `%APPDATA%\torchio\settings.json` on Windows, `~/.config/torchio/settings.json` on Linux. No accounts, no telemetry, no network at all.

## What I have tested

- **Linux:** the automated tests, and the window under a virtual display on Ubuntu 24.04: adding files and folders, a run on a 30-page test CBZ (34 MB → 5.7 MB), a damaged file failing with its reason, Stop, and the keyboard shortcuts. The AppImage is marked *testing* until I have run it on a real desktop.
- **Windows:** the release is built by GitHub Actions. *Not yet tried on a real machine.*
- **macOS:** not built yet. The code has nothing Windows- or Linux-only in the way, the build is what is missing.

## Troubleshooting

- **Dropping files on the window does nothing (Linux).** Under Wayland the window library does not receive dropped files; only X11 does. Use *Add Files…*, or copy the files in your file manager and press `Ctrl+V` in Torchio. To get dropping back, start Torchio with `TORCHIO_X11=1`, which opens it through XWayland (on COSMIC such windows have been seen to flash now and then).
- **A file fails.** Its row says why, in the engine's words. Damaged archives and archives that are not really what their extension says are the usual cause.
- **The AppImage does not start.** Install `libfuse2` (`libfuse2t64` on Ubuntu 24.04), or run it with `--appimage-extract-and-run`.

## Building from source

Rust (stable), CMake and NASM for libjpeg-turbo; SVT-AV1 is downloaded prebuilt by its crate. dav1d comes either from the system (`libdav1d-dev`, `dav1d-devel`) or from its sources (needs Meson and Ninja):

```sh
cargo run -p torchio                                         # debug build, using the system's dav1d
cargo test -p torchio -p cbz-tools-optimizer-core
SYSTEM_DEPS_DAV1D_BUILD_INTERNAL=always SYSTEM_DEPS_DAV1D_LINK=static \
  cargo build --release -p torchio                           # as the releases are built
packaging/linux/build-appimage.sh 0.1.0                      # then: dist/torchio-0.1.0-linux-x86_64.AppImage
```

On Windows use the MSVC toolchain; `scripts/windows-dav1d.ps1` sets up dav1d with vcpkg, as the release workflow does.

**Releases are built by GitHub.** Pushing a tag like `v0.1.0` runs `release.yml`: it builds `torchio.exe`, the 7z and the installer ([Inno Setup](https://jrsoftware.org/isinfo.php)) on Windows and the AppImage with its `.zsync` on Ubuntu 22.04, and leaves them in a draft release to be published by hand. `ci.yml` builds both and runs the tests on every push.

## License

MIT, see [LICENSE](LICENSE): © 2026 cbz-tools for the original project, © 2026 echidistanti for Torchio. The codecs linked into the program (libjpeg-turbo, libwebp, SVT-AV1, dav1d) and their licenses are listed in [THIRDPARTY_LICENSES.md](THIRDPARTY_LICENSES.md).
