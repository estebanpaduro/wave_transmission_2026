# Changelog

## 2026/11/30 – Precise statement of the inverse problem and levels of an answer
- `notes_carleman_transmission.tex`: new §1.5 "The measurement map and the levels of an answer": data, admissible class and measurement map Λ; single vs many measurements; uniqueness, stability (Lipschitz/Hölder/logarithmic) and reconstruction; Remark 1.3 (conditional stability, data norms, global results, role of the hypotheses); table placing the known results at their level.
- `notes_carleman_transmission.tex`: new intermediate target P5′ (uniqueness and Hölder stability in 𝒜_K without P2c), added to §2.3, the status table and Conjecture 2.1 discussion (d).
- `notes_carleman_transmission.tex`: the source term is now F (the letter f is reserved for a − b); (IP-a) points to §1.5; Organization updated.
- `README.md`: updated description of the note and of the open targets.

## 2026/11/30 – Literature review merged into the notes and retired
- `notes_carleman_transmission.tex`: added Li–Vogelius 2000 and Li–Nirenberg 2003 as the elliptic transmission-regularity references for P4; added item (e) to the discussion of Conjecture 2.1 (link to Carleman-based reconstruction, BdBEO2021); expanded the Burman–Preuss–van Beeck sentence; fixed the source-folder path in the first orange box.
- `notes_carleman_transmission.tex` bibliography: verified Alessandrini–Vessella, Castro–Zuazua, Fursikov–Imanuvilov, Fu 2006, Bellassoued 2004 (log), Tataru 1996 and Yamamoto 1999 (pages of the last still unconfirmed); corrected the Burman–Preuss–van Beeck title and author name; removed the "to be checked" notes.
- `literature_review.tex` declared superseded (to be moved to `archived/`); `README.md` and `claude.md` updated so the notes are the single working document.

## 2026/11/30 – Switch from _vN file versions to git
- Added `.gitignore`: excludes `archived/`, `references/`, all PDFs, LaTeX build files and editor backups.
- Updated `claude.md` and `README.md`: the manuscript is now a single file, `notes_carleman_transmission.tex` (renamed from `notes_carleman_transmission_v0.tex`), versioned with git and tagged at milestones.
- README: fixed the folder name and file layout, and marked `archived/` and `references/` as local-only.
