# Beluga for Homebrew

[Beluga](https://github.com/beluga-labs/beluga) runs Claude Code across your projects, one worktree per task.

## Mac app (Apple silicon)

```sh
brew install --cask beluga-labs/beluga/beluga
```

Beluga isn't notarized by Apple yet, so macOS stops its first launch. Open it once, then go to **System Settings › Privacy & Security** and click **Open Anyway**. The app updates itself after that.

## The `beluga` command (Mac and Linux)

For a computer that stays on, with no window: a Linux server, a home PC or a Mac mini.

```sh
brew install beluga-labs/beluga/beluga-server
beluga setup
```

Update it with `brew upgrade beluga-server`.

---

Each Beluga release updates this tap by itself.
