# Homebrew tap for RegexPilot

![RegexPilot](screenshot.png)

[RegexPilot](https://regexpilot.com/) is a visual regex editor, builder and tester for Mac. It draws your pattern, runs it on the real engines of 21 languages, and works offline.

## Install

```bash
brew install --cask kristofp/regexpilot/regexpilot-2
```

Needs a Mac with Apple silicon (M1 or later) and macOS 14 or later.

JavaScript and TypeScript are free. All 21 languages are free for 30 days, then €19 once.

## From version 1

Homebrew no longer offers version 1. An installed version 1 keeps working, and `brew upgrade` leaves it alone.

To move to version 2, first run `brew uninstall --cask regexpilot`; your settings and patterns stay. A license for version 1 does not unlock version 2.
