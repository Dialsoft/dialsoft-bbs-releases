# DIALCRSH release notes

> Crash tracker: reads the BBS crash logs and names the likely culprits

Newest first. Each `## vX.Y` section becomes a GitHub release (zip + Setup.exe)
and is shipped inside the package as DIALCRSH.RLN.

## v1.1 (2026-12-19)

- Now a single standalone DIALCRSH.EXE. Nothing to install: it uses only
  files already built into Windows. The Python version is retired.
- Double-click to run. With no options it reads GALEXCEP.OUT, GALCAT.OUT
  and wgserver.out from its own folder and the BBS root (..\), then opens
  the report in your browser.
- History moved from DIALCRSH.JSN to DIALCRSH.DAT (plain text), created on
  the first run.
- The window stays open with "Press Enter to close" when started by
  double-click, so messages can be read.
- New /NOOPEN option to skip opening the browser (for nightly events).
- Options now work with either /OPTION or --option.
- Choice of a zip or a Windows installer (DIALCRSH-v1.1-Setup.exe),
  installs only inside the BBS folder, with an uninstaller.
- Known limit: built and tested off Windows; the first run on the BBS is
  the first real Windows run.

## v1.0 (2026-12-19)

- First version (Python script, needed Python installed).
- Reads Worldgroup exception dumps (GALEXCEP.OUT, GALCAT.OUT) and memory
  maps (wgserver.out).
- Finds the module each crash happened in and the module that called it,
  and groups crashes that share a root cause.
- Keeps a history so crashes stay on record after the .OUT files are
  cleared; re-running never counts a crash twice.
- HTML report: likely culprits with scores, crash signatures, crashes per
  month and by hour, full call chains, and module versions seen.
- /NOTE lets you attach your own note to a culprit (e.g. "patched 12/2026").
