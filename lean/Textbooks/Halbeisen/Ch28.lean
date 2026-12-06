/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch28

/-!
# `Halbeisen.Ch28`

This module consolidates 10 items of the library, each in its own section, in dependency order:

* `Halbeisen.Ch28.S_eta_unpack`: Halbeisen 28.S.eta_unpack: the shape of a node of the product tree
* `Halbeisen.Ch28.S_perfect_no_finite_branches`: Halbeisen 28.S.perfect_no_finite_branches: maximal chains in a perfect tree are infinite
* `Halbeisen.Ch28.S_theta_eta_remark`: Halbeisen 28.S.theta_eta_remark: the sets Θ_η and their one-step extensions
* `Halbeisen.Ch28.S_fbt_remark`: Halbeisen 28.S.fbt_remark: the full binary trees below a level of `fbt_k(T)`
* `Halbeisen.Ch28.S_meta_level_example`: Halbeisen 28.S.meta_level_example: two sets of a product tree condition
* `Halbeisen.Ch28.S_generic_branch`: Halbeisen 28.S.generic_branch: extensions of a condition with a single node at each level
* `Halbeisen.Ch28.S_bar_max_remark`: Halbeisen 28.S.bar_max_remark: the bar of a nonempty finite set is its maximum
* `Halbeisen.Ch28.S_bracket_ge`: Halbeisen 28.S.bracket_ge: members of a bracket family are stronger conditions
* `Halbeisen.Ch28.I28_2`: Halbeisen 28.2: a stronger condition with blocks of levels for Shelah's product tree forcing
* `Halbeisen.Ch28.RR206`: Halbeisen, Related Result 206: a unique P-point is a Ramsey ultrafilter

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section S_eta_unpack

/-!
## Halbeisen 28.S.eta_unpack: the shape of a node of the product tree

This remark says that every node `η` of the product tree `T^⊗` is a finite sequence `⟨η(l) : l ≤ n⟩`
for some level `n`, where each `η(l)` is a binary sequence of length `l`. In the Lean glossary a node
is a pair `⟨n, f⟩` of a level and a dependent function `f` whose value at `l ≤ n` lies in `Fin l → Fin 2`
(see `ProductTreeNode` and `ProductTreeFiber`), so the statement is a restatement of that representation:
the membership clause `η ∈ T^⊗` is carried by the type, and the claim is that the level `n` and the
function `f` can be read off from `η`. The remark carries no proof in the book. Here the proof takes
the level to be the first coordinate of `η` and the function to be its second coordinate.

Formalized: item 28.S.eta_unpack (an unnumbered remark, proof omitted in the book).
Not formalized: none.
Degenerate-case hypotheses: none.
-/

namespace Halbeisen

/-- Halbeisen 28.S.eta_unpack. Every node `η` of `T^⊗` is, for some level `n`, the pair consisting of `n`
and a family `f` with `f l` a binary sequence of length `l` for each `l ≤ n`. -/
theorem productTree_unpack (η : ProductTreeNode) (hη : η ∈ productTree) :
    ∃ n : ℕ, ∃ f : (l : Fin (n + 1)) → Fin (l : ℕ) → Fin 2, η = ⟨n, f⟩ := by
  -- The membership clause is carried by the type of `η`, so the witness is `η` itself and `hη` is
  -- discarded.
  exact (fun _ => ⟨η.1, η.2, rfl⟩) hη

end Halbeisen

end S_eta_unpack

section S_perfect_no_finite_branches

/-!
## Halbeisen 28.S.perfect_no_finite_branches: maximal chains in a perfect tree are infinite

The item is a remark: in a perfect tree of product-tree nodes, every maximal linearly ordered subset is
infinite. Linear order is the chain condition for the glossary order `productPreccurlyeq`, and maximality
is taken among chains lying inside the tree, which the glossary does not define, so it is a local
definition. Degenerate-case hypothesis (kind `hypothesis_added`): the statement requires the tree to be
nonempty. The empty tree has the empty chain as a maximal chain, and that chain is finite, so the book's
claim is false without the hypothesis. Not formalized: none (the item has no deferred parts).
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

end S_perfect_no_finite_branches

section S_theta_eta_remark

/-!
## Halbeisen 28.S.theta_eta_remark: the sets Θ_η and their one-step extensions

This remark records two facts about the sets `Θ_η` attached to a node `η` of level `n` in a perfect
product tree: `Θ_η` consists of binary sequences of length `n`, and every member `t` of `Θ_η` makes
`η⌢t` a node of `T|_{n+1}`. The glossary's `thetaSet` and `treeAtLevel` take an arbitrary set of
nodes, so the book's standing hypotheses are restored explicitly: `T` is a perfect product tree
(`IsPerfectProductTree T`) and `η` is a node of `T|_n` (`η ∈ treeAtLevel T n`). The first fact is
stated as an inclusion in the ambient type of binary sequences of length `η.1 + 1 = n`, which is the
type `Θ_η` lives in. Nothing in the item is deferred.

The statements are the book's: no hypothesis is added beyond the restored standing ones. The proofs
are given in full below.
-/

namespace Halbeisen

/-- Halbeisen 28.S.theta_eta_remark. For a perfect product tree `T` and a node `η` of `T|_n`, the set
`Θ_η` is a set of binary sequences of length `n`. -/
theorem thetaSet_subset_univ {T : Set ProductTreeNode} (hT : IsPerfectProductTree T) {n : ℕ}
    {η : ProductTreeNode} (hη : η ∈ treeAtLevel T n) :
    thetaSet T η ⊆ (Set.univ : Set (Fin (η.1 + 1) → Fin 2)) := by
  have _ := hT
  have _ := hη
  exact Set.subset_univ _

/-- Halbeisen 28.S.theta_eta_remark. For a perfect product tree `T` and a node `η` of `T|_n`, each
member `t` of `Θ_η` gives the one-step extension `η⌢t` in `T|_{n+1}`. -/
theorem extendNode_mem_treeAtLevel_succ {T : Set ProductTreeNode} (hT : IsPerfectProductTree T)
    {n : ℕ} {η : ProductTreeNode} (hη : η ∈ treeAtLevel T n) :
    ∀ t ∈ thetaSet T η, extendNode η t ∈ treeAtLevel T (n + 1) := by
  have _ := hT
  intro t ht
  obtain ⟨_, hlev⟩ := hη
  exact ⟨ht, by simp [extendNode, hlev]⟩

end Halbeisen

end S_theta_eta_remark

section S_fbt_remark

/-!
## Halbeisen 28.S.fbt_remark: the full binary trees below a level of `fbt_k(T)`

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

end S_fbt_remark

section S_meta_level_example

/-!
## Halbeisen 28.S.meta_level_example: two sets of a product tree condition

