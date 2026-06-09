import NemS.Diagonal.Premises
import Mathlib.Data.Finset.Basic
import Mathlib.Order.WellFounded

/-!
# Transputation.Core.Premises

Named hypothesis bundles PR2–PR4 for limit-computable adjudication.
Physics premises enter as structure fields — never as bare axioms.
-/

namespace Transputation
namespace Core

/-- **PR2 (effective candidate enumeration).**

A total computable stage map lists candidate indices up to stage `s`.
-/
structure EffectiveCandidateEnumeration where
  /-- Candidate index bound at stage `s` (pool is `{0, …, bound w s}`). -/
  bound : ℕ → ℕ → ℕ
  bound_computable : Computable₂ bound
  bound_monotone : ∀ w s t, s ≤ t → bound w s ≤ bound w t

/-- **PR4 (Π₁ admissibility / Σ₁ refutation).**

`alive w i s` is non-increasing in `s`; admissibility is the limit
`∀ s, alive w i s`. Witness flags are Σ₁ and computable.
-/
structure Pi1Admissibility where
  alive : ℕ → ℕ → ℕ → Bool
  alive_computable :
    Computable fun p : ℕ × ℕ × ℕ => alive p.1 p.2.1 p.2.2
  alive_antitone : ∀ w i s t, s ≤ t → alive w i t → alive w i s
  witness : ℕ → ℕ → ℕ → Bool
  witness_computable :
    Computable fun p : ℕ × ℕ × ℕ => witness p.1 p.2.1 p.2.2
  /-- A core candidate remains alive at every stage. -/
  alive_core : ∀ w s, alive w 0 s = true

/-- **PR3 (finite sector + coherence + MDL-conservativity).**

Sector count `k w` is finite; coherence ordinals are computably injective;
unwitnessed events carry nonnegative MDL penalty.
-/
structure FiniteAdjudicationSector where
  /-- Sector count `k_w` for record `w`. -/
  k : ℕ → ℕ
  k_computable : Computable k
  /-- Injective coherence / dissonance ordinal on sectors. -/
  ordinal : ℕ → ℕ → ℕ
  ordinal_computable : Computable₂ ordinal
  ordinal_injective : ∀ w, Function.Injective (ordinal w ·)
  /-- MDL penalty for unwitnessed posited events. -/
  mdl_penalty : ℕ → ℕ → ℕ
  mdl_penalty_computable : Computable₂ mdl_penalty

/-- Bundle PR2–PR4 for the stage construction. -/
structure AdjudicationPremiseBundle extends
    EffectiveCandidateEnumeration, Pi1Admissibility, FiniteAdjudicationSector where
  /-- True sector-valued argmin selected by the limit adjudicator. -/
  pTop : ℕ → ℕ
  /-- The argmin lies below the sector bound. -/
  pTop_bounded : ∀ w, pTop w < k w

/-- Pool of candidate indices at stage `s`. -/
def AdjudicationPremiseBundle.pool (B : AdjudicationPremiseBundle) (w s : ℕ) : Finset ℕ :=
  Finset.range (B.bound w s + 1)

/-- Alive candidates at stage `s`. -/
def AdjudicationPremiseBundle.alivePool (B : AdjudicationPremiseBundle) (w s : ℕ) : Finset ℕ :=
  (B.pool w s).filter fun i => B.alive w i s

theorem AdjudicationPremiseBundle.alivePool_nonempty
    (B : AdjudicationPremiseBundle) (w s : ℕ) :
    (B.alivePool w s).Nonempty := by
  refine ⟨0, ?_⟩
  simp [AdjudicationPremiseBundle.alivePool, AdjudicationPremiseBundle.pool, B.alive_core]

/-- Effective D-cost at stage `s`: coherence ordinal plus MDL penalty when
no Σ₁ witness has arrived. -/
noncomputable def AdjudicationPremiseBundle.stageCost
    (B : AdjudicationPremiseBundle) (w i s : ℕ) : ℕ :=
  B.ordinal w i + if B.witness w i s then 0 else B.mdl_penalty w i

/-- Stage approximation: argmin of `stageCost` over the alive pool. -/
noncomputable def AdjudicationPremiseBundle.stageSelect
    (B : AdjudicationPremiseBundle) (w s : ℕ) : ℕ :=
  Function.argminOn (fun i => B.stageCost w i s) ↑(B.alivePool w s)
    (B.alivePool_nonempty w s)

/-- **Stage convergence** (Lemma 3 conclusion): the stage sequence stabilizes
at the sector-valued argmin. This is the pointwise limit content of Theorem A. -/
structure StageConvergence (B : AdjudicationPremiseBundle) where
  /-- Total computable stage function (extensionally the `stageSelect` construction). -/
  g : ℕ → ℕ → ℕ
  g_computable : Computable₂ g
  g_eq_stageSelect : ∀ w s, g w s = B.stageSelect w s
  /-- Eventual stabilization at `pTop`. -/
  converges : ∀ w, ∃ s₀, ∀ s ≥ s₀, g w s = B.pTop w

/-- **Mind-change bound** (Lemma 3 item (3)). -/
structure MindChangeBounded (B : AdjudicationPremiseBundle) (g : ℕ → ℕ → ℕ) where
  /-- Mind changes along the stage axis are bounded by `2 (k_w - 1)`. -/
  bound : ∀ w,
    ((Finset.range (B.k w)).filter fun s =>
      s > 0 && decide (g w s ≠ g w (s - 1))).card ≤ 2 * (B.k w - 1)

end Core
end Transputation
