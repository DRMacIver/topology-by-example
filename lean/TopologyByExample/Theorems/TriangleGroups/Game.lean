/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Representation
public import TopologyByExample.Theorems.TriangleGroups.Plane
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Legal moves in the triangle reflection game

Reflection in a negative coordinate decreases one vertex height and
leaves the others fixed. We record the word as well as the point so
that confluence will detect equalities in the abstract reflection group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Real Relation

namespace TopologyByExample.TriangleGroups

namespace Signature

variable (t : Signature)

/-- A position and a word recording how it was reached. -/
abbrev Game := Coord × t.W

/-- Left translation on positions with word labels. -/
@[expose] def push (w : t.W) (z : t.Game) : t.Game := (t.act w z.1, w * z.2)

@[simp] theorem push_one (z) : t.push 1 z = z := by simp [push]

theorem push_mul (w v) (z) : t.push (w * v) z = t.push w (t.push v z) := by
  simp [push, mul_assoc]

@[simp] theorem push_s (i) (z) : t.push (t.s i) z = (t.ref i z.1, t.s i * z.2) := by
  simp [push]

/-- A legal firing of a negative coordinate. -/
@[expose] def Step (x y : t.Game) : Prop :=
  x.1 ∈ t.sheet ∧ ∃ i, x.1 i < 0 ∧ y = t.push (t.s i) x

/-- The sum of the heights. -/
@[expose] def total (x : Coord) := ∑ i, t.height i x

/-- The wall coordinates are linear combinations of the heights. -/
theorem recover (x : Coord) (i) : x i =
    (t.height i x - t.co (i + 2) * t.height (i + 1) x -
      t.co (i + 1) * t.height (i + 2) x) / (-t.gap) := by
  rw [eq_div_iff (neg_ne_zero.mpr t.gap_pos.ne'), mul_comm, ← form_normal,
    form_symm t x, form_at t i, normal_self, normal_next, normal_last, one_mul,
    neg_mul, neg_mul, sub_eq_add_neg, sub_eq_add_neg]

theorem has_positive {x} (hx : x ∈ t.sheet) : ∃ i, 0 < x i := by
  by_contra! h
  have he (i) := mul_nonpos_of_nonpos_of_nonneg (h i) (height_of_mem hx i).le
  have h₀ := hx.1
  rw [form] at h₀
  linarith [he 0, he 1, he 2]

variable {t} {x y : t.Game}

theorem Step.mem (h : t.Step x y) : y.1 ∈ t.sheet := by
  obtain ⟨h, i, _, rfl⟩ := h
  exact t.act_mem _ h

theorem Step.le (h : t.Step x y) (i) : t.height i y.1 ≤ t.height i x.1 := by
  obtain ⟨_, j, hj, rfl⟩ := h
  rw [push_s]
  by_cases he : i = j
  · subst j
    exact (t.height_ref _ _).le.trans
      (add_le_of_nonpos_right (mul_nonpos_of_nonpos_of_nonneg
        (mul_nonpos_of_nonneg_of_nonpos zero_le_two hj.le) t.gap_pos.le))
  exact (t.height_ref_ne he x.1).le

theorem Step.lt (h : t.Step x y) : t.total y.1 < t.total x.1 := by
  apply Finset.sum_lt_sum (fun i _ ↦ h.le i)
  obtain ⟨_, i, hi, rfl⟩ := h
  refine ⟨i, Finset.mem_univ _, ?_⟩
  rw [push_s, Prod.fst, height_ref]
  exact add_lt_of_neg_right _ (mul_neg_of_neg_of_pos (mul_neg_of_pos_of_neg two_pos hi)
    t.gap_pos)

theorem start_step (hx : x.1 ∈ t.sheet) {i} (hn : x.1 i < 0) :
    t.Step x (t.push (t.s i) x) := ⟨hx, i, hn, rfl⟩

theorem reaches_mem (hx : x.1 ∈ t.sheet) (h : ReflTransGen t.Step x y) : y.1 ∈ t.sheet := by
  induction h with
  | refl => exact hx
  | tail _ hs _ => exact hs.mem

end Signature

end TopologyByExample.TriangleGroups
