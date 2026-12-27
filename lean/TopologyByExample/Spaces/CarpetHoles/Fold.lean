/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetHoles.Triadic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith

/-!
# The three-branch folding map on the interval

The folding map has three inverse branches, with a reflection on the middle branch.
Deleting the initial digit by this map shifts all later middle-third tests and
reduces the exponent of a triadic denominator.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetHoles

open Metric CarpetPlane CarpetPolygon MengerCells

variable {n : ℕ} {t : ℝ}

private theorem reflected (ht : t ≤ 1) (h : middle n t) : middle n (1 - t) := by
  obtain ⟨j, hj⟩ := middle_cut.mp h
  have hb : j + 1 ≤ 3 ^ n := bound_index ht hj
  refine middle_cut.mpr ⟨3 ^ n - (j + 1), ?_⟩
  unfold cut
  rw [Nat.cast_sub hb, Nat.cast_add, Nat.cast_one, Nat.cast_pow, Nat.cast_ofNat,
    sub_mul, one_mul]
  have he : scale n = (3 : ℝ) ^ n * 3 := pow_succ _ _
  constructor <;> linarith [hj.1, hj.2]

theorem middle_reflect (ht : t ∈ Icc (0 : ℝ) 1) :
    middle n (1 - t) ↔ middle n t := by
  refine ⟨fun h ↦ ?_, reflected ht.2⟩
  simpa using reflected (sub_le_self 1 ht.1) h

/-- The triangular map with slopes three, minus three and three. -/
def fold (t : ℝ) : ℝ := min (3 * t) (max (2 - 3 * t) (3 * t - 2))

theorem fold_continuous : Continuous fold := by unfold fold; fun_prop

theorem fold_cases (t : ℝ) :
    fold t = 3 * t ∨ fold t = 2 - 3 * t ∨ fold t = 3 * t - 2 := by
  rcases min_choice (3 * t) (max (2 - 3 * t) (3 * t - 2)) with h | h
  · exact Or.inl h
  · exact Or.inr (by rw [fold, h]; exact max_choice _ _)

theorem fold_triadic (h : triadic (n + 1) t) : triadic n (fold t) := by
  obtain ⟨k, hk⟩ := h
  rw [pow_succ] at hk
  rcases fold_cases t with he | he | he
  · exact ⟨k, by rw [he]; linarith⟩
  · exact ⟨2 * (3 : ℤ) ^ n - k, by rw [he]; push_cast; linarith⟩
  · exact ⟨k - 2 * (3 : ℤ) ^ n, by rw [he]; push_cast; linarith⟩

/-- The three continuous right inverses on the unit interval. -/
def branch (d : Fin 3) (t : ℝ) : ℝ := (d.val + if d = 1 then 1 - t else t) / 3

theorem branch_continuous (d : Fin 3) : Continuous (branch d) := by
  unfold branch
  by_cases h : d = 1 <;> simp only [h, ↓reduceIte] <;> fun_prop

theorem branch_mem (d : Fin 3) (ht : t ∈ Icc (0 : ℝ) 1) :
    branch d t ∈ Icc (0 : ℝ) 1 := by
  fin_cases d <;> norm_num [branch] <;> constructor <;> linarith [ht.1, ht.2]

theorem branch_first (d : Fin 3) (ht : t ∈ Icc (0 : ℝ) 1)
    (hm : middle 0 (branch d t)) : d = 1 := by
  rw [middle_zero (branch_mem _ ht).2] at hm
  fin_cases d <;> norm_num [branch] at * <;> linarith [ht.1, ht.2]

theorem branch_next (n : ℕ) (d : Fin 3) (ht : t ∈ Icc (0 : ℝ) 1) :
    middle (n + 1) (branch d t) ↔ middle n t := by
  unfold branch
  by_cases h : d = 1
  · rw [ite_eq_left h, middle_succ _ _ (sub_nonneg.mpr ht.2), middle_reflect ht]
  · rw [ite_eq_right h, middle_succ _ _ ht.1]

private theorem first (ht : t ≤ 1 / 3) : fold t = 3 * t :=
  min_eq_left (le_max_of_le_left (by linarith))

private theorem second (h : 1 / 3 ≤ t) (h' : t ≤ 2 / 3) : fold t = 2 - 3 * t := by
  rw [fold, max_eq_left (by linarith : 3 * t - 2 ≤ 2 - 3 * t), min_eq_right (by linarith)]

private theorem third (ht : 2 / 3 ≤ t) : fold t = 3 * t - 2 := by
  rw [fold, max_eq_right (by linarith : 2 - 3 * t ≤ 3 * t - 2), min_eq_right (by linarith)]

theorem fold_branch (d : Fin 3) (ht : t ∈ Icc (0 : ℝ) 1) : fold (branch d t) = t := by
  fin_cases d <;> norm_num [branch]
  · rw [first (by linarith [ht.2])]
    ring
  · rw [second (by linarith [ht.2]) (by linarith [ht.1])]
    ring
  · rw [third (by linarith [ht.1])]
    ring

theorem fold_mem (ht : t ∈ Icc (0 : ℝ) 1) : fold t ∈ Icc (0 : ℝ) 1 := by
  by_cases h : t ≤ 1 / 3
  · rw [first h]
    constructor <;> linarith [ht.1]
  by_cases h' : 2 / 3 ≤ t
  · rw [third h']
    constructor <;> linarith [ht.2]
  rw [second (le_of_not_ge h) (le_of_not_ge h')]
  constructor <;> linarith

theorem select_branch (ht : t ∈ Icc (0 : ℝ) 1) :
    ∃ d : Fin 3, branch d (fold t) = t ∧ (d = 1 → middle 0 t) := by
  by_cases h : t ≤ 1 / 3
  · exact ⟨0, by rw [first h]; norm_num [branch], by simp⟩
  by_cases h' : 2 / 3 ≤ t
  · exact ⟨2, by rw [third h']; norm_num [branch], by simp⟩
  refine ⟨1, ?_, fun _ ↦ (middle_zero ht.2).mpr ⟨lt_of_not_ge h, lt_of_not_ge h'⟩⟩
  rw [second (le_of_not_ge h) (le_of_not_ge h')]
  norm_num [branch]
  ring

end TopologyByExample.CarpetHoles
