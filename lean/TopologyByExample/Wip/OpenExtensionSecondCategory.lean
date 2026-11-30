/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.OpenExtension

/-!
# The open extension of a space of second category

`TopologyByExample.OpenExtension.not_isMeagre_univ_iff` shows that the open extension of a
nonempty space is of second category in itself exactly when the space is. The forward direction
needs no hypothesis: a space of second category in itself is nonempty, since the empty set is
meagre.

## Main statements

* `TopologyByExample.OpenExtension.not_isMeagre_univ`: if `X` is of second category in itself, so
  is its open extension.

## Tags

open extension, meagre, second category

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenExtension

variable {X : Type*} [TopologicalSpace X]

/-- If `X` is of second category in itself, so is its open extension. -/
theorem not_isMeagre_univ (h : ¬IsMeagre (univ : Set X)) :
    ¬IsMeagre (univ : Set (OpenExtension X)) := by
  have : Nonempty X := by
    by_contra hX
    rw [not_nonempty_iff, ← univ_eq_empty_iff] at hX
    exact h (hX ▸ IsMeagre.empty)
  exact not_isMeagre_univ_iff.2 h

end TopologyByExample.OpenExtension
