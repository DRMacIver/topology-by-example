/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch28

/-!
# Halbeisen 28.S.perfect_no_finite_branches: maximal chains in a perfect tree are infinite

The item is a remark: in a perfect tree of product-tree nodes, every maximal linearly ordered subset is
infinite. Linear order is the chain condition for the glossary order `productPreccurlyeq`, and maximality
is taken among chains lying inside the tree, which the glossary does not define, so it is a local
definition. Degenerate-case hypothesis (kind `hypothesis_added`): the statement requires the tree to be
nonempty. The empty tree has the empty chain as a maximal chain, and that chain is finite, so the book's
claim is false without the hypothesis. Not formalized: none (the item has no deferred parts).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 28.S.perfect_no_finite_branches (local definition). A set `C` is a maximal linearly ordered
subset of a tree `T` when `C` is a chain for `productPreccurlyeq` lying in `T`, and no chain lying in `T`
properly contains `C`. -/
def IsMaximalChainInTree (T C : Set ProductTreeNode) : Prop :=
  C ⊆ T ∧ IsChain productPreccurlyeq C ∧
    ∀ D : Set ProductTreeNode, D ⊆ T → IsChain productPreccurlyeq D → C ⊆ D → D = C

/-- Halbeisen 28.S.perfect_no_finite_branches. In a nonempty perfect tree of product-tree nodes, every
maximal linearly ordered subset is infinite. The nonemptiness hypothesis is the degenerate-case addition
described in the module docstring. -/
theorem perfect_tree_maximal_chain_infinite {T : Set ProductTreeNode}
    (hT : IsPerfectProductTree T) (hne : T.Nonempty) :
    ∀ C : Set ProductTreeNode, IsMaximalChainInTree T C → C.Infinite := by
  sorry

end Halbeisen
