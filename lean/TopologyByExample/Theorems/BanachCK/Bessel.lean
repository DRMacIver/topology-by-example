/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Rademacher
import Mathlib.Tactic.Linarith

/-!
# Bessel's inequality for a Rademacher system

The sum of the squares of finitely many coefficients is bounded by
the square of the supremum norm. Only positivity of the mean and
orthogonality of the coordinates enter the estimate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BanachCK.RademacherSystem

variable {ι K : Type*} [TopologicalSpace K] [CompactSpace K]
  (R : RademacherSystem ι K)

/-- The coefficient at a single sign. -/
def coeff (i : ι) : C(K, ℝ) →ₗ[ℝ] ℝ where
  toFun f := R.mean (R.r i * f)
  map_add' f g := by rw [mul_add, map_add]
  map_smul' a f := by rw [mul_smul_comm, map_smul, RingHom.id_apply]

/-- Each sign has coefficient one at its own index. -/
theorem coeff_self (i : ι) : R.coeff i (R.r i) = 1 := by
  simpa [coeff, R.one] using R.mean_mul_twice i 1

/-- Orthogonality of different signs. -/
theorem coeff_of_ne {i j : ι} (h : j ≠ i) : R.coeff i (R.r j) = 0 :=
  R.centered i _ fun _ _ he ↦ he j h

/-- The mean against a finite linear combination of signs. -/
theorem mean_sum_mul (s : Finset ι) (a : ι → ℝ) (f : C(K, ℝ)) :
    R.mean ((∑ i ∈ s, a i • R.r i) * f) = ∑ i ∈ s, a i * R.coeff i f := by
  rw [Finset.sum_mul, map_sum]
  exact Finset.sum_congr rfl fun i _ ↦ by rw [smul_mul_assoc, map_smul]; rfl

/-- Recovery of a coefficient from a finite expansion. -/
theorem coeff_sum_of_mem (s : Finset ι) (a : ι → ℝ) {i : ι} (hi : i ∈ s) :
    R.coeff i (∑ j ∈ s, a j • R.r j) = a i := by
  classical
  rw [map_sum, Finset.sum_eq_single_of_mem i hi, map_smul, coeff_self, smul_eq_mul, mul_one]
  exact fun j _ hj ↦ by rw [map_smul, coeff_of_ne _ hj, smul_zero]

/-- Positivity bounds the second moment by the square of the supremum norm. -/
theorem mean_mul_self_le (f : C(K, ℝ)) : R.mean (f * f) ≤ ‖f‖ ^ 2 := by
  have h : 0 ≤ R.mean ((‖f‖ ^ 2) • (1 : C(K, ℝ)) - f * f) := by
    apply R.pos
    intro x
    change 0 ≤ ‖f‖ ^ 2 * 1 - f x * f x
    rw [mul_one, ← sq, sub_nonneg]
    exact sq_le_sq.mpr (by simpa [Real.norm_eq_abs] using f.norm_coe_le_norm x)
  simpa [map_sub, map_smul, R.one, sub_nonneg] using h

/-- Bessel's inequality in finite coordinates. -/
theorem sum_coeff_sq_le (s : Finset ι) (f : C(K, ℝ)) :
    ∑ i ∈ s, R.coeff i f ^ 2 ≤ ‖f‖ ^ 2 := by
  let a (i : ι) := R.coeff i f
  let g := ∑ i ∈ s, a i • R.r i
  have hfg : R.mean (g * f) = ∑ i ∈ s, R.coeff i f ^ 2 := by
    rw [mean_sum_mul]
    exact Finset.sum_congr rfl fun i _ ↦ (sq _).symm
  have hgg : R.mean (g * g) = R.mean (g * f) := by
    rw [mean_sum_mul, mean_sum_mul]
    exact Finset.sum_congr rfl fun i hi ↦ congrArg _ (R.coeff_sum_of_mem s a hi)
  have h := R.pos ((f - g) * (f - g)) fun x ↦ mul_self_nonneg ((f - g) x)
  rw [sub_mul, mul_sub, mul_sub, mul_comm f g, map_sub, map_sub, map_sub, hgg] at h
  exact le_trans (by linarith only [h, hfg]) (R.mean_mul_self_le f)

end TopologyByExample.BanachCK.RademacherSystem
