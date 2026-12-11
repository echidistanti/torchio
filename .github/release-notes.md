First release of Torchio, a desktop app that shrinks comic archives (CBZ, CBR, ZIP, RAR, EPUB) for e-readers and tablets.

Torchio is a fork of [cbz-tools-optimizer](https://github.com/cbz-tools/cbz-tools-optimizer) 0.3.2 by cbz-tools: the engine that resizes and re-encodes the pages is theirs. Torchio replaces the original Windows-only GUI with a new window that runs on Windows and Linux, and adds one thing to the engine: lossy WebP output, alongside JPEG, lossless WebP, AVIF and PNG.

**Downloads**

- `torchio-0.1.0-windows-x64-setup.exe`: per-user installer, no administrator rights.
- `torchio-0.1.0-windows-x64.7z`: portable.
- `torchio-0.1.0-linux-x86_64.AppImage`: Linux x86-64, with update information for Gear Lever and AppImageUpdate (the `.zsync` file goes with it).

**Status.** Linux has been tested under a virtual display only, and Windows not yet on a real machine: both are *testing* until tried on real desktops. On Linux under Wayland, dropping files on the window does not work; use *Add Files…* or paste the paths with Ctrl+V (see the README).
