/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch06

/-!
# Halbeisen 6.S.compactness_reverse: the easy direction of propositional compactness

The item remarks that one direction of the Compactness Theorem for propositional logic is immediate: if a set of
propositional formulae is satisfiable, then each of its finite subsets is satisfiable. The statement is made for
an arbitrary collection of propositional variables, so it is universe-polymorphic, and it uses the glossary's
`Satisfiable`. The reading taken is this direction (satisfiable implies finitely satisfiable), since the book
calls it the reverse implication of the theorem and the converse is the substantial part.

No claim of the item is deferred, and no hypothesis is added. The proof takes the realisation witnessing
satisfiability of the whole set and observes that it also satisfies every subset of that set.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 6.S.compactness_reverse. If a set `S` of propositional formulae is satisfiable, then every
finite subset `T` of `S` is satisfiable. -/
theorem satisfiable_finite_subset_of_satisfiable {Λ : Type u} (S : Set (PropFormula Λ))
    (hS : Satisfiable S) : ∀ T : Set (PropFormula Λ), T ⊆ S → T.Finite → Satisfiable T := by
  obtain ⟨f, hf⟩ := hS
  exact fun T hTS _ => ⟨f, fun φ hφ => hf φ (hTS hφ)⟩

end Halbeisen
