/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch24

/-!
# Halbeisen 24.S.sim_cardinality: cardinality of the neighbourhoods p ∼ t

The item is a one-line remark: for a condition `p` of the Silver-like poset and a finite set `t` inside the
domain of `p`, the set of conditions `p ∼ t` (the conditions with the same domain as `p` that agree with `p`
off `t`) has cardinality `2 ^ |t|`. In Lean the set is `simNbhd p t` and its cardinality is `Cardinal.mk`.
The glossary definition `simNbhd` does not carry the book's requirement `t ⊆ dom p`, so that requirement is
restored as the hypothesis `ht`, as the dropped-conditions entry for `simNbhd` asks. The remark is stated
for the Silver-like poset of an arbitrary family of subsets of `ω`; the book's standing assumption that the
family is a P-family is not needed for the count and is not added. The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 24.S.sim_cardinality. For a condition `p` of the Silver-like poset and a finite set `t`
contained in the domain of `p`, the set of conditions `p ∼ t` has exactly `2 ^ |t|` elements. -/
theorem simNbhd_card {E : Set (Set ℕ)} (p : SilverLike E) (t : Finset ℕ)
    (ht : (t : Set ℕ) ⊆ optDom p.1) :
    Cardinal.mk (simNbhd p t) = (2 : Cardinal.{0}) ^ t.card := by
  sorry

end Halbeisen
