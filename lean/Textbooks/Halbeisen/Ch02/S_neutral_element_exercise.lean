/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch02

/-!
# Halbeisen 2.S.neutral_element_exercise: neutral elements of a group

The item states two facts about groups, which the book leaves as an exercise: a left-neutral
element of a group is also right-neutral, so it is a neutral element in the two-sided sense, and a
group has exactly one neutral element. The group is rendered as a structure satisfying the three
sentences of GT (`Halbeisen.IsGTModel`), and "neutral" is the glossary's two-sided `IsNeutral`.

Not formalized: the remark that the corresponding formal proof exists in the deduction system
(class DEFERRED_META, a claim about formal provability).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

universe u

namespace Halbeisen

/-- The unit `e` of a model of GT is right-neutral. Given `x`, pick `y` with `y · x = e` and `z`
with `z · y = e`; then `(x · e)` is cancelled from both sides by the two inverses, giving
`x · e = x`. -/
private theorem isRightNeutral_unit {α : Type u} (op : α → α → α) (e : α)
    (h : IsGTModel op e) : IsRightNeutral op e := by
  intro x
  obtain ⟨y, hy⟩ := h.2.2 x
  obtain ⟨z, hz⟩ := h.2.2 y
  have h1 : op y (op x e) = op y x := by
    rw [h.1 y x e, hy]
    exact h.2.1 e
  calc op x e = op e (op x e) := (h.2.1 _).symm
    _ = op (op z y) (op x e) := by rw [hz]
    _ = op z (op y (op x e)) := (h.1 z y (op x e)).symm
    _ = op z (op y x) := by rw [h1]
    _ = op (op z y) x := h.1 z y x
    _ = op e x := by rw [hz]
    _ = x := h.2.1 x

/-- A left-neutral element of a model of GT is the unit `e`. Since `a · a = a`, an inverse `y` of
`a` satisfies `e = y · a = y · (a · a) = (y · a) · a = e · a = a`. -/
private theorem eq_unit_of_isLeftNeutral {α : Type u} (op : α → α → α) (e : α)
    (h : IsGTModel op e) (a : α) (ha : IsLeftNeutral op a) : a = e := by
  obtain ⟨y, hy⟩ := h.2.2 a
  calc a = op e a := (h.2.1 a).symm
    _ = op (op y a) a := by rw [hy]
    _ = op y (op a a) := (h.1 y a a).symm
    _ = op y a := by rw [ha a]
    _ = e := hy

/-- Halbeisen 2.S.neutral_element_exercise (left-neutral implies neutral). In a group, given as a
model of GT with operation `op` and unit `e`, every element that is left-neutral is also
right-neutral, and hence is a neutral element. -/
theorem isRightNeutral_of_isLeftNeutral {α : Type u} (op : α → α → α) (e : α)
    (h : IsGTModel op e) (a : α) (ha : IsLeftNeutral op a) : IsRightNeutral op a := by
  rw [eq_unit_of_isLeftNeutral op e h a ha]
  exact isRightNeutral_unit op e h

/-- Halbeisen 2.S.neutral_element_exercise (uniqueness of the neutral element). In a group, given
as a model of GT with operation `op` and unit `e`, there is exactly one neutral element. -/
theorem exists_unique_isNeutral {α : Type u} (op : α → α → α) (e : α)
    (h : IsGTModel op e) : ∃! a, IsNeutral op a := by
  refine ⟨e, ⟨h.2.1, isRightNeutral_unit op e h⟩, ?_⟩
  rintro b ⟨hbl, -⟩
  exact eq_unit_of_isLeftNeutral op e h b hbl

end Halbeisen
