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

/-!
# Halbeisen glossary, Chapter 28: How many Ramsey ultrafilters exist?

This file gives the glossary of Chapter 28. It defines the product trees `T^⊗_n` and `T^⊗` of
finite binary sequences, the ordering `≼` on their nodes, trees and perfect trees, the restrictions
`T_η` and `T|_n`, the sets `Θ_η` of finite binary sequences above a node, the restrictions `Θ|_k`,
the full binary trees and `k`-trees, the meta-levels `T[[n]]`, the sets `fbt_k(T)`, Shelah's product
tree forcing `𝕋^⊗_𝒱` with its family of conditions `𝒯^⊗_𝒱`, and the bracket families `[T | s]`.
The notation `s̄` and `n⁺` is that of Chapter 11, which is reused.

Conventions fixed by the chapter's opening paragraphs and section openings:

* `ω` is `ℕ`. A number `n` used as a set is `Set.Iio n` or `Finset.range n`; the number `n⁺` is `n + 1`.
  Finite subsets of `ω` (`fin(ω)`) are `Finset ℕ`; members of `P(ω)` are `Set ℕ`.
* `^n 2` is the type `Fin n → Fin 2`, the sets of binary sequences of length `n` (`Fin n → Fin 2`).
  The book's `^l 2` for a number `l` used as a set is `Fin l → Fin 2`.
* A node of the product trees is a pair `⟨n, η⟩` in the type `ProductTreeNode` (the book's disjoint union
  `T^⊗ = ⋃_n T^⊗_n`, where `T^⊗_n` is the product `⨉_{0 ≤ l ≤ n} ^l 2`). The first coordinate is the
  level `n`; the second is the sequence `⟨η(l) : l ≤ n⟩`, a dependent function whose value at `l` is
  a binary sequence of length `l`. A set `T ⊆ T^⊗` is a `Set ProductTreeNode`.
* The node `η` of `T|_n` (the book's `η ∈ T|_n`) is a node at level `n - 1` in our indexing: `T|_n` is
  `treeAtLevel T n = {x ∈ T | x.1 + 1 = n}`. The set `Θ_η` for `η ∈ T|_n` is a set `Set (Fin (η.1 + 1) → Fin 2)`,
  that is a subset of `^n 2` (Lean's `Fin n → Fin 2` with `n = η.1 + 1`).
* Membership in a `Set` is written `x ∈ S`. The book's `η⌢t` is `extendNode`.
* The order `≼` on product-tree nodes is `productPreccurlyeq`; it is not Mathlib's `≤`.
* Forcing (the book's Chapter 14 convention, which Shelah's forcing follows): `T ≤ S` means `S` is
  stronger, so the order on conditions of `𝕋^⊗_𝒱` is `T ≤ S ↔ S ⊆ T`. Shelah's forcing is a type synonym
  `ShelahTreeForcing V` with a `Preorder` instance, and the book's dense, open and generic notions
  are Chapter 14's.
* The P-family `V` of the forcing is a `Set (Set ℕ)`; the book's "arbitrary P-family" (Chapter 11's
  `IsPFamily`) is a standing hypothesis that is not part of the definitions below (see the dropped file).
* "Full binary tree of height `k`" is `fullBinaryTree k` (the whole of `^k 2`); a `k`-tree is `IsKTree k`,
  which requires `k ≤ n` in the book, and this is implied by the Lean definition.
* The bar notation `s̄` (the union of a finite set of naturals, the maximum for nonempty `s`) is `bar` from
  Chapter 11, which is reused and not redefined.
* The book's perfect trees and meta-levels are defined under the standing hypothesis that the tree is
  perfect (`IsPerfectProductTree`); the Lean definitions of `T_η`, `T|_n`, `Θ_η`, `T[[n]]`, `fbt_k` and
  `[T | s]` make sense for any set of nodes, and the book's hypothesis is restored by the statement that uses
  them.
* Degenerate cases: the empty set is vacuously a perfect tree, so statements about perfect trees that need a
  node add `T.Nonempty`; the conditions of Shelah's forcing are required to be nonempty (a clause the book
  leaves implicit), since otherwise the empty tree would be the strongest condition. The level `0` always lies
  in `fbt_k(T)`, while a level `n` with `1 ≤ n < k` does not once `T` has nodes at level `n - 1`.
