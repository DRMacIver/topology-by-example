/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib
import Halbeisen.Glossary.Basic
import Halbeisen.Glossary.Ch04
import Halbeisen.Glossary.Ch09
import Halbeisen.Glossary.Ch03
import Halbeisen.Glossary.Ch06
import Halbeisen.Glossary.Ch10
import Halbeisen.Glossary.Ch11
import Halbeisen.Glossary.Ch14
import Halbeisen.Glossary.Ch15
import Halbeisen.Glossary.Ch21

/-!
# Halbeisen glossary, Chapter 25: Miller Forcing

This file gives the glossary of Chapter 25. It defines the finite sequences of natural numbers as
the book uses them, trees of such sequences, immediate successors and next values in a tree, the
superperfect trees, the splitting nodes and their levels, the subtree `T_s`, and Miller forcing
as a forcing notion. It also records the two named sets of the chapter's statements, the reduced
conditions `M̃` and the dense sets `D_f`, so that statements can refer to them by name.

Conventions fixed by the chapter's opening paragraphs and section openings:

* `ω` is `ℕ`. The finite sequences of natural numbers, `seq(ω)`, are `List ℕ`. The length `|s|` is
  `s.length`, the value `s(k)` is `s.getD k 0` (only values below the length matter), and `s⌢n` is
  `s ++ [n]`.
* The initial-segment relation `s ≼ t` (`|s| ≤ |t|` and `t` restricted to `|s|` equals `s`) is
  Mathlib's `List.IsPrefix s t`, written `s <+: t`. The book's length clause is implied.
* A tree `T ⊆ seq(ω)` (a set closed under initial segments) is an element of Mathlib's
  `Descriptive.tree ℕ`; its nodes are the members of `T`.
* Cardinalities are Mathlib cardinals. "`|X| = ω`" is `Cardinal.mk X = Cardinal.aleph0`, and "`|X| = 1`"
  and "`|X| = k + 1`" are the corresponding equations in `Cardinal`. For the sets of this chapter
  (immediate successors are countable) `|X| = ω` is the same as `X.Infinite`; see
  `Halbeisen.isSuperperfect_iff_infinite`.
* Forcing order, as in Chapter 14 onwards: `p ≤ q` means that `q` is stronger than `p`. Chapter 25
  stipulates `T ≤ T'` iff `T ⊇ T'`, and the Lean order on `Halbeisen.MillerForcing` does exactly that:
  `T ≤ T'` iff every node of `T'` is a node of `T`.
* Miller forcing `𝕄 = (M, ≤)` (also called rational perfect set forcing) is the type
  `Halbeisen.MillerForcing`, with the Preorder instance. The conditions `M` are its underlying
  superperfect trees, required to be nonempty (to contain the empty sequence): the book's wording
  also admits the empty tree, which would make the forcing trivial.
* Universes: all objects of this chapter are built on `ω`, so they live in `Type` and the cardinals
  in `Cardinal.{0}`.

`split(T)` is defined for every tree; the book introduces it for superperfect trees but itself
applies it to arbitrary trees (in `split_k(T)` and in its characterisation of superperfectness), so
no hypothesis is restored for it. `T_s` is defined for every sequence `s`, whereas the book takes
`s ∈ T`; statements restore `s ∈ T` where the book forms `T_s`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- Halbeisen 25.D.seq_identification: mathlib. The finite sequences of natural numbers are `List ℕ`.
-- The identification of `seq(ω)` with the union of the sets `ℕ^n` is `List.equivSigmaTuple`, a
-- bijection between `List ℕ` and the sigma type `Σ n, Fin n → ℕ`. The sequence `⟨s(0), …, s(n)⟩`
-- is the list `s` of length `n + 1`, and the value `s(k)` is `s.getD k 0`.

-- Halbeisen 25.D.seq_identification: mathlib. The initial-segment relation `s ≼ t` is
-- `List.IsPrefix s t` (notation `s <+: t`): `s` is an initial segment of `t`. The length clause
-- `|s| ≤ |t|` of the book is implied by this relation.

-- Halbeisen 25.D.tree: mathlib. A tree of finite sequences of natural numbers is an element of
-- `Descriptive.tree ℕ`, a set of lists closed under initial segments (see
-- `Descriptive.Tree.mem_of_prefix`). Its nodes are its members. Nothing new is declared here.

