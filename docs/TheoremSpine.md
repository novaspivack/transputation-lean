# transputation-lean — Theorem Spine

**Source:** NEMS Paper 76 (A Formal Theory of Transputation)  

---

## Core Sequence

1. **computation_sufficient_of_categorical** — In categorical regimes, ordinary computation suffices.  
2. **closed_choice_forces_transputation** — Closure + record-divergent choice force internal adjudication.  
3. **diagonal_fragment_not_totally_effective** — In diagonal-capable settings, relevant fragment not computably decidable.  
4. **transputation_not_reducible_to_total_effective_computation** — Transputation does not collapse to ordinary total-effective.  
5. **transputation_classification** — Regime classification: categorical | transputational | externally dependent.  

---

## Classification Sequence (degree and limit structure)

6. **pt_diagonal_manyOne_degree_halting** (`Theorems/DiagonalDegree.lean`) — Under `Sigma1RecordTruth` (Σ₁ record-truth) and `RecordReadout` (branch truth-bit labeling): record-truth is many-one equivalent to the halting predicate, and the readout label is many-one equivalent to record-truth on the diagonal encode-image. The adjudicator's diagonal decision content sits at the halting degree — strictly above total computation, strictly below hypercomputation.  
7. **pt_limit_computable** (`Theorems/LimitComputability.lean`) — Under the `AdjudicationPremiseBundle` (effective candidate enumeration; Π₁ admissibility with Σ₁ refutation; finite sectors with injective coherence ordinals and MDL penalties) and the named `StageConvergence` hypothesis: a total computable stage function converges to the sector-valued adjudication on every record. Conditional: stabilization is hypothesized via `StageConvergence`, not derived; the mind-change bound is the named hypothesis `MindChangeBounded`.  
8. **pt_diagonal_degree_halting** (`Theorems/DiagonalDegree.lean`) — Bundle of 6 + 7 under `DiagonalAdjudicationBundle`.  

Companion (nems-lean): **rt_sigma1_complete_on_diagonal** (Σ₁⁰-completeness of record-truth) and **no_computable_convergence_modulus** (no computable convergence modulus — no certified finite-stage decisions).

---

## Reuse

- `PSC_and_choice_force_PT` (nems-lean)  
- `diagonal_barrier_rt` (nems-lean)  
- `PSC_classification` (nems-lean)  
- `Sigma1RecordTruth`, `RecordReadout`, `rt_sigma1_complete_on_diagonal`, `no_computable_convergence_modulus` (nems-lean `NemS/Diagonal/`)  
