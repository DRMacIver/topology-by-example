/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch20

/-!
# Halbeisen 20.2: Suslin lines and Suslin trees

The item says that a Suslin line exists exactly when a Suslin tree exists. Both notions are the
glossary's `IsSuslinLine` and `OrderTree.IsSuslinTree`, and the claim is stated for linear orders and
trees living in the universe `u`, as the chapter's general notions are. The existence of a Suslin line
is the existence of a linear order `P` with an instance `LinearOrder P` satisfying `IsSuslinLine`, and
the existence of a Suslin tree is the existence of a relation `lt` on a type `T` satisfying
`OrderTree.IsSuslinTree`. The book's proof uses Lemma 20.1 (the completion construction) and is not
needed for the statement, so the statement takes no hypothesis. Nothing from the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 20.2. A Suslin line exists if and only if a Suslin tree exists. -/
theorem exists_suslinLine_iff_exists_suslinTree :
    (∃ (P : Type u) (_ : LinearOrder P), IsSuslinLine P) ↔
      ∃ (T : Type u) (lt : T → T → Prop), OrderTree.IsSuslinTree lt := by
  sorry

end Halbeisen
