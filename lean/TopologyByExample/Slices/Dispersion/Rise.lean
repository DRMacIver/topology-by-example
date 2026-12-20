/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# A path escaping the finite-dimensional stages of the cube

Every coordinate tends to one. Coordinate k records the parameter exactly, and
away from time one the support is uniformly bounded.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open scoped unitInterval

namespace TopologyByExample.PilotTail

/-- The kth coordinate is a clock. Each other coordinate rises on a final interval. -/
def rise (k i : ℕ) (t : I) : I :=
  if i = k then t else
    ⟨max 0 (1 - ((i : ℝ) + 1) * (1 - t.val)), le_max_left _ _,
      max_le zero_le_one (sub_le_self _ (mul_nonneg (by positivity) (sub_nonneg.mpr t.property.2)))⟩

/-- Continuity of the coordinate paths. -/
theorem continuous_rise (k i : ℕ) : Continuous (rise k i) := by
  unfold rise
  split <;> fun_prop

/-- Initial values. -/
theorem rise_zero (k i : ℕ) : rise k i 0 = 0 := by
  unfold rise
  split
  · rfl
  · apply Subtype.ext
    simp only [Icc.coe_zero, sub_zero, mul_one]
    exact max_eq_left (by linarith [Nat.cast_nonneg (α := ℝ) i])

/-- Final values. -/
theorem rise_one (k i : ℕ) : rise k i 1 = 1 := by
  unfold rise
  split
  · rfl
  · apply Subtype.ext
    simp

/-- Exact parameter recovery. -/
theorem rise_clock (k : ℕ) (t : I) : rise k k t = t := by simp [rise]

/-- A single support bound works for all times in a compact set missing one. -/
theorem rise_bound (k : ℕ) {C : Set I} (hc : IsCompact C) (hone : 1 ∉ C) :
    ∃ n : ℕ, ∀ t ∈ C, ∀ i ≥ n, rise k i t = 0 := by
  rcases C.eq_empty_or_nonempty with rfl | h
  · exact ⟨0, by simp⟩
  obtain ⟨a, ha, hmax⟩ := hc.exists_isMaxOn h (continuous_id.continuousOn)
  have ha1 : (a : ℝ) < 1 :=
    unitInterval.coe_lt_one.mpr (unitInterval.lt_one_iff_ne_one.mpr (ne_of_mem_of_not_mem ha hone))
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.mpr ha1)
  refine ⟨max n (k + 1), fun t ht i hi ↦ ?_⟩
  have hni : (n : ℝ) ≤ i := Nat.cast_le.mpr ((le_max_left _ _).trans hi)
  have hki : k < i := (le_max_right _ _).trans hi
  have ht' : (t : ℝ) ≤ a := hmax ht
  have hh : 1 ≤ (1 - (t : ℝ)) * ((i : ℝ) + 1) :=
    ((div_lt_iff₀ (by positivity : (0 : ℝ) < n + 1)).mp hn).le.trans
      (mul_le_mul (by linarith) (by linarith) (by positivity) (by linarith))
  unfold rise
  rw [ite_eq_right hki.ne']
  apply Subtype.ext
  exact max_eq_left (sub_nonpos.mpr (by rwa [mul_comm]))

end TopologyByExample.PilotTail
