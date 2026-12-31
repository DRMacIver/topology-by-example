/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Spacing
public import Mathlib.Algebra.Order.Archimedean.Real.Basic

/-!
# Gaps and rounding in a lattice

At a distance strictly below one step from a lattice point, every
comparison against a lattice level either has the same sign at both
points or is an equality at the lattice point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Set

variable {h a b c ε : ℝ}

/-- Integer index of the lower grid point. -/
def index (h a : ℝ) : ℤ := ⌊a / h⌋

theorem Line.index_eq (hp : 0 < h) (n : ℤ) : index h (n * h) = n := by
  rw [index, mul_div_cancel_right₀ _ hp.ne', Int.floor_intCast]

theorem Line.coord (ha : Line h a) (hp : 0 < h) : a = index h a * h := by
  obtain ⟨n, rfl⟩ := ha
  rw [index_eq hp]

theorem Line.gap (ha : Line h a) (hb : Line h b) (hp : 0 < h) (he : a < b) : a + h ≤ b := by
  obtain ⟨m, rfl⟩ := ha
  obtain ⟨n, rfl⟩ := hb
  have ht : m + 1 ≤ n := by
    apply Int.add_one_le_of_lt
    exact_mod_cast (mul_lt_mul_iff_left₀ hp).mp he
  have hu := mul_le_mul_of_nonneg_right (show (m : ℝ) + 1 ≤ n by exact_mod_cast ht) hp.le
  rwa [add_mul, one_mul] at hu

theorem Line.index_le (ha : Line h a) (hb : Line h b) (hp : 0 < h) (he : a ≤ b + h) :
    index h a ≤ index h b + 1 := by
  have ht : (index h a : ℝ) * h ≤ (index h b + 1 : ℝ) * h := by
    rw [add_mul, one_mul, ← ha.coord hp, ← hb.coord hp]
    exact he
  exact_mod_cast (mul_le_mul_iff_left₀ hp).mp ht

theorem Line.equal (ha : Line h a) (hb : Line h b) (hp : 0 < h) (he : dist a b < h) : a = b := by
  rw [Real.dist_eq, abs_lt] at he
  rcases lt_trichotomy a b with ht | ht | ht
  · linarith [ha.gap hb hp ht]
  · exact ht
  linarith [hb.gap ha hp ht]

theorem Line.sign (ha : Line h a) (hb : Line h b) (hp : 0 < h)
    (he : dist b c < h) (hne : a ≠ b) : side a c = side a b := by
  rw [Real.dist_eq, abs_lt] at he
  rcases lt_or_gt_of_ne hne with ht | ht
  · rw [side_pos.mpr ht, side_pos.mpr (show a < c by linarith [ha.gap hb hp ht])]
  rw [side_neg.mpr ht, side_neg.mpr (show c < a by linarith [hb.gap ha hp ht])]

theorem index_close (hp : 0 < h) (a : ℝ) : dist (index h a * h) a < h := by
  have hl := (le_div_iff₀ hp).mp (Int.floor_le (a / h))
  have hu := (div_lt_iff₀ hp).mp (Int.lt_floor_add_one (a / h))
  rw [Real.dist_eq, abs_lt]
  unfold index
  constructor <;> linarith

theorem Line.add_step (ha : Line h a) : Line h (a + h) := by
  obtain ⟨m, rfl⟩ := ha
  exact ⟨m + 1, by simp only [Int.cast_add, Int.cast_one, add_mul, one_mul]⟩

end TopologyByExample.FixedPointIndex.Cubical
