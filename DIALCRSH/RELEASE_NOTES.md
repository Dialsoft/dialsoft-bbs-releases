# DIALCRSH release notes

> Crash tracker: reads the BBS crash logs and names the likely culprits
>
> By Marc (Dialsoft) and Claude (Anthropic AI).

Newest first. Each `## vX.Y` section becomes a GitHub release (zip + Setup.exe)
and is shipped inside the package as DIALCRSH.RLN.

## v1.3 (2026-12-20) Support file, test suite, fixes

New
- Every run now also writes a support file, DIALCRSH_SUPPORT.TXT, next to
  the report. Send that one file to Claude for analysis. It holds the
  summary, the reasoning for each crash group, your notes, the full crash
  history, and the raw details of the 50 newest crashes (loaded modules,
  call chain and top of stack). It can include user IDs and IP addresses
  that were in memory at crash time.
- New /SUPPORT option to pick a different support file name.
- New hint for crashes inside the audit trail writer (shocst): it takes
  printf-style text, so text with % in it or missing values makes it read
  past the end of memory. This fits the long-running nightly crash.
- Automatic test suite that runs on every build; nothing is packaged
  unless it all passes:
  - 75 unit checks on parsing, blame rules, hashing and HTML escaping.
  - 300+ checks running the real program on test crash logs: report,
    history, support file, options, upgrades from older history files.
  - 250 damaged or hostile log files (cut short, scrambled, huge lines,
    random bytes) that must never crash it, run with memory checking on.
  - Versions, credits, sources and installer rules checked.
- Readme: new TESTING, SOURCES and CREDITS sections. The source code
  names the documents it relies on.
- The source code, build script and installer script are fully commented.

Fixed (all found by the new tests)
- Starting DIALCRSH with no options (double-click) could write past the
  end of a small list in memory once it found the logs. On Windows this
  could crash it or damage its memory.
- A crash log cut off in the middle of a header line could make it read
  past the end of the line.
- An empty history no longer trips an undefined call when sorting.
- Crash ids now use the correct FNV-1a hash (one digit of its starting
  constant was missing). History files from v1.1 and v1.2 are converted
  automatically, so no crash is counted twice.

- The uninstaller also removes the support file.

## v1.2 (2026-12-19)

- When started with no options (double-click, shortcut or the installer's
  "Scan now" box) it now always works from its own folder, so it finds the
  BBS logs and its history wherever it is launched from.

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
