# wave_transmission_2026

Working folder for the inverse problem of recovering a **main coefficient that jumps across an interface** in the wave equation (transmission problem), using Carleman estimates and the Bukhgeim–Klibanov method. It revives an unfinished master's thesis (UTFSM, 2013; notes revised January 2016). Everything useful from the old material has been extracted, translated, corrected and merged into one working note.

## Layout

```
wave_transmission_2026/
├── notes_carleman_transmission.tex   ← main document (the single working document)
├── README.md
├── claude.md                         ← working instructions
├── changelog.md                      ← one entry per change
├── .gitignore
├── references/                       ← papers and bibliography (local only, not in git)
└── archived/                         ← original material, superseded by the note (local only, not in git)
```

## Versioning

The folder is a git repository. Only the `.tex` sources, the Markdown files and `.gitignore` are tracked.

- **One manuscript file.** `notes_carleman_transmission.tex` is edited in place; there are no `_vN` copies. Milestones are git tags (`v0` = the state of 19 November 2026).
- **Not tracked:** `archived/`, `references/`, every PDF (compile locally), LaTeX build files and editor backups. See `.gitignore`.
- **Self-contained source.** The manuscript uses an inline `thebibliography`, so it compiles from a fresh clone without `references/`.
- **Changelog.** `changelog.md` gets one short entry per change set (format in `claude.md`); commit messages carry the detail.
- **Comparing versions.** `latexdiff-vc --git -r v0 notes_carleman_transmission.tex` produces a marked-up PDF of the changes since tag `v0`.

### Main document: `notes_carleman_transmission.tex` (English, 30 pp.)
1. **Introduction:** motivation, model, inverse problems (IP-a) and (IP-p), **the transmission formulation (§1.4)**, **the measurement map and the levels of an answer (§1.5):** uniqueness, stability (Lipschitz, Hölder, logarithmic; conditional on a priori bounds), reconstruction, with a table placing the known results; related work (§1.6), aims.
2. **Main results and planned results:** standing assumptions and the class 𝒜_K with known jump ratio; **Theorems A–E** stated in full, each followed by a discussion of hypotheses, novelty and consequences; planned results P1–P6 and the intermediate target P5′ (uniqueness and Hölder stability in 𝒜_K, without observability) with explicit target statements, status and consequences; Conjecture 2.1 (Lipschitz stability, piecewise H¹ norm).
3. **First-order Carleman estimate with transmission conditions** (Thms A–C): Proposition 3.2 (now with τ²), Proposition 3.7 (localized), Lemmas 3.4–3.5.
4. **Two-parameter Carleman estimate for the Laplacian** (Thm E). Known.
5. **Two-parameter wave computations** (P1). Superseded by BIMO 2025, Thm 1.5.
6. **Towards Conjecture 2.1:** status table; literature results with theorem numbers; the Bukhgeim–Klibanov argument step by step (smooth template: BY2017 Thm 5.8); target statements P2a, P2b, Lemma 6.6 (= Thm D); roadmap.
7. Survey sections planned in the thesis but never written.
- **Appendix A:** equivalence of the weak and transmission formulations (proof).

Orange boxes mark points that are still open. Citation convention: Baudouin–Imba–Mercado–Osses 2025 is cited with its published numbering, which is the same as arXiv 2409.06260v1. Baudouin–Mercado–Osses 2007 is cited with the journal numbering (the same as arXiv 0804.1709v1). Bellassoued–Yamamoto 2017 is cited with the Springer numbering.

### Literature
The related-work section of the note (§1.6) is the maintained literature survey. The former `literature_review.tex` (Nov 2026) is superseded and kept in `archived/`: its useful content (regularity references for P4, the link to Carleman-based reconstruction, verified bibliographic data) was merged into the note on 2026/11/30.

