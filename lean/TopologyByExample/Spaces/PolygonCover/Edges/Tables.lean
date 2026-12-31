/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Edges.Differences
import Mathlib.Tactic.FinCases

/-!
# Evaluating the differences

A mixed square makes a difference in the pentagon part independent
of the heptagon part, and conversely. Only two bits of each corner
matter and one more mixed square gives additivity on those two bits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover.Edges

variable {H : Type*} [Group H] (E : Edges H) {s : H → F} (t : Crossed s)
  (hs : Character s)
include hs

private theorem binary {i j : V} (hij : graph i j)
    {u v w : Corner} (he : label j = u + w)
    (hi : Period (E.diff t i) w) (hj : Period (E.diff t j) v) :
    E.diff t i (u + v) = E.diff t i u + E.diff t i v := by
  have h := (E.diff_swap t hs hij 0).trans (E.diff_swap t hs hij v).symm
  simp only [E.diff_zero, zero_add] at h
  rw [he, hi, ← add_assoc v u w, hi,
    add_comm v u, add_comm v (label i), hj, show E.diff t j v = 0 by
      simpa only [zero_add, E.diff_zero] using hj 0] at h
  grind

/-- Difference in the first active bit of this row. -/
def left (i : Fin 8) : F :=
  E.diff t (direction i) (if i < 3 then a else c)

/-- Difference in the second active bit of this row. -/
def right (i : Fin 8) : F :=
  E.diff t (direction i) (if i < 3 then b else d)

/-- Values on all colours, in terms of the two active bits. -/
def formula (i : Fin 8) (l r : F) : V → F :=
  if i < 3 then ![l, r, l + r, l, r, 0, 0, 0, l, l + r, l, l]
  else ![0, 0, 0, l, r, l, r, l, r, l, r, l + r]

private theorem first_table (i : Fin 8) (h : i < 3) (j : V) :
    E.diff t (direction i) (label j) = formula i (E.left t i) (E.right t i) j := by
  have hc : Period (E.diff t (direction i)) c :=
    E.period_diff t (i := direction i) (j := 5)
      ((show ∀ k, k < 3 → graph (direction k) 5 by decide) i h) (by decide)
  have hd : Period (E.diff t (direction i)) d :=
    E.period_diff t (i := direction i) (j := 6)
      ((show ∀ k, k < 3 → graph (direction k) 6 by decide) i h) (by decide)
  have hb : Period (E.diff t 8) b :=
    E.period_diff t (i := 8) (j := 1) (by decide) (by decide)
  have hab := E.binary t hs ((show ∀ k, k < 3 → graph (direction k) 8 by decide) i h)
    (show label 8 = a + d from rfl) hd hb
  have h₁ : E.diff t (direction i) c = 0 := by simpa only [zero_add, E.diff_zero] using hc 0
  have h₂ : E.diff t (direction i) d = 0 := by simpa only [zero_add, E.diff_zero] using hd 0
  simp only [formula, left, right, ite_eq_left h]
  fin_cases j
  · rfl
  · rfl
  · exact hab
  · exact hc a
  · exact hd b
  · exact h₁
  · exact h₂
  · exact h₁
  · exact hd a
  · exact (hc (a + b)).trans hab
  · exact hd a
  · exact (hd (a + c)).trans (hc a)

private theorem second_table (i : Fin 8) (h : ¬i < 3) (j : V) :
    E.diff t (direction i) (label j) = formula i (E.left t i) (E.right t i) j := by
  have ha : Period (E.diff t (direction i)) a :=
    E.period_diff t (i := direction i) (j := 0)
      ((show ∀ k, ¬k < 3 → graph (direction k) 0 by decide) i h) (by decide)
  have hb : Period (E.diff t (direction i)) b :=
    E.period_diff t (i := direction i) (j := 1)
      ((show ∀ k, ¬k < 3 → graph (direction k) 1 by decide) i h) (by decide)
  have hd : Period (E.diff t 3) d :=
    E.period_diff t (i := 3) (j := 6) (by decide) (by decide)
  have hcd := E.binary t hs ((show ∀ k, ¬k < 3 → graph (direction k) 3 by decide) i h)
    (show label 3 = c + a from add_comm a c) ha hd
  have h₁ : E.diff t (direction i) a = 0 := by simpa only [zero_add, E.diff_zero] using ha 0
  have h₂ : E.diff t (direction i) b = 0 := by simpa only [zero_add, E.diff_zero] using hb 0
  have ha' (x : Corner) : E.diff t (direction i) (a + x) = E.diff t (direction i) x :=
    (congrArg _ (add_comm _ _)).trans (ha x)
  have hb' (x : Corner) : E.diff t (direction i) (b + x) = E.diff t (direction i) x :=
    (congrArg _ (add_comm _ _)).trans (hb x)
  simp only [formula, left, right, ite_eq_right h]
  fin_cases j
  · exact h₁
  · exact h₂
  · exact (ha' b).trans h₂
  · exact ha' c
  · exact hb' d
  · rfl
  · rfl
  · rfl
  · exact ha' d
  · exact (congrArg _ (add_assoc a b c)).trans ((ha' _).trans (hb' c))
  · exact ha' d
  · exact (congrArg _ (add_assoc a c d)).trans ((ha' _).trans hcd)

theorem table (i : Fin 8) (j : V) :
    E.diff t (direction i) (label j) = formula i (E.left t i) (E.right t i) j := by
  by_cases h : i < 3
  · exact E.first_table t hs i h j
  exact E.second_table t hs i h j

end TopologyByExample.PolygonCover.Edges
