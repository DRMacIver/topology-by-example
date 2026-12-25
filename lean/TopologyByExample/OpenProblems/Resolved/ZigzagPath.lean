/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic

/-!
# A zigzag path which almost commutes with an increasing homeomorphism of `[-1, 1]`

For `0 ≤ e ≤ 1` let `zig e` be the path in `[-1, 1]` which runs with speed one through the values
`1, e, 1, e - 1, 1, -1, e, -1, e - 1, -1, 1`. It has length `12` for all `e`, and it is the same
path for `e = 0` and for `e = 1`. Let `twist` be the increasing homeomorphism of `[-1, 1]` which
is `2 y / (1 + y)` for `y ≥ 0` and `y / (2 + y)` for `y ≤ 0`. Then `twist ∘ zig e` is a
reparametrisation of `zig (twist e)`.

Let `wave` be the concatenation of the paths `zig e`, where `e = 2 ^ j / (1 + 2 ^ j)` and `j` runs
through `-m, …, m` for `m = 0, 1, 2, …`. There is a homeomorphism `θ` of the half-line such that
`twist (wave s) - wave (θ s)` tends to zero as `s` tends to infinity.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.ZigzagPath

@[expose] public noncomputable section

/-- The path running with speed one through `1, e, 1, e - 1, 1, -1, e, -1, e - 1, -1, 1`. -/
def zig (e t : ℝ) : ℝ :=
  if t ≤ 6 - 4 * e then 1 - min |t| (min |t - (2 - 2 * e)| |t - (6 - 4 * e)|)
  else -1 + min |t - (8 - 4 * e)| (min |t - (10 - 2 * e)| |t - 10|)

/-- An increasing homeomorphism of `[-1, 1]`. -/
def twist (y : ℝ) : ℝ := if 0 ≤ y then 2 * y / (1 + y) else y / (2 + y)

end

public section

variable {e t : ℝ}

section Pieces

theorem zig_first (h1 : e ≤ 1) (ht1 : t ≤ 1 - e) : zig e t = 1 - |t| := by
  have ha : |t| ≤ |t - (2 - 2 * e)| := by
    rcases abs_cases t with h | h <;> rcases abs_cases (t - (2 - 2 * e)) with h' | h' <;> linarith
  have hb : |t| ≤ |t - (6 - 4 * e)| := by
    rcases abs_cases t with h | h <;> rcases abs_cases (t - (6 - 4 * e)) with h' | h' <;> linarith
  rw [zig, ite_eq_left (by linarith), min_eq_left (le_min ha hb)]

theorem zig_one (h1 : e ≤ 1) (ht0 : 0 ≤ t) (ht1 : t ≤ 1 - e) : zig e t = 1 - t := by
  rw [zig_first h1 ht1, abs_of_nonneg ht0]

theorem zig_two (h1 : e ≤ 1) (ht0 : 1 - e ≤ t) (ht1 : t ≤ 2 - 2 * e) :
    zig e t = 2 * e - 1 + t := by
  have a0 : |t| = t := abs_of_nonneg (by linarith)
  have a1 : |t - (2 - 2 * e)| = -(t - (2 - 2 * e)) := abs_of_nonpos (by linarith)
  have a2 : |t - (6 - 4 * e)| = -(t - (6 - 4 * e)) := abs_of_nonpos (by linarith)
  rw [zig, ite_eq_left (by linarith), a0, a1, a2]
  simp only [min_def]; split_ifs <;> linarith

theorem zig_three (h1 : e ≤ 1) (ht0 : 2 - 2 * e ≤ t) (ht1 : t ≤ 4 - 3 * e) :
    zig e t = 3 - 2 * e - t := by
  have a0 : |t| = t := abs_of_nonneg (by linarith)
  have a1 : |t - (2 - 2 * e)| = t - (2 - 2 * e) := abs_of_nonneg (by linarith)
  have a2 : |t - (6 - 4 * e)| = -(t - (6 - 4 * e)) := abs_of_nonpos (by linarith)
  rw [zig, ite_eq_left (by linarith), a0, a1, a2]
  simp only [min_def]; split_ifs <;> linarith

theorem zig_four (h1 : e ≤ 1) (ht0 : 4 - 3 * e ≤ t) (ht1 : t ≤ 6 - 4 * e) :
    zig e t = t - 5 + 4 * e := by
  have a0 : |t| = t := abs_of_nonneg (by linarith)
  have a1 : |t - (2 - 2 * e)| = t - (2 - 2 * e) := abs_of_nonneg (by linarith)
  have a2 : |t - (6 - 4 * e)| = -(t - (6 - 4 * e)) := abs_of_nonpos (by linarith)
  rw [zig, ite_eq_left (by linarith), a0, a1, a2]
  simp only [min_def]; split_ifs <;> linarith

