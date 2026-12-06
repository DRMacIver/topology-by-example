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

/-- Halbeisen 28.S.perfect_no_finite_branches (local helper). A finite nonempty chain for `≼` has a
top element: a member `m` with every member `≼ m`. Take `m` of greatest level. For another member `c`,
the chain condition gives `c ≼ m` or `m ≼ c`; in the second case the levels agree, so the agreement
of the sequences gives `c ≼ m` as well. -/
private theorem top_of_finite_chain {C : Set ProductTreeNode} (hfin : C.Finite)
    (hne : C.Nonempty) (hch : IsChain productPreccurlyeq C) :
    ∃ m ∈ C, ∀ c ∈ C, productPreccurlyeq c m := by
  obtain ⟨m, hm, hmax⟩ := Set.exists_max_image C (fun x : ProductTreeNode => x.1) hfin hne
  refine ⟨m, hm, fun c hc => ?_⟩
  by_cases hcm : c = m
  · rw [hcm]
    exact productPreccurlyeq_refl m
  · rcases hch hc hm hcm with h | h
    · exact h
    · have hle : c.1 ≤ m.1 := hmax c hc
      exact ⟨hle, fun l hcl hml => (h.2 l hml hcl).symm⟩

/-- Halbeisen 28.S.perfect_no_finite_branches. In a nonempty perfect tree of product-tree nodes, every
maximal linearly ordered subset is infinite. The nonemptiness hypothesis is the degenerate-case addition
described in the module docstring.

Proof sketch: a finite maximal chain `C` is empty only if it misses a node of the tree, which the
nonemptiness hypothesis rules out. If `C` is nonempty and finite it has a top element `m`; perfectness
gives two incomparable extensions `ν, ν'` of `m` in the tree. Then `ν` is not in `C` (it would be
`≼ ν'`), and `C ∪ {ν}` is a strictly larger chain in the tree, contradicting maximality. -/
theorem perfect_tree_maximal_chain_infinite {T : Set ProductTreeNode}
    (hT : IsPerfectProductTree T) (hne : T.Nonempty) :
    ∀ C : Set ProductTreeNode, IsMaximalChainInTree T C → C.Infinite := by
  intro C hC
  obtain ⟨hCT, hCch, hCmax⟩ := hC
  by_contra hinf
  have hfin : C.Finite := Set.not_infinite.mp hinf
  by_cases hCne : C.Nonempty
  · obtain ⟨m, hm, hmax⟩ := top_of_finite_chain hfin hCne hCch
    obtain ⟨ν, hνT, ν', hν'T, hmν, hmν', hn1, _⟩ := hT.2 m (hCT hm)
    have hνC : ν ∉ C := fun h => hn1 (productPreccurlyeq_trans (hmax ν h) hmν')
    have hD : insert ν C = C := by
      refine hCmax (insert ν C) (Set.insert_subset_iff.mpr ⟨hνT, hCT⟩) ?_ (Set.subset_insert ν C)
      intro x hx y hy hxy
      rw [Set.mem_insert_iff] at hx hy
      rcases hx with hx | hx <;> rcases hy with hy | hy
      · exact absurd (hx.trans hy.symm) hxy
      · rw [hx]
        exact Or.inr (productPreccurlyeq_trans (hmax y hy) hmν)
      · rw [hy]
        exact Or.inl (productPreccurlyeq_trans (hmax x hx) hmν)
      · exact hCch hx hy hxy
    exact hνC (by rw [← hD]; exact Set.mem_insert ν C)
  · obtain ⟨η, hηT⟩ := hne
    have hD : ({η} : Set ProductTreeNode) = C :=
      hCmax {η} (Set.singleton_subset_iff.mpr hηT) (Set.pairwise_singleton _ _)
        (fun x hx => (hCne ⟨x, hx⟩).elim)
    exact hCne ⟨η, by rw [← hD]; exact Set.mem_singleton η⟩

end Halbeisen
