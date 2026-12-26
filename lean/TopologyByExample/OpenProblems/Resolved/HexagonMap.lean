/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubicalHouseData
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Basic.Sign.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Ring

/-!
# Piecewise linear maps between the plane and three-space

The map `hexSum` from the plane is linear on each of the six cones spanned by two neighbouring
vertices of a hexagon and takes prescribed values at the vertices. The map `pl` from three-space to
the plane is linear on each octant. We compute the composition when the prescribed values of the
first map are sign vectors such that neighbours do not have coordinates of opposite signs.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CubicalHouse

/-- The map which is linear on the six cones of the hexagon and has the values `A 0, …, A 5` at its
vertices. -/
@[expose] public noncomputable def hexSum (A : ℕ → ℝ) (w : ℝ × ℝ) : ℝ :=
  max (max w.1 0 - max w.2 0) 0 * A 0 + min (max w.1 0) (max w.2 0) * A 1 +
    max (max w.2 0 - max w.1 0) 0 * A 2 + max (max (-w.1) 0 - max (-w.2) 0) 0 * A 3 +
    min (max (-w.1) 0) (max (-w.2) 0) * A 4 + max (max (-w.2) 0 - max (-w.1) 0) 0 * A 5

@[fun_prop]
public theorem continuous_hexSum (A : ℕ → ℝ) : Continuous (hexSum A) := by
  unfold hexSum
  fun_prop

