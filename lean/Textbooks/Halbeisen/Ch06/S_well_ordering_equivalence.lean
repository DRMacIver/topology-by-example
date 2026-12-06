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

The item's proof, which the book leaves to the reader, is formalized here. The forward implication builds the
order type of the relation from its well-foundedness and transports the enumeration of that order to the
ordinal form. The converse takes a minimal element of the image of a set under the isomorphism, using that
the ordinals are well-ordered; it does not use linearity.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

-- LOCAL DEF

/-- The relation `lt` on `α` is a well-ordering once every non-empty subset has a minimal element. -/
private theorem isWellOrder_of_minimal {α : Type u} (lt : α → α → Prop)
    (hlin : IsStrictTotalOrder α lt)
    (hmin : ∀ C : Set α, C.Nonempty → ∃ m ∈ C, ∀ x ∈ C, ¬ lt x m) :
    IsWellOrder α lt :=
  { wf := WellFounded.wellFounded_iff_has_min.mpr (fun C hC => hmin C hC) }

/-- The order isomorphism from a well-ordering to the ordinal of its order type. -/
private noncomputable def ordinalEquiv {α : Type u} (lt : α → α → Prop) [IsWellOrder α lt] :
    α ≃ (Ordinal.type lt).ToType :=
  ((Ordinal.enum lt).toEquiv.symm.trans Ordinal.ToType.mk.toEquiv)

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
  have := isWellOrder_of_minimal lt hlin hmin
  refine ⟨Ordinal.type lt, ordinalEquiv lt, fun x y => ?_⟩
  simp [ordinalEquiv]
  exact (Ordinal.enum lt).symm.map_rel_iff.symm

/-- Halbeisen 6.S.well_ordering_equivalence (converse). If a linear ordering `lt` of a set is a
well-ordering in the ordinal form, then every non-empty subset has an element that no member of the
subset lies below. -/
theorem minimal_of_isOrdinalWellOrdering {α : Type u} (lt : α → α → Prop)
    (hlin : IsStrictTotalOrder α lt) (h : IsOrdinalWellOrdering lt) :
    ∀ C : Set α, C.Nonempty → ∃ m ∈ C, ∀ x ∈ C, ¬ lt x m := by
  -- Linearity is not needed here: the ordinal form already supplies the order.
  have _ := hlin
  obtain ⟨o, f, hf⟩ := h
  intro C hC
  obtain ⟨a, ⟨m, hm, rfl⟩, ha⟩ := (wellFounded_lt (α := o.ToType)).has_min (f '' C) (hC.image f)
  refine ⟨m, hm, fun x hx hxm => ha (f x) ⟨x, hx, rfl⟩ ?_⟩
  exact (hf x m).mp hxm

end Halbeisen
