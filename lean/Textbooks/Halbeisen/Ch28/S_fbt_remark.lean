/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch28

/-!
# Halbeisen 28.S.fbt_remark: the full binary trees below a level of `fbt_k(T)`

This remark reads off, from the definition of `fbt_k(T)`, that the sets `Θ_η` attached to the nodes
`η` of level `n` are full binary trees of height `k`. In the Lean glossary `fbt k T` is the set of
levels all of whose `Θ_η` are `k`-trees, and a `k`-tree is a set whose restriction to the first `k`
coordinates is the whole of `^k 2`; the claim is therefore the restriction clause, stated for every
node of `T|_n`. The book's standing hypothesis that `T` is a perfect tree is restored as the
hypothesis `IsPerfectProductTree T`, and the clause `k ≤ n` of the book's restriction `Θ|_k`, written
here as `k ≤ η.1 + 1` (the book's `n` for the node `η`), is stated explicitly. The remark has no proof
in the book; the proof here reads the restriction clause off the definition of `fbt_k` and the bridge
lemma `mem_fbt_iff`, and it does not use the perfectness hypothesis.

Formalized: item 28.S.fbt_remark (an unnumbered remark, proof omitted in the book).
Not formalized: none.
Degenerate-case hypotheses: none.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 28.S.fbt_remark. Let `T` be a perfect tree of product nodes and `k` a natural number. If
`n ∈ fbt_k(T)`, then for every node `η` of `T|_n` we have `k ≤ n` and the restriction of `Θ_η` to the
first `k` coordinates is the full binary tree `^k 2`. -/
theorem fbt_full_binary_tree_of_mem (k : ℕ) (T : Set ProductTreeNode) (hT : IsPerfectProductTree T)
    (n : ℕ) (hn : n ∈ fbt k T) :
    ∀ η ∈ treeAtLevel T n, k ≤ η.1 + 1 ∧ binRestrict k (thetaSet T η) = fullBinaryTree k := by
  have _hperfect := hT
  intro η hη
  have hk : IsKTree k (thetaSet T η) := (mem_fbt_iff k T n).1 hn η hη
  exact ⟨hk.le, hk.2⟩

end Halbeisen
