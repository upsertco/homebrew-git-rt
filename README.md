# homebrew-tap

Homebrew tap for upsertco's tools.

## perch

[perch](https://github.com/upsertco/perch) — a real-time terminal dashboard for git changes.

### Install

```bash
brew tap upsertco/perch
brew install perch
```

### Update

```bash
brew update
brew upgrade perch
```

### Uninstall

```bash
brew uninstall perch
brew untap upsertco/perch
```

## mash

[mash](https://github.com/upsertco/mash) — a terminal launchpad for Linear issues.

### Install

```bash
brew install upsertco/tap/mash
```

Give the full name: Homebrew takes that as trusting the formula, and won't
load one from a tap you haven't trusted. It builds the latest release from
source.

### Update

```bash
brew update
brew upgrade mash
```

mash's CI points `Formula/mash.rb` at each new release.

### Uninstall

```bash
brew uninstall mash
```
