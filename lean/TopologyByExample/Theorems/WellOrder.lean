/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Bounds.Basic
public import Mathlib.Order.WellFounded

/-!
# Well orders are conditionally complete

In a well-ordered set every nonempty subset has a least element, which is its greatest lower
bound; and a nonempty subset with an upper bound has a least upper bound, the least element of
its (nonempty) set of upper bounds. Mathlib packages this as the structure
`WellFoundedLT.conditionallyCompleteLinearOrderBot`; this file states it as a theorem about the
given order, in the form used for complete linear orders elsewhere in the project
(`TopologyByExample.ProdLex.exists_isLUB_and_exists_isGLB`).

## Main statements

* `TopologyByExample.exists_isLUB_and_exists_isGLB_of_wellFoundedLT`: in a well order, every
  nonempty subset with an upper bound has a least upper bound, and every nonempty subset has a
  greatest lower bound.

## Tags

well order, conditionally complete, least upper bound

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample

/-- In a well order, every nonempty subset with an upper bound has a least upper bound, and every
nonempty subset has a greatest lower bound (its least element). -/
theorem exists_isLUB_and_exists_isGLB_of_wellFoundedLT {α : Type*} [LinearOrder α]
    [WellFoundedLT α] :
    (∀ s : Set α, s.Nonempty → BddAbove s → ∃ x, IsLUB s x) ∧
      ∀ s : Set α, s.Nonempty → ∃ x, IsGLB s x := by
  have least (t : Set α) (ht : t.Nonempty) : IsLeast t (wellFounded_lt.min t ht) :=
    ⟨wellFounded_lt.min_mem t ht, fun _ hy ↦ not_lt.1 (wellFounded_lt.not_lt_min t hy)⟩
  exact ⟨fun s _ hb ↦ ⟨_, least _ hb⟩, fun s hs ↦ ⟨_, (least s hs).isGLB⟩⟩

end TopologyByExample