The example fixes a perfect tree `T₀` (a condition of Shelah's product tree forcing) and two nodes `η`, `η'` at
level 2, and reads off, from the sets `Θ_η` and `Θ_η'` and the first meta-levels drawn in the book's figure, that
`3` lies in `fbt_1(T₀)` but not in `fbt_2(T₀)`. The book gives `T₀` only through that figure, which shows its
first three meta-levels and no formula. The Lean statements therefore take an arbitrary perfect tree `T₀` and
record the drawn part as hypotheses: the sets `Θ_η` and `Θ_η'` as sets of binary sequences, and that the set
`Θ` of every node of level `2` of `T₀` is one of the five sets drawn for the level-2 nodes in the figure. The bit
labels of the drawn sets are not given in the text; the Lean sets are the shapes read off the figure, with the first
coordinate as the first bit and the left branch of each split as `0`. The level of `η` and `η'` is the book's `η ∈ T|_3`
(so `η.1 = 2`). That each level-2 node's set is one of the five drawn
sets is a hypothesis taken from the figure, not derived; the reviewer should decide whether this is the intended
reading. The book's `T₀` is nonempty, as drawn, and the membership claim assumes this. Nothing in the item is
deferred.
-/

namespace Halbeisen

open Set

/-- Halbeisen 28.S.meta_level_example (figure). The set of the four binary sequences of length `3` drawn as the
set `Θ` of the node `η` in the figure. Read off the figure; the bit labels are not in the text. -/
def figureThetaEta : Set (Fin 3 → Fin 2) :=
  {![0, 0, 0], ![1, 0, 0], ![1, 0, 1], ![1, 1, 1]}

/-- Halbeisen 28.S.meta_level_example (figure). The set of the five binary sequences of length `3` drawn for
`η'` in the figure. Read off the figure; the bit labels are not in the text. -/
def figureThetaEtaPrime : Set (Fin 3 → Fin 2) :=
  {![0, 0, 1], ![0, 1, 0], ![1, 0, 0], ![1, 0, 1], ![1, 1, 1]}

/-- Halbeisen 28.S.meta_level_example (figure). The set of the five binary sequences of length `3` drawn for
the leftmost level-2 node of the figure. Read off the figure; the bit labels are not in the text. -/
def figureThetaLeftA : Set (Fin 3 → Fin 2) :=
  {![0, 0, 0], ![0, 0, 1], ![0, 1, 0], ![1, 0, 0], ![1, 0, 1]}

/-- Halbeisen 28.S.meta_level_example (figure). The set of the four binary sequences of length `3` drawn for
the middle level-2 node of the figure's left group. Read off the figure; the bit labels are not in the text. -/
def figureThetaLeftB : Set (Fin 3 → Fin 2) :=
  {![0, 0, 0], ![0, 1, 0], ![0, 1, 1], ![1, 1, 0]}

/-- Halbeisen 28.S.meta_level_example (figure). The set of the six binary sequences of length `3` drawn for
the rightmost level-2 node of the figure's left group. Read off the figure; the bit labels are not in the text. -/
def figureThetaLeftC : Set (Fin 3 → Fin 2) :=
  {![0, 0, 0], ![0, 0, 1], ![0, 1, 0], ![1, 0, 0], ![1, 0, 1], ![1, 1, 0]}

/-- Halbeisen 28.S.meta_level_example (figure). The five sets drawn as `Θ` for the five level-2 nodes of the
figure: the three in the left group, and `Θ_η` and `Θ_η'`. -/
def figureLevelTwo : Set (Set (Fin 3 → Fin 2)) :=
  {figureThetaLeftA, figureThetaLeftB, figureThetaLeftC, figureThetaEta, figureThetaEtaPrime}

/-- Every drawn set of level-2 nodes has a member with each possible first bit. -/
private lemma figure_first_bit {S : Set (Fin 3 → Fin 2)} (hS : S ∈ figureLevelTwo) (b : Fin 2) :
    ∃ s ∈ S, s 0 = b := by
  simp only [figureLevelTwo, figureThetaLeftA, figureThetaLeftB, figureThetaLeftC, figureThetaEta,
    figureThetaEtaPrime, Set.mem_insert_iff, Set.mem_singleton_iff] at hS
  rcases hS with rfl | rfl | rfl | rfl | rfl <;> fin_cases b
  -- the five drawn sets, each with a member of first bit `0` and one of first bit `1`
  · exact ⟨![0, 0, 0], by simp, rfl⟩
  · exact ⟨![1, 0, 0], by simp, rfl⟩
  · exact ⟨![0, 0, 0], by simp, rfl⟩
  · exact ⟨![1, 1, 0], by simp, rfl⟩
  · exact ⟨![0, 0, 0], by simp, rfl⟩
  · exact ⟨![1, 0, 0], by simp, rfl⟩
  · exact ⟨![0, 0, 0], by simp, rfl⟩
  · exact ⟨![1, 0, 0], by simp, rfl⟩
  · exact ⟨![0, 0, 1], by simp, rfl⟩
  · exact ⟨![1, 0, 0], by simp, rfl⟩

/-- Transport of a member of a drawn set back to the level of a node: the lift of `s` to `Fin m → Fin 2`. -/
private lemma fig_lift {m : ℕ} {Θ : Set (Fin m → Fin 2)} {S : Set (Fin 3 → Fin 2)} (hm : m = 3)
    (hΘ : ∀ t : Fin m → Fin 2, t ∈ Θ ↔ (fun i : Fin 3 => t (Fin.cast hm.symm i)) ∈ S)
    {s : Fin 3 → Fin 2} (hs : s ∈ S) : (fun j : Fin m => s (Fin.cast hm j)) ∈ Θ := by
  rw [hΘ]
  have e : (fun i : Fin 3 => (fun j : Fin m => s (Fin.cast hm j)) (Fin.cast hm.symm i)) = s := by
    funext i
    simp
  rw [e]
  exact hs

/-- A set `Θ` whose drawn transport `S` meets every first bit is a `1`-tree. -/
private lemma fig_isKTree_one {m : ℕ} {Θ : Set (Fin m → Fin 2)} {S : Set (Fin 3 → Fin 2)} (hm : m = 3)
    (hΘ : ∀ t : Fin m → Fin 2, t ∈ Θ ↔ (fun i : Fin 3 => t (Fin.cast hm.symm i)) ∈ S)
    (hS : ∀ b : Fin 2, ∃ s ∈ S, s 0 = b) : IsKTree 1 Θ := by
  refine ⟨?_, ?_⟩
  · obtain ⟨s, hs, -⟩ := hS 0
    exact ⟨_, fig_lift hm hΘ hs⟩
  · ext f
    simp only [binRestrict, fullBinaryTree, Set.mem_ofPred_eq, Set.mem_univ, iff_true]
    obtain ⟨s, hs, hs0⟩ := hS (f 0)
    refine ⟨fun j : Fin m => s (Fin.cast hm j), fig_lift hm hΘ hs, by omega, ?_⟩
    funext i
    fin_cases i
    simp [hs0]

/-- A set `Θ` whose drawn transport `S` meets every prefix of length `2` is a `2`-tree. -/
private lemma fig_isKTree_two {m : ℕ} {Θ : Set (Fin m → Fin 2)} {S : Set (Fin 3 → Fin 2)} (hm : m = 3)
    (hΘ : ∀ t : Fin m → Fin 2, t ∈ Θ ↔ (fun i : Fin 3 => t (Fin.cast hm.symm i)) ∈ S)
    (hS : ∀ p0 p1 : Fin 2, ∃ s ∈ S, s 0 = p0 ∧ s 1 = p1) : IsKTree 2 Θ := by
  refine ⟨?_, ?_⟩
  · obtain ⟨s, hs, -⟩ := hS 0 0
    exact ⟨_, fig_lift hm hΘ hs⟩
  · ext f
    simp only [binRestrict, fullBinaryTree, Set.mem_ofPred_eq, Set.mem_univ, iff_true]
    obtain ⟨s, hs, h0, h1⟩ := hS (f 0) (f 1)
    refine ⟨fun j : Fin m => s (Fin.cast hm j), fig_lift hm hΘ hs, by omega, ?_⟩
    funext i
    fin_cases i
    · simp [h0]
    · simp [h1]

/-- If the drawn transport `S` has no member with prefix `01`, then `Θ` is not a `2`-tree. -/
private lemma fig_not_isKTree_two {m : ℕ} {Θ : Set (Fin m → Fin 2)} {S : Set (Fin 3 → Fin 2)} (hm : m = 3)
    (hΘ : ∀ t : Fin m → Fin 2, t ∈ Θ ↔ (fun i : Fin 3 => t (Fin.cast hm.symm i)) ∈ S)
    (hS : ∀ s ∈ S, ¬ (s 0 = 0 ∧ s 1 = 1)) : ¬ IsKTree 2 Θ := by
  intro h
  have hmem : (![0, 1] : Fin 2 → Fin 2) ∈ binRestrict 2 Θ := by
    rw [h.2]
    trivial
  obtain ⟨t, ht, h2, hf⟩ := hmem
  have e0 := congrFun hf 0
  have e1 := congrFun hf 1
  have c0 : Fin.cast hm.symm (0 : Fin 3) = Fin.castLE h2 (0 : Fin 2) := Fin.ext rfl
  have c1 : Fin.cast hm.symm (1 : Fin 3) = Fin.castLE h2 (1 : Fin 2) := Fin.ext rfl
  apply hS _ ((hΘ t).1 ht)
  constructor
  · show t (Fin.cast hm.symm 0) = 0
    rw [c0]
    exact e0.symm
  · show t (Fin.cast hm.symm 1) = 1
    rw [c1]
    exact e1.symm

/-- If no member of the drawn transport `S` is zero in some coordinate, then `Θ` is not a `3`-tree. -/
private lemma fig_not_isKTree_three {m : ℕ} {Θ : Set (Fin m → Fin 2)} {S : Set (Fin 3 → Fin 2)} (hm : m = 3)
    (hΘ : ∀ t : Fin m → Fin 2, t ∈ Θ ↔ (fun i : Fin 3 => t (Fin.cast hm.symm i)) ∈ S)
    (hS : ∀ s ∈ S, ∃ i, s i ≠ 0) : ¬ IsKTree 3 Θ := by
  intro h
  have hmem : (0 : Fin 3 → Fin 2) ∈ binRestrict 3 Θ := by
    rw [h.2]
    trivial
  obtain ⟨t, ht, h3, hf⟩ := hmem
  obtain ⟨i, hi⟩ := hS _ ((hΘ t).1 ht)
  apply hi
  have c : Fin.cast hm.symm i = Fin.castLE h3 i := Fin.ext rfl
  show t (Fin.cast hm.symm i) = 0
  rw [c]
  exact (congrFun hf i).symm

/-- The drawn set `Θ_η` has no member with prefix `01`. -/
private lemma figureThetaEta_no_prefix : ∀ s ∈ figureThetaEta, ¬ (s 0 = 0 ∧ s 1 = 1) := by
  intro s hs
  simp only [figureThetaEta, Set.mem_insert_iff, Set.mem_singleton_iff] at hs
  rcases hs with rfl | rfl | rfl | rfl <;> decide

/-- The drawn set `Θ_η'` has no member equal to the zero sequence. -/
private lemma figureThetaEtaPrime_ne_zero : ∀ s ∈ figureThetaEtaPrime, ∃ i, s i ≠ 0 := by
  intro s hs
  simp only [figureThetaEtaPrime, Set.mem_insert_iff, Set.mem_singleton_iff] at hs
  rcases hs with rfl | rfl | rfl | rfl | rfl <;> decide

/-- Halbeisen 28.S.meta_level_example, first claim.For a perfect tree `T₀` and a node `η` of level `2`
(the book's `η ∈ T₀|_3`) whose set `Θ_η` is the figure's set, the set `Θ_η` meets the first-bit condition of a
`1`-tree and fails the two-bit condition of a `2`-tree.
The hypothesis `hshape` gives `Θ_η` as the figure's set, read through the identification of
`Fin (η.1 + 1)` with `Fin 3` that the level of `η` provides. -/
theorem theta_eta_isKTree_one_not_two (T₀ : Set ProductTreeNode) (hT₀ : IsPerfectProductTree T₀)
    (η : ProductTreeNode) (hη : η ∈ treeAtLevel T₀ 3)
    (hshape : ∀ t : Fin (η.1 + 1) → Fin 2,
      t ∈ thetaSet T₀ η ↔ (fun i : Fin 3 => t (Fin.cast hη.2.symm i)) ∈ figureThetaEta) :
    IsKTree 1 (thetaSet T₀ η) ∧ ¬ IsKTree 2 (thetaSet T₀ η) := by
  have _ := hT₀
  refine ⟨fig_isKTree_one hη.2 hshape ?_, fig_not_isKTree_two hη.2 hshape figureThetaEta_no_prefix⟩
  intro b
  fin_cases b
  · exact ⟨![0, 0, 0], by simp [figureThetaEta], rfl⟩
  · exact ⟨![1, 0, 0], by simp [figureThetaEta], rfl⟩

/-- Halbeisen 28.S.meta_level_example, second claim. For a perfect tree `T₀` and a node `η'` of level `2`
whose set `Θ_η'` is the figure's set, the set `Θ_η'` satisfies the two-bit condition of a `2`-tree and fails
the three-bit condition of a `3`-tree. Hypotheses are as for the
first claim, with `η'` and the figure's set for `η'`. -/
theorem theta_eta_prime_isKTree_two_not_three (T₀ : Set ProductTreeNode)
    (hT₀ : IsPerfectProductTree T₀) (η' : ProductTreeNode) (hη' : η' ∈ treeAtLevel T₀ 3)
    (hshape' : ∀ t : Fin (η'.1 + 1) → Fin 2,
      t ∈ thetaSet T₀ η' ↔ (fun i : Fin 3 => t (Fin.cast hη'.2.symm i)) ∈ figureThetaEtaPrime) :
    IsKTree 2 (thetaSet T₀ η') ∧ ¬ IsKTree 3 (thetaSet T₀ η') := by
  have _ := hT₀
  refine ⟨fig_isKTree_two hη'.2 hshape' ?_, fig_not_isKTree_three hη'.2 hshape' figureThetaEtaPrime_ne_zero⟩
  intro p0 p1
  fin_cases p0 <;> fin_cases p1
  · exact ⟨![0, 0, 1], by simp [figureThetaEtaPrime], rfl, rfl⟩
  · exact ⟨![0, 1, 0], by simp [figureThetaEtaPrime], rfl, rfl⟩
  · exact ⟨![1, 0, 0], by simp [figureThetaEtaPrime], rfl, rfl⟩
  · exact ⟨![1, 1, 1], by simp [figureThetaEtaPrime], rfl, rfl⟩

/-- Halbeisen 28.S.meta_level_example, the membership `3 ∈ fbt_1(T₀)`. For a nonempty perfect tree `T₀` whose
level-2 nodes carry the drawn sets: for each `x ∈ T₀|_3`, the set `Θ_x` is one of the five sets of the figure
(read through `x.1 + 1 = 3`). Then the number `3` lies in `fbt_1(T₀)`. -/
theorem three_mem_fbt_one (T₀ : Set ProductTreeNode) (hT₀ : IsPerfectProductTree T₀) (hne : T₀.Nonempty)
    (hfig : ∀ x (hx : x ∈ treeAtLevel T₀ 3), ∃ S ∈ figureLevelTwo, ∀ t : Fin (x.1 + 1) → Fin 2,
      t ∈ thetaSet T₀ x ↔
        (fun i : Fin 3 => t (Fin.cast hx.2.symm i)) ∈ S) :
    (3 : ℕ) ∈ fbt 1 T₀ := by
  have _ := hT₀
  have _ := hne
  rw [mem_fbt_iff]
  intro x hx
  obtain ⟨S, hS, hxS⟩ := hfig x hx
  exact fig_isKTree_one hx.2 hxS (figure_first_bit hS)

