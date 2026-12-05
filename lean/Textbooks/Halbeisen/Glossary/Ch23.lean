/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib
import Halbeisen.Glossary.Basic
import Halbeisen.Glossary.Ch04
import Halbeisen.Glossary.Ch09
import Halbeisen.Glossary.Ch10
import Halbeisen.Glossary.Ch11
import Halbeisen.Glossary.Ch12
import Halbeisen.Glossary.Ch03
import Halbeisen.Glossary.Ch06
import Halbeisen.Glossary.Ch14
import Halbeisen.Glossary.Ch15
import Halbeisen.Glossary.Ch21

/-!
# Halbeisen glossary, Chapter 23: Sacks Forcing

This file gives the glossary of the notions that Chapter 23 introduces before its results: Sacks forcing as
the poset of non-empty perfect trees, its finite products, the restriction of a tree to one node or to a
finite set of nodes, and the Halpern–Läuchli ultrafilters. Trees, levels and products of levels of finite
sequences are Chapter 12's (`IsTree`, `treeLevel`, `productOfTrees`, `productTreeLevel`), and the perfect-tree
notion is Chapter 12's `IsPerfectTree` with the tree clause and non-emptiness added. Ramsey ultrafilters are Chapter 11's
`IsRamseyUltrafilter`. The forcing order is the one of Chapter 14, in which a larger condition is stronger.

Conventions fixed by the chapter's opening paragraphs and section openings:

* `ω` is `ℕ`. The finite sequences `^{<ω}2` are `List (Fin 2)`, the sequences of length `n` are the lists of
  length `n`, and `dom(s)` is `s.length`. The restriction `s|_k` is `s.take k`.
* `s ≼ t` (`s` is an initial segment of `t`) is `List.IsPrefix s t` (`s <+: t`).
* A tree `T ⊆ ^{<ω}2` is Chapter 12's `IsTree`. A perfect tree is `IsPerfectSeqTree`: a non-empty tree
  satisfying Chapter 12's `IsPerfectTree`. The book's wording is satisfied vacuously by the empty set,
  which would be a condition stronger than all the others and would trivialise the forcing and the
  Halpern–Läuchli notion; perfect trees are therefore non-empty throughout.
