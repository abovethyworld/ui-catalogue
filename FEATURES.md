# UI Catalogue — Fork Index

## What this repository is

This repository is a fork of [Danil0v3s/ui-catalogue](https://github.com/Danil0v3s/ui-catalogue), kept by decision on December 23, 2026.

It is a catalogue of user interface designs and related assets, as maintained by the upstream project.

## Upstream content

The upstream project's code and README are untouched and remain upstream's. Nothing in this fork modifies, replaces, or relicenses upstream files.

Current upstream root entries include the catalogue, creators, data, gallery, media, output, raw, scripts, and tags directories, along with `index.html`, `llms.txt`, `AGENTS.md`, `CLAUDE.md`, `LICENSE`, `README.md`, `.gitignore`, and the `.claude` directory.

## Our additions

Only two additions are maintained in this fork:

| Path | Purpose |
| --- | --- |
| `FEATURES.md` | This index: what the fork is, what is upstream's, and what was added. |
| `tools/check-structure.sh` | Structure guard for the repository root. |

## Structure guard

`tools/check-structure.sh` keeps new files from landing loose at the repository root. It compares the root entries against an allowed list made up of the current root entries plus `FEATURES.md` and `tools`. Any other root entry fails the check and is named in the output.

Run it from anywhere in the repository:

```bash
bash tools/check-structure.sh
```

New content belongs inside an existing directory, or in a new directory added to the allowed list in the guard at the same time.