/-- Every vector lies in one of the six cones. -/
public theorem exists_cone (w : ℝ × ℝ) : ∃ j < 6, ∃ α β : ℝ, 0 ≤ α ∧ 0 ≤ β ∧
    α ≤ |w.1| + |w.2| ∧ β ≤ |w.1| + |w.2| ∧
    w.1 = α * ((hex.getD j 0).1 : ℝ) + β * ((hex.getD ((j + 1) % 6) 0).1 : ℝ) ∧
    w.2 = α * ((hex.getD j 0).2 : ℝ) + β * ((hex.getD ((j + 1) % 6) 0).2 : ℝ) ∧
    ∀ A, hexSum A w = α * A j + β * A ((j + 1) % 6) := by
  obtain ⟨x, y⟩ := w
  have hx := le_abs_self x
  have hx' := neg_abs_le x
  have hy := le_abs_self y
  have hy' := neg_abs_le y
  have hx0 := abs_nonneg x
  have hy0 := abs_nonneg y
  rcases le_total 0 x with h1 | h1 <;> rcases le_total 0 y with h2 | h2
  · have e1 : max x 0 = x := max_eq_left h1
    have e2 : max (-x) 0 = 0 := max_eq_right (by linarith)
    have e3 : max y 0 = y := max_eq_left h2
    have e4 : max (-y) 0 = 0 := max_eq_right (by linarith)
    rcases le_total y x with h | h
    · refine ⟨0, by norm_num, x - y, y, by linarith, h2, by linarith, by linarith,
        by simp [hex], by simp [hex], fun A ↦ ?_⟩
      simp only [hexSum, e1, e2, e3, e4]
      rw [max_eq_left (by linarith), min_eq_right h, max_eq_right (by linarith)]
      simp
    · refine ⟨1, by norm_num, x, y - x, h1, by linarith, by linarith, by linarith,
        by simp [hex], by simp [hex], fun A ↦ ?_⟩
      simp only [hexSum, e1, e2, e3, e4]
      rw [max_eq_right (by linarith), min_eq_left h, max_eq_left (by linarith)]
      simp
  · have e1 : max x 0 = x := max_eq_left h1
    have e2 : max (-x) 0 = 0 := max_eq_right (by linarith)
    have e3 : max y 0 = 0 := max_eq_right h2
    have e4 : max (-y) 0 = -y := max_eq_left (by linarith)
    refine ⟨5, by norm_num, -y, x, by linarith, h1, by linarith, by linarith,
        by simp [hex], by simp [hex], fun A ↦ ?_⟩
    simp only [hexSum, e1, e2, e3, e4]
    rw [max_eq_left (by linarith), min_eq_right h1, max_eq_right (by linarith),
      max_eq_right (by linarith), min_eq_left (by linarith), max_eq_left (by linarith)]
    norm_num
    ring
  · have e1 : max x 0 = 0 := max_eq_right h1
    have e2 : max (-x) 0 = -x := max_eq_left (by linarith)
    have e3 : max y 0 = y := max_eq_left h2
    have e4 : max (-y) 0 = 0 := max_eq_right (by linarith)
    refine ⟨2, by norm_num, y, -x, h2, by linarith, by linarith, by linarith,
        by simp [hex], by simp [hex], fun A ↦ ?_⟩
    simp only [hexSum, e1, e2, e3, e4]
    rw [max_eq_right (by linarith), min_eq_left h2, max_eq_left (by linarith),
      max_eq_left (by linarith), min_eq_right (by linarith), max_eq_right (by linarith)]
    norm_num
  · have e1 : max x 0 = 0 := max_eq_right h1
    have e2 : max (-x) 0 = -x := max_eq_left (by linarith)
    have e3 : max y 0 = 0 := max_eq_right h2
    have e4 : max (-y) 0 = -y := max_eq_left (by linarith)
    rcases le_total y x with h | h
    · refine ⟨4, by norm_num, -x, x - y, by linarith, by linarith, by linarith, by linarith,
        by simp [hex], by simp [hex], fun A ↦ ?_⟩
      simp only [hexSum, e1, e2, e3, e4]
      rw [max_eq_right (b := (0 : ℝ)) (a := -x - -y) (by linarith),
        min_eq_left (a := -x) (b := -y) (by linarith),
        max_eq_left (b := (0 : ℝ)) (a := -y - -x) (by linarith)]
      simp only [sub_self, max_self, min_self]
      ring
    · refine ⟨3, by norm_num, y - x, -y, by linarith, by linarith, by linarith, by linarith,
        by simp [hex], by simp [hex], fun A ↦ ?_⟩
      simp only [hexSum, e1, e2, e3, e4]
      rw [max_eq_left (b := (0 : ℝ)) (a := -x - -y) (by linarith),
        min_eq_right (a := -x) (b := -y) (by linarith),
        max_eq_right (b := (0 : ℝ)) (a := -y - -x) (by linarith)]
      simp only [sub_self, max_self, min_self]
      ring

/-- The piecewise linear function on the line with slopes `p` and `-n`. -/
@[expose] public noncomputable def ramp (p n : ℤ) (v : ℝ) : ℝ := max v 0 * p + max (-v) 0 * n

@[fun_prop]
public theorem continuous_ramp (p n : ℤ) : Continuous (ramp p n) := by
  unfold ramp
  fun_prop

theorem ramp_mul (p n : ℤ) {α : ℝ} (hα : 0 ≤ α) (v : ℝ) : ramp p n (α * v) = α * ramp p n v := by
  unfold ramp
  rw [← mul_neg, ← mul_zero α, ← mul_max_of_nonneg _ _ hα, ← mul_max_of_nonneg _ _ hα, mul_zero]
  ring

/-- Sign values: `-1`, `0` or `1`. -/
theorem sign_cases {s : ℤ} (h : -1 ≤ s ∧ s ≤ 1) : s = -1 ∨ s = 0 ∨ s = 1 := by omega

/-- The slope of a piecewise linear function, by sign. -/
@[expose] public def slope (p n s : ℤ) : ℤ := if s = 0 then 0 else if 0 < s then p else n

