/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.CoordinateAxes
public import TopologyByExample.Theorems.Banach.Sequence.Support

/-!
# Rigidity of surjective isometries of real ℓᵖ

When the exponent differs from two, every surjective linear isometry
is a permutation of the coordinates followed by independent sign changes.
The index sets need not be countable or in the same universe.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach

open scoped lp ENNReal

variable {ι κ : Type*} {p : ℝ≥0∞} [Fact (1 ≤ p)]

theorem preservesAxes_lp (h₂ : p ≠ 2) (T : ℓ^p(ι, ℝ) ≃ₗᵢ[ℝ] ℓ^p(κ, ℝ)) :
    (lpAxes ι p).PreservesAxes (lpAxes κ p) T := by
  classical
  by_cases hp : p = ∞
  · subst p
    exact maxNorm_lp.preservesAxes maxNorm_lp T
  intro i j hn z hz
  refine (mul_eq_zero.mp
    ((lp_disjoint_iff hp h₂ T.toLinearIsometry ((lpAxes ι p).unit i) z).mpr ?_ j)).resolve_left hn
  intro k
  by_cases hk : k = i
  · exact mul_eq_zero_of_right _ (hk.symm ▸ (show z i = 0 from hz))
  exact mul_eq_zero_of_left ((lpAxes ι p).other hk) _

theorem signedPermutation_lp (h₂ : p ≠ 2) (T : ℓ^p(ι, ℝ) ≃ₗᵢ[ℝ] ℓ^p(κ, ℝ)) :
    (lpAxes ι p).SignedPermutation (lpAxes κ p) T :=
  (preservesAxes_lp h₂ T).signedPermutation (preservesAxes_lp h₂ T.symm)

/-- The coordinate formula, including the maximum norm. -/
theorem lp_isometry_apply (h₂ : p ≠ 2) (T : ℓ^p(ι, ℝ) ≃ₗᵢ[ℝ] ℓ^p(κ, ℝ)) :
    ∃ (e : ι ≃ κ) (σ : ι → ℝ), (∀ i, σ i = 1 ∨ σ i = -1) ∧
      ∀ x i, T x (e i) = σ i * x i := by
  obtain ⟨e, σ, hs, he⟩ := signedPermutation_lp h₂ T
  exact ⟨e, σ, fun i ↦ (abs_eq zero_le_one).mp (hs i), he⟩

end TopologyByExample.Banach