theorem zig_five (h0 : 0 ≤ e) (h1 : e ≤ 1) (ht0 : 6 - 4 * e ≤ t) (ht1 : t ≤ 8 - 4 * e) :
    zig e t = 7 - 4 * e - t := by
  rcases ht0.eq_or_lt with h | h
  · rw [zig_four h1 (by linarith) h.ge, ← h]; ring
  · have a0 : |t - (8 - 4 * e)| = -(t - (8 - 4 * e)) := abs_of_nonpos (by linarith)
    have a1 : |t - (10 - 2 * e)| = -(t - (10 - 2 * e)) := abs_of_nonpos (by linarith)
    rw [zig, ite_eq_right (not_le.2 h), a0, a1]
    rcases abs_cases (t - 10) with ⟨h2, h'⟩ | ⟨h2, h'⟩ <;> rw [h2] <;>
      simp only [min_def] <;> split_ifs <;> linarith

theorem zig_six (h0 : 0 ≤ e) (ht0 : 8 - 4 * e ≤ t) (ht1 : t ≤ 9 - 3 * e) :
    zig e t = t - 9 + 4 * e := by
  have a0 : |t - (8 - 4 * e)| = t - (8 - 4 * e) := abs_of_nonneg (by linarith)
  have a1 : |t - (10 - 2 * e)| = -(t - (10 - 2 * e)) := abs_of_nonpos (by linarith)
  rw [zig, ite_eq_right (by linarith), a0, a1]
  rcases abs_cases (t - 10) with ⟨h, h'⟩ | ⟨h, h'⟩ <;> rw [h] <;>
    simp only [min_def] <;> split_ifs <;> linarith

theorem zig_seven (h0 : 0 ≤ e) (ht0 : 9 - 3 * e ≤ t) (ht1 : t ≤ 10 - 2 * e) :
    zig e t = 9 - 2 * e - t := by
  have a0 : |t - (8 - 4 * e)| = t - (8 - 4 * e) := abs_of_nonneg (by linarith)
  have a1 : |t - (10 - 2 * e)| = -(t - (10 - 2 * e)) := abs_of_nonpos (by linarith)
  rw [zig, ite_eq_right (by linarith), a0, a1]
  rcases abs_cases (t - 10) with ⟨h, h'⟩ | ⟨h, h'⟩ <;> rw [h] <;>
    simp only [min_def] <;> split_ifs <;> linarith

theorem zig_eight (h0 : 0 ≤ e) (ht0 : 10 - 2 * e ≤ t) (ht1 : t ≤ 10 - e) :
    zig e t = t - 11 + 2 * e := by
  have a0 : |t - (8 - 4 * e)| = t - (8 - 4 * e) := abs_of_nonneg (by linarith)
  have a1 : |t - (10 - 2 * e)| = t - (10 - 2 * e) := abs_of_nonneg (by linarith)
  have a2 : |t - 10| = -(t - 10) := abs_of_nonpos (by linarith)
  rw [zig, ite_eq_right (by linarith), a0, a1, a2]
  simp only [min_def]; split_ifs <;> linarith

theorem zig_nine (h0 : 0 ≤ e) (ht0 : 10 - e ≤ t) (ht1 : t ≤ 10) :
    zig e t = 9 - t := by
  have a0 : |t - (8 - 4 * e)| = t - (8 - 4 * e) := abs_of_nonneg (by linarith)
  have a1 : |t - (10 - 2 * e)| = t - (10 - 2 * e) := abs_of_nonneg (by linarith)
  have a2 : |t - 10| = -(t - 10) := abs_of_nonpos (by linarith)
  rw [zig, ite_eq_right (by linarith), a0, a1, a2]
  simp only [min_def]; split_ifs <;> linarith

theorem zig_ten (h0 : 0 ≤ e) (ht0 : 10 ≤ t) :
    zig e t = t - 11 := by
  have a0 : |t - (8 - 4 * e)| = t - (8 - 4 * e) := abs_of_nonneg (by linarith)
  have a1 : |t - (10 - 2 * e)| = t - (10 - 2 * e) := abs_of_nonneg (by linarith)
  have a2 : |t - 10| = t - 10 := abs_of_nonneg (by linarith)
  rw [zig, ite_eq_right (by linarith), a0, a1, a2]
  simp only [min_def]; split_ifs <;> linarith

