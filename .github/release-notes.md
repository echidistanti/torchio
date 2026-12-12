Torchio 0.1.1 fixes what an audit of 0.1.0 found. Upgrading is recommended; settings are kept.

**Fixes**

- **Closing the window during a run** no longer leaves a hidden partial file (`.cbz-opt-….work`) next to your comics: Torchio stops the run first, then closes.
- **Adding a folder again** leaves out the files an earlier run wrote there (such as `Volume 1_new.cbz`), so they are not optimized a second time. A file you pick on its own still goes in.
- **Keep** with resizing: lossy WebP pages stay lossy, at the quality setting. Before, they were re-encoded lossless and came out larger.
- When a run makes files larger, the summary now says *larger* instead of a negative *smaller*.
- Command-line tool: `--help` now says that `--quality` also sets lossy WebP.

**Downloads**

- `torchio-0.1.1-windows-x64-setup.exe`: per-user installer, no administrator rights.
- `torchio-0.1.1-windows-x64.7z`: portable.
- `torchio-0.1.1-linux-x86_64.AppImage`: Linux x86-64, with update information for Gear Lever and AppImageUpdate (the `.zsync` file goes with it).

**Status.** Linux: tried on a real desktop, works. Windows: built and packaged by GitHub Actions, not yet tried on a real machine, so it stays *testing* until then.

Torchio is a fork of [cbz-tools-optimizer](https://github.com/cbz-tools/cbz-tools-optimizer) by cbz-tools; see the README for why.