/-- Halbeisen 25.D.tree (construction). New: the tree with node set `S`, given that `S` is closed
under initial segments in the book's sense. It is used to build the trees `T_s` below. -/
def mkTree (S : Set (List ℕ)) (hS : ∀ (x : List ℕ) (a : ℕ), x ++ [a] ∈ S → x ∈ S) :
    Descriptive.tree ℕ :=
  ⟨S, hS⟩

/-- Halbeisen 25.D.tree (construction). Bridge: a list is a node of `mkTree S hS` exactly when it is
in `S`. -/
theorem mem_mkTree_iff (S : Set (List ℕ)) (hS : ∀ (x : List ℕ) (a : ℕ), x ++ [a] ∈ S → x ∈ S)
    (x : List ℕ) : x ∈ mkTree S hS ↔ x ∈ S :=
  Iff.rfl

/-- Halbeisen 25.D.succ_next. New: `succ_T(s)`, the set of immediate successors of `s` in the tree
`T`: the nodes `t` of `T` of the form `s⌢n` for some natural number `n`. -/
def treeSucc (T : Descriptive.tree ℕ) (s : List ℕ) : Set (List ℕ) :=
  {t | t ∈ T ∧ ∃ n : ℕ, t = s ++ [n]}

/-- Halbeisen 25.D.succ_next. New: `next_T(s)`, the set of natural numbers `n` such that `s⌢n` is a
node of `T`. -/
def treeNext (T : Descriptive.tree ℕ) (s : List ℕ) : Set ℕ :=
  {n | s ++ [n] ∈ T}

/-- Halbeisen 25.D.succ_next. Bridge: a list is an immediate successor of `s` in `T` exactly when it
is a node of `T` of the form `s ++ [n]`. -/
theorem mem_treeSucc_iff (T : Descriptive.tree ℕ) (s t : List ℕ) :
    t ∈ treeSucc T s ↔ t ∈ T ∧ ∃ n : ℕ, t = s ++ [n] :=
  Iff.rfl

/-- Halbeisen 25.D.succ_next. Bridge: `n` is in `next_T(s)` exactly when `s⌢n` is a node of `T`. -/
theorem mem_treeNext_iff (T : Descriptive.tree ℕ) (s : List ℕ) (n : ℕ) :
    n ∈ treeNext T s ↔ s ++ [n] ∈ T :=
  Iff.rfl

/-- Halbeisen 25.D.succ_next. Bridge: the immediate successors of `s` are the sequences `s⌢n` with
`n` in `next_T(s)`. -/
theorem treeSucc_eq_image (T : Descriptive.tree ℕ) (s : List ℕ) :
    treeSucc T s = (fun n : ℕ => s ++ [n]) '' treeNext T s := by
  ext t
  constructor
  · rintro ⟨ht, n, rfl⟩
    exact ⟨n, ht, rfl⟩
  · rintro ⟨n, hn, rfl⟩
    exact ⟨hn, n, rfl⟩

/-- Halbeisen 25.D.succ_next. Bridge: the set of immediate successors is countable, since it is
contained in the range of `n ↦ s⌢n`. -/
theorem treeSucc_countable (T : Descriptive.tree ℕ) (s : List ℕ) : (treeSucc T s).Countable :=
  Set.Countable.mono (by
    rintro t ⟨_, n, rfl⟩
    exact ⟨n, rfl⟩) (Set.countable_range (fun n : ℕ => s ++ [n]))

/-- Halbeisen 25.D.succ_next. Bridge: `|succ_T(s)| = ω` (`Cardinal.mk` equal to `Cardinal.aleph0`)
holds exactly when `succ_T(s)` is infinite; this is the countable case of cardinality. -/
theorem mk_treeSucc_eq_aleph0_iff (T : Descriptive.tree ℕ) (s : List ℕ) :
    Cardinal.mk ↥(treeSucc T s) = Cardinal.aleph0 ↔ (treeSucc T s).Infinite := by
  have : Countable ↥(treeSucc T s) := (treeSucc_countable T s).to_subtype
  rw [← Set.infinite_coe_iff, Cardinal.infinite_iff]
  constructor
  · intro h
    exact h.ge
  · intro h
    exact le_antisymm Cardinal.mk_le_aleph0 h