/-- Halbeisen 28.S.meta_level_example, the non-membership `3 ∉ fbt_2(T₀)`. For a perfect tree `T₀` and a node
`η` of level `2` whose set `Θ_η` is the figure's set, the number `3` does not lie in `fbt_2(T₀)`. -/
theorem three_not_mem_fbt_two (T₀ : Set ProductTreeNode) (hT₀ : IsPerfectProductTree T₀)
    (η : ProductTreeNode) (hη : η ∈ treeAtLevel T₀ 3)
    (hshape : ∀ t : Fin (η.1 + 1) → Fin 2,
      t ∈ thetaSet T₀ η ↔ (fun i : Fin 3 => t (Fin.cast hη.2.symm i)) ∈ figureThetaEta) :
    (3 : ℕ) ∉ fbt 2 T₀ := by
  have _ := hT₀
  intro h
  rw [mem_fbt_iff] at h
  exact fig_not_isKTree_two hη.2 hshape figureThetaEta_no_prefix (h η hη)

end Halbeisen

end S_meta_level_example

section S_generic_branch

/-!
## Halbeisen 28.S.generic_branch: extensions of a condition with a single node at each level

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

The proof takes the node `x₀` of the condition at level `n - 1` and passes to the nodes that are comparable
with `x₀`. This is again a perfect tree, and its restriction at level `n - 1` is `{x₀}`. Its meta-levels at
and above `n` agree with those of the original condition, so the sets `fbt_k` only grow by sets that are
still in the family, which is upward closed and insensitive to finite changes.
-/

namespace Halbeisen

open Set

/-! ### Helpers on the order `≼` of product-tree nodes -/

/-- If `a ≼ b` and `b` has no higher level than `a`, then `b ≼ a`. -/
private lemma gb_pcurly_of_le {a b : ProductTreeNode} (h : productPreccurlyeq a b)
    (hl : b.1 ≤ a.1) : productPreccurlyeq b a :=
  ⟨hl, fun _ hb ha => (h.2 _ ha hb).symm⟩

/-- Two nodes that are `≼`-below each other are equal. -/
private lemma gb_pcurly_antisymm {a b : ProductTreeNode} (h1 : productPreccurlyeq a b)
    (h2 : productPreccurlyeq b a) : a = b := by
  obtain ⟨n, f⟩ := a
  obtain ⟨m, g⟩ := b
  have hnm : n = m := le_antisymm h1.1 h2.1
  subst hnm
  congr 1
  funext l
  exact h1.2 l.1 l.2 l.2

/-- Two nodes that have a common `≼`-upper bound are comparable under `≼`. -/
private lemma gb_comparable_of_common_upper {a b c : ProductTreeNode}
    (ha : productPreccurlyeq a c) (hb : productPreccurlyeq b c) :
    productPreccurlyeq a b ∨ productPreccurlyeq b a := by
  have h1 := ha.1
  have h2 := hb.1
  by_cases hab : a.1 ≤ b.1
  · left
    refine ⟨hab, fun l hl hm => ?_⟩
    exact (ha.2 l hl (by omega)).trans (hb.2 l hm (by omega)).symm
  · right
    refine ⟨by omega, fun l hl hm => ?_⟩
    exact (hb.2 l hl (by omega)).trans (ha.2 l hm (by omega)).symm

/-- In a perfect tree, every node has an extension at a strictly higher level. -/
private lemma gb_exists_higher {T : Set ProductTreeNode} (hP : IsPerfectProductTree T)
    {ν : ProductTreeNode} (hν : ν ∈ T) : ∃ μ ∈ T, ν.1 < μ.1 := by
  obtain ⟨ν1, h1, ν2, _, e1, e2, n1, _⟩ := hP.2 ν hν
  by_contra hcon
  have hle : ∀ μ ∈ T, μ.1 ≤ ν.1 := fun μ hμ => by
    by_contra hlt
    exact hcon ⟨μ, hμ, not_le.mp hlt⟩
  exact n1 (productPreccurlyeq_trans (gb_pcurly_of_le e1 (hle ν1 h1)) e2)

/-- In a perfect tree, every node has extensions at every level above its own. -/
private lemma gb_exists_level {T : Set ProductTreeNode} (hP : IsPerfectProductTree T)
    {ν : ProductTreeNode} (hν : ν ∈ T) (j : ℕ) : ∃ μ ∈ T, j ≤ μ.1 := by
  induction j with
  | zero => exact ⟨ν, hν, Nat.zero_le _⟩
  | succ j ih =>
    obtain ⟨μ, hμ, hjμ⟩ := ih
    obtain ⟨μ', hμ', hlt⟩ := gb_exists_higher hP hμ
    exact ⟨μ', hμ', by omega⟩

/-- The restriction of a node `μ` to the level `j ≤ μ.1`. -/
private def gbRestrict (μ : ProductTreeNode) (j : ℕ) (hj : j ≤ μ.1) : ProductTreeNode :=
  ⟨j, fun l => μ.2 ⟨l.1, by have := l.2; omega⟩⟩

/-- The restriction of `μ` to a lower level is `≼`-below `μ`. -/
private lemma gbRestrict_le (μ : ProductTreeNode) (j : ℕ) (hj : j ≤ μ.1) :
    productPreccurlyeq (gbRestrict μ j hj) μ :=
  ⟨hj, fun _ _ _ => rfl⟩

/-- A perfect tree has a node at level `n - 1` when `0 < n`. -/
private lemma gb_exists_node_at {T : Set ProductTreeNode} (hP : IsPerfectProductTree T)
    (hne : T.Nonempty) (n : ℕ) (hn : 0 < n) :
    ∃ x0 ∈ T, x0.1 + 1 = n := by
  obtain ⟨y, hy⟩ := hne
  obtain ⟨μ, hμ, hnμ⟩ := gb_exists_level hP hy (n - 1)
  exact ⟨gbRestrict μ (n - 1) hnμ, hP.1 μ hμ _ (gbRestrict_le μ (n - 1) hnμ),
    by show n - 1 + 1 = n; omega⟩

/-! ### The subtree above a node -/

/-- The subtree of a perfect tree of nodes comparable with `x₀` is again a perfect tree. -/
private lemma gb_subtree_perfect {T : Set ProductTreeNode} {x0 : ProductTreeNode}
    (hP : IsPerfectProductTree T) (hx0 : x0 ∈ T) : IsPerfectProductTree (subtreeAt T x0) := by
  refine ⟨?_, ?_⟩
  · intro η hη ν hνη
    obtain ⟨hηT, hηc⟩ := hη
    refine ⟨hP.1 η hηT ν hνη, ?_⟩
    rcases hηc with h | h
    · exact Or.inl (productPreccurlyeq_trans hνη h)
    · exact gb_comparable_of_common_upper hνη h
  · intro η hη
    obtain ⟨hηT, hηc⟩ := hη
    rcases hηc with h | h
    · obtain ⟨ν, hνT, ν', hν'T, e1, e2, n1, n2⟩ := hP.2 x0 hx0
      exact ⟨ν, ⟨hνT, Or.inr e1⟩, ν', ⟨hν'T, Or.inr e2⟩,
        productPreccurlyeq_trans h e1, productPreccurlyeq_trans h e2, n1, n2⟩
    · obtain ⟨ν, hνT, ν', hν'T, e1, e2, n1, n2⟩ := hP.2 η hηT
      exact ⟨ν, ⟨hνT, Or.inr (productPreccurlyeq_trans h e1)⟩,
        ν', ⟨hν'T, Or.inr (productPreccurlyeq_trans h e2)⟩, e1, e2, n1, n2⟩

