/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusTrick.Local
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The lattice of holes

The excluded cubes are centred halfway between successive grid planes.
The compactness arguments below use a closed region at prescribed
distance from the centre set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric

namespace TopologyByExample.FixedPointIndex.TorusTrick

open Real Filter

/-- Centre of a period cube. -/
def centre (n : Grid) : E := (fun _ ↦ π) + lattice n

theorem centre_add (m n : Grid) : centre (m + n) = centre m + lattice n := by
  simp only [centre, map_add, add_assoc]

theorem centre_sep {n m : Grid} (h : n ≠ m) : 2 * π ≤ dist (centre n) (centre m) := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp h
  have h₁ : (1 : ℝ) ≤ |(n i : ℝ) - m i| := by
    exact_mod_cast Int.one_le_abs (sub_ne_zero.mpr hi)
  rw [centre, centre, dist_add_left]
  refine le_trans ?_ (dist_le_pi_dist _ _ i)
  change 2 * π ≤ dist (n i • (2 * π)) (m i • (2 * π))
  rw [Real.dist_eq, zsmul_eq_mul, zsmul_eq_mul, ← sub_mul, abs_mul,
    abs_of_pos (show 0 < 2 * π by positivity)]
  exact le_mul_of_one_le_left (by positivity) h₁

theorem centre_zero (n : Grid) : π ≤ dist 0 (centre n) := by
  have h : dist 0 (centre 0) = π := by
    simp [centre, pi_norm_const, Real.norm_eq_abs, abs_of_pos pi_pos]
  by_cases hn : n = 0
  · exact hn.symm ▸ h.ge
  linarith [centre_sep hn, dist_triangle (centre n) 0 (centre 0), dist_comm (centre n) 0]

theorem centre_unique {x : E} {n m : Grid} (hn : dist x (centre n) < π)
    (hm : dist x (centre m) ≤ π) : n = m := by
  by_contra h
  linarith [centre_sep h, dist_triangle_left (centre n) (centre m) x,
    dist_comm (centre n) x, dist_comm (centre m) x]

/-- The closed part outside the open holes at the given radius. -/
def safe (r : ℝ) : Set E := {x | ∀ n, r ≤ dist x (centre n)}

theorem safe_closed (r : ℝ) : IsClosed (safe r) := by
  rw [safe, ofPred_forall]
  exact isClosed_iInter fun _ ↦ isClosed_le continuous_const (by fun_prop)

theorem safe_add {x : E} {r : ℝ} (hx : x ∈ safe r) (n : Grid) :
    x + lattice n ∈ safe r := by
  intro m
  rw [show centre m = centre (m - n) + lattice n by rw [← centre_add, sub_add_cancel],
    dist_add_right]
  exact hx _

theorem safe_of_near {x : E} {n : Grid} {r : ℝ} (hn : dist x (centre n) ≤ π)
    (hx : r ≤ dist x (centre n)) : x ∈ safe r := by
  intro m
  by_cases h : r ≤ dist x (centre m)
  · exact h
  rw [centre_unique ((lt_of_not_ge h).trans_le (hx.trans hn)) hn]
  exact hx

theorem safe_central {x : E} {r : ℝ} (h : ‖x‖ + r ≤ π) : x ∈ safe r := by
  intro n
  have ht := dist_triangle 0 x (centre n)
  rw [dist_zero_left x] at ht
  linarith [centre_zero n]

theorem safe_nhds {x : E} {r s : ℝ} (hx : x ∈ safe s) (h : r < s) : safe r ∈ 𝓝 x := by
  apply mem_of_superset (ball_mem_nhds x (sub_pos.mpr h))
  intro y hy n
  have ht := dist_triangle x y (centre n)
  rw [dist_comm x y] at ht
  linarith [mem_ball.mp hy, hx n]

theorem wrap_norm (x : E) : ‖wrap x‖ ≤ π := by
  rw [pi_norm_le_iff_of_nonneg pi_pos.le]
  intro i
  exact abs_le.mpr ⟨(turn_mem (x i)).1, (turn_mem (x i)).2.le⟩

private theorem near_seam {x : E} (hx : x ∈ safe (3 * π / 4)) :
    ∃ i, |wrap x i| < π / 3 := by
  by_contra! h
  let m : Grid := fun i ↦ if wrap x i < 0 then -1 else 0
  obtain ⟨n, hn⟩ := exists_wrap x
  have ht : dist (wrap x) (centre m) ≤ 2 * π / 3 := by
    apply (dist_pi_le_iff (by positivity : 0 ≤ 2 * π / 3)).mpr
    intro i
    have hb : -π ≤ wrap x i ∧ wrap x i < π := turn_mem _
    have h₁ := h i
    change dist (wrap x i) (π + (if wrap x i < 0 then (-1 : ℤ) else 0) • (2 * π)) ≤ _
    rw [Real.dist_eq, abs_le]
    split_ifs with hi
    · rw [abs_of_neg hi] at h₁
      rw [neg_one_zsmul]
      constructor <;> linarith [pi_pos]
    · rw [abs_of_nonneg (not_lt.mp hi)] at h₁
      rw [zero_smul]
      constructor <;> linarith [pi_pos]
  have ht' := hx (m + n)
  rw [hn, centre_add, dist_add_right] at ht'
  linarith [pi_pos]

theorem raw_local {x : E} (hx : x ∈ safe (3 * π / 4)) : Local raw x := by
  obtain ⟨i, hi⟩ := near_seam hx
  obtain ⟨n, hn⟩ := exists_wrap x
  apply raw_local_shift (-n) i
  rwa [map_neg, hn, add_neg_cancel_right]

end TopologyByExample.FixedPointIndex.TorusTrick
