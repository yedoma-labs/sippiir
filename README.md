# sippiir

Finds what mobile and web development leaves on your disk: Gradle and Kotlin/Native caches, Xcode DerivedData,
simulators, emulators, `node_modules`, build directories and package manager caches. Cleans up what you choose.

*Sippiir* (сиппиир) is Sakha for broom.

```sh
brew install yedoma-labs/tap/sippiir
```

```console
$ sippiir scan ~/Development
     SIZE  CHANGED  CARE   WHAT                  PATH
   7.1 GB    today  check  Xcode archives        ~/Library/Developer/Xcode/Archives
   3.1 GB       1d  safe   pnpm store            ~/Library/pnpm/store
   910 MB       1d  safe   node_modules          ~/Development/shop/node_modules
...
```

- `safe` entries are downloaded or built again when needed.
- `check` entries may hold something you want to keep, such as the debug symbols of a released app.

`sippiir scan` only reads. It looks at well-known locations in your home directory; name directories to look through
the projects in them too. `--all` lists entries smaller than 10 MB, `--older 30` only what did not change for 30 days,
`--json` is for scripts.

## Cleaning up

```sh
sippiir clean ~/Development
```

lists the `safe` entries with numbers and asks which of them to move. `--yes` moves all of them without asking.

- Everything goes to the trash, nothing is deleted directly. **The space is free once you empty the trash.**
- `check` entries are never offered.
- In projects, a directory is `safe` only if Git ignores it and tracks no file in it. Without Git it is `check`.
- Quit running builds, Xcode and Gradle daemons first. The next build downloads what it needs again.

Dates are those of a directory and what lies directly in it, not of every file below. Files that several entries share
through hard links count in each of them.

Needs macOS 15 or newer, or Linux with `gio` (Homebrew installs it).

## Building

Needs [Blood](https://github.com/anomalyco/blood) 0.0.28.

```sh
blood check && blood lint && blood test
blood build sippiir.main --release -o sippiir
```

## License

MIT
