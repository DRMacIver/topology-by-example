/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch06

/-!
# Halbeisen 6.S.well_ordering_equivalence: well-orderings as linear orders with minimal elements

The item recalls the ordinal-isomorphism definition of a well-ordering from Chapter 3 and gives an
equivalent description for a linearly ordered set: the order is a well-ordering when every non-empty
subset has an element that no member of the subset lies below. The definition of the ordinal form is
not a glossary notion, so it is written out once as a local definition. The item's relation `<` is a
linear ordering in the glossary sense (Mathlib's `IsStrictTotalOrder`), and the minimal-element
condition is the glossary's clause of `IsWellOrdering`.

The item says "if" where its context asks for an equivalence. The literal reading (the minimal-element
condition implies the ordinal form) is stated as `isOrdinalWellOrdering_of_minimal`, and the reverse
implication, which the word "equivalent" supplies, as `minimal_of_isOrdinalWellOrdering`.

Not formalized: the item's proof, which the book leaves to the reader. It is left for the proof stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

-- LOCAL DEF

/-- Halbeisen 6.S.well_ordering_equivalence (local). The ordinal form of a well-ordering, as in
Proposition 3.20: the relation `lt` is isomorphic to membership on some ordinal, through a bijection
from the carrier onto the set of ordinals below it. -/
def IsOrdinalWellOrdering {α : Type u} (lt : α → α → Prop) : Prop :=
  ∃ o : Ordinal.{u}, ∃ f : α ≃ o.ToType, ∀ x y : α, lt x y ↔ f x < f y

/-- Halbeisen 6.S.well_ordering_equivalence. If the linear ordering `lt` of a set has a minimal
element in every non-empty subset, then `lt` is a well-ordering in the ordinal form. -/
theorem isOrdinalWellOrdering_of_minimal {α : Type u} (lt : α → α → Prop)
    (hlin : IsStrictTotalOrder α lt)
    (hmin : ∀ C : Set α, C.Nonempty → ∃ m ∈ C, ∀ x ∈ C, ¬ lt x m) :
    IsOrdinalWellOrdering lt := by
  sorry

/-- Halbeisen 6.S.well_ordering_equivalence (converse). If a linear ordering `lt` of a set is a
well-ordering in the ordinal form, then every non-empty subset has an element that no member of the
subset lies below. -/
theorem minimal_of_isOrdinalWellOrdering {α : Type u} (lt : α → α → Prop)
    (hlin : IsStrictTotalOrder α lt) (h : IsOrdinalWellOrdering lt) :
    ∀ C : Set α, C.Nonempty → ∃ m ∈ C, ∀ x ∈ C, ¬ lt x m := by
  sorry

end Halbeisen