### `references/` (local only, not in git)
| File | Content |
|---|---|
| `Baudouin_Imba_Mercado_Osses_2024_variable_jumps_arXiv2409.06260.pdf` | BIMO 2025 (Inverse Problems 41, 045007): Lipschitz stability for the potential with variable jumps. Source of Thm 1.5, Cor 2.5, Props 1.3, 2.1, 2.3 and §3. |
| `Baudouin, Mercado, Osses - 2007 - ….pdf` | BMO 2007 (Inverse Problems 23): two-parameter Carleman estimate (Thm 2), Props 1–3. |
| `Ervedoza_Imba_Mercado_Osses_2026_….pdf` | Observability with rough coefficients and interfaces (relevant for P2c). |
| `Mercado-Saucedo_2025_IPMS_cap27_wave_interface.pdf` | Survey chapter; lists the main-coefficient problem as open. |
| `978-3-031-87213-6.pdf` | Full IPMS 2024 proceedings; only chapter 27 is relevant. |
| `Bochra Riahi.pdf` | Riahi 2015: Hölder, two measurements, coefficient constant near Γ (Thm 1.1, Lemmas 2.4, 3.1). Checked. |
| `978-4-431-56600-7.pdf` | Bellassoued–Yamamoto 2017 book. §5.6, Thm 5.8: Lipschitz for the main coefficient (smooth), the template for Conjecture 2.1. |
| `Imanuvilov and Yamamoto - 2003 - ….pdf` | Hölder for the main coefficient in divergence form; Prop 2.1 (H⁻¹ Carleman), Prop 2.2 (first-order Carleman). |
| `Imanuvilov - 2002 - On Carleman estimates for hyperbolic equations.pdf` | H⁻¹ Carleman estimate (Thm 1.1). |
| `Bellassoued - 2004 - ….pdf`, `Bellassoued and Yamamoto - 2008 - ….pdf` | Lipschitz for the coefficient in **non-divergence** form (c²A). |
| `Bellassoued and Yamamoto - 2006 - ….pdf` | Logarithmic stability, arbitrary boundary observation (divergence form). |
| `Klibanov and Yamamoto - 2006 - ….pdf` | First Lipschitz result for a principal term (Thm 1, H² norm, full lateral Cauchy data). Lemma 2.3 (energy estimate), Lemmas 3.1–3.2 (Laplacian), 4.1–4.2 (first- and third-order). |
| `2609.30767v1.pdf` | Ma–Zhai 2026: simultaneous recovery of a smooth speed and initial displacement (Thm 1.1), following KY2006. Checked. |
| `paper-ip.pdf` | Benabdallah–Gaitan–Le Rousseau 2007 (HAL version): heat equation, piecewise constant diffusion coefficient; Thm 1.2 (Carleman with flux jump), Thm 2.9 (Lipschitz). No analogue of Prop 3.2. |
| `KdV-Inverse_BCCM-130207.pdf` | Baudouin–Cerpa–Crépeau–Mercado: principal coefficient of KdV. |
| `Klibanov_Timonov_2004_Thm2.2.4_pp45-49.pdf` | Pointwise Carleman estimate (template of the old two-parameter attempt). |
| `s00245-025-10270-6.pdf` | Louis-Rose–Perina–Tebou 2025 (Appl. Math. Optim. 91:71): 1-D transmission waves with coefficients varying up to the interface; Carleman estimates (Thm 1.4, weight with continuous flux, a(0) ≤ d(0)) and exact controllability. Cited in §1.6, P2c, Remark on 𝒜_K. Checked. |
| `2507.10012v3.pdf` | Kian–Liu 2025: c⁻²∂ₜ²u − Δu = 0 in ℝ³, piecewise constant speed on balls + unknown initial datum, one passive measurement (all t > 0); uniqueness (Thms 2.1–2.3), Hölder for one ball (Thm 2.4). Non-divergence form. Cited in §1.5 table, §1.6, P5′. Checked. |
| `2608.13670v1.pdf` | Oksanen–Rakesh–Salo 2026: fixed-angle scattering, smooth principal coefficients from finitely many plane waves; uniqueness. Cited in §1.6 (other frameworks). Checked. |
| `2408.15100v2.pdf` | Joseph 2024: first-order hyperbolic systems with a flat interface. Not cited (not relevant). |
| `1-s2.0-S0021999126003700-main.pdf` | Chen–Hu–Li 2026 (J. Comput. Phys. 562, 115017): smooth potential, Lipschitz via cut-off-free Carleman, PINNs. Not cited; the cut-off-free idea is cited via Huang–Imanuvilov–Yamamoto 2020 in P2c. |
| `referencias.bib` | BibTeX for all references (not used by the `.tex` files, which have inline bibliographies). |