/-- Piecewise linear functions are additive for summands of the same sign. -/
public theorem ramp_add (p n : ℤ) {α β : ℝ} (hα : 0 ≤ α) (hβ : 0 ≤ β) {s t : ℤ}
    (hs : -1 ≤ s ∧ s ≤ 1) (ht : -1 ≤ t ∧ t ≤ 1) (hst : 0 ≤ s * t) :
    ramp p n (α * s + β * t) = α * slope p n s + β * slope p n t := by
  have h1 : ∀ x : ℝ, 0 ≤ x → ramp p n x = x * p := fun x hx ↦ by
    rw [ramp, max_eq_left hx, max_eq_right (by linarith), zero_mul, add_zero]
  have h2 : ∀ x : ℝ, 0 ≤ x → ramp p n (-x) = x * n := fun x hx ↦ by
    rw [ramp, neg_neg, max_eq_left hx, max_eq_right (by linarith), zero_mul, zero_add]
  rcases sign_cases hs with rfl | rfl | rfl <;> rcases sign_cases ht with rfl | rfl | rfl <;>
    first | (exfalso; revert hst; norm_num; done) | norm_num [slope]
  · rw [show -α + -β = -(α + β) by ring, h2 _ (by linarith)]
    ring
  · exact h2 _ hα
  · exact h2 _ hβ
  · simp [ramp]
  · exact h1 _ hβ
  · exact h1 _ hα
  · rw [h1 _ (by linarith)]
    ring

/-- The value of a piecewise linear function in terms of the sign of the argument. -/
public theorem ramp_eq (p n : ℤ) (v : ℝ) :
    ramp p n v = |v| * slope p n (SignType.sign v : ℤ) := by
  rcases lt_trichotomy v 0 with h | rfl | h
  · rw [ramp, max_eq_right h.le, max_eq_left (by linarith), sign_neg h, abs_of_neg h]
    simp [slope]
  · simp [ramp]
  · rw [ramp, max_eq_left h.le, max_eq_right (by linarith), sign_pos h, abs_of_pos h]
    simp [slope]

/-- The sign of a positive combination of two signs which are not opposite. -/
public theorem sign_combination {α β : ℝ} (hα : 0 ≤ α) (hβ : 0 ≤ β) {s t : ℤ}
    (hs : -1 ≤ s ∧ s ≤ 1) (ht : -1 ≤ t ∧ t ≤ 1) (hst : 0 ≤ s * t) :
    (SignType.sign (α * s + β * t) : ℤ) =
      if α = 0 then (if β = 0 then 0 else t) else
        if β = 0 then s else if s = 0 then t else s := by
  have hp : ∀ x : ℝ, 0 < x → (SignType.sign x : ℤ) = 1 := fun x hx ↦ by rw [sign_pos hx]; rfl
  have hn : ∀ x : ℝ, 0 < x → (SignType.sign (-x) : ℤ) = -1 := fun x hx ↦ by
    rw [sign_neg (by linarith)]; rfl
  rcases hα.eq_or_lt with rfl | h1 <;> rcases hβ.eq_or_lt with rfl | h2
  · simp
  · rcases sign_cases ht with rfl | rfl | rfl <;> simp [h2.ne', hp _ h2, hn _ h2]
  · rcases sign_cases hs with rfl | rfl | rfl <;> simp [h1.ne', hp _ h1, hn _ h1]
  · have h3 := add_pos h1 h2
    have h4 : (SignType.sign (-α + -β) : ℤ) = -1 := by
      rw [show -α + -β = -(α + β) by ring, hn _ h3]
    have h5 : (SignType.sign (-β + -α) : ℤ) = -1 := by rw [add_comm, h4]
    rcases sign_cases hs with rfl | rfl | rfl <;> rcases sign_cases ht with rfl | rfl | rfl <;>
      first
      | (exfalso; revert hst; norm_num; done)
      | norm_num [h1.ne', h2.ne', hp _ h1, hp _ h2, hn _ h1, hn _ h2, h4, h5, hp _ h3]

end TopologyByExample.OpenProblems.Resolved.CubicalHouse
