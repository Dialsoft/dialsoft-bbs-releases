# DIALICON release notes

> World Map for RIP: fills in the icons that are missing on Worldgroup's RIP screens
>
> By Marc (Dialsoft) and Claude (Anthropic AI).

## v1.1.1 (2026-12-24) The BBS does it

> The BBS now gives callers the map. Nobody copies icons by hand.

- **The welcome screen draws the world map** with RIP commands and has the
  caller's terminal save it as WORLD-1, WORLD-2 and WORLD-3. The main menu and
  every other stock RIP screen then find their icons.
- **New installer**, made with the Dialsoft installer kit. It changes the RIP
  welcome screens in WGSMAJOR.MSG (HELLO and HELLOGN), saves a copy of the
  file first, and leaves every other text and setting as it was.
- **New uninstaller** that puts the stock welcome screens back.
- A welcome screen you designed yourself is never touched; Setup tells you.
- The map was redrawn so that it can be sent as drawing commands, about 8 KB.
- WGSRIP.ICN is gone. It was only for Worldgroup's custom icon library, which
  is no longer needed.

## v1.0 (2026-12-24) First version

> Three replacement icons for callers to copy into their terminal

- New WORLD-1.ICN, WORLD-2.ICN and WORLD-3.ICN in the stock sizes.
