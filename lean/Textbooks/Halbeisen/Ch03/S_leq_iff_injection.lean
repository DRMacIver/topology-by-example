/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.leq_iff_injection: the comparison of cardinalities is an injection

This item observes that the book's comparison `|A| ≤ |B|` holds exactly when there is an injective map from `A`
into `B`. The comparison is the glossary notion `CardLE` (the cardinality of `A` equals that of some subset of
`B`), and the formalization states the equivalence with an injection `A → B` between the subtypes of the two sets,
which is a total function on `↥A` whose values lie in `↥B`. The glossary bridge `cardLE_iff` relates `CardLE` to
Mathlib's order on cardinals; this item uses only the definition. The sets are subsets of arbitrary types of one
universe, as the glossary notion requires. No claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.leq_iff_injection. For sets `A` and `B`, `|A| ≤ |B|` holds if and only if there is an
injective function from `A` into `B`. -/
theorem cardLE_iff_exists_injective {α β : Type u} (A : Set α) (B : Set β) :
    CardLE A B ↔ ∃ f : A → B, Function.Injective f := by
  constructor
  · rintro ⟨B', hB', hAB⟩
    -- A is equinumerous with a subset B' of B, so it is in bijection with B' and B' sits inside B.
    obtain ⟨e⟩ := Cardinal.eq.1 hAB
    refine ⟨fun a => ⟨(e a : β), hB' (e a).2⟩, ?_⟩
    intro a b hab
    apply e.injective
    apply Subtype.ext
    have hval := congrArg Subtype.val hab
    exact hval
  · rintro ⟨f, hf⟩
    -- The values of f form a subset of B, and f is a bijection from A onto that subset.
    have hf' : Function.Injective (fun a : A => ((f a : B) : β)) :=
      fun a b hab => hf (Subtype.ext hab)
    refine ⟨Set.range (fun a : A => ((f a : B) : β)), ?_, ?_⟩
    · rintro _ ⟨a, rfl⟩
      exact (f a).2
    · exact Cardinal.mk_congr (Equiv.ofInjective _ hf')

end Halbeisen