/-- Halbeisen 25.D.superperfect. New: a tree `T` is superperfect if for every node `t` of `T` there is
a node `s` of `T` extending `t` with `|succ_T(s)| = ω`, that is, with infinitely many immediate
successors. The tree condition is part of the type `Descriptive.tree ℕ`. -/
def IsSuperperfect (T : Descriptive.tree ℕ) : Prop :=
  ∀ t ∈ T, ∃ s ∈ T, List.IsPrefix t s ∧ Cardinal.mk ↥(treeSucc T s) = Cardinal.aleph0

/-- Halbeisen 25.D.superperfect. Bridge: a tree is superperfect exactly when every node has an
extension with infinitely many immediate successors. -/
theorem isSuperperfect_iff_infinite (T : Descriptive.tree ℕ) :
    IsSuperperfect T ↔ ∀ t ∈ T, ∃ s ∈ T, List.IsPrefix t s ∧ (treeSucc T s).Infinite := by
  unfold IsSuperperfect
  simp only [mk_treeSucc_eq_aleph0_iff]

/-- Halbeisen 25.D.split. New: the splitting nodes `split(T)` of the tree `T`: the nodes `s` of `T`
with `|succ_T(s)| = ω`. The book introduces this for superperfect trees but applies it to arbitrary
trees as well; the Lean definition is given for every tree. -/
def splitNodes (T : Descriptive.tree ℕ) : Set (List ℕ) :=
  {s | s ∈ T ∧ Cardinal.mk ↥(treeSucc T s) = Cardinal.aleph0}

/-- Halbeisen 25.D.split. Bridge: `s` is a splitting node exactly when it is a node of `T` and
`|succ_T(s)| = ω`. -/
theorem mem_splitNodes_iff (T : Descriptive.tree ℕ) (s : List ℕ) :
    s ∈ splitNodes T ↔ s ∈ T ∧ Cardinal.mk ↥(treeSucc T s) = Cardinal.aleph0 :=
  Iff.rfl

/-- Halbeisen 25.D.split. Bridge: `s` is a splitting node exactly when it is a node of `T` with
infinitely many immediate successors. -/
theorem mem_splitNodes_iff_infinite (T : Descriptive.tree ℕ) (s : List ℕ) :
    s ∈ splitNodes T ↔ s ∈ T ∧ (treeSucc T s).Infinite := by
  rw [mem_splitNodes_iff, mk_treeSucc_eq_aleph0_iff]

/-- Halbeisen 25.D.subtree_t_s. New: the node set of `T_s`, the nodes of `T` comparable with `s`
under the initial-segment relation. -/
def subtreeThroughSet (T : Descriptive.tree ℕ) (s : List ℕ) : Set (List ℕ) :=
  {t | t ∈ T ∧ (List.IsPrefix t s ∨ List.IsPrefix s t)}

