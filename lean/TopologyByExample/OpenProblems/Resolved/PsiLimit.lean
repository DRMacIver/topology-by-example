/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith

/-!
# The limit of the recording procedure

Successive displacements are bounded by a geometric series. At each test
point the series becomes finite once the test has been introduced.

This file was written by Codex (OpenAI’s GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.PsiLift

/-- Preserve all previously tested values and stay uniformly close to the initial
function. The bound on the increments leaves half the error budget unused. -/
public theorem limit {X : Type} [TopologicalSpace X] (r : ℕ → CpSpace X)
    (T : ℕ → Set X) {ε : ℝ} (he : 0 < ε)
    (hu : ∀ n, T n ⊆ T (n + 1))
    (ht : ∀ n, EqOn (r (n + 1)).val (r n).val (T n))
    (hb : ∀ n x, |(r (n + 1)).val x - (r n).val x| ≤ 2 * (ε / 8 * (1 / 2) ^ n)) :
    ∃ g : CpSpace X, (∀ x, |g.val x - (r 0).val x| < ε) ∧
      ∀ n, EqOn g.val (r n).val (T n) := by
  let w (n : ℕ) (x : X) := (r (n + 1)).val x - (r n).val x
  have hw (n : ℕ) : Continuous (w n) := (r (n + 1)).property.sub (r n).property
  have hs := (hasSum_geometric_two.mul_left (ε / 8)).mul_left 2
  have h (n : ℕ) (x : X) : ‖w n x‖ ≤ 2 * (ε / 8 * (1 / 2) ^ n) := by
    rw [Real.norm_eq_abs]
    exact hb n x
  let g (x : X) := (∑' n, w n x) + (r 0).val x
  have hg : Continuous g := (continuous_tsum hw hs.summable h).add (r 0).property
  refine ⟨⟨g, hg⟩, ?_, ?_⟩
  · intro x
    change |(∑' n, w n x) + (r 0).val x - (r 0).val x| < ε
    rw [add_sub_cancel_right, ← Real.norm_eq_abs]
    have hn := hs.summable.of_norm_bounded (fun n ↦ h n x)
    refine (norm_tsum_le_tsum_norm hn.norm).trans_lt ?_
    refine (hn.norm.tsum_le_tsum (fun n ↦ h n x) hs.summable).trans_lt ?_
    rw [hs.tsum_eq]
    linarith
  intro n x hx
  have hm : Monotone T := monotone_nat_of_le_succ hu
  have heq : (∑' m, w m x) = ∑ m ∈ Finset.range n, w m x := by
    refine tsum_eq_sum fun m hmn ↦ sub_eq_zero.mpr (ht m ?_)
    exact hm (le_of_not_gt (fun hlt ↦ hmn (Finset.mem_range.mpr hlt))) hx
  change (∑' m, w m x) + (r 0).val x = (r n).val x
  rw [heq, show (∑ m ∈ Finset.range n, w m x) = (r n).val x - (r 0).val x from
    Finset.sum_range_sub (fun m ↦ (r m).val x) n, sub_add_cancel]

end TopologyByExample.OpenProblems.Resolved.PsiLift
