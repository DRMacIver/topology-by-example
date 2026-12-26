/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Bessel
public import Mathlib.Analysis.Normed.Lp.lpSpace

/-!
# The Rademacher coefficient operator

Bessel's inequality gives a contraction from the continuous functions to
the Hilbert space of square-summable families indexed by the signs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped lp ENNReal

namespace TopologyByExample.BanachCK.RademacherSystem

variable {ι K : Type*} [TopologicalSpace K] [CompactSpace K]
  (R : RademacherSystem ι K)

/-- The finite Bessel estimates in the form used by the `lp` norm. -/
lemma rpow_bound (f : C(K, ℝ)) (s : Finset ι) :
    ∑ i ∈ s, ‖R.coeff i f‖ ^ (2 : ℝ≥0∞).toReal ≤ ‖f‖ ^ (2 : ℝ≥0∞).toReal := by
  simpa [Real.norm_eq_abs, Real.rpow_two] using R.sum_coeff_sq_le s f

/-- The square-summable family of Rademacher coefficients. -/
def coefficientsLinear : C(K, ℝ) →ₗ[ℝ] ℓ²(ι, ℝ) where
  toFun f := ⟨fun i ↦ R.coeff i f, memℓp_gen' (R.rpow_bound f)⟩
  map_add' f g := lp.ext (funext fun i ↦ map_add (R.coeff i) f g)
  map_smul' a f := lp.ext (funext fun i ↦ map_smul (R.coeff i) a f)

/-- The coefficient operator of a Rademacher system. -/
def coefficients : C(K, ℝ) →L[ℝ] ℓ²(ι, ℝ) :=
  R.coefficientsLinear.mkContinuous 1 fun f ↦ by
    rw [one_mul]
    exact lp.norm_le_of_forall_sum_le (p := 2) (by norm_num) (norm_nonneg f) (R.rpow_bound f)

/-- Each coordinate of the coefficient operator is the corresponding moment. -/
theorem coefficients_apply (f : C(K, ℝ)) (i : ι) : R.coefficients f i = R.coeff i f := rfl

/-- The Rademacher coefficient operator is a contraction. -/
theorem norm_coefficients_le : ‖R.coefficients‖ ≤ 1 := by
  apply ContinuousLinearMap.opNorm_le_bound _ zero_le_one
  intro f
  rw [one_mul]
  exact lp.norm_le_of_forall_sum_le (p := 2) (by norm_num) (norm_nonneg f) (R.rpow_bound f)

end TopologyByExample.BanachCK.RademacherSystem