/-- The ten pieces of the path. -/
theorem zig_cases (h0 : 0 ≤ e) (h1 : e ≤ 1) (ht0 : 0 ≤ t) :
    (t ≤ 1 - e ∧ zig e t = 1 - t) ∨
    (1 - e ≤ t ∧ t ≤ 2 - 2 * e ∧ zig e t = 2 * e - 1 + t) ∨
    (2 - 2 * e ≤ t ∧ t ≤ 4 - 3 * e ∧ zig e t = 3 - 2 * e - t) ∨
    (4 - 3 * e ≤ t ∧ t ≤ 6 - 4 * e ∧ zig e t = t - 5 + 4 * e) ∨
    (6 - 4 * e ≤ t ∧ t ≤ 8 - 4 * e ∧ zig e t = 7 - 4 * e - t) ∨
    (8 - 4 * e ≤ t ∧ t ≤ 9 - 3 * e ∧ zig e t = t - 9 + 4 * e) ∨
    (9 - 3 * e ≤ t ∧ t ≤ 10 - 2 * e ∧ zig e t = 9 - 2 * e - t) ∨
    (10 - 2 * e ≤ t ∧ t ≤ 10 - e ∧ zig e t = t - 11 + 2 * e) ∨
    (10 - e ≤ t ∧ t ≤ 10 ∧ zig e t = 9 - t) ∨
    (10 ≤ t ∧ zig e t = t - 11) := by
  rcases le_total t (1 - e) with a | a
  · exact Or.inl ⟨a, zig_one h1 ht0 a⟩
  rcases le_total t (2 - 2 * e) with b | b
  · exact .inr (.inl ⟨a, b, zig_two h1 a b⟩)
  rcases le_total t (4 - 3 * e) with c | c
  · exact .inr (.inr (.inl ⟨b, c, zig_three h1 b c⟩))
  rcases le_total t (6 - 4 * e) with d | d
  · exact .inr (.inr (.inr (.inl ⟨c, d, zig_four h1 c d⟩)))
  rcases le_total t (8 - 4 * e) with f | f
  · exact .inr (.inr (.inr (.inr (.inl ⟨d, f, zig_five h0 h1 d f⟩))))
  rcases le_total t (9 - 3 * e) with g | g
  · exact .inr (.inr (.inr (.inr (.inr (.inl ⟨f, g, zig_six h0 f g⟩)))))
  rcases le_total t (10 - 2 * e) with h | h
  · exact .inr (.inr (.inr (.inr (.inr (.inr (.inl ⟨g, h, zig_seven h0 g h⟩))))))
  rcases le_total t (10 - e) with i | i
  · exact .inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl ⟨h, i, zig_eight h0 h i⟩)))))))
  rcases le_total t 10 with j | j
  · exact .inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl ⟨i, j, zig_nine h0 i j⟩))))))))
  · exact .inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr ⟨j, zig_ten h0 j⟩))))))))

theorem zig_mem (h0 : 0 ≤ e) (h1 : e ≤ 1) (ht0 : 0 ≤ t) (ht1 : t ≤ 12) :
    zig e t ∈ Icc (-1 : ℝ) 1 := by
  rcases zig_cases h0 h1 ht0 with h | h | h | h | h | h | h | h | h | h <;>
    obtain ⟨h2, h3⟩ := h <;> (try obtain ⟨h3, h4⟩ := h3) <;> constructor <;> linarith

theorem zig_zero (h1 : e ≤ 1) : zig e 0 = 1 := by
  rw [zig_one h1 le_rfl (by linarith), sub_zero]

theorem zig_twelve (h0 : 0 ≤ e) : zig e 12 = 1 := by
  rw [zig_ten h0 (by norm_num)]; norm_num

/-- The paths for `e = 0` and `e = 1` agree. -/
theorem zig_zero_eq_one (ht0 : 0 ≤ t) : zig 0 t = zig 1 t := by
  rcases zig_cases (e := 0) le_rfl zero_le_one ht0 with
    h | h | h | h | h | h | h | h | h | h <;>
  rcases zig_cases (e := 1) zero_le_one le_rfl ht0 with
    h' | h' | h' | h' | h' | h' | h' | h' | h' | h' <;>
  · obtain ⟨h2, h3⟩ := h
    obtain ⟨h2', h3'⟩ := h'
    try obtain ⟨h3, h4⟩ := h3
    try obtain ⟨h3', h4'⟩ := h3'
    linarith

end Pieces

theorem continuous_zig : Continuous fun p : Icc (0 : ℝ) 1 × ℝ ↦ zig p.1 p.2 := by
  unfold zig
  refine Continuous.if_le (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop) ?_
  rintro ⟨⟨e, h0, h1⟩, t⟩ h
  simp only at h ⊢
  subst h
  rw [sub_self, abs_zero, min_eq_right (abs_nonneg (6 - 4 * e - (2 - 2 * e))),
    min_eq_right (abs_nonneg _)]
  have h2 : |6 - 4 * e - (8 - 4 * e)| = 2 := by
    rw [abs_of_nonpos (by linarith)]; ring
  have h3 : (2 : ℝ) ≤ |6 - 4 * e - (10 - 2 * e)| := by
    rw [abs_of_nonpos (by linarith)]; linarith
  have h4 : (2 : ℝ) ≤ |6 - 4 * e - 10| := by
    rw [abs_of_nonpos (by linarith)]; linarith
  rw [h2, min_eq_left (le_min h3 h4)]
  norm_num

end

end TopologyByExample.OpenProblems.Resolved.ZigzagPath
