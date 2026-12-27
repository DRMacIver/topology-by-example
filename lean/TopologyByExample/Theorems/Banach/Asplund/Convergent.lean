/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.ContinuousMap.Compact
public import TopologyByExample.Theorems.Banach.Reflexivity.Coordinates
import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# Continuous functionals on convergent sequences

Use the supremum norm on convergent sequences with values in a real normed space.
Each sequence is its limit plus the uniformly convergent sum of its deviations
at the individual coordinates. The restrictions of a functional to the separate
coordinates have summable norms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped NNReal

namespace TopologyByExample.Banach.Convergent

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A vector supported at one finite coordinate of a convergent sequence. -/
def single (i : ℕ) : E →L[ℝ] C(OnePoint ℕ, E) := by
  let S (x : E) := OnePoint.continuousMapMkNat (fun n ↦ if n = i then x else 0) 0
    (tendsto_const_nhds.congr' ((eventually_gt_atTop i).mono fun n hn ↦ (ite_eq_right hn.ne').symm))
  let L : E →ₗ[ℝ] C(OnePoint ℕ, E) :=
    { toFun := S
      map_add' := fun x y ↦ by
        refine ContinuousMap.ext fun k ↦ ?_
        induction k using OnePoint.rec with
        | infty => exact (zero_add (0 : E)).symm
        | coe n =>
          change (if n = i then x + y else 0) =
            (if n = i then x else 0) + (if n = i then y else 0)
          split <;> simp
      map_smul' := fun a x ↦ by
        refine ContinuousMap.ext fun k ↦ ?_
        induction k using OnePoint.rec with
        | infty => exact (smul_zero a : a • (0 : E) = 0).symm
        | coe n =>
          change (if n = i then a • x else 0) = a • (if n = i then x else 0)
          split <;> simp }
  refine L.mkContinuous 1 fun x ↦ ?_
  rw [one_mul]
  refine (ContinuousMap.norm_le _ (norm_nonneg x)).mpr fun k ↦ ?_
  induction k using OnePoint.rec with
  | infty => exact (norm_zero (E := E)).le.trans (norm_nonneg x)
  | coe n =>
    change ‖if n = i then x else (0 : E)‖ ≤ ‖x‖
    split <;> simp

/-- The sum of single-coordinate vectors has the prescribed finite coordinates. -/
theorem sum_single_apply (s : Finset ℕ) (x : ℕ → E) (n : ℕ) :
    (∑ i ∈ s, single i (x i)) n = if n ∈ s then x n else 0 := by
  change ContinuousMap.evalCLM ℝ (n : OnePoint ℕ) _ = _
  rw [map_sum]
  change ∑ i ∈ s, (if n = i then x i else 0) = _
  rw [Finset.sum_ite_eq]

/-- Finite sums of single-coordinate vectors vanish at infinity. -/
theorem sum_single_infty (s : Finset ℕ) (x : ℕ → E) :
    (∑ i ∈ s, single i (x i)) OnePoint.infty = 0 := by
  change ContinuousMap.evalCLM ℝ (OnePoint.infty : OnePoint ℕ) _ = _
  rw [map_sum]
  exact Finset.sum_eq_zero fun _ _ ↦ rfl

/-- A convergent sequence minus its limit is the uniform sum of its coordinates. -/
theorem hasSum_single (x : C(OnePoint ℕ, E)) :
    HasSum (fun i : ℕ ↦ single i (x i - x OnePoint.infty))
      (x - ContinuousMap.const _ (x OnePoint.infty)) := by
  intro s hs
  obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp hs
  have h := (OnePoint.continuous_iff_from_nat x).mp x.continuous
  obtain ⟨N, hN⟩ := eventually_atTop.1 (Metric.tendsto_nhds.mp h (ε / 2) (half_pos hε))
  rw [Filter.mem_map]
  filter_upwards [eventually_ge_atTop (Finset.range N)] with t ht
  apply hsub
  rw [Metric.mem_ball, dist_eq_norm]
  refine lt_of_le_of_lt ((ContinuousMap.norm_le _ (half_pos hε).le).mpr fun k ↦ ?_)
    (half_lt_self hε)
  rw [ContinuousMap.sub_apply, ContinuousMap.sub_apply, ContinuousMap.const_apply]
  induction k using OnePoint.rec with
  | infty => simpa only [sum_single_infty, sub_self, norm_zero] using (half_pos hε).le
  | coe n =>
    rw [sum_single_apply t (fun i ↦ x i - x OnePoint.infty)]
    split
    · simpa only [sub_self, norm_zero] using (half_pos hε).le
    · rename_i hn
      rw [zero_sub, norm_neg, ← dist_eq_norm]
      exact (hN n (le_of_not_gt fun hlt ↦ hn (ht (Finset.mem_range.mpr hlt)))).le

/-- The sum of the norms of finitely many coordinate restrictions is bounded
by the norm of the original functional. -/
theorem sum_norm_comp_single_le (L : C(OnePoint ℕ, E) →L[ℝ] ℝ) (s : Finset ℕ) :
    ∑ i ∈ s, ‖L.comp (single i)‖ ≤ ‖L‖ := by
  refine le_of_bound_on_unit_family (fun i ↦ L.comp (single i))
    (f := fun a : ℕ → ℝ≥0 ↦ ∑ i ∈ s, (a i : ℝ))
    (continuous_finsetSum s fun i _ ↦ NNReal.continuous_coe.comp (continuous_apply i)) ?_
  intro a ha
  choose x hx he using ha
  let y := ∑ i ∈ s, single i (x i)
  have hy : ‖y‖ ≤ 1 := by
    refine (ContinuousMap.norm_le _ zero_le_one).mpr fun k ↦ ?_
    induction k using OnePoint.rec with
    | infty => simp [y, sum_single_infty]
    | coe n =>
      rw [sum_single_apply]
      split
      · exact hx n
      · simp
  have hey : L y = ∑ i ∈ s, (a i : ℝ) := by
    rw [map_sum]
    exact Finset.sum_congr rfl fun i _ ↦ he i
  rw [← hey]
  exact (le_abs_self _).trans (L.unit_le_opNorm y hy)

/-- The norms of the restrictions to individual coordinates are summable. -/
theorem summable_norm_comp_single (L : C(OnePoint ℕ, E) →L[ℝ] ℝ) :
    Summable fun i ↦ ‖L.comp (single i)‖ :=
  summable_of_sum_le (fun _ ↦ norm_nonneg _) (sum_norm_comp_single_le L)

end TopologyByExample.Banach.Convergent
