# sippiir

Finds what mobile and web development leaves on your disk: Gradle and Kotlin/Native caches, Xcode DerivedData,
simulators, emulators, `node_modules`, build directories and package manager caches.

*Sippiir* (сиппиир) is Sakha for broom.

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

`sippiir scan` looks at well-known locations in your home directory. Name directories to look through the projects in
them too. `--all` lists entries smaller than 10 MB, `--json` is for scripts.

**It only reads.** There is no command to delete anything yet.

## Building

Needs [Blood](https://github.com/anomalyco/blood) 0.0.28.

```sh
blood check && blood lint && blood test
blood build sippiir.main --release -o sippiir
```

## License

MIT
