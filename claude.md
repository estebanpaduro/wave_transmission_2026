# Instructions for this folder

## Versioning
This folder is a git repository, modified only by the owner. Claude does not run git here; the owner reviews and commits the changes.

- The main manuscript is `notes_carleman_transmission.tex`. Edit it in place: do not create versioned copies (`_v1`, `_v2`, …). History lives in git, and milestones are marked with tags (`v0`, `v1`, …).
- `archived/` and `references/` are local only and are not versioned (see `.gitignore`). Add new papers to `references/` as usual, but do not rely on them being in the repository.
- PDFs are never committed: compile them locally from the `.tex` sources.
- The manuscript is the single working document; `literature_review.tex` is superseded and lives in `archived/`. New literature goes into the related-work section of the notes.
- The manuscript uses an inline `thebibliography`, so it compiles without anything from `references/`. Keep it that way, or move any `.bib` file that becomes necessary to the root.

## Changelog
Every time we change this folder, add one entry at the top of `changelog.md` (root directory) in this format:

## YYYY/MM/DD – Brief description of the change
- first bullet describing the changes, also indicating files affected.
- second bullet if there are more changes that are thematically different from the previous ones
- add more bullet points as needed; this is a changelog, so keep the descriptions brief

At the end of each session, also suggest a short commit message summarising the changes.
