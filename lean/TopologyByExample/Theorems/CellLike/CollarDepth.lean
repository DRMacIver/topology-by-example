/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.GeoSimplex
import Mathlib.Tactic.Linarith

/-!
# A depth function for the boundary of any simplex

Measure depth by the least barycentric coordinate.
On the outer collar, bounded by half the inradius in
these coordinates, the nearest parallel boundary is
obtained by subtracting the common depth.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord McCord.Realization

namespace Geo

variable {n : ℕ} [NeZero n]

/-- Least barycentric coordinate. -/
def level (x : Geo n) : ℝ := Finset.univ.inf' Finset.univ_nonempty x.weight

@[fun_prop]
theorem continuous_level : Continuous (level (n := n)) :=
  Continuous.finset_inf'_apply (f := fun i (x : Geo n) ↦ x.weight i)
    Finset.univ_nonempty (fun i _ ↦ continuous_weight i)

theorem level_nonneg (x : Geo n) : 0 ≤ level x :=
  Finset.le_inf' _ _ fun i _ ↦ x.weight_nonneg i

theorem level_le (x : Geo n) (i : Fin n) : level x ≤ x.weight i :=
  Finset.inf'_le _ (Finset.mem_univ i)

theorem level_eq (x : Geo n) : ∃ i, level x = x.weight i := by
  obtain ⟨i, _, hi⟩ := Finset.exists_mem_eq_inf' Finset.univ_nonempty x.weight
  exact ⟨i, hi⟩

theorem level_boundary {x : Geo n} (h : Boundary x) : level x = 0 := by
  obtain ⟨i, hi⟩ := h
  exact le_antisymm ((level_le x i).trans_eq hi) (level_nonneg x)

/-- Width of the radial collar in barycentric units. -/
def width (n : ℕ) : ℝ := (1 / 2 : ℝ) / n

theorem real_pos (n : ℕ) [NeZero n] : 0 < (n : ℝ) :=
  by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne n)

theorem width_pos (n : ℕ) [NeZero n] : 0 < width n := div_pos (by norm_num) (real_pos n)

/-- Maximum common weight removed by the collar retraction. -/
def remove (x : Geo n) : ℝ := min (level x) (width n)

@[fun_prop] theorem continuous_remove : Continuous (remove (n := n)) :=
  continuous_level.min continuous_const

theorem room (x : Geo n) : 0 < 1 - n * remove x := by
  have h : remove x ≤ width n := min_le_right _ _
  rw [width, le_div_iff₀ (real_pos n), mul_comm] at h
  linarith

end Geo

end TopologyByExample.CellLike