/-- Above level `n = x₀.1 + 1`, the meta-level sets of the subtree above `x₀` are those of `T`, so
`fbt_k(T)` restricted to the levels at least `n` is contained in `fbt_k` of the subtree. -/
private lemma gb_fbt_subtree {T : Set ProductTreeNode} {x0 : ProductTreeNode} {n : ℕ}
    (hlev : x0.1 + 1 = n) (k : ℕ) :
    fbt k T ∩ Set.Ici n ⊆ fbt k (subtreeAt T x0) := by
  rintro m ⟨hm, hmn⟩
  rw [Set.mem_Ici] at hmn
  rw [mem_fbt_iff] at hm ⊢
  intro x hx
  obtain ⟨hxS, hxm⟩ := hx
  obtain ⟨hxT, hxc⟩ := hxS
  have hup : productPreccurlyeq x0 x := by
    rcases hxc with h | h
    · exact gb_pcurly_of_le h (by omega)
    · exact h
  have hθ : thetaSet (subtreeAt T x0) x = thetaSet T x := by
    ext t
    simp only [mem_thetaSet_iff, subtreeAt, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨h, _⟩
      exact h
    · intro h
      exact ⟨h, Or.inr (productPreccurlyeq_trans hup (productPreccurlyeq_extendNode x t))⟩
  rw [hθ]
  exact hm x ⟨hxT, hxm⟩

/-! ### The family `V` -/

/-- A free family is closed under supersets. -/
private lemma gb_superset {V : Set (Set ℕ)} (hV : IsFreeFamily V) {A B : Set ℕ}
    (hA : A ∈ V) (hAB : A ⊆ B) : B ∈ V := by
  obtain ⟨F, _, rfl⟩ := hV
  have hA' : Aᶜ ∉ F := hA
  show Bᶜ ∉ F
  intro h
  exact hA' (Filter.mem_of_superset h (Set.compl_subset_compl.2 hAB))

/-- A free family is closed under intersection with a final segment `[n, ∞)`. -/
private lemma gb_inter_Ici {V : Set (Set ℕ)} (hV : IsFreeFamily V) {A : Set ℕ} (hA : A ∈ V)
    (n : ℕ) : A ∩ Set.Ici n ∈ V := by
  obtain ⟨F, hF, rfl⟩ := hV
  have hA' : Aᶜ ∉ F := hA
  show (A ∩ Set.Ici n)ᶜ ∉ F
  intro h
  have hIci : Set.Ici n ∈ F := by
    apply ((isFreeFilter_iff F).1 hF).2
    rw [Set.compl_Ici]
    exact Set.finite_Iio n
  apply hA'
  apply Filter.mem_of_superset (Filter.inter_mem h hIci)
  intro x hx hxA
  exact hx.1 ⟨hxA, hx.2⟩

/-! ### The condition -/

/-- The subtree above a node `x₀` at level `n - 1` is a condition, when `x₀` lies in a condition. -/
private lemma gb_condition {V : Set (Set ℕ)} (hV : IsPFamily V) (T : ShelahTreeForcing V)
    {x0 : ProductTreeNode} {n : ℕ} (hx0 : x0 ∈ T.1) (hlev : x0.1 + 1 = n) :
    subtreeAt T.1 x0 ∈ shelahConditions V := by
  have hT : IsPerfectProductTree T.1 ∧ T.1.Nonempty ∧ ∀ k : ℕ, fbt k T.1 ∈ V := T.2
  obtain ⟨hP, -, hfb⟩ := hT
  show IsPerfectProductTree (subtreeAt T.1 x0) ∧ (subtreeAt T.1 x0).Nonempty ∧
    ∀ k : ℕ, fbt k (subtreeAt T.1 x0) ∈ V
  refine ⟨gb_subtree_perfect hP hx0, ⟨x0, hx0, Or.inl (productPreccurlyeq_refl x0)⟩, fun k => ?_⟩
  exact gb_superset hV.1 (gb_inter_Ici hV.1 (hfb k) n) (gb_fbt_subtree hlev k)

/-- Halbeisen 28.S.generic_branch. For every condition `T` of Shelah's product tree forcing over a
P-family `V`, and every level `n ≥ 1`, there is a condition `T'` stronger than `T` whose restriction
`T'|_n` contains exactly one node. -/
theorem exists_stronger_single_node_at_level (V : Set (Set ℕ)) (hV : IsPFamily V)
    (T : ShelahTreeForcing V) (n : ℕ) (hn : 0 < n) :
    ∃ T' : ShelahTreeForcing V, T ≤ T' ∧ ∃! x, x ∈ treeAtLevel T'.1 n := by
  have hT : IsPerfectProductTree T.1 ∧ T.1.Nonempty ∧ ∀ k : ℕ, fbt k T.1 ∈ V := T.2
  obtain ⟨hP, hne, -⟩ := hT
  obtain ⟨x0, hx0T, hx0level⟩ := gb_exists_node_at hP hne n hn
  have hS : subtreeAt T.1 x0 ∈ shelahConditions V := gb_condition hV T hx0T hx0level
  refine ⟨(⟨subtreeAt T.1 x0, hS⟩ : {S : Set ProductTreeNode // S ∈ shelahConditions V}),
    (ShelahTreeForcing.le_iff _ _).2 (fun _ hν => hν.1), ?_⟩
  refine ⟨x0, ⟨⟨hx0T, Or.inl (productPreccurlyeq_refl x0)⟩, hx0level⟩, ?_⟩
  rintro x ⟨⟨hxT, hxc⟩, hxn⟩
  rcases hxc with h | h
  · exact gb_pcurly_antisymm h (gb_pcurly_of_le h (by omega))
  · exact (gb_pcurly_antisymm h (gb_pcurly_of_le h (by omega))).symm

end Halbeisen

end S_generic_branch

section S_bar_max_remark

/-!
## Halbeisen 28.S.bar_max_remark: the bar of a nonempty finite set is its maximum

The remark records, for a nonempty finite set `s` of naturals, that the bar `s̄` equals the maximum of `s`
and that the successor `s̄⁺` equals that maximum plus one. Both claims are stated as theorems about the
glossary notion `bar` (from Chapter 11) and `Finset.max'`, and the successor of a natural number is `n + 1`.
The same two claims already appear as the remark 11.S.bar_max; the statements here are separate theorems
with their own names, restating the Chapter 28 remark.

No notion of the item is dropped, and no degenerate-case hypothesis is needed: the nonemptiness hypothesis
is the book's own condition. The item has no deferred parts.
-/

namespace Halbeisen

/-- Halbeisen 28.S.bar_max_remark. For a nonempty finite set `s` of naturals, the bar `s̄` is the maximum
of `s`. -/
theorem bar_eq_max_for_nonempty {s : Finset ℕ} (hs : s.Nonempty) :
    bar s = s.max' hs :=
  bar_eq_max' hs

/-- Halbeisen 28.S.bar_max_remark. For a nonempty finite set `s` of naturals, the successor `s̄⁺` of the bar
of `s` is the maximum of `s` plus one. -/
theorem bar_succ_eq_max_add_one_for_nonempty {s : Finset ℕ} (hs : s.Nonempty) :
    bar s + 1 = s.max' hs + 1 := by
  rw [bar_eq_max_for_nonempty hs]

end Halbeisen

end S_bar_max_remark

section S_bracket_ge

/-!
## Halbeisen 28.S.bracket_ge: members of a bracket family are stronger conditions

Item 28.S.bracket_ge is a remark: for a condition `T` of Shelah's product tree forcing and a finite set
`s`, every subtree `T_η` in the bracket family `[T | s]` is a condition at least as strong as `T`. The
order of `ShelahTreeForcing V` puts stronger conditions higher, so `T ≤ T_η` means `T_η ⊆ T`. The remark
implicitly asserts that `T_η` is a condition (its comparison with `T` is made in the forcing), so the Lean
statement concludes that `T_η` is a condition together with the comparison. The standing hypothesis that
`V` is a P-family, under which the book works throughout this section, is included.

The subtree `T_η` is a perfect nonempty tree, and its sets `fbt_k` agree with those of `T` above the level of
`η`, so they differ from the `fbt_k` of `T` in finitely many levels, which the positive sets of a free filter
absorb. The comparison is written `T ≤ T_η` with the condition `T_η` ascribed the type `ShelahTreeForcing V`,
so that it is made in the forcing order; it holds because `T_η` is a subset of `T`.
-/

namespace Halbeisen

open Set

private theorem bracket_mem_subtreeAt {T : Set ProductTreeNode} {η ν : ProductTreeNode} :
    ν ∈ subtreeAt T η ↔ ν ∈ T ∧ (productPreccurlyeq ν η ∨ productPreccurlyeq η ν) :=
  Iff.rfl

private theorem bracket_mem_treeAtLevel {T : Set ProductTreeNode} {n : ℕ} {x : ProductTreeNode} :
    x ∈ treeAtLevel T n ↔ x ∈ T ∧ x.1 + 1 = n :=
  Iff.rfl

/-- Two nodes below a common node are comparable under `≼`. -/
private theorem bracket_comparable_of_common_upper {a b c : ProductTreeNode}
    (hac : productPreccurlyeq a c) (hbc : productPreccurlyeq b c) :
    productPreccurlyeq a b ∨ productPreccurlyeq b a := by
  obtain ⟨hac1, hac2⟩ := hac
  obtain ⟨hbc1, hbc2⟩ := hbc
  rcases le_total a.1 b.1 with h | h
  · refine Or.inl ⟨h, fun l hl hm => ?_⟩
    have hc : l < c.1 + 1 := by omega
    exact (hac2 l hl hc).trans (hbc2 l hm hc).symm
  · refine Or.inr ⟨h, fun l hl hm => ?_⟩
    have hc : l < c.1 + 1 := by omega
    exact (hbc2 l hl hc).trans (hac2 l hm hc).symm

/-- Every node of `T_η` has two incomparable extensions inside `T_η`. -/
private theorem bracket_split {T : Set ProductTreeNode} (hT : IsPerfectProductTree T)
    {η x : ProductTreeNode} (hη : η ∈ T) (hx : x ∈ subtreeAt T η) :
    ∃ ν ∈ subtreeAt T η, ∃ ν' ∈ subtreeAt T η, productPreccurlyeq x ν ∧ productPreccurlyeq x ν' ∧
      ¬ productPreccurlyeq ν ν' ∧ ¬ productPreccurlyeq ν' ν := by
  obtain ⟨hxT, hcmp⟩ := bracket_mem_subtreeAt.1 hx
  rcases hcmp with h | h
  · obtain ⟨ν, hν, ν', hν', h1, h2, h3, h4⟩ := hT.2 η hη
    exact ⟨ν, bracket_mem_subtreeAt.2 ⟨hν, Or.inr h1⟩, ν',
      bracket_mem_subtreeAt.2 ⟨hν', Or.inr h2⟩, productPreccurlyeq_trans h h1,
      productPreccurlyeq_trans h h2, h3, h4⟩
  · obtain ⟨ν, hν, ν', hν', h1, h2, h3, h4⟩ := hT.2 x hxT
    exact ⟨ν, bracket_mem_subtreeAt.2 ⟨hν, Or.inr (productPreccurlyeq_trans h h1)⟩, ν',
      bracket_mem_subtreeAt.2 ⟨hν', Or.inr (productPreccurlyeq_trans h h2)⟩, h1, h2, h3, h4⟩

/-- The subtree `T_η` of a perfect tree `T` through a node `η ∈ T` is a perfect tree. -/
private theorem bracket_subtreeAt_perfect {T : Set ProductTreeNode} (hT : IsPerfectProductTree T)
    {η : ProductTreeNode} (hη : η ∈ T) : IsPerfectProductTree (subtreeAt T η) := by
  refine ⟨fun y hy ν hν => ?_, fun x hx => bracket_split hT hη hx⟩
  obtain ⟨hyT, hcy⟩ := bracket_mem_subtreeAt.1 hy
  refine bracket_mem_subtreeAt.2 ⟨hT.1 y hyT ν hν, ?_⟩
  rcases hcy with h | h
  · exact Or.inl (productPreccurlyeq_trans hν h)
  · exact bracket_comparable_of_common_upper hν h

/-- For a node `x` of `T_η` strictly above the level of `η`, the node `η` lies below `x`, and the
sequences extending `x` in `T_η` are those extending `x` in `T`. -/
private theorem bracket_thetaSet_eq {T : Set ProductTreeNode} {η x : ProductTreeNode}
    (hηx : productPreccurlyeq η x) : thetaSet (subtreeAt T η) x = thetaSet T x := by
  ext t
  rw [mem_thetaSet_iff, mem_thetaSet_iff, bracket_mem_subtreeAt]
  constructor
  · exact fun h => h.1
  · intro h
    exact ⟨h, Or.inr (productPreccurlyeq_trans hηx (productPreccurlyeq_extendNode x t))⟩

/-- Above the level of `η`, the sets `fbt_k` of `T` are sets `fbt_k` of `T_η`. -/
private theorem bracket_fbt_subset {T : Set ProductTreeNode} {η : ProductTreeNode} (k : ℕ) {n : ℕ}
    (hn : η.1 + 2 ≤ n) (hk : n ∈ fbt k T) : n ∈ fbt k (subtreeAt T η) := by
  rw [mem_fbt_iff] at hk ⊢
  intro x hx
  obtain ⟨hxS, hxn⟩ := bracket_mem_treeAtLevel.1 hx
  obtain ⟨hxT, hcmp⟩ := bracket_mem_subtreeAt.1 hxS
  have hηx : productPreccurlyeq η x := by
    rcases hcmp with h | h
    · exact absurd h.1 (by omega)
    · exact h
  rw [bracket_thetaSet_eq hηx]
  exact hk x (bracket_mem_treeAtLevel.2 ⟨hxT, hxn⟩)

/-- Halbeisen 28.S.bracket_ge. For a P-family `V`, a condition `T` and a finite set `s` of naturals, each
member `S` of the bracket family `[T | s]` is a condition, and it is at least as strong as `T`. -/
theorem bracket_ge (V : Set (Set ℕ)) (hV : IsPFamily V) (T : ShelahTreeForcing V) (s : Finset ℕ)
    (S : Set ProductTreeNode) (hS : S ∈ bracketFamily T.1 s) :
    ∃ hSc : S ∈ shelahConditions V, T ≤ (⟨S, hSc⟩ : ShelahTreeForcing V) := by
  obtain ⟨η, hη, rfl⟩ := (mem_bracketFamily_iff T.1 s _).1 hS
  have hηT : η ∈ T.1 := (bracket_mem_treeAtLevel.1 hη).1
  have hTc : IsPerfectProductTree T.1 ∧ T.1.Nonempty ∧ ∀ k : ℕ, fbt k T.1 ∈ V := T.2
  obtain ⟨hperf, -, hfbt⟩ := hTc
  obtain ⟨F, hF, hVF⟩ := hV.1
  have key : ∀ A : Set ℕ, A ∈ V ↔ Aᶜ ∉ F := fun A => by
    simp only [hVF, positiveSets, Set.mem_ofPred_eq]
  have hSc : subtreeAt T.1 η ∈ shelahConditions V := by
    show IsPerfectProductTree (subtreeAt T.1 η) ∧ (subtreeAt T.1 η).Nonempty ∧
      ∀ k : ℕ, fbt k (subtreeAt T.1 η) ∈ V
    refine ⟨bracket_subtreeAt_perfect hperf hηT, ⟨η, bracket_mem_subtreeAt.2 ⟨hηT,
      Or.inl (productPreccurlyeq_refl η)⟩⟩, fun k => ?_⟩
    rw [key]
    intro hmem
    have hA : (fbt k T.1)ᶜ ∉ F := (key _).1 (hfbt k)
    have hcof : Set.Ici (η.1 + 2) ∈ F := by
      refine ((isFreeFilter_iff F).1 hF).2 _ ?_
      rw [Set.compl_Ici]
      exact Set.finite_Iio _
    refine hA (Filter.mem_of_superset (Filter.inter_mem hmem hcof) ?_)
    rintro x ⟨hxB, hxI⟩ hxA
    exact hxB (bracket_fbt_subset k (Set.mem_Ici.1 hxI) hxA)
  exact ⟨hSc, (ShelahTreeForcing.le_iff _ _).2 fun _ hν => (bracket_mem_subtreeAt.1 hν).1⟩

end Halbeisen

end S_bracket_ge

section I28_2

/-!
## Halbeisen 28.2: a stronger condition with blocks of levels for Shelah's product tree forcing

Let `f₀` be a strictly increasing function, `k` a sequence of levels with `k m + 2 ≤ k (m + 1)`, and `T` a
condition of Shelah's product tree forcing for a P-family `V`. The item says that some stronger condition `T'`
and a sequence of finite sets of naturals `s m` exist, such that the union of the `s m` lies in `V`; the sets
`s m` are increasing blocks lying above the values of `f₀` and inside the levels `fbt (k m)` of `T'`; and, at
each level `n` of a block, every meta-level set of `T'` is full up to `k m` and carries a fixed pattern of bits
between the levels `k m` and `k (m + 1)`. The Lean statement is one existential with a conjunction for the
claims, using the glossary notions `ShelahTreeForcing`, `metaLevel`, `fbt`, `binRestrict`, `fullBinaryTree` and
the order `≥` of the forcing.

Readings and restored conditions:

* The book takes `V` to be a P-family throughout the section. Its hypothesis `IsPFamily V` is restored
  explicitly, since the forcing `𝕋^⊗_V` is only meant for P-families.
* The book's `min(s m)` and `max(s m) < min(s (m + 1))` presuppose nonempty sets, so each `s m` is required to be
  nonempty as a conjunct of the claim. The bounds are stated elementwise (every element of `s m` is at least
  `f₀ m`, and every element of `s m` is below every element of `s (m + 1)`), which is the same statement for
  nonempty sets.
* The book asserts `t(k_m) = 1` outright for every `t` in a meta-level set at `n`, which presupposes that the
  coordinate `k_m` exists, that is `k_m < n`. That bound is stated as part of the claim; it also gives the bound
  `k_m ≤ n` under which the book writes `Θ|_{k_m}`.
* In the clause `t(j) = 0` for `k_m < j < k_{m+1}`, `j` ranges over the coordinates of `t` (`j < n`). The book's
  proof gives `k (m + 1) ≤ n`, so this covers every such `j` there; the statement does not assert that bound, which
  the book does not state.

Nothing in the item is deferred. The proof follows the book's argument in three stages. First, the Maiden's
strategy in the star game is shown not to be winning because `V` is a P-family, which gives blocks of Death's
moves with union in `V`; the Maiden's moves are chosen above the previous moves and above `k (m + 1)`, so the
blocks are ordered and lie in the levels of the original condition. Second, the blocks that are nonempty are
selected, which makes every block nonempty. Third, the condition `T'` is obtained from `T` by keeping exactly
the nodes whose new coordinate at each block level has the prescribed bit pattern. The argument also checks
what the book leaves implicit: that `T'` is perfect and nonempty, and that every `fbt` set of `T'` lies in
`V` (the pruning changes these sets at higher levels, and this is handled by the filter property of `V`).
-/

namespace Halbeisen

open Set

/-! ### Auxiliary facts about the glossary notions -/

/-- Restricting a full restriction to fewer coordinates gives the full restriction. -/
private theorem binRestrict_mono {k k' n : ℕ} (hkk : k ≤ k') {Θ : Set (Fin n → Fin 2)}
    (h : binRestrict k' Θ = fullBinaryTree k') : binRestrict k Θ = fullBinaryTree k := by
  ext f
  refine ⟨fun _ => Set.mem_univ _, fun _ => ?_⟩
  have hg : (fun i : Fin k' => if hi : (i : ℕ) < k then f ⟨i, hi⟩ else 0) ∈ binRestrict k' Θ := by
    rw [h]
    exact Set.mem_univ _
  obtain ⟨t, ht, hk', hgt⟩ := hg
  refine ⟨t, ht, le_trans hkk hk', ?_⟩
  funext i
  have h1 := congrFun hgt (Fin.castLE hkk i)
  simp at h1
  exact h1

/-- A full restriction gives the full restriction to the coordinates of the same kind. -/
private theorem binRestrict_univ_of {kk n : ℕ} {Θ : Set (Fin n → Fin 2)}
    (h : ∀ u : Fin kk → Fin 2, ∃ t ∈ Θ, ∃ h : kk ≤ n, u = fun i => t (Fin.castLE h i)) :
    binRestrict kk Θ = fullBinaryTree kk := by
  ext f
  exact ⟨fun _ => Set.mem_univ _, fun _ => h f⟩

/-- The fbt sets decrease as the level index grows. -/
private theorem fbt_anti (T : Set ProductTreeNode) {k k' : ℕ} (hkk : k ≤ k') :
    fbt k' T ⊆ fbt k T := by
  intro n hn
  rw [mem_fbt_iff] at hn ⊢
  intro x hx
  obtain ⟨hne, hfull⟩ := hn x hx
  exact ⟨hne, binRestrict_mono hkk hfull⟩

/-- The index `m` is at most `k m`, since the levels grow by at least two. -/
private theorem k_ge {k : ℕ → ℕ} (hk : ∀ m, k m + 2 ≤ k (m + 1)) (m : ℕ) : m ≤ k m := by
  induction m with
  | zero => exact Nat.zero_le _
  | succ m ih =>
    have := hk m
    omega

/-- The level sequence is monotone. -/
private theorem k_mono {k : ℕ → ℕ} (hk : ∀ m, k m + 2 ≤ k (m + 1)) {a b : ℕ} (h : a ≤ b) :
    k a ≤ k b :=
  monotone_nat_of_le_succ (fun n => by have := hk n; omega) h

/-! ### Positivity of the family `V` -/

/-- A cofinite set lies in a free filter. -/
private theorem mem_Ici_of_free {F : Filter ℕ} (hF : IsFreeFilter F) (N : ℕ) : Ici N ∈ F := by
  apply ((isFreeFilter_iff F).1 hF).2
  rw [Set.compl_Ici]
  exact Set.finite_Iio N

/-- Removing an initial segment keeps a positive set positive. -/
private theorem sdiff_Iio_mem_pos {V : Set (Set ℕ)} {F : Filter ℕ} (hF : IsFreeFilter F)
    (hVeq : V = positiveSets F) {A : Set ℕ} (hA : A ∈ V) (N : ℕ) : A \ Iio N ∈ V := by
  subst hVeq
  rw [mem_positiveSets_iff] at hA ⊢
  intro z hz
  obtain ⟨p, hpA, hpz⟩ := hA (z ∩ Ici N) (Filter.inter_mem hz (mem_Ici_of_free hF N))
  exact ⟨p, ⟨hpA, (not_lt.2 hpz.2 : ¬ p < N)⟩, hpz.1⟩

/-- A positive set is infinite. -/
private theorem infinite_of_mem_pos {V : Set (Set ℕ)} {F : Filter ℕ} (hF : IsFreeFilter F)
    (hVeq : V = positiveSets F) {A : Set ℕ} (hA : A ∈ V) : A.Infinite := by
  subst hVeq
  rw [mem_positiveSets_iff] at hA
  apply Set.infinite_of_forall_exists_gt
  intro N
  obtain ⟨p, hpA, hpN⟩ := hA (Ici (N + 1)) (mem_Ici_of_free hF (N + 1))
  exact ⟨p, hpA, Nat.lt_of_lt_of_le (Nat.lt_succ_self N) hpN⟩

/-! ### The star game: blocks from the P-family property -/

/-- The bound of a history: the sum of the bounds of the Death moves in it. -/
private def histBnd (h : List (Set ℕ × Finset ℕ)) : ℕ :=
  (h.map fun p => p.2.sup id + 1).sum

private theorem length_runHistory {α β : Type} (r : Run α β) (n : ℕ) :
    (runHistory r n).length = n := by
  simp [runHistory]

private theorem histBnd_succ (r : Run (Set ℕ) (Finset ℕ)) (n : ℕ) :
    histBnd (runHistory r (n + 1)) = histBnd (runHistory r n) + ((r n).2.sup id + 1) := by
  simp [histBnd, runHistory, List.range_succ, List.map_append, List.sum_append]

private theorem lt_histBnd (r : Run (Set ℕ) (Finset ℕ)) {j n : ℕ} (h : j < n) :
    (r j).2.sup id < histBnd (runHistory r n) := by
  induction n with
  | zero => exact absurd h (Nat.not_lt_zero _)
  | succ n ih =>
    rw [histBnd_succ]
    by_cases hjn : j < n
    · have := ih hjn
      omega
    · have hj : j = n := by omega
      subst hj
      omega

private theorem histBnd_mono (r : Run (Set ℕ) (Finset ℕ)) {n n' : ℕ} (h : n ≤ n') :
    histBnd (runHistory r n) ≤ histBnd (runHistory r n') := by
  induction n', h using Nat.le_induction with
  | base => exact le_rfl
  | succ m _ ih =>
    rw [histBnd_succ]
    omega

/-- The Maiden's strategy: in round `m` she plays `X m` with the initial segment below `lo m` and below all the
Death moves so far removed. -/
private def maidenMove_I28_2 (X : ℕ → Set ℕ) (lo : ℕ → ℕ) : MaidenStrategy (Set ℕ) (Finset ℕ) :=
  fun h => X h.length \ Iio (lo h.length + histBnd h)

private theorem maidenMove_mem {V : Set (Set ℕ)} {F : Filter ℕ} (hF : IsFreeFilter F)
    (hVeq : V = positiveSets F) (X : ℕ → Set ℕ) (hXV : ∀ i, X i ∈ V) (lo : ℕ → ℕ)
    (h : List (Set ℕ × Finset ℕ)) : maidenMove_I28_2 X lo h ∈ V :=
  sdiff_Iio_mem_pos hF hVeq (hXV _) _

/-- The star game, played by the Maiden against the P-family `V`: a play of the Maiden's strategy in which the
Death moves obey their rules gives blocks, indexed by rounds, with the stated bounds and with union in `V`. -/
private theorem game {V : Set (Set ℕ)} (hV : IsPFamily V) (X : ℕ → Set ℕ) (hXV : ∀ i, X i ∈ V)
    (hX : ∀ i, X (i + 1) ⊆ X i) (lo : ℕ → ℕ) (hlo : Monotone lo) :
    ∃ B : ℕ → Finset ℕ, (∀ i, (B i : Set ℕ) ⊆ X i) ∧ (∀ i, ∀ x ∈ B i, lo i ≤ x) ∧
      (∀ i j, i < j → ∀ x ∈ B i, ∀ y ∈ B j, x < y) ∧ (⋃ i, (B i : Set ℕ)) ∈ V := by
  unfold IsPFamily at hV
  obtain ⟨hfree, hno⟩ := hV
  unfold IsFreeFamily at hfree
  obtain ⟨F, hF, hVeq⟩ := hfree
  have hinto : IsStrategyInto V (maidenMove_I28_2 X lo) := by
    unfold IsStrategyInto
    intro h _
    exact maidenMove_mem hF hVeq X hXV lo h
  have hnw : ¬ IsWinningStrategy maidenStarDeathLegal (maidenStarLegal V) (maidenStarDeathWins V)
      (maidenMove_I28_2 X lo) :=
    fun hw => hno ⟨maidenMove_I28_2 X lo, hinto, hw⟩
  unfold IsWinningStrategy at hnw
  push Not at hnw
  obtain ⟨r, hfol, hdl, hnot⟩ := hnw
  have hmove : ∀ i, (r i).1 = X i \ Iio (lo i + histBnd (runHistory r i)) := by
    intro i
    rw [hfol i]
    simp only [maidenMove_I28_2, length_runHistory]
  have hmem : ∀ i, (r i).1 ∈ V := fun i => by
    rw [hfol i]
    exact maidenMove_mem hF hVeq X hXV lo _
  have hsubr : ∀ i, ((r i).2 : Set ℕ) ⊆ (r i).1 := fun i => hdl i
  have hlt : ∀ j i, j < i → ∀ x ∈ (r j).2, x < lo i + histBnd (runHistory r i) := by
    intro j i hji x hx
    have h1 : x ≤ (r j).2.sup id := Finset.le_sup (f := id) hx
    have h2 := lt_histBnd r hji
    omega
  have hNmono : ∀ a b, a ≤ b →
      lo a + histBnd (runHistory r a) ≤ lo b + histBnd (runHistory r b) := by
    intro a b hab
    have h1 := hlo hab
    have h2 := histBnd_mono r hab
    omega
  have hLegal : maidenStarLegal V r := by
    intro i
    refine ⟨hmem i, hsubr i, ?_⟩
    intro y hy
    rw [hmove (i + 1)] at hy
    rw [hmove i]
    obtain ⟨hyX, hyN⟩ := hy
    refine ⟨⟨hX i hyX, fun h => hyN (lt_of_lt_of_le h (hNmono i (i + 1) (by omega)))⟩, ?_⟩
    intro hmem'
    simp only [Set.mem_iUnion] at hmem'
    obtain ⟨j, hj, hyj⟩ := hmem'
    exact hyN (hlt j (i + 1) (by omega) y (Finset.mem_coe.1 hyj))
  have hDW : maidenStarDeathWins V r := hnot hLegal
  refine ⟨fun i => (r i).2, fun i x hx => ?_, fun i x hx => ?_, fun i j hij x hx y hy => ?_, hDW⟩
  · have h1 := hsubr i (Finset.mem_coe.2 hx)
    rw [hmove i] at h1
    exact h1.1
  · have h1 := hsubr i (Finset.mem_coe.2 hx)
    rw [hmove i] at h1
    have h2 : ¬ x < lo i + histBnd (runHistory r i) := h1.2
    omega
  · have h1 := hlt i (i + 1) (Nat.lt_succ_self i) x (Finset.mem_coe.2 hx)
    have h2 := hNmono (i + 1) j hij
    have h3 := hsubr j (Finset.mem_coe.2 hy)
    rw [hmove j] at h3
    have h4 : ¬ y < lo j + histBnd (runHistory r j) := h3.2
    omega

/-- Selecting the nonempty blocks of the game gives blocks that are all nonempty, still ordered, and with the same
union. -/
private theorem pick_blocks {V : Set (Set ℕ)} {F : Filter ℕ} (hF : IsFreeFilter F)
    (hVeq : V = positiveSets F) (X : ℕ → Set ℕ) (hX : ∀ i, X (i + 1) ⊆ X i) (lo : ℕ → ℕ)
    (hlo : Monotone lo) (B : ℕ → Finset ℕ) (hBX : ∀ i, (B i : Set ℕ) ⊆ X i)
    (hBlo : ∀ i, ∀ x ∈ B i, lo i ≤ x)
    (hBord : ∀ i j, i < j → ∀ x ∈ B i, ∀ y ∈ B j, x < y) (hBU : (⋃ i, (B i : Set ℕ)) ∈ V) :
    ∃ s : ℕ → Finset ℕ, (∀ j, (s j).Nonempty) ∧ (∀ j, ∀ x ∈ s j, lo j ≤ x) ∧
      (∀ i j, i < j → ∀ x ∈ s i, ∀ y ∈ s j, x < y) ∧ (∀ j, (s j : Set ℕ) ⊆ X j) ∧
      (⋃ j, (s j : Set ℕ)) ∈ V := by
  classical
  have hinf : (Set.ofPred fun i => (B i).Nonempty).Infinite := by
    intro hfin
    obtain ⟨M, hM⟩ := hfin.bddAbove
    refine infinite_of_mem_pos hF hVeq hBU (Set.Finite.subset (Finset.finite_toSet
      ((Finset.range (M + 1)).biUnion B)) ?_)
    intro x hx
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hx
    have hiM : i ≤ M := hM (show i ∈ Set.ofPred fun i => (B i).Nonempty from ⟨x, Finset.mem_coe.1 hi⟩)
    exact Finset.mem_coe.2 (Finset.mem_biUnion.2 ⟨i, Finset.mem_range.2 (by omega), Finset.mem_coe.1 hi⟩)
  have ha : StrictMono (Nat.nth fun i => (B i).Nonempty) := Nat.nth_strictMono hinf
  have hane : ∀ j, (B (Nat.nth (fun i => (B i).Nonempty) j)).Nonempty :=
    fun j => Nat.nth_mem_of_infinite hinf j
  have hid : ∀ j, j ≤ Nat.nth (fun i => (B i).Nonempty) j := fun j => ha.id_le j
  have hanti : Antitone X := antitone_nat_of_succ_le (fun n => hX n)
  refine ⟨fun j => B (Nat.nth (fun i => (B i).Nonempty) j), hane, ?_, ?_, ?_, ?_⟩
  · intro j x hx
    exact le_trans (hlo (hid j)) (hBlo _ x hx)
  · intro i j hij x hx y hy
    exact hBord _ _ (ha hij) x hx y hy
  · intro j x hx
    exact hanti (hid j) (hBX _ hx)
  · have heq : (⋃ j, ((B (Nat.nth (fun i => (B i).Nonempty) j)) : Set ℕ)) = ⋃ i, (B i : Set ℕ) := by
      apply Set.Subset.antisymm
      · exact Set.iUnion_subset fun j => Set.subset_iUnion (fun i => (B i : Set ℕ)) _
      · refine Set.iUnion_subset fun i => ?_
        intro x hx
        have hi : (B i).Nonempty := ⟨x, Finset.mem_coe.1 hx⟩
        have hc : Nat.nth (fun i => (B i).Nonempty) (Nat.count (fun i => (B i).Nonempty) i) = i :=
          Nat.nth_count hi
        exact Set.mem_iUnion.2 ⟨Nat.count (fun i => (B i).Nonempty) i, by
          rw [hc]
          exact hx⟩
    rw [heq]
    exact hBU

/-! ### The pruned tree -/

/-- The bit pattern at a level: the coordinate `a` is `1` and the coordinates strictly between `a` and `b` are
`0`, whenever the coordinate `a` exists. -/
private def OkBits (a b : ℕ) {n : ℕ} (t : Fin n → Fin 2) : Prop :=
  ∀ h : a < n, t ⟨a, h⟩ = 1 ∧ ∀ j (hj : j < n), a < j → j < b → t ⟨j, hj⟩ = 0

/-- A node is good when, at each level `n` of a block `j`, its new coordinate has the bit pattern of block `j`. -/
private def GoodNode (s : ℕ → Finset ℕ) (k : ℕ → ℕ) (ν : ProductTreeNode) : Prop :=
  ∀ j n (hn : n < ν.1 + 1), n ∈ s j → OkBits (k j) (k (j + 1)) (ν.2 ⟨n, hn⟩)

/-- The pruned tree: the nodes of `T` that are good. -/
private def pruned_I28_2 (T : Set ProductTreeNode) (s : ℕ → Finset ℕ) (k : ℕ → ℕ) : Set ProductTreeNode :=
  {ν | ν ∈ T ∧ GoodNode s k ν}

private theorem mem_pruned {T : Set ProductTreeNode} {s : ℕ → Finset ℕ} {k : ℕ → ℕ}
    {ν : ProductTreeNode} : ν ∈ pruned_I28_2 T s k ↔ ν ∈ T ∧ GoodNode s k ν :=
  Iff.rfl

private theorem extendNode_apply_lt (y : ProductTreeNode) (t : Fin (y.1 + 1) → Fin 2) {l : ℕ}
    (hl : l < y.1 + 1) (hl' : l < y.1 + 1 + 1) :
    (extendNode y t).2 ⟨l, hl'⟩ = y.2 ⟨l, hl⟩ := by
  change Fin.snoc (α := fun l : Fin (y.1 + 1 + 1) => Fin (l : ℕ) → Fin 2) y.2 t
    (Fin.castSucc ⟨l, hl⟩) = y.2 ⟨l, hl⟩
  rw [Fin.snoc_castSucc]

private theorem extendNode_apply_last (y : ProductTreeNode) (t : Fin (y.1 + 1) → Fin 2)
    (hl : y.1 + 1 < y.1 + 1 + 1) : (extendNode y t).2 ⟨y.1 + 1, hl⟩ = t := by
  change Fin.snoc (α := fun l : Fin (y.1 + 1 + 1) => Fin (l : ℕ) → Fin 2) y.2 t
    (Fin.last (y.1 + 1)) = t
  rw [Fin.snoc_last]

/-- The goodness of an extension of a good node is the bit pattern of the new coordinate. -/
private theorem good_extendNode_iff {s : ℕ → Finset ℕ} {k : ℕ → ℕ} {x : ProductTreeNode}
    (hx : GoodNode s k x) (t : Fin (x.1 + 1) → Fin 2) :
    GoodNode s k (extendNode x t) ↔ ∀ j, x.1 + 1 ∈ s j → OkBits (k j) (k (j + 1)) t := by
  constructor
  · intro h j hj
    have hv := h j (x.1 + 1) (Nat.lt_succ_self _) hj
    rw [extendNode_apply_last x t (Nat.lt_succ_self _)] at hv
    exact hv
  · intro h j n hn hnj
    rcases Nat.lt_or_ge n (x.1 + 1) with hlt | hge
    · rw [extendNode_apply_lt x t hlt hn]
      exact hx j n hlt hnj
    · have hn' : n = x.1 + 1 := by
        have : n < x.1 + 1 + 1 := hn
        omega
      subst hn'
      rw [extendNode_apply_last x t hn]
      exact h j hnj

private theorem tree_child {T : Set ProductTreeNode} (hTp : IsPerfectProductTree T)
    {y : ProductTreeNode} (hy : y ∈ T) : ∃ t : Fin (y.1 + 1) → Fin 2, extendNode y t ∈ T := by
  obtain ⟨ν, hν, ν', hν', hyν, hyν', hn1, _⟩ := hTp.2 y hy
  have hlev : y.1 < ν.1 := by
    by_contra hc
    apply hn1
    have := hyν'.1
    refine ⟨by omega, fun l hl hm => ?_⟩
    have hl' : l < y.1 + 1 := by have := hyν.1; omega
    exact (hyν.2 l hl' hl).symm.trans (hyν'.2 l hl' hm)
  refine ⟨ν.2 ⟨y.1 + 1, Nat.succ_lt_succ hlev⟩, ?_⟩
  refine hTp.1 ν hν _ ⟨by show y.1 + 1 ≤ ν.1; omega, fun l hl hm => ?_⟩
  by_cases hl' : l < y.1 + 1
  · rw [extendNode_apply_lt y _ hl' hl]
    exact hyν.2 l hl' hm
  · have hlE : l = y.1 + 1 := by
      have : l < y.1 + 1 + 1 := hl
      omega
    subst hlE
    exact extendNode_apply_last y _ hl

private theorem block_child {T : Set ProductTreeNode}
    {s : ℕ → Finset ℕ} {k : ℕ → ℕ} (hk : ∀ m, k m + 2 ≤ k (m + 1))
    (hsf : ∀ j, ∀ x ∈ s j, x ∈ fbt (k (j + 1)) T) (hlt : ∀ j, ∀ x ∈ s j, k (j + 1) < x)
    (hord : ∀ i j, i < j → ∀ x ∈ s i, ∀ y ∈ s j, x < y)
    {j : ℕ} {y : ProductTreeNode} (hy : y ∈ pruned_I28_2 T s k) (hyj : y.1 + 1 ∈ s j)
    (u : Fin (k j) → Fin 2) :
    ∃ t : Fin (y.1 + 1) → Fin 2, extendNode y t ∈ pruned_I28_2 T s k ∧
      ∃ h : k j ≤ y.1 + 1, u = fun i => t (Fin.castLE h i) := by
  obtain ⟨hyT, hyG⟩ := mem_pruned.1 hy
  have hkj1 : k j < k (j + 1) := by have := hk j; omega
  have hkjy : k (j + 1) < y.1 + 1 := hlt j _ hyj
  have hfull : (fun i : Fin (k (j + 1)) => if hi : (i : ℕ) < k j then u ⟨i, hi⟩
      else if (i : ℕ) = k j then (1 : Fin 2) else 0) ∈ binRestrict (k (j + 1)) (thetaSet T y) := by
    have hk1 := hsf j _ hyj
    rw [mem_fbt_iff] at hk1
    obtain ⟨-, hK2⟩ := hk1 y ⟨hyT, rfl⟩
    rw [hK2]
    exact Set.mem_univ _
  obtain ⟨t, ht, h', hvt⟩ := hfull
  have hv : ∀ i : Fin (k (j + 1)), (if hi : (i : ℕ) < k j then u ⟨i, hi⟩
      else if (i : ℕ) = k j then (1 : Fin 2) else 0) = t (Fin.castLE h' i) :=
    fun i => congrFun hvt i
  have hb1 : ∀ h : k j < y.1 + 1, t ⟨k j, h⟩ = 1 := by
    intro h
    have h1 := hv ⟨k j, hkj1⟩
    simpa using h1.symm
  have hb2 : ∀ j' (hj' : j' < y.1 + 1), k j < j' → j' < k (j + 1) → t ⟨j', hj'⟩ = 0 := by
    intro j' hj' h1 h2
    have h3 := hv ⟨j', h2⟩
    have h4 : ¬ j' < k j := by omega
    have h5 : j' ≠ k j := by omega
    simpa [h4, h5] using h3.symm
  have hOk : OkBits (k j) (k (j + 1)) t := fun h => ⟨hb1 h, fun j' hj' h1 h2 => hb2 j' hj' h1 h2⟩
  have hext : extendNode y t ∈ pruned_I28_2 T s k := by
    refine mem_pruned.2 ⟨ht, ?_⟩
    refine (good_extendNode_iff hyG t).2 ?_
    intro j' hj'
    rcases lt_trichotomy j' j with h1 | h1 | h1
    · exact absurd (hord j' j h1 _ hj' _ hyj) (lt_irrefl _)
    · subst h1
      exact hOk
    · exact absurd (hord j j' h1 _ hyj _ hj') (lt_irrefl _)
  refine ⟨t, hext, by omega, ?_⟩
  funext i
  have h3 := hv ⟨i, lt_of_lt_of_le i.isLt (Nat.le_of_lt hkj1)⟩
  have hi : (i : ℕ) < k j := i.isLt
  have h4 : u i = t (Fin.castLE h' ⟨i, lt_of_lt_of_le i.isLt (Nat.le_of_lt hkj1)⟩) := by
    simpa [hi] using h3
  exact h4

private theorem pruned_child_I28_2 {T : Set ProductTreeNode} (hTp : IsPerfectProductTree T)
    {s : ℕ → Finset ℕ} {k : ℕ → ℕ} (hk : ∀ m, k m + 2 ≤ k (m + 1))
    (hsf : ∀ j, ∀ x ∈ s j, x ∈ fbt (k (j + 1)) T) (hlt : ∀ j, ∀ x ∈ s j, k (j + 1) < x)
    (hord : ∀ i j, i < j → ∀ x ∈ s i, ∀ y ∈ s j, x < y)
    {y : ProductTreeNode} (hy : y ∈ pruned_I28_2 T s k) :
    ∃ t : Fin (y.1 + 1) → Fin 2, extendNode y t ∈ pruned_I28_2 T s k := by
  by_cases hc : ∃ j, y.1 + 1 ∈ s j
  · obtain ⟨j, hj⟩ := hc
    obtain ⟨t, ht, -⟩ := block_child hk hsf hlt hord hy hj (fun _ => 0)
    exact ⟨t, ht⟩
  · obtain ⟨t, ht⟩ := tree_child hTp (mem_pruned.1 hy).1
    refine ⟨t, mem_pruned.2 ⟨ht, ?_⟩⟩
    exact (good_extendNode_iff (mem_pruned.1 hy).2 t).2 (fun j hj => absurd ⟨j, hj⟩ hc)

private theorem pruned_desc {T : Set ProductTreeNode} (hTp : IsPerfectProductTree T)
    {s : ℕ → Finset ℕ} {k : ℕ → ℕ} (hk : ∀ m, k m + 2 ≤ k (m + 1))
    (hsf : ∀ j, ∀ x ∈ s j, x ∈ fbt (k (j + 1)) T) (hlt : ∀ j, ∀ x ∈ s j, k (j + 1) < x)
    (hord : ∀ i j, i < j → ∀ x ∈ s i, ∀ y ∈ s j, x < y)
    {η : ProductTreeNode} (hη : η ∈ pruned_I28_2 T s k) :
    ∀ M, η.1 ≤ M → ∃ y ∈ pruned_I28_2 T s k, productPreccurlyeq η y ∧ y.1 = M := by
  intro M hM
  induction M, hM using Nat.le_induction with
  | base => exact ⟨η, hη, productPreccurlyeq_refl η, rfl⟩
  | succ m hm ih =>
    obtain ⟨y, hy, hηy, hyM⟩ := ih
    obtain ⟨t, ht⟩ := pruned_child_I28_2 hTp hk hsf hlt hord hy
    refine ⟨extendNode y t, ht, productPreccurlyeq_trans hηy (productPreccurlyeq_extendNode y t), ?_⟩
    show y.1 + 1 = m + 1
    omega

/-- The pruned tree is a perfect tree, when the blocks are nonempty and each block index is positive where the
branching is used. -/
private theorem pruned_perfect {T : Set ProductTreeNode} (hTp : IsPerfectProductTree T)
    {s : ℕ → Finset ℕ} {k : ℕ → ℕ} (hk : ∀ m, k m + 2 ≤ k (m + 1))
    (hne : ∀ j, (s j).Nonempty)
    (hsf : ∀ j, ∀ x ∈ s j, x ∈ fbt (k (j + 1)) T) (hlt : ∀ j, ∀ x ∈ s j, k (j + 1) < x)
    (hord : ∀ i j, i < j → ∀ x ∈ s i, ∀ y ∈ s j, x < y) :
    IsPerfectProductTree (pruned_I28_2 T s k) := by
  refine ⟨?_, ?_⟩
  · intro η hη ν hν
    obtain ⟨hηT, hηG⟩ := mem_pruned.1 hη
    refine mem_pruned.2 ⟨hTp.1 η hηT ν hν, ?_⟩
    intro j n hn hnj
    have hn' : n < η.1 + 1 := by
      have := hν.1
      omega
    rw [hν.2 n hn hn']
    exact hηG j n hn' hnj
  · intro η hη
    obtain ⟨hηT, -⟩ := mem_pruned.1 hη
    obtain ⟨x, hx⟩ := hne (η.1 + 1)
    have hxlt := hlt (η.1 + 1) x hx
    have hkge := k_ge hk (η.1 + 1 + 1)
    obtain ⟨y, hy, hηy, hyx⟩ := pruned_desc hTp hk hsf hlt hord hη (x - 1) (by omega)
    have hyS : y.1 + 1 ∈ s (η.1 + 1) := by
      have : y.1 + 1 = x := by omega
      rw [this]
      exact hx
    have hj1 : 1 ≤ k (η.1 + 1) := by
      have := k_ge hk (η.1 + 1)
      omega
    obtain ⟨t1, ht1, h1, hu1⟩ := block_child hk hsf hlt hord hy hyS (fun _ => 0)
    obtain ⟨t2, ht2, h2, hu2⟩ := block_child hk hsf hlt hord hy hyS
      (fun i => if (i : ℕ) = 0 then (1 : Fin 2) else 0)
    have hne12 : t1 ≠ t2 := by
      intro heq
      have e1 : (0 : Fin 2) = t1 (Fin.castLE h1 ⟨0, hj1⟩) := congrFun hu1 ⟨0, hj1⟩
      have e2 : (1 : Fin 2) = t1 (Fin.castLE h2 ⟨0, hj1⟩) := by
        have := congrFun hu2 ⟨0, hj1⟩
        rw [← heq] at this
        exact this
      exact absurd (e1.trans e2.symm) (by decide)
    refine ⟨extendNode y t1, ht1, extendNode y t2, ht2, ?_, ?_, ?_, ?_⟩
    · exact productPreccurlyeq_trans hηy (productPreccurlyeq_extendNode y t1)
    · exact productPreccurlyeq_trans hηy (productPreccurlyeq_extendNode y t2)
    · exact not_productPreccurlyeq_extendNode hne12
    · exact not_productPreccurlyeq_extendNode hne12.symm

private theorem pruned_nonempty {T : Set ProductTreeNode} (hTp : IsPerfectProductTree T)
    (hTne : T.Nonempty) {s : ℕ → Finset ℕ} {k : ℕ → ℕ}
    (hlt : ∀ j, ∀ x ∈ s j, k (j + 1) < x) : (pruned_I28_2 T s k).Nonempty := by
  obtain ⟨η, hη⟩ := hTne
  let r0 : ProductTreeNode := ⟨0, fun l => η.2 ⟨l.1, by have := l.isLt; omega⟩⟩
  have hr0T : r0 ∈ T := hTp.1 η hη r0 ⟨Nat.zero_le _, fun l hl hm => rfl⟩
  refine ⟨r0, mem_pruned.2 ⟨hr0T, ?_⟩⟩
  intro j n hn hnj
  have hn0 : n = 0 := by
    have : n < 0 + 1 := hn
    omega
  have := hlt j n hnj
  omega

/-- A block of `s` lies in `fbt` of the pruned tree at every level up to the block's own level. -/
private theorem fbt_of_block {T : Set ProductTreeNode}
    {s : ℕ → Finset ℕ} {k : ℕ → ℕ} (hk : ∀ m, k m + 2 ≤ k (m + 1))
    (hsf : ∀ j, ∀ x ∈ s j, x ∈ fbt (k (j + 1)) T) (hlt : ∀ j, ∀ x ∈ s j, k (j + 1) < x)
    (hord : ∀ i j, i < j → ∀ x ∈ s i, ∀ y ∈ s j, x < y)
    {kk j p : ℕ} (hkj : kk ≤ k j) (hp : p ∈ s j) : p ∈ fbt kk (pruned_I28_2 T s k) := by
  rw [mem_fbt_iff]
  intro x hx
  obtain ⟨hxP, hxp⟩ := hx
  subst hxp
  have hbl : ∀ u : Fin (k j) → Fin 2, ∃ t ∈ thetaSet (pruned_I28_2 T s k) x,
      ∃ h : k j ≤ x.1 + 1, u = fun i => t (Fin.castLE h i) := by
    intro u
    obtain ⟨t, ht, h', hu⟩ := block_child hk hsf hlt hord hxP hp u
    exact ⟨t, ht, h', hu⟩
  have hbin := binRestrict_univ_of hbl
  obtain ⟨t0, ht0, -⟩ := hbl (fun _ => 0)
  exact ⟨⟨t0, ht0⟩, binRestrict_mono hkj hbin⟩

private theorem pruned_fbt {T : Set ProductTreeNode}
    {s : ℕ → Finset ℕ} {k : ℕ → ℕ} (hk : ∀ m, k m + 2 ≤ k (m + 1))
    (hsf : ∀ j, ∀ x ∈ s j, x ∈ fbt (k (j + 1)) T) (hlt : ∀ j, ∀ x ∈ s j, k (j + 1) < x)
    (hord : ∀ i j, i < j → ∀ x ∈ s i, ∀ y ∈ s j, x < y)
    {V : Set (Set ℕ)} {F : Filter ℕ} (hF : IsFreeFilter F) (hVeq : V = positiveSets F)
    (hfbt : ∀ kk, fbt kk T ∈ V) (kk : ℕ) :
    fbt kk (pruned_I28_2 T s k) ∈ V := by
  subst hVeq
  rw [mem_positiveSets_iff]
  intro z hz
  set N := 1 + (Finset.range kk).sup (fun j => (s j).sup id) with hN
  obtain ⟨p, hp1, hp2⟩ := (mem_positiveSets_iff F (fbt kk T)).1 (hfbt kk) (z ∩ Ici N)
    (Filter.inter_mem hz (mem_Ici_of_free hF N))
  by_cases hS : ∃ j, p ∈ s j
  · obtain ⟨j, hj⟩ := hS
    have hkk : kk ≤ j := by
      by_contra hc
      have h1 : p ≤ (s j).sup id := Finset.le_sup (f := id) hj
      have h2 : (s j).sup id ≤ (Finset.range kk).sup (fun j => (s j).sup id) :=
        Finset.le_sup (f := fun j => (s j).sup id) (Finset.mem_range.2 (by omega))
      have h3 : N ≤ p := hp2.2
      omega
    exact ⟨p, fbt_of_block hk hsf hlt hord (le_trans hkk (k_ge hk j)) hj, hp2.1⟩
  · simp only [not_exists] at hS
    have hpf : p ∈ fbt kk (pruned_I28_2 T s k) := by
      rw [mem_fbt_iff]
      intro x hx
      obtain ⟨hxP, hxp⟩ := hx
      have hxT : x ∈ T := (mem_pruned.1 hxP).1
      have hxG : GoodNode s k x := (mem_pruned.1 hxP).2
      have hΘ : thetaSet (pruned_I28_2 T s k) x = thetaSet T x := by
        ext t
        show extendNode x t ∈ pruned_I28_2 T s k ↔ extendNode x t ∈ T
        rw [mem_pruned]
        constructor
        · exact fun h => h.1
        · intro h
          refine ⟨h, (good_extendNode_iff hxG t).2 ?_⟩
          intro j hj
          exact absurd (hxp ▸ hj) (hS j)
      rw [hΘ]
      exact (mem_fbt_iff kk T p).1 hp1 x ⟨hxT, hxp⟩
    exact ⟨p, hpf, hp2.1⟩

/-! ### The main theorem -/

/-- Halbeisen 28.2. Given a strictly increasing `f₀`, levels `k` with gaps of at least two, and a condition `T`
of Shelah's product tree forcing for a P-family `V`, there are a condition `T' ≥ T` and finite sets `s m` of
naturals whose union lies in `V`, with the blocks increasing above `f₀`, the blocks lying in `fbt (k m)` of `T'`,
and the meta-level sets of `T'` at each element of a block being full up to `k m` with the stated bit pattern. -/
theorem exists_shelah_condition_and_levels (V : Set (Set ℕ)) (hV : IsPFamily V)
    (f₀ : ℕ → ℕ) (hf₀ : StrictMono f₀) (k : ℕ → ℕ) (hk : ∀ m, k m + 2 ≤ k (m + 1))
    (T : ShelahTreeForcing V) :
    ∃ (T' : ShelahTreeForcing V) (s : ℕ → Finset ℕ),
      T' ≥ T ∧
      (⋃ m, (s m : Set ℕ)) ∈ V ∧
      (∀ m, (s m).Nonempty ∧ (∀ x ∈ s m, f₀ m ≤ x) ∧ (∀ a ∈ s m, ∀ b ∈ s (m + 1), a < b) ∧
        ∀ n ∈ s m, n ∈ fbt (k m) T'.1) ∧
      (∀ m, ∀ n ∈ s m, ∀ p ∈ metaLevel T'.1 n,
        ∃ h : k m < p.1, binRestrict (k m) p.2 = fullBinaryTree (k m) ∧
        ∀ t ∈ p.2, t ⟨k m, h⟩ = 1 ∧
          ∀ j (hj : j < p.1), k m < j → j < k (m + 1) → t ⟨j, hj⟩ = 0) := by
  have hT0 : IsPerfectProductTree T.1 ∧ T.1.Nonempty ∧ ∀ kk, fbt kk T.1 ∈ V := T.2
  obtain ⟨hTp, hTne, hTfbt⟩ := hT0
  have hfree : IsFreeFamily V := hV.1
  obtain ⟨F, hF, hVeq⟩ := hfree
  have hlo : Monotone (fun i => f₀ i + k (i + 1) + 1) := by
    intro a b hab
    have h1 := hf₀.monotone hab
    have h2 := k_mono hk (show a + 1 ≤ b + 1 by omega)
    show f₀ a + k (a + 1) + 1 ≤ f₀ b + k (b + 1) + 1
    omega
  have hX : ∀ i, fbt (k (i + 1 + 1)) T.1 ⊆ fbt (k (i + 1)) T.1 :=
    fun i => fbt_anti T.1 (by have := hk (i + 1); omega)
  obtain ⟨B, hBX, hBlo, hBord, hBU⟩ :=
    game hV (fun i => fbt (k (i + 1)) T.1) (fun i => hTfbt _) hX (fun i => f₀ i + k (i + 1) + 1) hlo
  obtain ⟨s, hsne, hslo, hsord, hsX, hsU⟩ := pick_blocks hF hVeq (fun i => fbt (k (i + 1)) T.1) hX
    (fun i => f₀ i + k (i + 1) + 1) hlo B hBX hBlo hBord hBU
  have hsf : ∀ j, ∀ x ∈ s j, x ∈ fbt (k (j + 1)) T.1 := fun j x hx => hsX j hx
  have hslt : ∀ j, ∀ x ∈ s j, k (j + 1) < x := by
    intro j x hx
    have h : f₀ j + k (j + 1) + 1 ≤ x := hslo j x hx
    omega
  have hsord' : ∀ i j, i < j → ∀ x ∈ s i, ∀ y ∈ s j, x < y := hsord
  have hperf := pruned_perfect hTp hk hsne hsf hslt hsord'
  have hne' := pruned_nonempty hTp hTne hslt
  have hVfbt : ∀ kk, fbt kk (pruned_I28_2 T.1 s k) ∈ V := fun kk =>
    pruned_fbt hk hsf hslt hsord' hF hVeq hTfbt kk
  let T' : ShelahTreeForcing V := ⟨pruned_I28_2 T.1 s k, ⟨hperf, hne', hVfbt⟩⟩
  refine ⟨T', s, ?_, hsU, ?_, ?_⟩
  · exact (ShelahTreeForcing.le_iff T T').2 (fun x hx => (mem_pruned.1 hx).1)
  · intro m
    refine ⟨hsne m, fun x hx => ?_, fun a ha b hb => hsord' m (m + 1) (Nat.lt_succ_self m) a ha b hb,
      fun n hn => fbt_of_block hk hsf hslt hsord' (le_refl _) hn⟩
    have h : f₀ m + k (m + 1) + 1 ≤ x := hslo m x hx
    omega
  · intro m n hn p hp
    obtain ⟨x, ⟨hxP, hxn⟩, rfl⟩ := hp
    subst hxn
    have hlt' : k m < x.1 + 1 := by
      have := hslt m _ hn
      have := hk m
      omega
    refine ⟨hlt', binRestrict_univ_of (fun u => ?_), fun t ht => ?_⟩
    · obtain ⟨t', ht', h', hu⟩ := block_child hk hsf hslt hsord' hxP hn u
      exact ⟨t', ht', h', hu⟩
    · have hg : GoodNode s k (extendNode x t) := (mem_pruned.1 (show extendNode x t ∈ pruned_I28_2 T.1 s k from ht)).2
      exact (good_extendNode_iff (mem_pruned.1 hxP).2 t).1 hg m hn hlt'

end Halbeisen

end I28_2

section RR206

/-!
## Halbeisen, Related Result 206: a unique P-point is a Ramsey ultrafilter

This file states the one claim of Related Result 206 that is made in ZFC, as a proposition with no proof
obligation. Its P-points and Ramsey ultrafilters are the glossary predicates `IsPPointUltrafilter` and
`IsRamseyUltrafilter` on `Ultrafilter ℕ`. The book's phrase "there is a unique P-point" is read as uniqueness
up to isomorphism, expressed by the glossary relation `IsomorphicUltrafilters`: the literal reading, with
exactly one P-point, is refutable in ZFC, since a P-point has many distinct permuted copies. The statement is
universal over the P-point in question, so the existence of a P-point is not asserted separately.

The consistency claims of the Related Result (that the model of Proposition 28.5 may contain P-points that are
not Ramsey, and that consistently there is a unique P-point up to isomorphism) are not stated here.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen, Related Result 206 (a unique P-point is Ramsey). Every P-point that is isomorphic to every
P-point is a Ramsey ultrafilter. -/
def RelatedResult.unique_pPoint_is_ramsey : Prop :=
  ∀ U : Ultrafilter ℕ, IsPPointUltrafilter U →
    (∀ V : Ultrafilter ℕ, IsPPointUltrafilter V → IsomorphicUltrafilters U V) →
      IsRamseyUltrafilter U

end Halbeisen

end RR206
