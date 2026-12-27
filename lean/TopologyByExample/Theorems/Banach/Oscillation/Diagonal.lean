/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Oscillation.Compact
public import TopologyByExample.Theorems.Banach.Oscillation.Frames

/-!
# Normalized diagonals in Euclidean sums and their coordinate bounds

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Oscillation

open scoped Strong RealInnerProductSpace
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
variable {n : ℕ}

/-- An isometric diagonal, with an independent inverse rotation on each copy. -/
def diagonal (hn : 0 < n) (u : Fin n → H ≃ₗᵢ[ℝ] H) :
    H →ₗᵢ[ℝ] PiLp 2 (fun _ : Fin n ↦ H) where
  toFun x := WithLp.toLp 2 fun i ↦ (Real.sqrt n)⁻¹ • (u i).symm x
  map_add' x y := by ext i; simp [smul_add]
  map_smul' c x := by
    ext i
    simp only [map_smul, PiLp.smul_apply, RingHom.id_apply]
    exact smul_comm _ _ _
  norm_map' x := by
    have hn' : (0 : ℝ) < n := by exact_mod_cast hn
    apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
    rw [PiLp.norm_sq_eq_of_L2]
    change ∑ i, ‖(Real.sqrt n)⁻¹ • (u i).symm x‖ ^ 2 = ‖x‖ ^ 2
    simp only [norm_smul, LinearIsometryEquiv.norm_map, Real.norm_eq_abs,
      abs_inv, abs_of_nonneg (Real.sqrt_nonneg _), mul_pow, inv_pow, Real.sq_sqrt hn'.le,
      Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    rw [← mul_assoc, mul_inv_cancel₀ hn'.ne', one_mul]

theorem diagonal_dist_sq (hn : 0 < n) (u v : Fin n → H ≃ₗᵢ[ℝ] H) (x : H) :
    dist (diagonal hn u x) (diagonal hn v x) ^ 2 =
      (∑ i, dist ((u i).symm x) ((v i).symm x) ^ 2) / n := by
  rw [PiLp.dist_sq_eq_of_L2, Finset.sum_div]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  change dist ((Real.sqrt n)⁻¹ • _) ((Real.sqrt n)⁻¹ • _) ^ 2 = _
  rw [dist_smul₀, mul_pow, Real.norm_eq_abs, abs_inv, abs_of_nonneg (Real.sqrt_nonneg _),
    inv_pow, Real.sq_sqrt (Nat.cast_nonneg _), inv_mul_eq_div]

theorem diagonal_continuous_dist (hn : 0 < n) (z : Fin n → H ≃ₗᵢ[ℝ] H) (x : H) :
    Continuous fun u ↦ dist (diagonal hn u x) (diagonal hn z x) ^ 2 := by
  simp_rw [diagonal_dist_sq]
  refine (continuous_finsetSum _ fun i _ ↦ ?_).div_const _
  have h : Continuous fun u : Fin n → H ≃ₗᵢ[ℝ] H ↦ (u i)⁻¹ x :=
    (Strong.continuous_eval x).comp (continuous_apply i).inv
  exact (h.dist continuous_const).pow _

/-- Replacing one rotation has a cost of order 1/n. -/
theorem diagonal_cost (hn : 0 < n) (z : Fin n → H ≃ₗᵢ[ℝ] H) (x : H) (i : Fin n)
    (u v : Fin n → H ≃ₗᵢ[ℝ] H) (h : ∀ j, j ≠ i → u j = v j) :
    dist (diagonal hn u x) (diagonal hn z x) ^ 2 ≤
      dist (diagonal hn v x) (diagonal hn z x) ^ 2 + (2 * ‖x‖) ^ 2 / n := by
  rw [diagonal_dist_sq, diagonal_dist_sq, ← add_div]
  apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg _)
  have he : (2 * ‖x‖) ^ 2 = ∑ j : Fin n, if j = i then (2 * ‖x‖) ^ 2 else 0 := by simp
  rw [he, ← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun j _ ↦ ?_
  by_cases hj : j = i
  · rw [ite_eq_left hj]
    refine le_add_of_nonneg_of_le (sq_nonneg _) (pow_le_pow_left₀ dist_nonneg ?_ _)
    exact (dist_le_norm_add_norm _ _).trans_eq (by rw [LinearIsometryEquiv.norm_map,
      LinearIsometryEquiv.norm_map, two_mul])
  · rw [ite_eq_right hj, add_zero, h j hj]

end TopologyByExample.Banach.Oscillation
