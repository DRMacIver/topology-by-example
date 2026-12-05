/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch28

/-!
# Halbeisen 28.S.generic_branch: extensions of a condition with a single node at each level

The item observes that, for every condition of Shelah's product tree forcing and every level `n`,
there is a stronger condition whose restriction `T|_n` contains exactly one branch. We read "branch" as
a node of the restriction, since `T|_n` is a set of nodes of the product tree. The forcing is taken for
a P-family `V`, which is the standing hypothesis of the section (restored as `IsPFamily V`, see the
dropped-notions file). The statement uses the glossary's `ShelahTreeForcing V`, its order `≤`, and
`treeAtLevel`.

Two points need attention. First, `T|_0` is empty by definition, so at `n = 0` no condition has a
restriction with exactly one node; the book says "for every `n ∈ ω`" but plainly ignores this degenerate case,
and we assume `0 < n`. For `n ≥ 1`, a condition is a nonempty perfect tree and so has nodes at every level, and
a single node at level `n - 1` determines a single branch below it. Second, the book's sentences after this
observation (that a generic filter determines an infinite sequence `η_G` with `η_G(n) ∈ ^n 2`) are not
formalized: they concern generic filters over a model of ZFC, which is a meta-level claim.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 28.S.generic_branch. For every condition `T` of Shelah's product tree forcing over a
P-family `V`, and every level `n ≥ 1`, there is a condition `T'` stronger than `T` whose restriction
`T'|_n` contains exactly one node. -/
theorem exists_stronger_single_node_at_level (V : Set (Set ℕ)) (hV : IsPFamily V)
    (T : ShelahTreeForcing V) (n : ℕ) (hn : 0 < n) :
    ∃ T' : ShelahTreeForcing V, T ≤ T' ∧ ∃! x, x ∈ treeAtLevel T'.1 n := by
  sorry

end Halbeisen
