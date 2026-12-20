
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

