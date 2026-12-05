/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch20

/-!
# Halbeisen 20.S.branch_downward_closed: branches are closed under going down

In a tree `(T, <)`, a branch is a maximal linearly ordered subset. The item observes that a branch
contains every element lying below or equal to any of its elements. The Lean takes the tree as a
type `T` with a strict relation `lt`, assumed to satisfy the glossary's `OrderTree.IsOrderTree` (the
chapter's standing requirement that `T` is a tree), and the branch as a set `b` satisfying
`OrderTree.IsBranch`. The book's `y ≤ x` is rendered as `lt y x ∨ y = x`.

This file formalizes the single claim of the item; the item's proof is omitted in the book as obvious,
and no deferred part is involved.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 20.S.branch_downward_closed. In a tree, if `b` is a branch and `x ∈ b`, then every
element at or below `x` lies in `b`. -/
theorem branch_downward_closed {T : Type u} (lt : T → T → Prop)
    (htree : OrderTree.IsOrderTree.{u} lt) (b : Set T) (hb : OrderTree.IsBranch lt b)
    (x : T) (hx : x ∈ b) :
    {y : T | lt y x ∨ y = x} ⊆ b := by
  sorry

end Halbeisen
