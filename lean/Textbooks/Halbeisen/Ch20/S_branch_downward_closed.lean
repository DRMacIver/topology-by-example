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
and no deferred part is involved. The proof adjoins to the branch all predecessors of `x`, checks that
the enlarged set is still linearly ordered, and concludes from maximality that nothing was added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Two elements `a`, `d` that are each below or equal to `x` are comparable, provided they are
distinct: the predecessors of `x` form a well-order. -/
private theorem comparable_of_le_root {T : Type u} {lt : T → T → Prop}
    (htree : OrderTree.IsOrderTree.{u} lt) (x a d : T)
    (ha : lt a x ∨ a = x) (hd : lt d x ∨ d = x) (hne : a ≠ d) : lt a d ∨ lt d a := by
  have := htree.2.1 x
  rcases ha with ha | ha <;> rcases hd with hd | hd
  · rcases trichotomous_of (fun p q : {z // lt z x} => lt p.1 q.1) ⟨a, ha⟩ ⟨d, hd⟩ with h | h | h
    · exact Or.inl h
    · exact absurd (congrArg Subtype.val h) hne
    · exact Or.inr h
  · rw [hd]
    exact Or.inl ha
  · rw [ha]
    exact Or.inr hd
  · exact absurd (ha.trans hd.symm) hne

/-- An element `a` of a linearly ordered set `b` containing `x` is comparable with every element
`y` at or below `x`, provided `a ≠ y`. -/
private theorem comparable_of_mem_branch {T : Type u} {lt : T → T → Prop}
    (htree : OrderTree.IsOrderTree.{u} lt) {b : Set T} (hb : OrderTree.IsLinearSubset lt b)
    {x : T} (hx : x ∈ b) {a : T} (ha : a ∈ b) {y : T} (hy : lt y x ∨ y = x) (hne : a ≠ y) :
    lt a y ∨ lt y a := by
  have hso := htree.1
  rcases hy with hy | hy
  · by_cases hax : a = x
    · rw [hax]
      exact Or.inr hy
    · rcases hb a ha x hx hax with h | h
      · exact comparable_of_le_root htree x a y (Or.inl h) (Or.inl hy) hne
      · exact Or.inr (hso.trans y x a hy h)
  · rw [hy] at hne ⊢
    exact hb a ha x hx hne

/-- Halbeisen 20.S.branch_downward_closed. In a tree, if `b` is a branch and `x ∈ b`, then every
element at or below `x` lies in `b`. -/
theorem branch_downward_closed {T : Type u} (lt : T → T → Prop)
    (htree : OrderTree.IsOrderTree.{u} lt) (b : Set T) (hb : OrderTree.IsBranch lt b)
    (x : T) (hx : x ∈ b) :
    {y : T | lt y x ∨ y = x} ⊆ b := by
  have hlin : OrderTree.IsLinearSubset lt (b ∪ {y : T | lt y x ∨ y = x}) := by
    intro a ha d hd hne
    rcases ha with ha | ha <;> rcases hd with hd | hd
    · exact hb.1 a ha d hd hne
    · exact comparable_of_mem_branch htree hb.1 hx ha hd hne
    · exact (comparable_of_mem_branch htree hb.1 hx hd ha hne.symm).symm
    · exact comparable_of_le_root htree x a d ha hd hne
  have hsub : b ∪ {y : T | lt y x ∨ y = x} ⊆ b := hb.2 _ hlin Set.subset_union_left
  intro y hy
  exact hsub (Set.mem_union_right _ hy)

end Halbeisen
