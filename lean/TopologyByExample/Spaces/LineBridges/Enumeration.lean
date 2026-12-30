/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LineBridges.Jumps
import Mathlib.Tactic.Linarith

/-!
# The large jumps span every bounded interval

Both tails of the prescribed jumps escape to infinity. Distinct
marks are ensured by the partition of the rationals into two
integer ranges and their complement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Jumps

private theorem index (m : ℕ) : ∃ n, m = 3 * n ∨ m = 3 * n + 1 ∨ m = 3 * n + 2 :=
  ⟨m / 3, by omega⟩

private theorem avoid_left (m n : ℕ) : (rest m : ℚ) ≠ n := by
  simpa only [Int.cast_natCast] using (rest m).property n

private theorem avoid_right (m n : ℕ) : (rest m : ℚ) ≠ -(n : ℚ) - 1 := by
  simpa only [Int.cast_sub, Int.cast_neg, Int.cast_natCast, Int.cast_one] using
    (rest m).property (-(n : ℤ) - 1)

private theorem opposite (m n : ℕ) : (m : ℚ) ≠ -(n : ℚ) - 1 := by
  have : 0 ≤ (n : ℚ) := Nat.cast_nonneg _
  linarith [Nat.cast_nonneg (α := ℚ) m]

theorem one_one : Injective q := by
  intro m n h
  obtain ⟨a, rfl | rfl | rfl⟩ := index m <;>
    obtain ⟨b, rfl | rfl | rfl⟩ := index n <;>
    simp only [first, second, third] at h
  · rw [Nat.cast_injective (R := ℚ) h]
  · exact (opposite a b h).elim
  · exact (avoid_left b a h.symm).elim
  · exact (opposite b a h.symm).elim
  · have he : (a : ℚ) = b := by linarith
    rw [Nat.cast_injective (R := ℚ) he]
  · exact (avoid_right b a h.symm).elim
  · exact (avoid_left a b h).elim
  · exact (avoid_right a b h).elim
  rw [rest.injective (Subtype.ext h)]

theorem dense : DenseRange (fun n ↦ (q n : ℝ)) := by
  apply Rat.denseRange_cast.mono
  rintro _ ⟨r, rfl⟩
  obtain ⟨n, rfl⟩ := onto r
  exact mem_range_self n

theorem jump (x y : ℝ) : ∃ n, x < (q n : ℝ) ∧ (q (n + 1) : ℝ) < y := by
  obtain ⟨n, hn⟩ := exists_nat_gt (max x (-y))
  refine ⟨3 * n, ?_, ?_⟩
  · rw [first, Rat.cast_natCast]
    exact lt_of_le_of_lt (le_max_left _ _) hn
  rw [second]
  push_cast
  linarith [lt_of_le_of_lt (le_max_right _ _) hn]

end Jumps

end TopologyByExample.LineBridges