/-- Halbeisen 25.D.subtree_t_s. Bridge: the node set of `T_s` is closed under initial segments. The
proof uses that the initial segments of `x ++ [a]` are `x ++ [a]` itself and the initial segments
of `x`. -/
theorem subtreeThroughSet_closed (T : Descriptive.tree ℕ) (s : List ℕ) :
    ∀ (x : List ℕ) (a : ℕ), x ++ [a] ∈ subtreeThroughSet T s → x ∈ subtreeThroughSet T s := by
  rintro x a ⟨hT, hcomp⟩
  have hx : x ∈ T := Descriptive.Tree.mem_of_prefix (List.prefix_append x [a]) hT
  refine ⟨hx, ?_⟩
  rcases hcomp with h | h
  · exact Or.inl ((List.prefix_append x [a]).trans h)
  · rcases List.prefix_concat_iff.mp h with h' | h'
    · refine Or.inl ?_
      rw [h']
      exact List.prefix_append x [a]
    · exact Or.inr h'

/-- Halbeisen 25.D.subtree_t_s. New: `T_s` as a tree, the tree with node set `{t ∈ T : t ≼ s or s ≼ t}`.
The book assumes `s ∈ T`; the Lean definition does not (see the dropped-conditions file). -/
def subtreeThrough (T : Descriptive.tree ℕ) (s : List ℕ) : Descriptive.tree ℕ :=
  mkTree (subtreeThroughSet T s) (subtreeThroughSet_closed T s)

/-- Halbeisen 25.D.subtree_t_s. Bridge: a list is a node of `T_s` exactly when it is a node of `T`
and is comparable with `s` under `≼`. -/
theorem mem_subtreeThrough_iff (T : Descriptive.tree ℕ) (s t : List ℕ) :
    t ∈ subtreeThrough T s ↔ t ∈ T ∧ (List.IsPrefix t s ∨ List.IsPrefix s t) :=
  Iff.rfl

/-- Halbeisen 25.D.split_k. New: `split_k(T)`, the splitting nodes `s` of `T` such that exactly `k + 1`
splitting nodes of `T` are initial segments of `s` (`s` itself included). The cardinality is
`Cardinal.mk` of the set of such splitting nodes, so an infinite set never qualifies. -/
def splitLevel (T : Descriptive.tree ℕ) (k : ℕ) : Set (List ℕ) :=
  {s | s ∈ splitNodes T ∧
    Cardinal.mk ↥{t | t ∈ splitNodes T ∧ List.IsPrefix t s} = ((k + 1 : ℕ) : Cardinal.{0})}

/-- Halbeisen 25.D.split_k. Bridge: `s` is in `split_k(T)` exactly when it is a splitting node and the
splitting nodes below it, `s` included, have cardinality `k + 1`. -/
theorem mem_splitLevel_iff (T : Descriptive.tree ℕ) (k : ℕ) (s : List ℕ) :
    s ∈ splitLevel T k ↔ s ∈ splitNodes T ∧
      Cardinal.mk ↥{t | t ∈ splitNodes T ∧ List.IsPrefix t s} = ((k + 1 : ℕ) : Cardinal.{0}) :=
  Iff.rfl

/-- Halbeisen 25.D.superperfect (degenerate case). The empty tree is superperfect, vacuously: it has
no nodes. This is why the Miller conditions below are required to be nonempty. -/
theorem isSuperperfect_bot : IsSuperperfect (⊥ : Descriptive.tree ℕ) := by
  intro t ht
  exact absurd ht (by simp)

/-- Halbeisen 25.D.superperfect (sanity check). The full tree `seq(ω)` is superperfect: every node
`t` has the infinitely many immediate successors `t⌢n`. -/
theorem isSuperperfect_top : IsSuperperfect (⊤ : Descriptive.tree ℕ) := by
  rw [isSuperperfect_iff_infinite]
  intro t _
  refine ⟨t, by simp, List.prefix_refl t, ?_⟩
  have hinj : Function.Injective (fun n : ℕ => t ++ [n]) := by
    intro a b h
    simpa using h
  have : treeSucc ⊤ t = Set.range (fun n : ℕ => t ++ [n]) := by
    ext x
    constructor
    · rintro ⟨_, n, rfl⟩
      exact ⟨n, rfl⟩
    · rintro ⟨n, rfl⟩
      exact ⟨by simp, n, rfl⟩
  rw [this]
  exact Set.infinite_range_of_injective hinj

/-- Halbeisen 25.D.miller_forcing. New: the Miller conditions `M` are the nonempty superperfect
trees (those containing the empty sequence), as a subtype of `Descriptive.tree ℕ`. This is the
underlying type of Miller forcing `𝕄 = (M, ≤)` (also called rational perfect set forcing); its
order is given by `MillerForcing.instPreorder`. The book's wording also admits the empty tree, which
would be a condition stronger than every other one and make the forcing trivial; nonemptiness is the
standard convention and is recorded in the dropped-conditions file. -/
def MillerForcing : Type := {T : Descriptive.tree ℕ // [] ∈ T ∧ IsSuperperfect T}

/-- Halbeisen 25.D.miller_forcing. New: the order of Miller forcing. The book stipulates
`T ≤ T'` iff `T ⊇ T'`, so `T ≤ T'` here says that every node of `T'` is a node of `T`. This is the
forcing order of Chapter 14 onwards: `T'` is stronger than `T`. -/
instance MillerForcing.instPreorder : Preorder MillerForcing where
  le T T' := ∀ x : List ℕ, x ∈ T'.1 → x ∈ T.1
  le_refl T := fun _ hx => hx
  le_trans T T' T'' h₁ h₂ := fun x hx => h₁ x (h₂ x hx)

/-- Halbeisen 25.D.miller_forcing. Typed map: the superperfect tree underlying a Miller condition. -/
def MillerForcing.tree (T : MillerForcing) : Descriptive.tree ℕ :=
  T.1

/-- Halbeisen 25.D.miller_forcing. Bridge: `T ≤ T'` in Miller forcing exactly when every node of
`T'` is a node of `T`, that is, `T' ⊆ T` as trees. -/
theorem MillerForcing.le_iff (T T' : MillerForcing) :
    T ≤ T' ↔ ∀ x : List ℕ, x ∈ T'.tree → x ∈ T.tree :=
  Iff.rfl

/-- Halbeisen 25.D.miller_forcing. Bridge: `T ≤ T'` in Miller forcing exactly when `T' ≤ T` in the
lattice of trees (`T' ⊆ T`); the forcing order reverses the inclusion order. -/
theorem MillerForcing.le_iff_tree_le (T T' : MillerForcing) : T ≤ T' ↔ T'.tree ≤ T.tree :=
  Iff.rfl

/-- Halbeisen 25.D.miller_forcing. Bridge: the tree of a Miller condition is superperfect. -/
theorem MillerForcing.isSuperperfect (T : MillerForcing) : IsSuperperfect T.tree :=
  T.2.2

/-- Halbeisen 25.D.miller_forcing. Bridge: the tree of a Miller condition contains the empty
sequence, so it is not the empty tree. -/
theorem MillerForcing.nil_mem (T : MillerForcing) : [] ∈ T.tree :=
  T.2.1

/-- Halbeisen 25.D.miller_forcing. Bridge: the nonemptiness clause `[] ∈ T` of a Miller condition is
equivalent to `T ≠ ⊥` (Mathlib's `Descriptive.Tree.tree_eq_bot`). -/
theorem nil_mem_iff_ne_bot (T : Descriptive.tree ℕ) : [] ∈ T ↔ T ≠ ⊥ := by
  rw [Ne, Descriptive.Tree.tree_eq_bot, not_not]

/-- Halbeisen 25.D.miller_forcing. The full tree `seq(ω)` as a Miller condition (the weakest
condition). -/
def MillerForcing.top : MillerForcing :=
  ⟨⊤, by simp, isSuperperfect_top⟩

/-- Halbeisen 25.D.miller_forcing (sanity check). Miller forcing has a condition. -/
instance : Nonempty MillerForcing :=
  ⟨MillerForcing.top⟩

/-- Halbeisen 25.D.miller_forcing (sanity check). The full tree is below every Miller condition: it
is the weakest condition. -/
theorem MillerForcing.top_le (T : MillerForcing) : MillerForcing.top ≤ T :=
  fun _ _ => by simp [MillerForcing.top]

/-- Halbeisen 25.S.reduced_open_dense. New: the set `M̃` of Miller conditions `T̃` in which every node
has either exactly one or infinitely many immediate successors. Named here because the statement of
the chapter uses it. -/
def reducedMillerConditions : Set MillerForcing :=
  {T | ∀ t ∈ T.tree, Cardinal.mk ↥(treeSucc T.tree t) = 1 ∨
    Cardinal.mk ↥(treeSucc T.tree t) = Cardinal.aleph0}

/-- Halbeisen 25.S.reduced_open_dense. Bridge: a Miller condition is in `M̃` exactly when each of its
nodes has one or infinitely many immediate successors. -/
theorem mem_reducedMillerConditions_iff (T : MillerForcing) :
    T ∈ reducedMillerConditions ↔ ∀ t ∈ T.tree, Cardinal.mk ↥(treeSucc T.tree t) = 1 ∨
      Cardinal.mk ↥(treeSucc T.tree t) = Cardinal.aleph0 :=
  Iff.rfl

/-- Halbeisen 25.S.df_open_dense. New: for a function `f : ℕ → ℕ`, the set `D_f` of Miller conditions
`T` such that for every splitting node `s` of `T` and every `n` in `next_T(s)`, `f(|s|) < n`. Named
here because the statement of the chapter uses it. -/
def millerDf (f : ℕ → ℕ) : Set MillerForcing :=
  {T | ∀ s ∈ splitNodes T.tree, ∀ n ∈ treeNext T.tree s, f s.length < n}

/-- Halbeisen 25.S.df_open_dense. Bridge: a Miller condition is in `D_f` exactly when every splitting
node `s` and every `n` in its next set satisfy `f(|s|) < n`. -/
theorem mem_millerDf_iff (f : ℕ → ℕ) (T : MillerForcing) :
    T ∈ millerDf f ↔ ∀ s ∈ splitNodes T.tree, ∀ n ∈ treeNext T.tree s, f s.length < n :=
  Iff.rfl

end Halbeisen
