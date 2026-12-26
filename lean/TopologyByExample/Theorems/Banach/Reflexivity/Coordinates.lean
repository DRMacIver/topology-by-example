/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Operator.NNNorm
import Mathlib.Topology.Order.Monotone

/-!
# Passing simultaneous bounds to operator norms

The norm of a functional need not be attained. A continuous inequality on
simultaneous nonnegative values at unit vectors still holds for the family
of norms, by taking the closure in the product topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric
open scoped NNReal

namespace TopologyByExample.Banach

/-- To bound a continuous function of the norms of a family of real functionals,
it suffices to bound it on nonnegative values realized on the closed unit balls. -/
theorem le_of_bound_on_unit_family {ι : Type*} {E : ι → Type*}
    [∀ i, NormedAddCommGroup (E i)] [∀ i, NormedSpace ℝ (E i)]
    (L : ∀ i, E i →L[ℝ] ℝ) {f : (ι → ℝ≥0) → ℝ} {c : ℝ} (hf : Continuous f)
    (h : ∀ a : ι → ℝ≥0, (∀ i, ∃ x : E i, ‖x‖ ≤ 1 ∧ L i x = (a i : ℝ)) → f a ≤ c) :
    f (fun i ↦ ‖L i‖₊) ≤ c := by
  let S (i : ι) := (fun x ↦ ‖L i x‖₊) '' closedBall 0 1
  have hcl : (fun i ↦ ‖L i‖₊) ∈ closure (pi univ S) := by
    refine mem_closure_pi.mpr fun i _ ↦ ?_
    rw [← (L i).sSup_unitClosedBall_eq_nnNorm]
    refine csSup_mem_closure ((nonempty_closedBall.mpr zero_le_one).image _) ⟨‖L i‖₊, ?_⟩
    rintro _ ⟨x, hx, rfl⟩
    exact (L i).unit_le_opNorm x (mem_closedBall_zero_iff.mp hx)
  refine le_on_closure (g := fun _ ↦ c) ?_ hf.continuousOn continuousOn_const hcl
  intro a ha
  refine h a fun i ↦ ?_
  obtain ⟨x, hx, hxi⟩ := ha i (mem_univ _)
  rw [← hxi, coe_nnNorm, Real.norm_eq_abs]
  rcases le_total 0 (L i x) with h | h
  · exact ⟨x, mem_closedBall_zero_iff.mp hx, (abs_of_nonneg h).symm⟩
  · exact ⟨-x, by rw [norm_neg]; exact mem_closedBall_zero_iff.mp hx,
      (map_neg _ _).trans (abs_of_nonpos h).symm⟩

end TopologyByExample.Banach
