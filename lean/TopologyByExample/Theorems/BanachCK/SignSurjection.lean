/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.RademacherMap
public import TopologyByExample.Theorems.BanachCK.SignLift
import TopologyByExample.Theorems.Banach.Residual
import Mathlib.Tactic.Linarith

/-!
# Hilbert space quotients from Rademacher systems

The coefficient operator has uniformly bounded lifts on the dense
subspace of finitely supported vectors, and is therefore surjective.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Topology Function
open scoped lp ENNReal

namespace TopologyByExample

variable {ι : Type*}

/-- The finitely supported families are dense in every finite-exponent
sum of normed groups. -/
theorem Banach.dense_lp_finite_support {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ ⊤)
    {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)] :
    Dense {y : lp E p | ∃ s : Finset ι, ∀ i ∉ s, y i = 0} := by
  classical
  intro y
  apply mem_closure_of_tendsto (lp.hasSum_single hp y)
  filter_upwards with s
  refine ⟨s, fun i hi ↦ ?_⟩
  rw [lp.coeFn_sum, Finset.sum_apply]
  exact Finset.sum_eq_zero fun j hj ↦ lp.single_apply_ne _ _ _ (by rintro rfl; exact hi hj)

namespace BanachCK.RademacherSystem

variable {K : Type*} [TopologicalSpace K] [CompactSpace K] (R : RademacherSystem ι K)

private lemma scaled_sum_le (s : Finset ι) (y : ℓ²(ι, ℝ)) (hy : 0 < ‖y‖) :
    ∑ i ∈ s, (y i / (2 * ‖y‖)) ^ 2 ≤ 1 / 2 := by
  have h : ∑ i ∈ s, y i ^ 2 ≤ ‖y‖ ^ 2 := by
    simpa [Real.norm_eq_abs, Real.rpow_two] using
      lp.sum_rpow_le_norm_rpow (p := 2) (by norm_num) y s
  simp_rw [div_pow, ← Finset.sum_div]
  rw [div_le_iff₀ (by positivity)]
  nlinarith only [h, sq_nonneg ‖y‖]

/-- Every finitely supported vector has a lift of norm at most
four times its own norm. -/
theorem exists_lift_of_finite_support (y : ℓ²(ι, ℝ)) (s : Finset ι) (hy : ∀ i ∉ s, y i = 0) :
    ∃ f : C(K, ℝ), R.coefficients f = y ∧ ‖f‖ ≤ 4 * ‖y‖ := by
  by_cases h : y = 0
  · exact ⟨0, by simp [h]⟩
  have h' := norm_pos_iff.mpr h
  obtain ⟨g, hg, hgs, hgc⟩ := R.exists_lift_small s _ (scaled_sum_le s y h')
  refine ⟨(2 * ‖y‖) • g, lp.ext (funext fun i ↦ ?_), ?_⟩
  · rw [coefficients_apply, map_smul, smul_eq_mul]
    by_cases hi : i ∈ s
    · rw [hgs i hi, mul_div_cancel₀ _ (by positivity)]
    rw [hgc i hi, hy i hi, mul_zero]
  rw [norm_smul, Real.norm_eq_abs, abs_of_pos (by positivity : 0 < 2 * ‖y‖)]
  exact (mul_le_mul_of_nonneg_left hg (by positivity : 0 ≤ 2 * ‖y‖)).trans_eq (by ring)

/-- The Rademacher coefficients map onto the entire Hilbert space. -/
theorem surjective_coefficients : Surjective R.coefficients :=
  Banach.surjective_of_dense_lifts R.coefficients (by norm_num : (0 : ℝ) ≤ 4)
    (Banach.dense_lp_finite_support (p := 2) (by norm_num))
    fun y ⟨s, hy⟩ ↦ R.exists_lift_of_finite_support y s hy

end BanachCK.RademacherSystem

end TopologyByExample
