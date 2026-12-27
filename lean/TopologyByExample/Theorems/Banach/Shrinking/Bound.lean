/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Data.Finset.Max
import Mathlib.Tactic.Linarith

/-!
# Quantitative independence over finite subsets

Suppose each vector in a linearly ordered family avoids the closed
span of all previous vectors. A product of local constants then
bounds the sum of absolute values of the coefficients by the norm
of any finite linear combination. In particular the bound on a
disjoint union is the product of the two bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric

namespace TopologyByExample.Banach

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- Adding a new direction to a closed subspace preserves a bound
on the sizes of both components. -/
theorem exists_add_direction_bound {V : Submodule ℝ X} {v : X}
    (hv : v ∉ V.topologicalClosure) :
    ∃ c : ℝ, 1 ≤ c ∧ ∀ a : ℝ, ∀ b ∈ V, |a| + ‖b‖ ≤ c * ‖a • v + b‖ := by
  obtain ⟨δ, hδ, hd⟩ := Metric.mem_nhds_iff.mp (isClosed_closure.isOpen_compl.mem_nhds
    (show v ∈ (closure (V : Set X))ᶜ from hv))
  refine ⟨1 + (1 + ‖v‖) / δ, le_add_of_nonneg_right (by positivity), fun a b hb ↦ ?_⟩
  have hle : δ * |a| ≤ ‖a • v + b‖ := by
    by_cases ha : a = 0
    · simp [ha]
    have he : δ ≤ ‖v - (-a⁻¹) • b‖ := by
      rw [← dist_eq_norm, dist_comm]
      exact le_of_not_gt fun ht ↦ (hd ht) (subset_closure (V.smul_mem _ hb))
    calc
      δ * |a| ≤ |a| * ‖v - (-a⁻¹) • b‖ := by
        rw [mul_comm]
        exact mul_le_mul_of_nonneg_left he (abs_nonneg _)
      _ = ‖a • v + b‖ := by
        rw [← Real.norm_eq_abs, ← norm_smul, smul_sub, smul_smul,
          mul_neg, mul_inv_cancel₀ ha, neg_one_smul, sub_neg_eq_add]
  have hb' := norm_sub_le (a • v + b) (a • v)
  rw [add_sub_cancel_left, norm_smul, Real.norm_eq_abs] at hb'
  rw [add_mul, one_mul]
  refine (show |a| + ‖b‖ ≤ ‖a • v + b‖ + (1 + ‖v‖) * |a| by linarith).trans ?_
  apply add_le_add_right
  rw [div_mul_eq_mul_div, le_div_iff₀ hδ, mul_assoc, mul_comm |a|]
  exact mul_le_mul_of_nonneg_left hle (by positivity)

/-- A product bound for extracting the coefficients of a finite
linear combination from a family with independent new directions. -/
theorem exists_product_bound {ι : Type*} [LinearOrder ι] {v : ι → X}
    (hv : ∀ i, v i ∉ (Submodule.span ℝ (range fun j : Iio i ↦ v j.val)).topologicalClosure) :
    ∃ c : ι → ℝ, (∀ i, 1 ≤ c i) ∧ ∀ (s : Finset ι) (a : ι → ℝ),
      ∑ i ∈ s, |a i| ≤ (∏ i ∈ s, c i) * ‖∑ i ∈ s, a i • v i‖ := by
  choose c hc h using fun i ↦ exists_add_direction_bound (hv i)
  refine ⟨c, hc, fun s a ↦ ?_⟩
  induction s using Finset.induction_on_max with
  | empty => simp
  | insert i s hi ih =>
    have hn : i ∉ s := fun hm ↦ (hi i hm).false
    have hc' : 1 ≤ ∏ j ∈ s, c j := Finset.one_le_prod₀ fun i _ ↦ hc i
    have hm : ∑ j ∈ s, a j • v j ∈ Submodule.span ℝ (range fun j : Iio i ↦ v j.val) := by
      exact Submodule.sum_mem _ fun j hj ↦ Submodule.smul_mem _ _
        (Submodule.subset_span ⟨⟨j, hi j hj⟩, rfl⟩)
    rw [Finset.sum_insert hn, Finset.sum_insert hn, Finset.prod_insert hn, mul_comm (c i),
      mul_assoc]
    refine le_trans ?_ (mul_le_mul_of_nonneg_left (h i _ _ hm) (zero_le_one.trans hc'))
    rw [mul_add]
    exact add_le_add (le_mul_of_one_le_left (abs_nonneg _) hc') ih

end TopologyByExample.Banach
