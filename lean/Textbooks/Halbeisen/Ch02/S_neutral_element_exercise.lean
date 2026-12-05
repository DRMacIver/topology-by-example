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

/-- Halbeisen 2.S.neutral_element_exercise (left-neutral implies neutral). In a group, given as a
model of GT with operation `op` and unit `e`, every element that is left-neutral is also
right-neutral, and hence is a neutral element. -/
theorem isRightNeutral_of_isLeftNeutral {α : Type u} (op : α → α → α) (e : α)
    (h : IsGTModel op e) (a : α) (ha : IsLeftNeutral op a) : IsRightNeutral op a := by
  sorry

/-- Halbeisen 2.S.neutral_element_exercise (uniqueness of the neutral element). In a group, given
as a model of GT with operation `op` and unit `e`, there is exactly one neutral element. -/
theorem exists_unique_isNeutral {α : Type u} (op : α → α → α) (e : α)
    (h : IsGTModel op e) : ∃! a, IsNeutral op a := by
  sorry

end Halbeisen