* Universes: every object in this chapter is built on `ω`, so it lives in `Type` (universe 0).

Notions that drop a book condition are listed in the dropped file (`ch28.dropped.json`) and in the entries.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-! ### The product trees `T^⊗_n` and `T^⊗` -/

/-- Halbeisen 28.D.product_tree_levels. The type of the elements of `T^⊗_n`: a sequence `⟨η(l) : l ≤ n⟩`
whose value at each `l ≤ n` is a binary sequence of length `l`, so `T^⊗_n` is the product of the sets
`^l 2` over `0 ≤ l ≤ n`. new. -/
abbrev ProductTreeFiber (n : ℕ) : Type :=
  (l : Fin (n + 1)) → Fin (l : ℕ) → Fin 2

/-- Halbeisen 28.D.product_tree_levels. The type of the nodes of `T^⊗`: a node is a level `n` together with
an element of `T^⊗_n`. The book's union over `n` is disjoint, so the sigma type is the union. new. -/
abbrev ProductTreeNode : Type :=
  Σ n : ℕ, ProductTreeFiber n

/-- Halbeisen 28.D.product_tree_levels. The set `T^⊗_n` of nodes of level `n`, as a subset of the type of
all nodes. new. -/
def productLevel (n : ℕ) : Set ProductTreeNode :=
  {x | x.1 = n}

/-- Halbeisen 28.D.product_tree_levels. The set `T^⊗`, defined as the union of the levels `T^⊗_n`, as in the
book. new. -/
def productTree : Set ProductTreeNode :=
  ⋃ n : ℕ, productLevel n

/-- Halbeisen 28.D.product_tree_levels (basic API). Every node lies in some level, so `T^⊗` is the set of all
nodes. new. -/
theorem productTree_eq_univ : productTree = (Set.univ : Set ProductTreeNode) := by
  ext x
  simp only [productTree, productLevel, Set.mem_iUnion, Set.mem_univ, iff_true]
  exact ⟨x.1, rfl⟩

/-! ### The order `≼` and trees -/

/-- Halbeisen 28.D.preccurlyeq. For nodes `η` of level `n` and `ν` of level `m`, `η ≼ ν` says that `n ≤ m` and
that `ν` agrees with `η` at every `l ≤ n` (the sequences `η(l)` and `ν(l)` are equal). new. -/
def productPreccurlyeq (η ν : ProductTreeNode) : Prop :=
  η.1 ≤ ν.1 ∧ ∀ (l : ℕ) (hl : l < η.1 + 1) (hm : l < ν.1 + 1), η.2 ⟨l, hl⟩ = ν.2 ⟨l, hm⟩

/-- Halbeisen 28.D.preccurlyeq (basic API). The order `≼` is reflexive. new. -/
theorem productPreccurlyeq_refl (η : ProductTreeNode) : productPreccurlyeq η η :=
  ⟨le_rfl, fun _ _ _ => rfl⟩

/-- Halbeisen 28.D.preccurlyeq (basic API). The order `≼` is transitive. new. -/
theorem productPreccurlyeq_trans {η ν ξ : ProductTreeNode} (h₁ : productPreccurlyeq η ν)
    (h₂ : productPreccurlyeq ν ξ) : productPreccurlyeq η ξ := by
  obtain ⟨hnm, hη⟩ := h₁
  obtain ⟨hmk, hν⟩ := h₂
  refine ⟨hnm.trans hmk, fun l hl hk => ?_⟩
  exact (hη l hl (by omega)).trans (hν l (by omega) hk)

/-- Halbeisen 28.D.tree. A set `T` of nodes is a tree when every node `ν` with `ν ≼ η` for some `η ∈ T` is in
`T`, so that each `η ∈ T` has all its predecessors in `T`. new. -/
def IsProductTree (T : Set ProductTreeNode) : Prop :=
  ∀ η ∈ T, ∀ ν : ProductTreeNode, productPreccurlyeq ν η → ν ∈ T

