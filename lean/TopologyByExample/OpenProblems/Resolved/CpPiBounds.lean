/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpPiVertices
import Mathlib.Algebra.Order.Floor.Semiring

/-!
# How a marker controls every coordinate

Every descendant cube fits inside the cube from which it was sampled.
Fix vertex j. In each coordinate, all vertices lie in its interval enlarged
at either end by one minus their jth marker. This inequality is affine,
so it persists between vertices as well.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.CpPi

variable (d : Data) (x : ℝ)

private theorem nested (n : ℕ) :
    old d n (corner d x) ≤ corner d x (n + 2) ∧
    corner d x (n + 2) + width (n + 2) ≤ old d n (corner d x) + old d n width := by
  have hn := start_le n
  have ht := (sample d n).1.property
  have h : width (n + 2) ≤ old d n width := by
    unfold old
    have h₀ := width_anti (show start n ≤ n + 2 by omega)
    have h₁ := width_anti (show start n + 1 ≤ n + 2 by omega)
    linarith only [mul_le_mul_of_nonneg_left h₀ (sub_nonneg.mpr ht.2),
      mul_le_mul_of_nonneg_left h₁ ht.1]
  rw [corner_step]
  have h₀ := mul_nonneg (sub_nonneg.mpr h) (Real.sigmoid_nonneg ((sample d n).2 x))
  have h₁ := mul_le_mul_of_nonneg_left (Real.sigmoid_le_one ((sample d n).2 x))
    (sub_nonneg.mpr h)
  constructor <;> linarith only [h₀, h₁]

private theorem unit (n : ℕ) :
    0 ≤ corner d x n ∧ corner d x n + width n ≤ 1 := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    match n with
    | 0 => norm_num [corner_zero, width]
    | 1 => norm_num [corner_one, width]
    | n + 2 =>
      have hn := start_le n
      have ht := (sample d n).1.property
      have h₀ := ih (start n) (by omega)
      have h₁ := ih (start n + 1) (by omega)
      have hm := sub_nonneg.mpr ht.2
      have h := nested d x n
      constructor
      · exact (add_nonneg (mul_nonneg hm h₀.1) (mul_nonneg ht.1 h₁.1)).trans h.1
      · refine h.2.trans ?_
        unfold old
        linarith only [mul_le_mul_of_nonneg_left h₀.2 hm, mul_le_mul_of_nonneg_left h₁.2 ht.1]

private def close (a b c t u : ℝ) : Prop :=
  a - (1 - t) ≤ c ∧ c + u ≤ a + b + (1 - t)

private theorem combine {a b c t u c' t' u' : ℝ} (r : unitInterval)
    (h : close a b c t u) (h' : close a b c' t' u') :
    close a b ((1 - r.val) * c + r.val * c') ((1 - r.val) * t + r.val * t')
      ((1 - r.val) * u + r.val * u') := by
  have hr := sub_nonneg.mpr r.property.2
  constructor
  · linarith only [mul_le_mul_of_nonneg_left h.1 hr, mul_le_mul_of_nonneg_left h'.1 r.property.1]
  · linarith only [mul_le_mul_of_nonneg_left h.2 hr, mul_le_mul_of_nonneg_left h'.2 r.property.1]

private theorem corner_close (j n : ℕ) :
    close (corner d x j) (width j) (corner d x n) (marker d j n) (width n) := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    by_cases he : j = n
    · subst n
      rw [marker_self]
      constructor <;> linarith
    match n with
    | 0 =>
      rw [marker_zero, ite_eq_right he]
      obtain ⟨h₀, h₁⟩ := unit d x j
      obtain ⟨h₂, h₃⟩ := unit d x 0
      constructor <;> linarith [width_pos j]
    | 1 =>
      rw [marker_one, ite_eq_right he]
      obtain ⟨h₀, h₁⟩ := unit d x j
      obtain ⟨h₂, h₃⟩ := unit d x 1
      constructor <;> linarith [width_pos j]
    | n + 2 =>
      have := start_le n
      rw [marker_step d j n he]
      have h := combine (sample d n).1 (ih (start n) (by omega)) (ih (start n + 1) (by omega))
      exact ⟨h.1.trans (nested d x n).1, (nested d x n).2.trans h.2⟩

/-- Every positive time has a representation with a positive remainder.
An integer belongs to the segment ending there. -/
public theorem segment (t : ℝ) (ht : 0 < t) :
    ∃ n : ℕ, ∃ r : unitInterval, 0 < r.val ∧ t = (n : ℝ) + r.val := by
  have hp : 0 < ⌈t⌉₊ := Nat.pos_of_ne_zero fun h ↦ ht.not_ge (Nat.ceil_eq_zero.mp h)
  obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero hp.ne'
  have h₀ := Nat.le_ceil t
  have h₁ := Nat.ceil_lt_add_one ht.le
  rw [hn, Nat.cast_succ] at h₀ h₁
  exact ⟨n, ⟨t - ↑n, by constructor <;> linarith⟩, by dsimp; linarith, by dsimp; ring⟩

public theorem line_width_pos (t : ℝ) (ht : 0 < t) : 0 < line width t := by
  obtain ⟨n, r, hr, rfl⟩ := segment t ht
  rw [line_eq _ _ _ r.property]
  exact add_pos_of_nonneg_of_pos
    (mul_nonneg (sub_nonneg.mpr r.property.2) (width_pos _).le) (mul_pos hr (width_pos _))

/-- A high marker forces every coordinate into a narrow interval. -/
public theorem bound (j : ℕ) (t y : ℝ) (ht : 0 < t)
    (hm : 1 - width j < line (marker d j) t) :
    |line (corner d x) t + line width t * Real.sigmoid y - corner d x j| ≤ 2 * width j := by
  have hw := line_width_pos t ht
  have h₀ := mul_nonneg hw.le (Real.sigmoid_nonneg y)
  have h₁ := mul_le_mul_of_nonneg_left (Real.sigmoid_le_one y) hw.le
  have h : close (corner d x j) (width j) (line (corner d x) t)
      (line (marker d j) t) (line width t) := by
    obtain ⟨n, r, _, rfl⟩ := segment t ht
    rw [line_eq _ _ _ r.property, line_eq _ _ _ r.property, line_eq _ _ _ r.property]
    exact combine r (corner_close d x j n) (corner_close d x j (n + 1))
  rw [abs_le]
  constructor <;> linarith [h.1, h.2, width_pos j]

end TopologyByExample.OpenProblems.Resolved.CpPi
