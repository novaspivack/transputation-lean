# transputation-lean


## Research Program

This repository is part of the **Reflexive Reality** research program by [Nova Spivack](https://www.novaspivack.com/).

**What this formalizes:** Papers 76–77 of the NEMS suite (formal theory of transputation; DSAC as a realization of transputation).

| Link | Description |
|---|---|
| [Research page](https://www.novaspivack.com/research/) | Full index of all papers, programs, and Lean archives |
| [Full abstracts](https://novaspivack.github.io/research/abstracts/#nems-76) | Complete abstracts for Papers 76–77 |
| [Zenodo program hub](https://doi.org/10.5281/zenodo.19429270) | Citable DOI hub for the NEMS program |
| [Complete GTE Framework](https://doi.org/10.5281/zenodo.20560550) | Paper 48 — connects transputation to the UGP Physics program |

All results are machine-checked in Lean 4 with a zero-sorry policy on proof targets.
See [MANIFEST.md](MANIFEST.md) for the sorry audit (if present).

---

Machine-checked theorem artifact for **Paper 76: A Formal Theory of Transputation** and interface layer for **Paper 77: DSAC as a Realization of Transputation**.

## Role

- **Paper 76:** Formalizes the theorem spine: closure-forced internal adjudication, diagonal non-total-effectiveness, classification, no-collapse.
- **Paper 77:** Uses the `Interfaces/` layer (Realization, DSAC) for mapping DSAC to realization criteria.

## The Transputation Classification Theorems

Beyond the non-collapse lower bound (transputation is not total-effective computation), the library locates transputation's decision content exactly: on the diagonal fragment it has the Turing degree of the halting problem — **above total computation, strictly below hypercomputation**. The adjudicator is a trial-and-error procedure in Putnam's sense (Putnam, *J. Symbolic Logic* 30 (1965) 49–57; Gold, *ibid.* 28–48): its stage answers converge to the correct adjudication after finitely many revisions, but no internal procedure can certify when convergence has occurred (no computable convergence modulus — see `no_computable_convergence_modulus` in nems-lean).

The physics premises enter as **named structures, never as bare axioms**:

| Premise | Lean structure | Module |
|---------|----------------|--------|
| Σ₁ record-truth (finite-witness records) | `Sigma1RecordTruth` | nems-lean `NemS/Diagonal/Premises.lean` |
| Effective candidate enumeration | `EffectiveCandidateEnumeration` | `Transputation/Core/Premises.lean` |
| Finite adjudication sector + coherence + MDL-conservativity | `FiniteAdjudicationSector` | `Transputation/Core/Premises.lean` |
| Π₁ admissibility / Σ₁ refutation | `Pi1Admissibility` | `Transputation/Core/Premises.lean` |
| Record readout (branch truth-bit labeling) | `RecordReadout` | nems-lean `NemS/Diagonal/Premises.lean` |

Main theorems (all zero sorry, zero custom axioms):

- **`pt_diagonal_manyOne_degree_halting`** (`Transputation/Theorems/DiagonalDegree.lean`) — under `Sigma1RecordTruth` + `RecordReadout`: record-truth is many-one equivalent to the halting predicate, and the adjudicator's readout label is many-one equivalent to record-truth on the diagonal encode-image. This pins the many-one degree of the diagonal adjudication content at the halting degree.
- **`pt_limit_computable`** (`Transputation/Theorems/LimitComputability.lean`) — under the `AdjudicationPremiseBundle` (effective enumeration, Π₁ admissibility, finite sectors) **and the named `StageConvergence` hypothesis**, there is a total computable stage function `g` with `lim_s g(w,s) = pTop w` on every record: sector-valued adjudication is limit-computable. *Conditionality disclosed:* the eventual stabilization of the stage construction is supplied as the named hypothesis `StageConvergence`, and the mind-change bound (≤ 2(k_w − 1) revisions) as the named hypothesis `MindChangeBounded`; neither is yet derived in Lean from the stage construction itself.
- **`pt_diagonal_degree_halting`** (`Transputation/Theorems/DiagonalDegree.lean`) — the bundle theorem (`DiagonalAdjudicationBundle`): the many-one degree identification and the limit-computable stage sequence, together, under the full named premise set.

Read together with nems-lean's `rt_sigma1_complete_on_diagonal` and `no_computable_convergence_modulus`, the classification says: transputation's diagonal decision content is exactly as informative as the halting problem (degree 0′) and exactly as tame as a finitely-revisable guesser — lawful but non-algorithmic, with no certified halting decisions extractable from finitely many adjudication events.

## Dependencies

- **nems-lean** (primary) — NemS, MFRR, Diagonal barrier, ChoicePoints, PSCBundle
- **mathlib** (via nems-lean)

## Build

```bash
lake update
lake exe cache get   # download pre-built Mathlib .olean files (strongly recommended)
lake build
```

## Structure

```
Transputation/
├── Core/       — Frameworks, Computation, Choice, Internality, Diagonal, Definitions, Premises
├── Theorems/   — ComputationSufficiency, ForcedAdjudication, DiagonalBarrierBridge, NoCollapse,
│                 Classification, LimitComputability, DiagonalDegree
├── Taxonomy/   — Nondeterminism, Oracle, Interactive, Hyper
└── Interfaces/ — Realization, DSAC, ScenarioWitnesses
```

`Interfaces/Realization.lean` defines the six realization criteria; `Interfaces/DSAC.lean` defines the DSAC schema and proves `dsac_witness_instantiates_realization`, `operationally_closed_implies_non_externalized`, `dsac_step_deterministic`, `witness_transport`; `Interfaces/ScenarioWitnesses.lean` provides SAT, Max-SAT, metric-closure scenario-class structures with fit theorems.

## Papers

| Paper | Role |
|-------|------|
| 76 | Formal theory; theorem spine |
| 77 | DSAC realization; uses Interfaces |

Papers are published on Zenodo — see [novaspivack.com/research](https://www.novaspivack.com/research) for DOI links.

## Documentation

See [MANIFEST.md](MANIFEST.md) for the module layout, theorem inventory, and proof-status accounting.
<!-- NOVA_ZPO_ZENODO_SOFTWARE_BEGIN -->
**Archival software (Zenodo):** https://doi.org/10.5281/zenodo.19429229
<!-- NOVA_ZPO_ZENODO_SOFTWARE_END -->