/-- Halbeisen 28.D.perfect_tree. A tree `T` is perfect when every node `η ∈ T` has two incomparable
extensions `ν, ν'` in `T`: `η ≼ ν`, `η ≼ ν'`, and neither of `ν ≼ ν'`, `ν' ≼ ν` holds. new. -/
def IsPerfectProductTree (T : Set ProductTreeNode) : Prop :=
  IsProductTree T ∧ ∀ η ∈ T, ∃ ν ∈ T, ∃ ν' ∈ T,
    productPreccurlyeq η ν ∧ productPreccurlyeq η ν' ∧
      ¬ productPreccurlyeq ν ν' ∧ ¬ productPreccurlyeq ν' ν

/-- Halbeisen 28.D.t_eta. For a set `T` of nodes and a node `η`, the set `T_η` consists of the nodes of `T`
comparable with `η` under `≼` (predecessors or extensions of `η`). new. Dropped: the book takes `T` a tree
and `η ∈ T` (restore both where the book's `T_η` is meant). -/
def subtreeAt (T : Set ProductTreeNode) (η : ProductTreeNode) : Set ProductTreeNode :=
  {ν | ν ∈ T ∧ (productPreccurlyeq ν η ∨ productPreccurlyeq η ν)}

/-- Halbeisen 28.D.t_restrict. The set `T|_n` of nodes of `T` at level `n - 1`, so that `T|_0` is empty and
`T|_{n+1} = T ∩ T^⊗_n`. Written with `x.1 + 1 = n` to avoid truncated subtraction. new. Dropped: the book
takes `T` a tree (restore it where the tree property matters). -/
def treeAtLevel (T : Set ProductTreeNode) (n : ℕ) : Set ProductTreeNode :=
  {x | x ∈ T ∧ x.1 + 1 = n}

/-- Halbeisen 28.D.t_restrict (bridge, the book's clause at `0`). `T|_0` is empty. new. -/
theorem treeAtLevel_zero (T : Set ProductTreeNode) : treeAtLevel T 0 = ∅ := by
  ext x
  simp [treeAtLevel]

/-- Halbeisen 28.D.t_restrict (bridge, the book's clause `T|_{n+1} = T ∩ T^⊗_n`). new. -/
theorem treeAtLevel_succ (T : Set ProductTreeNode) (n : ℕ) :
    treeAtLevel T (n + 1) = T ∩ productLevel n := by
  ext x
  simp [treeAtLevel, productLevel]

/-! ### Extensions and the sets `Θ_η` -/

/-- Halbeisen 28.D.theta_eta (helper for the book's `η⌢t`). The node obtained from `η` by appending a
binary sequence `t` of length `η.1 + 1` as the new last level. This is a helper of this glossary and not a
named object of the book; it is the node `η⌢t` of the book. new. -/
def extendNode (η : ProductTreeNode) (t : Fin (η.1 + 1) → Fin 2) : ProductTreeNode :=
  ⟨η.1 + 1, Fin.snoc (α := fun l : Fin (η.1 + 1 + 1) => Fin (l : ℕ) → Fin 2) η.2 t⟩

/-- Halbeisen 28.D.theta_eta. For a set `T` of nodes and a node `η` (the book's `η ∈ T|_n` with
`n = η.1 + 1`), `Θ_η` is the set of binary sequences `t` of length `n` such that `η⌢t ∈ T`. new. -/
def thetaSet (T : Set ProductTreeNode) (η : ProductTreeNode) : Set (Fin (η.1 + 1) → Fin 2) :=
  {t | extendNode η t ∈ T}

/-- Halbeisen 28.D.theta_eta (bridge, the defining clause). A sequence `t` lies in `Θ_η` iff `η⌢t ∈ T`. new. -/
theorem mem_thetaSet_iff (T : Set ProductTreeNode) (η : ProductTreeNode) (t : Fin (η.1 + 1) → Fin 2) :
    t ∈ thetaSet T η ↔ extendNode η t ∈ T :=
  Iff.rfl

/-- Halbeisen 28.D.theta_restrict. For `k ≤ n` and `Θ ⊆ ^n 2`, `Θ|_k` is the set of restrictions `t|_k`
of the members `t` of `Θ` to the first `k` coordinates. The clause `k ≤ n` is encoded by the existential
`∃ h : k ≤ n` in the definition; for `k > n` the set is empty. new. -/
def binRestrict (k : ℕ) {n : ℕ} (Θ : Set (Fin n → Fin 2)) : Set (Fin k → Fin 2) :=
  {f | ∃ t ∈ Θ, ∃ h : k ≤ n, f = fun i => t (Fin.castLE h i)}

/-- Halbeisen 28.D.k_tree. The full binary tree `^k 2` of height `k`, the set of all binary sequences of
length `k`. new. -/
def fullBinaryTree (k : ℕ) : Set (Fin k → Fin 2) :=
  Set.univ

/-- Halbeisen 28.D.k_tree. A nonempty set `Θ ⊆ ^n 2` is a `k`-tree when `Θ|_k` is the full binary tree
`^k 2`. In the book `k ≤ n` is a standing hypothesis; here it is forced, see `IsKTree.le`. new. -/
def IsKTree (k : ℕ) {n : ℕ} (Θ : Set (Fin n → Fin 2)) : Prop :=
  Θ.Nonempty ∧ binRestrict k Θ = fullBinaryTree k

/-- Halbeisen 28.D.k_tree (bridge). A `k`-tree forces `k ≤ n`, the range the book assumes: the restriction
`Θ|_k` is nonempty, and it is contained in the empty set when `k > n`. new. -/
theorem IsKTree.le {k n : ℕ} {Θ : Set (Fin n → Fin 2)} (h : IsKTree k Θ) : k ≤ n := by
  have hmem : (fun _ : Fin k => (0 : Fin 2)) ∈ binRestrict k Θ := by
    rw [h.2]
    trivial
  obtain ⟨_, _, hk, _⟩ := hmem
  exact hk

/-! ### Meta-levels and `fbt_k` -/

/-- Halbeisen 28.D.meta_level. The `n`-th meta-level `T[[n]]` of a set `T` of nodes is the set of all `Θ_η`
for `η ∈ T|_n`. Each member is recorded with its length, as a pair `⟨m, Θ⟩` with `Θ ⊆ ^m 2`, so that the
meta-level is a set of sets of binary sequences of possibly varying length, as in the book. new. -/
def metaLevel (T : Set ProductTreeNode) (n : ℕ) : Set (Σ m : ℕ, Set (Fin m → Fin 2)) :=
  {p | ∃ x ∈ treeAtLevel T n, p = ⟨x.1 + 1, thetaSet T x⟩}

/-- Halbeisen 28.D.fbt. For `k ∈ ω` and a set `T` of nodes, `fbt_k(T)` is the set of all `n ∈ ω` such that every
member `Θ_η` of the meta-level `T[[n]]` is a `k`-tree. The book takes `T` perfect; see the dropped file. new. -/
def fbt (k : ℕ) (T : Set ProductTreeNode) : Set ℕ :=
  {n | ∀ p ∈ metaLevel T n, IsKTree k p.2}

/-- Halbeisen 28.D.fbt (bridge). `n ∈ fbt_k(T)` iff `Θ_η` is a `k`-tree for every `η ∈ T|_n`. new. -/
theorem mem_fbt_iff (k : ℕ) (T : Set ProductTreeNode) (n : ℕ) :
    n ∈ fbt k T ↔ ∀ x ∈ treeAtLevel T n, IsKTree k (thetaSet T x) := by
  constructor
  · intro h x hx
    exact h ⟨x.1 + 1, thetaSet T x⟩ ⟨x, hx, rfl⟩
  · intro h p hp
    obtain ⟨x, hx, rfl⟩ := hp
    exact h x hx

/-! ### Shelah's product tree forcing -/

/-- Halbeisen 28.D.shelah_product_tree_forcing. The family `𝒯^⊗_V` of conditions of Shelah's product tree
forcing for a family `V` of subsets of `ω`: the nonempty perfect trees `T` with `fbt_k(T) ∈ V` for every
`k ∈ ω`. new. Added (degenerate case): the book does not say `T` is nonempty, but read literally the empty
set would be a condition (it is vacuously perfect and each `fbt_k` of it is all of `ω`), and it would be
stronger than every condition; the book plainly means nonempty trees. Dropped: the book takes `V` to be a
P-family (restore `IsPFamily V` where the book's forcing is meant). -/
def shelahConditions (V : Set (Set ℕ)) : Set (Set ProductTreeNode) :=
  {T | IsPerfectProductTree T ∧ T.Nonempty ∧ ∀ k : ℕ, fbt k T ∈ V}

/-- Halbeisen 28.D.shelah_product_tree_forcing. The poset `𝕋^⊗_V = (𝒯^⊗_V, ≤)` as a type: the subtype
of the conditions. It is a type synonym, so that its order is the one given by the instance below.
new. -/
def ShelahTreeForcing (V : Set (Set ℕ)) : Type :=
  {T : Set ProductTreeNode // T ∈ shelahConditions V}

/-- Halbeisen 28.D.shelah_product_tree_forcing. The order of `𝕋^⊗_V`: `T ≤ S` iff `T ⊇ S`, so that the
larger condition `S` is the stronger one, as in Chapter 14. new. -/
instance ShelahTreeForcing.instPreorder (V : Set (Set ℕ)) : Preorder (ShelahTreeForcing V) where
  le T S := S.1 ⊆ T.1
  le_refl _ := fun _ hx => hx
  le_trans _ _ _ hab hbc := fun x hx => hab (hbc hx)

/-- Halbeisen 28.D.shelah_product_tree_forcing (bridge). `T ≤ S` in `𝕋^⊗_V` iff `T ⊇ S`, the book's clause.
new. -/
theorem ShelahTreeForcing.le_iff {V : Set (Set ℕ)} (T S : ShelahTreeForcing V) :
    T ≤ S ↔ S.1 ⊆ T.1 :=
  Iff.rfl

/-! ### Sanity checks: the full product tree is a condition -/

/-- Halbeisen 28.D.theta_eta (basic API). A node lies `≼`-below each of its one-step extensions `η⌢t`. new. -/
theorem productPreccurlyeq_extendNode (η : ProductTreeNode) (t : Fin (η.1 + 1) → Fin 2) :
    productPreccurlyeq η (extendNode η t) := by
  refine ⟨Nat.le_succ _, fun l hl _ => ?_⟩
  change η.2 ⟨l, hl⟩ =
    Fin.snoc (α := fun l : Fin (η.1 + 1 + 1) => Fin (l : ℕ) → Fin 2) η.2 t (Fin.castSucc ⟨l, hl⟩)
  rw [Fin.snoc_castSucc]

/-- Halbeisen 28.D.theta_eta (basic API). Two one-step extensions `η⌢t` and `η⌢t'` with `t ≠ t'` are not
comparable under `≼`. new. -/
theorem not_productPreccurlyeq_extendNode {η : ProductTreeNode} {t t' : Fin (η.1 + 1) → Fin 2}
    (h : t ≠ t') : ¬ productPreccurlyeq (extendNode η t) (extendNode η t') := by
  rintro ⟨_, h'⟩
  have := h' (η.1 + 1) (Nat.lt_succ_self _) (Nat.lt_succ_self _)
  change Fin.snoc (α := fun l : Fin (η.1 + 1 + 1) => Fin (l : ℕ) → Fin 2) η.2 t (Fin.last _) =
    Fin.snoc (α := fun l : Fin (η.1 + 1 + 1) => Fin (l : ℕ) → Fin 2) η.2 t' (Fin.last _) at this
  rw [Fin.snoc_last, Fin.snoc_last] at this
  exact h this

/-- Halbeisen 28.D.perfect_tree (sanity check). The set of all nodes `T^⊗` is a perfect tree. new. -/
theorem isPerfectProductTree_univ : IsPerfectProductTree (Set.univ : Set ProductTreeNode) := by
  have h01 : ∀ η : ProductTreeNode,
      (fun _ : Fin (η.1 + 1) => (0 : Fin 2)) ≠ (fun _ : Fin (η.1 + 1) => (1 : Fin 2)) := by
    intro η h
    exact absurd (congrFun h 0) (by decide)
  refine ⟨fun _ _ _ _ => trivial, fun η _ => ⟨extendNode η (fun _ => 0), trivial,
    extendNode η (fun _ => 1), trivial, productPreccurlyeq_extendNode _ _,
    productPreccurlyeq_extendNode _ _, not_productPreccurlyeq_extendNode (h01 η),
    not_productPreccurlyeq_extendNode (h01 η).symm⟩⟩

/-- Halbeisen 28.D.theta_restrict (basic API). For `k ≤ n`, restricting all of `^n 2` to the first `k`
coordinates gives all of `^k 2`. new. -/
theorem binRestrict_univ {k n : ℕ} (hk : k ≤ n) :
    binRestrict k (Set.univ : Set (Fin n → Fin 2)) = fullBinaryTree k := by
  ext f
  simp only [fullBinaryTree, Set.mem_univ, iff_true]
  refine ⟨fun i => if h : (i : ℕ) < k then f ⟨i, h⟩ else 0, trivial, hk, ?_⟩
  funext i
  simp

/-- Halbeisen 28.D.k_tree (sanity check). For `k ≤ n`, the whole of `^n 2` is a `k`-tree. new. -/
theorem isKTree_univ {k n : ℕ} (hk : k ≤ n) : IsKTree k (Set.univ : Set (Fin n → Fin 2)) :=
  ⟨Set.univ_nonempty, binRestrict_univ hk⟩

/-- Halbeisen 28.D.fbt (sanity check). Every level `n ≥ k` lies in `fbt_k(T^⊗)`. new. -/
theorem Ici_subset_fbt_univ (k : ℕ) : Set.Ici k ⊆ fbt k (Set.univ : Set ProductTreeNode) := by
  intro n hn
  rw [mem_fbt_iff]
  rintro x ⟨-, hx⟩
  have htheta : thetaSet (Set.univ : Set ProductTreeNode) x = Set.univ :=
    Set.eq_univ_of_forall fun _ => trivial
  rw [htheta]
  exact isKTree_univ (by rw [Set.mem_Ici] at hn; omega)

/-- Halbeisen 28.D.shelah_product_tree_forcing (sanity check). For a free family `V` (in particular for a
P-family), the set `T^⊗` of all nodes is a condition, so the family of conditions is not empty. new. -/
theorem univ_mem_shelahConditions {V : Set (Set ℕ)} (hV : IsFreeFamily V) :
    (Set.univ : Set ProductTreeNode) ∈ shelahConditions V := by
  obtain ⟨F, hF, rfl⟩ := hV
  refine ⟨isPerfectProductTree_univ, Set.univ_nonempty, fun k => ?_⟩
  show (fbt k Set.univ)ᶜ ∉ F
  intro hmem
  have hfin : (fbt k (Set.univ : Set ProductTreeNode))ᶜ.Finite := by
    refine (Set.finite_Iio k).subset fun n hn => ?_
    by_contra h
    exact hn (Ici_subset_fbt_univ k (Set.mem_Ici.2 (not_lt.1 h)))
  exact ((isFreeFilter_iff F).1 hF).1 _ hmem hfin

/-- Halbeisen 28.D.shelah_product_tree_forcing (sanity check). For a free family `V`, Shelah's product tree
forcing `𝕋^⊗_V` has a condition. new. -/
theorem ShelahTreeForcing.nonempty {V : Set (Set ℕ)} (hV : IsFreeFamily V) :
    Nonempty (ShelahTreeForcing V) :=
  ⟨⟨Set.univ, univ_mem_shelahConditions hV⟩⟩

/-! ### Bracket families -/

/-- Halbeisen 28.D.bracket. For a set `T` of nodes and a finite set `s` of naturals, `[T | s]` is the set of
the subtrees `T_η` for `η ∈ T|_{s̄⁺}`, where `s̄` is `bar s` from Chapter 11 and `s̄⁺ = bar s + 1`. new. -/
def bracketFamily (T : Set ProductTreeNode) (s : Finset ℕ) : Set (Set ProductTreeNode) :=
  {S | ∃ x ∈ treeAtLevel T (bar s + 1), S = subtreeAt T x}

/-- Halbeisen 28.D.bracket (bridge). A member of `[T | s]` is `T_η` for some `η ∈ T|_{s̄⁺}`. new. -/
theorem mem_bracketFamily_iff (T : Set ProductTreeNode) (s : Finset ℕ) (S : Set ProductTreeNode) :
    S ∈ bracketFamily T s ↔ ∃ x ∈ treeAtLevel T (bar s + 1), S = subtreeAt T x :=
  Iff.rfl

end Halbeisen
