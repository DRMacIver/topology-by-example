/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Covariant.Average
import Mathlib.Analysis.Normed.Module.RCLike.Real
import Mathlib.Analysis.Real.Sqrt

/-!
# Invariant vectors with Lipschitz orbits

For a uniformly bounded linear action on a Hilbert space, any covariant
pair of orthogonal representations has the following property. Among
vectors invariant under the acting group, those for which the translation
orbit map is Lipschitz are dense.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Banach

variable {G K V : Type*} [Group G] [TopologicalSpace G]
  [NormedAddCommGroup K] [InnerProductSpace ℝ K] [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  {π : UniformlyBoundedAction G K} {U : IsometricRepresentation K V}
  {R : StrongLinearAction G V}

namespace OrbitSmoothing

/-- Averaging opposite translates bounds the displacement by twice the
translation vector. -/
theorem displacement_sq_le {z : V} {r L : ℝ}
    (h : ∀ x : K, ‖z‖ ^ 2 + r ^ 2 ≤ ‖(1 / 2 : ℝ) • (U.act x z + U.act (-x) z)‖ ^ 2 +
      (r + L * ‖x‖ ^ 2) ^ 2) (x : K) :
    ‖U.act x z - z‖ ^ 2 ≤ 2 * r * L * ‖x‖ ^ 2 + (L ^ 2 / 4) * ‖x‖ ^ 4 := by
  let t := (1 / 2 : ℝ) • x
  have ht : t + t = x := by
    unfold t
    rw [← add_smul, add_halves, one_smul]
  have hn : ‖t‖ = 1 / 2 * ‖x‖ := norm_smul_of_nonneg (by norm_num) _
  have he : ‖U.act t z - U.act (-t) z‖ = ‖U.act x z - z‖ := by
    rw [← U.norm_act t, map_sub, ← U.add_act, ← U.add_act, ht, add_neg_cancel, U.zero_act]
  have hp := parallelogram_law_with_norm ℝ (U.act t z) (U.act (-t) z)
  rw [he, U.norm_act, U.norm_act] at hp
  have hm := h t
  rw [norm_smul_of_nonneg (by norm_num : 0 ≤ (1 / 2 : ℝ)), hn] at hm
  linarith

omit [InnerProductSpace ℝ K] in
/-- A quadratic displacement estimate near zero and a bounded orbit give
a global Lipschitz estimate. -/
theorem exists_lipschitz_bound {z : V} {r L : ℝ} (hr : 0 ≤ r) (hL : 0 ≤ L)
    (h : ∀ x : K, ‖U.act x z - z‖ ^ 2 ≤ 2 * r * L * ‖x‖ ^ 2 + (L ^ 2 / 4) * ‖x‖ ^ 4) :
    ∃ B : ℝ, 0 ≤ B ∧ ∀ x, ‖U.act x z - z‖ ≤ B * ‖x‖ := by
  let B := √(2 * r * L + L ^ 2 / 4)
  refine ⟨max B (2 * ‖z‖), le_sup_of_le_right (by positivity), fun x ↦ ?_⟩
  rcases le_total ‖x‖ 1 with hx | hx
  · refine le_trans ?_ (mul_le_mul_of_nonneg_right (le_max_left ..) (norm_nonneg _))
    have hp : ‖x‖ ^ 4 ≤ ‖x‖ ^ 2 := pow_le_pow_of_le_one (norm_nonneg _) hx (by decide)
    refine le_of_sq_le_sq ((h x).trans ?_) (by unfold B; positivity)
    rw [mul_pow, show B ^ 2 = 2 * r * L + L ^ 2 / 4 by exact Real.sq_sqrt (by positivity),
      add_mul]
    gcongr
  · refine (norm_sub_le ..).trans ?_
    rw [U.norm_act, ← two_mul]
    exact (le_max_right ..).trans (le_mul_of_one_le_right
      (le_sup_of_le_right (by positivity)) hx)

end OrbitSmoothing

/-- Fixed vectors with Lipschitz orbits are dense among fixed vectors. -/
theorem UniformlyBoundedAction.Covariant.exists_lipschitz_fixed [CompleteSpace V]
    (h : π.Covariant U R) {v : V} (hv : ∀ g, R.act g v = v) {ε : ℝ} (hε : 0 < ε) :
    ∃ (z : V) (B : ℝ), 0 ≤ B ∧ ‖z - v‖ ≤ ε ∧ (∀ g, R.act g z = z) ∧
      ∀ x, ‖U.act x z - z‖ ≤ B * ‖x‖ := by
  obtain ⟨z, r, L, hr, hL, hz, hf, hm⟩ :=
    OrbitSmoothing.exists_average_bound h hv (half_pos hε)
  obtain ⟨B, hB, hb⟩ := OrbitSmoothing.exists_lipschitz_bound hr hL
    (OrbitSmoothing.displacement_sq_le hm)
  exact ⟨z, B, hB, hz.trans_eq (mul_div_cancel₀ _ (by norm_num : (2 : ℝ) ≠ 0)), hf, hb⟩

end TopologyByExample.Banach
