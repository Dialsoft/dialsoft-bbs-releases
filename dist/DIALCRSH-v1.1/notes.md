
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

