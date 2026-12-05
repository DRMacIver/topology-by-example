/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch23

/-!
# Halbeisen 23.S.restriction_perfect: restricting a Sacks condition to one of its nodes

The item records that, for a Sacks condition `T` and a node `s` of `T`, the restriction `T[s]` (the nodes of `T`
comparable with `s`) is again a Sacks condition. The statement is a single claim, proved by an easy direct
argument that is omitted in the book. The glossary's `treeRestriction` does not require `s` to be a node of
`T`, so the book's requirement `s ∈ T` is restored as a quantifier over the nodes of `T`.

Not formalized: none. The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 23.S.restriction_perfect. For a Sacks condition `T` and each node `s` of `T`, the restriction
`T[s]` is again a Sacks condition. -/
theorem restriction_isSacksCondition {T : Set (List (Fin 2))} (hT : IsSacksCondition T) :
    ∀ s ∈ T, treeRestriction T s ∈ sacksConditions := by
  sorry

end Halbeisen
