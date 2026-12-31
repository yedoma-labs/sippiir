# Security Policy

## Supported Versions

Only the [latest release](https://github.com/yedoma-labs/sippiir/releases/latest) receives fixes.

## Reporting a Vulnerability

Please report security issues privately with the ["Report a vulnerability"](https://github.com/yedoma-labs/sippiir/security/advisories/new) form on GitHub. Do not open a public issue for security problems.

Please include:

- a description of the vulnerability
- steps to reproduce it
- the potential impact
- a suggested fix, if you have one

Remove user names and private paths from the output before you attach it.

## Security Model

`sippiir` runs with your rights on your own machine and opens no network connection.

- **Reading:** `scan` changes nothing. It starts `du` to measure sizes and `git` to see what a repository ignores, with Git's `core.fsmonitor` turned off, so that a repository's own configuration cannot start a program that way.
- **Cleaning up:** `clean` moves directories to the trash and never deletes them itself. It offers `safe` entries only, and asks first unless you pass `--yes`.
- **Projects:** a directory in a project is `safe` only if Git ignores it and tracks no file in it.
- **Symbolic links** are never followed when looking for projects, and never moved.
- **Dependencies:** the program links only Blood's standard library.
- **Releases:** the macOS programs are signed and notarized from version 0.1.1 on. `SHA256SUMS` lists the checksums of all programs.

## Known Limitations

- **Changes in between:** `clean` works with what the scan found. Files that a program adds to a directory between the scan and your answer move along with it.
- **Helper programs:** `du`, `git` and, on Linux, `gio` are looked up on your `PATH`.
- **Blood is pre-alpha:** the program is built with [Blood](https://github.com/anomalyco/blood), which is young and changes quickly.