* A Sacks condition (`IsSacksCondition`, the members of `𝒮`) is a perfect tree.
* The forcing order is `S ≤ T` iff `S ⊇ T` (the book's stipulation): `T` is the stronger condition, as in
  Chapter 14. The order on `𝕊^d` is the coordinatewise one.
* A condition of `𝕊^d` is a `d`-tuple of Sacks conditions, identified with the product set
  `T_0 × … × T_{d-1} = productOfTrees T`. The book takes `d` positive; the Lean type does not (dropped).
* A colouring `f : T → 2` of the sequences of a tree is a total function `List (Fin 2) → Fin 2`; only its
  values on `T` matter.
* An ultrafilter on `[ω]^ω` is a free ultrafilter (`IsFreeUltrafilter`, Chapter 11). The levels of a tree
  `T'` indexed by `x ⊆ ω` are `⋃ l ∈ x, treeLevel T' l`.
* Notes on judgement calls: the notions
  `treeRestriction`, `treeRestrictionFinite` and `productTreeRestriction` are defined for any sequences, the
  book's membership hypotheses being restored where it relies on them (see the dropped conditions).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-! ### Perfect trees and Sacks conditions -/

/-- Halbeisen 23.D.perfect_tree. A perfect tree in `^{<ω}2` is a non-empty tree, closed under initial
segments, that satisfies Chapter 12's perfectness condition `IsPerfectTree`. Non-emptiness is part of the
notion because the perfectness clause alone is satisfied vacuously by the empty set, which would be a strongest condition of Sacks forcing and would make
every ultrafilter a Halpern–Läuchli ultrafilter. variant: Chapter 12's `IsPerfectTree` has neither the tree
clause nor non-emptiness, and this notion adds both; the tree clause is Mathlib's `Descriptive.tree`. The
bridge is `isPerfectSeqTree_iff_mem_tree`. -/
def IsPerfectSeqTree (T : Set (List (Fin 2))) : Prop :=
  IsTree T ∧ IsPerfectTree T ∧ T.Nonempty

/-- Halbeisen 23.D.perfect_tree (bridge to Mathlib). A perfect tree in `^{<ω}2` is a non-empty member of
Mathlib's `Descriptive.tree (Fin 2)` that satisfies the perfectness condition of Chapter 12. variant. -/
theorem isPerfectSeqTree_iff_mem_tree (T : Set (List (Fin 2))) :
    IsPerfectSeqTree T ↔ T ∈ Descriptive.tree (Fin 2) ∧ IsPerfectTree T ∧ T.Nonempty := by
  unfold IsPerfectSeqTree
  rw [isTree_iff_mem_tree]

/-- Halbeisen 23.D.sacks_conditions. A Sacks condition, a member of `𝒮`, is a perfect tree in `^{<ω}2`
(non-empty, by `IsPerfectSeqTree`). new. -/
def IsSacksCondition (T : Set (List (Fin 2))) : Prop :=
  IsPerfectSeqTree T

/-- Halbeisen 23.D.sacks_conditions (basic API). A Sacks condition is a non-empty tree satisfying Chapter
12's perfectness condition. new. -/
theorem isSacksCondition_iff (T : Set (List (Fin 2))) :
    IsSacksCondition T ↔ IsTree T ∧ IsPerfectTree T ∧ T.Nonempty :=
  Iff.rfl

/-- Halbeisen 23.D.sacks_conditions. The set `𝒮` of Sacks conditions, the perfect trees in `^{<ω}2`. new. -/
def sacksConditions : Set (Set (List (Fin 2))) :=
  {T | IsSacksCondition T}

/-- Halbeisen 23.D.sacks_conditions (bridge). A set lies in `𝒮` exactly when it is a Sacks condition. new. -/
theorem mem_sacksConditions_iff (T : Set (List (Fin 2))) :
    T ∈ sacksConditions ↔ IsSacksCondition T :=
  Iff.rfl

/-- Halbeisen 23.D.sacks_conditions (basic API). The empty sequence lies in every Sacks condition, because a
tree closed under initial segments that contains some sequence contains all its initial segments. new. -/
theorem nil_mem_of_isSacksCondition {T : Set (List (Fin 2))} (hT : IsSacksCondition T) : [] ∈ T := by
  obtain ⟨hTree, _, s, hs⟩ := hT
  by_cases h : s.length = 0
  · rw [List.eq_nil_of_length_eq_zero h] at hs
    exact hs
  · have h0 := hTree s hs 0 (Nat.pos_of_ne_zero h)
    simpa using h0

/-- Halbeisen 23.D.sacks_conditions (sanity check). The full tree `seq(2)` of all finite sequences is a
Sacks condition, so `𝒮` is non-empty. new. -/
theorem isSacksCondition_seqTwo : IsSacksCondition seqTwo := by
  refine ⟨isTree_seqTwo, ?_, ⟨[], trivial⟩⟩
  intro s _
  refine ⟨s.length + 1, Nat.lt_succ_self _, s ++ [0], trivial, s ++ [1], trivial, by simp, by simp,
    by simp, by simp, by simp⟩

/-! ### Sacks forcing -/

/-- Halbeisen 23.D.sacks_forcing. Sacks forcing `𝕊`, the poset whose conditions are the Sacks conditions,
with the order of Sacks conditions given by the instance below. new. Mathlib has no Sacks forcing; this type
synonym carries the order and is never used for anything else. -/
def SacksForcing : Type :=
  {T : Set (List (Fin 2)) // IsSacksCondition T}

/-- Halbeisen 23.D.sacks_conditions (typed map). The tree of a Sacks condition, that is the set `T` of
`𝕊`-conditions. new. -/
def SacksForcing.tree (S : SacksForcing) : Set (List (Fin 2)) :=
  Subtype.val S

/-- Halbeisen 23.D.sacks_forcing (sanity check). Sacks forcing has a condition: the full tree `seq(2)`,
which is the weakest condition. new. -/
instance : Nonempty SacksForcing :=
  ⟨⟨seqTwo, isSacksCondition_seqTwo⟩⟩

/-- Halbeisen 23.D.sacks_conditions. The order on Sacks conditions: `S ≤ T` iff `S ⊇ T`, so `T` is the
stronger condition (Chapter 14's convention). Mathlib has no order of this shape on trees. new. -/
instance instPreorderSacksForcing : Preorder SacksForcing where
  le S T := T.tree ⊆ S.tree
  le_refl S := Set.Subset.refl _
  le_trans _ _ _ hST hTU := Set.Subset.trans hTU hST

/-- Halbeisen 23.D.sacks_conditions (bridge). `S ≤ T` in Sacks forcing says `S` contains `T`. new. -/
theorem sacksForcing_le_iff (S T : SacksForcing) : S ≤ T ↔ T.tree ⊆ S.tree :=
  Iff.rfl

/-! ### Products of Sacks forcing -/

/-- Halbeisen 23.D.sacks_power. The poset `𝕊^d` of finite products of Sacks forcing: a condition is a
`d`-tuple of Sacks conditions, identified with the product set `T_0 × … × T_{d-1}` (see `SacksPower.product`).
The book takes `d` a positive integer; the Lean type allows every `d` (dropped condition). new. -/
def SacksPower (d : ℕ) : Type :=
  {T : Fin d → Set (List (Fin 2)) // ∀ i, IsSacksCondition (T i)}

/-- Halbeisen 23.D.sacks_power. The product set `T_0 × … × T_{d-1} ⊆ (^{<ω}2)^d` of a condition of
`𝕊^d`. new (Chapter 12's `productOfTrees`). -/
def SacksPower.product {d : ℕ} (S : SacksPower d) : Set (Fin d → List (Fin 2)) :=
  productOfTrees (Subtype.val S)

/-- Halbeisen 23.D.sacks_power. The order on `𝕊^d` is the coordinatewise order: `S ≤ T` iff
`S_i ⊇ T_i` for every `i`. new. -/
instance instPreorderSacksPower (d : ℕ) : Preorder (SacksPower d) where
  le S T := ∀ i, (Subtype.val T) i ⊆ (Subtype.val S) i
  le_refl S := fun i => Set.Subset.refl _
  le_trans _ _ _ h1 h2 := fun i => Set.Subset.trans (h2 i) (h1 i)

/-- Halbeisen 23.D.sacks_power (bridge). The coordinatewise order on `𝕊^d` is the reverse inclusion of the
product sets, which is how the book compares the conditions `T_0 × … × T_{d-1}`: the identification of a
condition with its product set is faithful because every coordinate is non-empty. new. -/
theorem sacksPower_le_iff_product_subset {d : ℕ} (S T : SacksPower d) :
    S ≤ T ↔ T.product ⊆ S.product := by
  change (∀ i, T.1 i ⊆ S.1 i) ↔ Set.pi Set.univ T.1 ⊆ Set.pi Set.univ S.1
  rw [Set.univ_pi_subset_univ_pi_iff]
  constructor
  · exact Or.inl
  · rintro (h | ⟨i, hi⟩)
    · exact h
    · exact absurd hi (T.2 i).2.2.ne_empty

/-- Halbeisen 23.D.product_level_notation. The level `𝒯(l)` of a finite product of trees: the tuples of the
product all of whose entries have length `l`. It is Chapter 12's `productTreeLevel T l`, reused rather than
redefined; this bridge gives its members. new (in Chapter 12). -/
theorem mem_productTreeLevel_iff {d : ℕ} (T : Fin d → Set (List (Fin 2))) (l : ℕ)
    (s : Fin d → List (Fin 2)) :
    s ∈ productTreeLevel T l ↔ (∀ i, s i ∈ T i) ∧ ∀ i, (s i).length = l := by
  simp [productTreeLevel, productOfTrees, treeLevel, Set.mem_pi, forall_and]

/-- Halbeisen 23.D.product_coordinate_notation. The coordinate levels `𝒯_i(l) = T_i(l)` are Chapter 12's
`treeLevel (T i) l`, and the coordinate `s_i = s i` is application. This lemma says that each coordinate of a
member of `𝒯(l)` lies in `𝒯_i(l)`. new (Chapter 12 levels). -/
theorem coordinate_mem_treeLevel {d : ℕ} {T : Fin d → Set (List (Fin 2))} {l : ℕ}
    {s : Fin d → List (Fin 2)} (hs : s ∈ productTreeLevel T l) (i : Fin d) :
    s i ∈ treeLevel (T i) l := by
  rw [mem_productTreeLevel_iff] at hs
  exact ⟨hs.1 i, hs.2 i⟩

/-! ### Restriction of a tree to nodes -/

/-- Halbeisen 23.D.tree_restriction. For a tree `T` and a finite sequence `s`, `T[s]` is the set of
`t ∈ T` that are comparable with `s` under the initial-segment relation: `t ≼ s` or `s ≼ t`. The book takes
`s ∈ T`; the glossary does not (dropped condition). new. -/
def treeRestriction (T : Set (List (Fin 2))) (s : List (Fin 2)) : Set (List (Fin 2)) :=
  {t | t ∈ T ∧ (List.IsPrefix t s ∨ List.IsPrefix s t)}

/-- Halbeisen 23.D.tree_restriction (basic API). Membership in `T[s]`, unfolded. new. -/
theorem mem_treeRestriction_iff (T : Set (List (Fin 2))) (s t : List (Fin 2)) :
    t ∈ treeRestriction T s ↔ t ∈ T ∧ (List.IsPrefix t s ∨ List.IsPrefix s t) :=
  Iff.rfl

/-- Halbeisen 23.D.tree_restriction_finite. For a tree `T` and finitely many sequences `s_0, …, s_{k-1}`,
`T[s_0, …, s_{k-1}]` is the union of the sets `T[s_i]`. The book takes the `s_i` in `T`; the glossary does not
(dropped condition). new. -/
def treeRestrictionFinite (T : Set (List (Fin 2))) {k : ℕ} (s : Fin k → List (Fin 2)) :
    Set (List (Fin 2)) :=
  ⋃ i : Fin k, treeRestriction T (s i)

/-- Halbeisen 23.D.tree_restriction_finite (basic API). Membership in `T[s_0, …, s_{k-1}]`, unfolded. new. -/
theorem mem_treeRestrictionFinite_iff (T : Set (List (Fin 2))) {k : ℕ} (s : Fin k → List (Fin 2))
    (t : List (Fin 2)) :
    t ∈ treeRestrictionFinite T s ↔ ∃ i : Fin k, t ∈ treeRestriction T (s i) :=
  Set.mem_iUnion

/-- Halbeisen 23.D.product_restriction. For a finite product `𝒯 = T_0 × … × T_{d-1}` and a tuple `s` of
sequences, `𝒯[s] = T_0[s_0] × … × T_{d-1}[s_{d-1}]`. The book takes `s ∈ 𝒯(l)`; the glossary does not (dropped
condition). new (Chapter 12's `productOfTrees`). -/
def productTreeRestriction {d : ℕ} (T : Fin d → Set (List (Fin 2))) (s : Fin d → List (Fin 2)) :
    Set (Fin d → List (Fin 2)) :=
  productOfTrees (fun i => treeRestriction (T i) (s i))

/-- Halbeisen 23.D.product_restriction (basic API). Membership in `𝒯[s]`, coordinatewise. new. -/
theorem mem_productTreeRestriction_iff {d : ℕ} (T : Fin d → Set (List (Fin 2)))
    (s t : Fin d → List (Fin 2)) :
    t ∈ productTreeRestriction T s ↔ ∀ i, t i ∈ treeRestriction (T i) (s i) := by
  simp [productTreeRestriction, productOfTrees, Set.mem_pi]

/-! ### Halpern–Läuchli ultrafilters -/

/-- Halbeisen 23.D.hl_ultrafilter. A Halpern–Läuchli ultrafilter is a free ultrafilter `U` (Chapter 11's
`IsFreeUltrafilter`, so its members are infinite) such that for every Sacks tree `T` and every colouring `f` of
the finite sequences there are a Sacks condition `T' ⊆ T` and `x ∈ U` on which `f` is constant on the union of
the levels `T'(l)` for `l ∈ x`. Both trees are perfect trees in the sense of `IsPerfectSeqTree`, hence
non-empty. new (Mathlib has no such notion). -/
def IsHLUltrafilter (U : Ultrafilter ℕ) : Prop :=
  IsFreeUltrafilter U ∧
    ∀ T : Set (List (Fin 2)), IsSacksCondition T → ∀ f : List (Fin 2) → Fin 2,
      ∃ T' : Set (List (Fin 2)), T' ⊆ T ∧ IsSacksCondition T' ∧
        ∃ x ∈ U, ∃ c : Fin 2, ∀ s ∈ ⋃ l ∈ x, treeLevel T' l, f s = c

/-- Halbeisen 23.D.hl_ultrafilter (basic API). A Halpern–Läuchli ultrafilter is a free ultrafilter. new. -/
theorem IsHLUltrafilter.isFree {U : Ultrafilter ℕ} (hU : IsHLUltrafilter U) : IsFreeUltrafilter U :=
  hU.1

end Halbeisen
