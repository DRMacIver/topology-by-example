/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch02
import Halbeisen.Glossary.Ch06

/-!
# Halbeisen 2.S.compactness_propositional: Compactness Theorem for propositional logic

The item states the compactness theorem for propositional logic: a set of propositional formulae is
satisfiable exactly when each of its finite subsets is satisfiable. The formulae and the notion of
satisfiability are the Chapter 6 glossary's `PropFormula` and `Satisfiable`, which the Chapter 2
glossary defers to. The propositional variables form an arbitrary type `Λ` in universe `u`, and a
realisation is a map from the variables to `Bool`. The book proves the statement from its Chapter 6
results (the Prime Ideal Theorem and its equivalence with compactness). Those results are not
imported here; the statement is left to be proved directly, and no hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 2.S.compactness_propositional. Satisfiability of a set of propositional formulae is
equivalent to satisfiability of each of its finite subsets. -/
theorem propositional_compactness {Λ : Type u} (S : Set (PropFormula Λ)) :
    Satisfiable S ↔ ∀ T ⊆ S, T.Finite → Satisfiable T := by
  sorry

end Halbeisen
