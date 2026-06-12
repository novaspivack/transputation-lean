# transputation-lean — MANIFEST

**Toolchain:** `leanprover/lean4:v4.29.1`  
**Mathlib:** v4.29.1 (via `lakefile.lean`)  
**Build:** `lake build` from this directory  
**Root import:** `Transputation.lean`  
**Last verified:** 2026-06-11 — matches `lean-toolchain` and Mathlib pin.

**Program:** NEMS Suite  
**Papers:** 76, 77  
**Status:** Theorem spine complete — all core-sequence theorems proved (0 sorry, 0 custom axioms); classification-layer theorems proved with named premise structures (conditionality disclosed below)  

---

## Dependency

- **nems-lean** — NemS, MFRR, Diagonal, ChoicePoints, PSCBundle, BridgeToNEMS

---

## Module Layout

| Module | Purpose |
|--------|---------|
| Transputation.Core.Frameworks | Paper-specific wrappers for Framework |
| Transputation.Core.Computation | Ordinary effective computation |
| Transputation.Core.Choice | ChoiceData, HasRecordDivergentChoice wrappers |
| Transputation.Core.Internality | Internal adjudicator notions |
| Transputation.Core.Diagonal | DiagonalCapable, barrier interfaces |
| Transputation.Core.Definitions | Transputation, regime definitions |
| Transputation.Core.Premises | Named premise bundles for limit-computable adjudication (`EffectiveCandidateEnumeration`, `Pi1Admissibility`, `FiniteAdjudicationSector`, `AdjudicationPremiseBundle`, `StageConvergence`, `MindChangeBounded`) |
| Transputation.Theorems.ComputationSufficiency | Categorical sufficiency |
| Transputation.Theorems.ForcedAdjudication | Closure + choice forcing |
| Transputation.Theorems.DiagonalBarrierBridge | Diagonal non-total-effectiveness |
| Transputation.Theorems.NoCollapse | No collapse to total-effective |
| Transputation.Theorems.Classification | Regime classification |
| Transputation.Theorems.LimitComputability | Limit-computable adjudication (conditional on `StageConvergence`) |
| Transputation.Theorems.DiagonalDegree | Diagonal degree identification: record-truth and readout label at the halting many-one degree |
| Transputation.Taxonomy.* | Nondeterminism, Oracle, Interactive, Hyper |
| Transputation.Interfaces.Realization | Realization criteria (Paper 76 §8, Paper 77) |
| Transputation.Interfaces.DSAC | DSAC interface schema + theorems |
| Transputation.Interfaces.ScenarioWitnesses | SAT, Max-SAT, MetricClosure scenario-class witnesses |

---

## Interfaces (Paper 77)

**Realization.lean** defines the abstract realization criteria:
- `ClosedContinuationSystem`, `InternalAdjudicativeDynamics`, `LawfulAdmissibility`
- `NonExternalizedContinuation`, `BurdenBearing`, `ClosurePreservation`
- `TransputationRealization` (bundles all six criteria)

**DSAC.lean** defines the abstract DSAC schema and theorems:
- `DSACConstraint`, `DSACUpdate`, `DSACScenario`, `ClosedScenario`
- `ResidualDrivenUpdate`, `DSACRealizationWitness`
- **dsac_witness_instantiates_realization**: a DSAC witness yields a TransputationRealization
- **DSACStep**: abstract step relation; **dsac_step_deterministic**
- **ResidualBoundedAdmissibility**: residual–admissibility–stabilization
- **OperationallyClosedWithInternalUpdate**; **operationally_closed_implies_non_externalized**
- **RealizationEquiv**; **witness_transport**: equiv + witness₁ ⇒ witness₂

**ScenarioWitnesses.lean** scenario-class structures:
- `SATScenario`, `MaxSATScenario`, `MetricClosureScenario`
- **sat_scenario_fits_schema**, **max_sat_scenario_fits_schema**, **metric_closure_scenario_fits_schema**

---

## Theorem Status

### Core sequence (0 sorry, 0 custom axioms)

| Theorem | Status |
|---------|--------|
| `computation_sufficient_of_categorical` | Proved |
| `closed_choice_forces_transputation` | Proved |
| `diagonal_fragment_not_totally_effective` | Proved |
| `transputation_not_reducible_to_total_effective_computation` | Proved |
| `transputation_classification` / `transputation_trichotomy` | Proved |

### Classification layer (0 sorry, 0 custom axioms; premises as named structures)

| Theorem | Module | Status |
|---------|--------|--------|
| `pt_diagonal_manyOne_degree_halting` | `Theorems/DiagonalDegree.lean` | Proved under `Sigma1RecordTruth` + `RecordReadout` (named premise structures from nems-lean): record-truth ≡₀ halting; readout label ≡₀ record-truth on the diagonal encode-image |
| `pt_limit_computable` | `Theorems/LimitComputability.lean` | Proved under `AdjudicationPremiseBundle` + named `StageConvergence` hypothesis (eventual stabilization of the stage construction is hypothesized, not derived) |
| `pt_diagonal_degree_halting` | `Theorems/DiagonalDegree.lean` | Bundle theorem combining both, under `DiagonalAdjudicationBundle` (all five premise structures + `StageConvergence` + `MindChangeBounded`) |

**Conditionality disclosure:** `StageConvergence` (the stage sequence stabilizes at the sector-valued argmin) and `MindChangeBounded` (≤ 2(k_w − 1) revisions) are named hypotheses consumed by the theorems; deriving them in Lean from the `stageSelect` construction is open. The many-one degree identification does not depend on them. The degree statement is many-one equivalence on the diagonal encode-image; a packaged Turing-degree (`deg_T = 0′`) formulation awaits jump-degree infrastructure in Mathlib.

---

## Reuse from nems-lean

- `PSC_and_choice_force_PT` → closed_choice_forces_transputation  
- `diagonal_barrier_rt` → diagonal_fragment_not_totally_effective  
- `PSC_classification` → transputation_classification  
- `Sigma1RecordTruth`, `RecordReadout`, `rt_sigma1_complete_on_diagonal` (`NemS/Diagonal/`) → `pt_diagonal_manyOne_degree_halting`, `pt_diagonal_degree_halting`  
- `no_computable_convergence_modulus` (`NemS/Diagonal/NoConvergenceModulus.lean`) → operational no-hypercomputation companion to `pt_limit_computable`  
