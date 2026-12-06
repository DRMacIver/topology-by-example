/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch18

/-!
# Halbeisen 19.S.ccc_posets_proper_class: partially ordered sets satisfying ccc form a proper class

The item remarks that the partially ordered sets satisfying the countable chain condition do not form a set,
so that they cannot all be collected into one set in a model of Martin's Axiom argument. The Lean statement
renders "proper class" as the unboundedness of the cardinalities of these posets: for every cardinal there is
a partially ordered set satisfying `CCC` whose carrier has at least that cardinality. Posets are taken on types
in an arbitrary universe `u`, and `CCC` is the glossary notion (`Halbeisen.CCC`, Chapter 14), with the order
of a `PartialOrder` read as the forcing order.

Reading choice (flagged for review). A literal form "no set `S` contains every ccc poset" is not the right
formalization here: the set of all ccc posets on types of universe `u` is itself a `Set` in Lean, so that form
is refutable. The size form is the one that says that no set of posets, up to the size of their carriers, can
exhaust the ccc posets.

No part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 19.S.ccc_posets_proper_class. The partially ordered sets satisfying the countable chain
condition are not bounded in size: for every cardinal there is such a poset whose carrier is at least that
large. -/
theorem ccc_posets_unbounded_in_cardinality (κ : Cardinal.{u}) :
    ∃ (α : Type u) (inst : PartialOrder α), @CCC α inst.toPreorder ∧ κ ≤ Cardinal.mk α := by
  -- Take a representative `κ.out` of `κ` and order it linearly by a well-ordering. In a linear order
  -- any two elements are compatible (the larger one is a common extension), so every antichain has at
  -- most one element and is therefore countable.
  let : LinearOrder κ.out := IsWellOrder.linearOrder WellOrderingRel
  refine ⟨κ.out, inferInstance, ?_, (Cardinal.mk_out κ).ge⟩
  intro A hA
  have hsub : A.Subsingleton := by
    intro p hp q hq
    by_contra hne
    apply hA p hp q hq hne
    rcases le_total p q with h | h
    · exact ⟨q, h, le_refl q⟩
    · exact ⟨p, le_refl p, h⟩
  exact hsub.countable

end Halbeisen
