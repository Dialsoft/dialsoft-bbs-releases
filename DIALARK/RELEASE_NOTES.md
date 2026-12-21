# DIALARK release notes

> Brick Storm: a real-time ANSI brick-breaker game with power-ups and high scores
>
> By Marc (Dialsoft) and Claude (Anthropic AI).

Newest first. Each `## vX.Y` section becomes a GitHub release (zip + Setup.exe)
and is shipped inside the package as DIALARK\DIALARK.RLN.

## v0.1 (2026-12-21) First release

New
- Brick Storm, a real-time ANSI brick-breaker door for The Major BBS v10:
  paddle, ball, 16 original levels, coloured, steel, titan, wall and
  bomb bricks.
- Nine power-up capsules: Wide paddle, Slow ball, Glue, Multi-ball,
  Zappers, Extra paddle, Fireball, and the bad Narrow and Fast.
- Smooth play over telnet: half-block graphics, only the changed parts
  of the screen are sent, never more than the caller's line can take.
- Title screen with a big block-letter title, menu and top players;
  all-time and this-month high score tables; how-to-play screen.
- Sysop settings screen (S on the title screen) with 44 options: paddles,
  speeds, paddle mode, every power-up, scores, theme, frame style, title,
  time limit, idle pause, starting level choice, key to play.
- Your own levels in DIALARK\DIALARK.LVL (checked line by line; falls
  back to the built-in levels if anything is wrong).
- Pages held off during a game; games pause by themselves when the
  caller stops pressing keys.
- Fail-safe start: a mismatched DIALARK.MSG, bad data folder, broken
  level file or damaged score file never stops the BBS.
- Setup.exe installer with uninstaller, or a plain zip.
