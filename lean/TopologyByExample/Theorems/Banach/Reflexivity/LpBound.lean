/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Lp.lpHolder
import TopologyByExample.Theorems.Banach.Reflexivity.Coordinates

/-!
# Coordinate bounds for the dual of an ℓᵖ sum

Restrict a functional to each summand. For any finite set of indices the q-norm of
the restrictions is bounded by the operator norm, where 1/p + 1/q = 1. We test the
functional on weighted finite sums and then pass to the supremum independently
in each coordinate. This works without norm attainment in the summands.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open scoped NNReal ENNReal

namespace TopologyByExample.Banach

variable {ι : Type*} {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)]
  [∀ i, NormedSpace ℝ (E i)] [DecidableEq ι]
  {p q : ℝ≥0∞} [Fact (1 ≤ p)]

private theorem lp_sum_apply_le (f : lp E p →L[ℝ] ℝ) (hpq : p.toReal.HolderConjugate q.toReal)
    (s : Finset ι) (a : ι → ℝ≥0) (ha : ∀ i, ∃ x : E i, ‖x‖ ≤ 1 ∧
      f (lp.single p i x) = (a i : ℝ)) :
    ∑ i ∈ s, (a i : ℝ) ^ q.toReal ≤ ‖f‖ ^ q.toReal := by
  choose x hx he using ha
  obtain ⟨g, hg, hsum⟩ := (NNReal.isGreatest_Lp s a hpq.symm).1
  change ∑ i ∈ s, g i ^ p.toReal ≤ 1 at hg
  replace hg := NNReal.coe_le_coe.mpr hg
  replace hsum := congrArg (fun z : ℝ≥0 ↦ (z : ℝ)) hsum
  simp only [NNReal.coe_sum, NNReal.coe_mul, NNReal.coe_rpow, NNReal.coe_one, one_div] at hg hsum
  let y := ∑ i ∈ s, lp.single (E := E) p i ((g i : ℝ) • x i)
  have hy : ‖y‖ ≤ 1 := by
    apply (Real.rpow_le_rpow_iff (norm_nonneg y) zero_le_one hpq.pos).mp
    rw [Real.one_rpow, lp.norm_sum_single hpq.pos (fun i ↦ (g i : ℝ) • x i) s]
    refine le_trans (Finset.sum_le_sum fun i _ ↦ Real.rpow_le_rpow (norm_nonneg _) ?_ hpq.pos.le) hg
    rw [norm_smul, Real.norm_of_nonneg (g i).coe_nonneg]
    exact mul_le_of_le_one_right (g i).coe_nonneg (hx i)
  have hfy : f y = ∑ i ∈ s, (a i : ℝ) * g i := by
    rw [map_sum]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    rw [lp.single_smul, map_smul, he, smul_eq_mul, mul_comm]
  apply (Real.rpow_inv_le_iff_of_pos (x := ∑ i ∈ s, (a i : ℝ) ^ q.toReal)
    (Finset.sum_nonneg fun i _ ↦ Real.rpow_nonneg (a i).coe_nonneg _)
    (norm_nonneg f) hpq.symm.pos).mp
  rw [← hsum, ← hfy]
  exact (le_abs_self _).trans (f.unit_le_opNorm y hy)

/-- Every finite family of coordinate restrictions has q-norm at most the operator norm. -/
theorem lp_sum_norm_comp_single_le (f : lp E p →L[ℝ] ℝ)
    (hpq : p.toReal.HolderConjugate q.toReal) (s : Finset ι) :
    ∑ i ∈ s, ‖f.comp (lp.singleContinuousLinearMap ℝ E p i)‖ ^ q.toReal ≤ ‖f‖ ^ q.toReal := by
  refine le_of_bound_on_unit_family (fun i ↦ f.comp (lp.singleContinuousLinearMap ℝ E p i))
    (f := fun a : ι → ℝ≥0 ↦ ∑ i ∈ s, (a i : ℝ) ^ q.toReal) ?_ (lp_sum_apply_le f hpq s)
  exact continuous_finsetSum s fun i _ ↦
    (Real.continuous_rpow_const ENNReal.toReal_nonneg).comp
      (NNReal.continuous_coe.comp (continuous_apply i))

end TopologyByExample.Banach
