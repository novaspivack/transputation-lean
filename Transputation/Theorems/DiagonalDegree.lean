import NemS.Diagonal.Premises
import NemS.Diagonal.Sigma1Completeness
import Transputation.Core.Premises
import Transputation.Theorems.LimitComputability
import Mathlib.Computability.Reduce

/-!
# Transputation.Theorems.DiagonalDegree

Theorem B (completeness): under PR5 record readout, the adjudicator label
tracks record-truth on the diagonal encode-image; combined with PR1,
record-truth is many-one equivalent to halting — the many-one degree of `0′`.
-/

namespace Transputation
namespace Theorems

open Nat.Partrec (Code)
open Nat.Partrec.Code (eval)
open NemS.Diagonal
open Transputation.Core

variable {F : NemS.Framework}

/-- On the ASR encode-image, the PR5 label agrees with record-truth. -/
theorem label_agrees_with_rt_on_encode {asr : ASR F} (pr5 : RecordReadout asr)
    (c : Code) (x : ℕ) :
    (pr5.label (asr.encode c x) = true) ↔ asr.RT (asr.encode c x) :=
  pr5.label_rt c x

/-- Record-truth on encoded statements is many-one reducible to the label. -/
theorem rt_encode_manyOne_reducible_to_label {asr : ASR F} (pr5 : RecordReadout asr) :
    (fun p : Code × ℕ => asr.RT (asr.encode p.1 p.2)) ≤₀
      (fun p : Code × ℕ => pr5.label (asr.encode p.1 p.2) = true) := by
  refine ⟨id, Computable.id, fun p => (pr5.label_rt p.1 p.2).symm⟩

/-- The label on encoded statements is many-one reducible to record-truth. -/
theorem label_encode_manyOne_reducible_to_rt {asr : ASR F} (pr5 : RecordReadout asr) :
    (fun p : Code × ℕ => pr5.label (asr.encode p.1 p.2) = true) ≤₀
      (fun p : Code × ℕ => asr.RT (asr.encode p.1 p.2)) := by
  refine ⟨id, Computable.id, fun p => pr5.label_rt p.1 p.2⟩

/-- **Diagonal degree identification** (Theorem B, many-one formulation).

Under ASR + PR1 + PR5, record-truth is many-one equivalent to halting at
input `0`, and the PR5 label is many-one equivalent to record-truth on
the encode-image `(c, x) ↦ encode c x`. -/
theorem pt_diagonal_manyOne_degree_halting {asr : ASR F}
    (pr1 : Sigma1RecordTruth asr) (pr5 : RecordReadout asr) :
    ManyOneEquiv asr.RT (fun c : Code => (eval c 0).Dom) ∧
    ManyOneEquiv (fun p : Code × ℕ => pr5.label (asr.encode p.1 p.2) = true)
      (fun p : Code × ℕ => asr.RT (asr.encode p.1 p.2)) := by
  refine ⟨rt_sigma1_complete_on_diagonal pr1, ?_⟩
  exact ⟨label_encode_manyOne_reducible_to_rt pr5, rt_encode_manyOne_reducible_to_label pr5⟩

/-- **Diagonal adjudication bundle** (flagship target 4).

Combines the upper-bound stage convergence hypothesis with the
many-one degree identification under PR1 + PR5. -/
structure DiagonalAdjudicationBundle {F : NemS.Framework} (asr : ASR F) where
  pr1 : Sigma1RecordTruth asr
  pr5 : RecordReadout asr
  premises : AdjudicationPremiseBundle
  convergence : StageConvergence premises
  mind_change : MindChangeBounded premises convergence.g

/-- **Transputation diagonal classification** (targets 3 + 4 bundle).

Under PR1–PR5 (with stage convergence supplied as a named hypothesis),
sector-valued adjudication is limit-computable and record-truth has the
halting many-one degree on the diagonal fragment. -/
theorem pt_diagonal_degree_halting {asr : ASR F}
    (bundle : DiagonalAdjudicationBundle asr) :
    ManyOneEquiv asr.RT (fun c : Code => (eval c 0).Dom) ∧
    ManyOneEquiv (fun p : Code × ℕ => bundle.pr5.label (asr.encode p.1 p.2) = true)
      (fun p : Code × ℕ => asr.RT (asr.encode p.1 p.2)) ∧
    (∃ g : ℕ → ℕ → ℕ,
      Computable₂ g ∧
      (∀ w, ∃ s₀, ∀ s ≥ s₀, g w s = bundle.premises.pTop w)) := by
  rcases pt_diagonal_manyOne_degree_halting bundle.pr1 bundle.pr5 with ⟨hRT, hLabel⟩
  obtain ⟨g, hg, hconv⟩ := pt_limit_computable bundle.premises bundle.convergence
  exact ⟨hRT, hLabel, g, hg, hconv⟩

end Theorems
end Transputation
