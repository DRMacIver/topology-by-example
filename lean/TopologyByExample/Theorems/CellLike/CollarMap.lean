/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CollarDepth
public import TopologyByExample.Theorems.CellLike.HalfInterval

/-!
# A continuous radial expansion of a simplex

The map expands the inner simplex to the whole simplex and
projects the outer collar onto its boundary. The normalized
collar parameter is zero on the original boundary and one
on the seam.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord McCord.Realization

namespace Geo

open HalfInterval

variable {n : ℕ} [NeZero n]

/-- Subtract the common weight and restore total mass one. -/
def expand (x : Geo n) : Geo n :=
  ofArray (fun i ↦ (x.weight i - remove x) / (1 - n * remove x))
    (fun i ↦ div_nonneg (sub_nonneg.mpr
      ((min_le_left _ _).trans (level_le x i))) (room x).le) (by
      rw [← Finset.sum_div, Finset.sum_sub_distrib, x.sum_weight, Finset.sum_const,
        Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, div_self (room x).ne'])

theorem expand_weight (x : Geo n) (i : Fin n) :
    (expand x).weight i = (x.weight i - remove x) / (1 - n * remove x) := rfl

@[fun_prop]
theorem continuous_expand : Continuous (expand (n := n)) := by
  apply Geo.continuous
  intro i
  simp only [expand_weight]
  exact ((continuous_weight _).sub continuous_remove).div
    (continuous_const.sub (continuous_const.mul continuous_remove)) fun x ↦ (room x).ne'

theorem expand_fixed {x : Geo n} (h : Boundary x) : expand x = x := by
  have e : remove x = 0 := by
    rw [remove, level_boundary h, min_eq_left (width_pos n).le]
  exact ext fun i ↦ by simp [expand_weight, e]

theorem expand_outer {x : Geo n} (h : level x ≤ width n) : Boundary (expand x) := by
  obtain ⟨i, hi⟩ := level_eq x
  exact ⟨i, by rw [expand_weight, remove, min_eq_left h, hi, sub_self, zero_div]⟩

/-- Parameter measuring progress through the outer collar. -/
def elapsed (x : Geo n) : I := clip (level x / width n)

@[fun_prop]
theorem continuous_elapsed : Continuous (elapsed (n := n)) := by
  unfold elapsed
  fun_prop

theorem elapsed_boundary {x : Geo n} (h : Boundary x) : elapsed x = 0 := by
  rw [elapsed, level_boundary h, zero_div, clip_zero le_rfl]

theorem elapsed_inner {x : Geo n} (h : width n ≤ level x) : elapsed x = 1 :=
  clip_one ((one_le_div (width_pos n)).mpr h)

end Geo

end TopologyByExample.CellLike
