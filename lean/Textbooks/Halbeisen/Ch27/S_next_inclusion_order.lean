/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch27

/-!
# Halbeisen 27.S.next_inclusion_order: successor sets shrink along the order of Laver forcing

This item is a remark on the order of Laver forcing. If a condition `q` is stronger than `p`, then for
every node `t` of the tree of `q` the set of successors of `t` in the tree of `q` is contained in the
set of successors of `t` in the tree of `p`. The Lean statement uses the glossary's `LaverCondition`,
its order and its successor-set operation `LaverCondition.next`, which is `nextSet` of the tree. The
nodes of `q` are nodes of `p` (because `q.tree ⊆ p.tree`), so the successor sets are meaningful. The
item is stated with its ordinary proof omitted in the book; the proof stage is still to come.

No deferred parts. No degenerate-case hypothesis is added, and no Cited, Related Result or Unproved
proposition is used.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 27.S.next_inclusion_order. If `p ≤ q` in Laver forcing, so that `q` is the stronger
condition, then for every node `t` of `q` the successor set of `t` in `q` is contained in the successor
set of `t` in `p`. -/
theorem laver_next_subset_of_le (p q : LaverCondition) (hpq : p ≤ q) (t : List ℕ) (ht : t ∈ q) :
    q.next t ⊆ p.next t := by
  sorry

end Halbeisen