**Still missing (optional):** Baudouin–de Buhan–Ervedoza–Osses 2021 (HAL hal-02458787).

### `archived/` (superseded; kept for provenance; local only, not in git)
The note's grey source tags refer to these:
- `01_notas_2016/`: N16, the consolidated January 2016 notes (Spanish, converted to UTF-8).
- `02_borrador_tesis_2013/`: T13, the modular 2013 thesis draft; `trabajo_propios_planteamiento.tex` has the original problem statement.
- `03_manuscritos_transcritos/`: MS, LaTeX transcription of the 5 handwritten pages, plus the original scans in `escaneos/`. This is the only faithful record of what the handwritten pages say; the note has the corrected versions.
- `04_documentos_tesis/`: DOC, the thesis registration form and summaries (2013).
- `progress_report.tex/.pdf`: merged into §6 of the note.
- `literature_review.tex`: superseded by the related-work section of the note (2026/11/30).

Do not reuse the old state-of-the-art text in `01`/`02`: it partly translates the introduction of Baudouin–Mercado–Osses 2007.

## Current status (November 2026)

**Proved:** the transmission formulation; the first-order Carleman estimate with transmission conditions (n ≥ 2, gain τ², the power needed to close the argument) and its localized version; the jump ratio a₁/a₂ on Γ is fixed by the data, so (IP-a) is posed with a known ratio; the sign condition forces ∂_ν u₀ ≠ 0 on Γ; an initial datum near Γ for any jump ratio.

**Taken from the literature:** the hyperbolic Carleman estimate, the kinetic-energy term, the two-weight argument and the weight properties, all from Baudouin–Imba–Mercado–Osses 2025. The structure of the stability proof follows Bellassoued–Yamamoto 2017, Theorem 5.8.

**Checked against full texts (Nov 2026):** Riahi 2015's first-order estimate assumes a − b = 0 near Γ, and Benabdallah–Gaitan–Le Rousseau 2007 have piecewise constant unknowns, so Proposition 3.2 is new. The Hölder exponent in Imanuvilov–Yamamoto 2003 and Riahi 2015 comes from bounding cut-off terms a priori; Lipschitz needs control of those terms: an energy estimate with full lateral Cauchy data (Klibanov–Yamamoto 2006) or an observability inequality (BY2017 §5.6).

**Open, in order of priority:**
1. P2b, the H¹ first-order estimate with transmission: involved, and the main difficulty (smooth case: BY2017 Lemma 5.5).
2. P2a, the potential-energy estimate at t = 0: probably easy; the only new interface term has a favourable sign because K < γ (smooth case: BY2017 (5.89)–(5.91)).
3. P2c, observability for the transmission problem with variable jumps: in the literature for a₁ ≥ a₂ (Lions 1988); state it precisely. Easy fallback with Dirichlet and Neumann data on all of ∂Ω: an energy estimate (KY2006 Lemma 2.3).
4. P3, an initial datum for two weights in the interior: moderate; fallback is several measurements (BY2017 Cor 5.1).
5. P4, regularity: can be assumed, as in the literature.

Intermediate milestone: **P5′**, uniqueness and Hölder stability in 𝒜_K, needs P2a, P2b, P3 and P4 but not P2c.

## Original material
`archived/material_magister/` holds the untouched original files: LaTeX sources, backups, OneNote notebooks and quantum-control photos (another project). Everything relevant from it has been extracted into the numbered folders of `archived/`. `estado_arte.tex` (2012–13 paper summaries) has been reviewed; its content is covered by the note.
