/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch06

/-!
# Halbeisen 6.S.boolean_ring: a Boolean algebra is a ring under symmetric difference and meet

The item is an exercise left to the reader: for a Boolean algebra `B`, the Boolean sum and the Boolean
product make `B` a ring, whose zero and unit are the Boolean constants. The Lean statement takes `B` to be a
`BooleanAlgebra` (glossary 6.D.boolean_algebra), renders the Boolean sum `u ⊕ v` as Mathlib's
`symmDiff u v` (glossary 6.D.boolean_sym_diff), the Boolean product as `⊓`, the zero as `⊥` and the unit as
`⊤`. The ring laws are stated one by one as a conjunction: associativity and commutativity of the sum,
the zero and additive inverses, associativity and the unit of the product, and the two distributive laws.
The book's notion of ring is the usual one, so commutativity of the product is not part of the claim, though
it holds in `B`; the statement records only the ring laws.

No hypothesis is added, and the item's own remark that every element is its own inverse (6.S.boolean_self_inverse)
is not used. The proof takes each ring law from the corresponding standard identity for symmetric difference
and meet in a Boolean algebra: associativity and commutativity of symmetric difference, the identities
involving `⊥` and `⊤`, the self-difference giving the additive inverse, associativity of meet, and the two
distributive laws of meet over symmetric difference.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 6.S.boolean_ring. In a Boolean algebra, with Boolean sum given by symmetric difference,
Boolean product given by meet, zero `⊥` and unit `⊤`, the ring laws hold. -/
theorem boolean_algebra_ring_laws {B : Type u} [BooleanAlgebra B] :
    (∀ a b c : B, symmDiff (symmDiff a b) c = symmDiff a (symmDiff b c)) ∧
    (∀ a b : B, symmDiff a b = symmDiff b a) ∧
    (∀ a : B, symmDiff ⊥ a = a ∧ symmDiff a ⊥ = a) ∧
    (∀ a : B, ∃ b : B, symmDiff a b = ⊥) ∧
    (∀ a b c : B, (a ⊓ b) ⊓ c = a ⊓ (b ⊓ c)) ∧
    (∀ a : B, ⊤ ⊓ a = a ∧ a ⊓ ⊤ = a) ∧
    (∀ a b c : B, a ⊓ symmDiff b c = symmDiff (a ⊓ b) (a ⊓ c) ∧
      symmDiff b c ⊓ a = symmDiff (b ⊓ a) (c ⊓ a)) := by
  refine ⟨fun a b c => symmDiff_assoc a b c, fun a b => symmDiff_comm a b,
    fun a => ⟨bot_symmDiff a, symmDiff_bot a⟩,
    fun a => ⟨a, symmDiff_self a⟩, fun a b c => inf_assoc a b c, fun a => ⟨top_inf_eq a, inf_top_eq a⟩,
    fun a b c => ⟨inf_symmDiff_distrib_left a b c, inf_symmDiff_distrib_right b c a⟩⟩

end Halbeisen
