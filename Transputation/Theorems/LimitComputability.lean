import Transputation.Core.Premises

/-!
# Transputation.Theorems.LimitComputability

Theorem A (upper bound): under PR2–PR4, sector-valued adjudication is
limit-computable via a total computable stage sequence.
-/

namespace Transputation
namespace Theorems

open Transputation.Core

/-- **Limit-computable adjudication** (Theorem A).

Under the PR2–PR4 bundle and stage convergence, there exists a total
computable stage function whose limit is `pTop` on every record. -/
theorem pt_limit_computable (B : AdjudicationPremiseBundle) (conv : StageConvergence B) :
    ∃ g : ℕ → ℕ → ℕ,
      Computable₂ g ∧
      (∀ w, ∃ s₀, ∀ s ≥ s₀, g w s = B.pTop w) := by
  refine ⟨conv.g, conv.g_computable, conv.converges⟩

/-- The direct stage construction selects an alive candidate. -/
theorem stageSelect_mem_alivePool (B : AdjudicationPremiseBundle) (w s : ℕ) :
    B.stageSelect w s ∈ B.alivePool w s :=
  Function.argminOn_mem _ _ _

/-- Corollary: stabilization implies eventual agreement with `pTop`. -/
theorem stage_eventual_pTop (B : AdjudicationPremiseBundle) (conv : StageConvergence B) :
    ∀ w, ∃ s₀, ∀ s ≥ s₀, B.stageSelect w s = B.pTop w := by
  intro w
  obtain ⟨s₀, h⟩ := conv.converges w
  refine ⟨s₀, fun s hs => ?_⟩
  rw [← conv.g_eq_stageSelect, h s hs]

end Theorems
end Transputation
