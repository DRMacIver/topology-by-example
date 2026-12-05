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
import Halbeisen.Glossary.Ch03
import Halbeisen.Glossary.Ch06
import Halbeisen.Glossary.Ch14
import Halbeisen.Glossary.Ch15
import Halbeisen.Glossary.Ch21
import Halbeisen.Glossary.Ch25

/-!
# Halbeisen glossary, Chapter 27: Laver Forcing

This file gives the glossary of the notions that Chapter 27 introduces before its results: the
strictly increasing finite sequences and the initial-segment relation on them, trees, the next-set
operation, Laver trees and their stems, Laver trees restricted to a filter, Laver forcing and its
restricted versions, the stem and next-set notation for conditions, the order `≤⁰`, the rank function
used for properness, branches through a condition, fronts, and the Fréchet case. Each notion is a
definition in our own words; the bridge lemmas connect it to the Mathlib notion or to Chapter 9 and
Chapter 11 where those exist.

Conventions fixed by the chapter's opening paragraphs and section openings:

* `ω` is `ℕ`. A finite sequence of natural numbers is a Lean `List ℕ`. `|s|` is `s.length`, `s(i)` is
  `s[i]!` for `i < |s|`, and `s⌢n` is `s ++ [n]`.
* `seq^<(ω)` is `seqLT`: the lists whose entries strictly increase.
* The book's `s ≼ t` (`|s| ≤ |t|` and `t|_{|s|} = s`) is `InitSeg s t`, written out literally; the bridge
  `initSeg_iff_isPrefix` identifies it with Mathlib's prefix relation `s <+: t`.
* A tree is a `Set (List ℕ)` contained in `seqLT` and closed under initial segments. The book's
  `next_T(s)` is `nextSet T s : Set ℕ`. A tree `T` with `hT : IsIncTree T` is viewed as a Chapter 25 tree
  (`Descriptive.tree ℕ`) by `hT.toTree`, so that Chapter 25's `splitNodes` (the book's `split(T)`) applies.
* A Laver condition `(s, T)` is a `LaverCondition`: `T` is a Laver tree and `s` is its stem. The
  poset `𝕃 = (L, ≤)` is the type `LaverCondition` with its order instance (a `PartialOrder`, hence a
  `Preorder`). The order is the book's:
  `(s, T) ≤ (s', T')` iff `s ≼ s'` and `T' ⊆ T`, so the larger condition is the stronger one, the
  convention of Chapter 14 on. The book's `p ≤⁰ q` is `zeroLE p q`.
* The restricted forcing `𝕃_F` is `LaverRestricted F` (a subtype of `LaverCondition`, with the inherited
  order). The Fréchet filter `𝓗` is `Filter.cofinite`, and `𝕃_𝓗` is `LaverFrechet`.
* "Free filter `F ⊆ [ω]^ω`" is Chapter 11's `IsFreeFilter`. Mathlib's order on filters is reversed:
  `F ≤ G` means that `F` has more sets, so `F ≤ Filter.cofinite` says that `F` is free.
* `p_t` as a set of nodes is `p.pt t`; as an `𝕃`-condition (for a node `t` of `p`) it is `p.ptCond t`,
  with stem `t` when `t` extends the stem of `p` and equal to `p` otherwise. The book's `q ≥⁰ p_t` is
  `zeroLE (p.ptCond t) q`, and "`p_t ∈ D`" is `p.ptCond t ∈ D`.
* The rank function `rk^p_D` is `laverRank p D : List ℕ → WithTop Ordinal.{0}` (values in `Ω ∪ {∞}`, `∞`
  is `⊤`); `IsLaverRank p D rk` lists its defining properties, including the minimality that the book's
  transfinite induction provides, and `isLaverRank_laverRank` proves that `laverRank p D` has them.
* Open dense sets are Chapter 15's `IsOpenDense`. Forcing notions follow the book's convention that
  `p ≤ q` means `q` is stronger; the book's dense, open and generic notions are those of Chapters 14 and 15.

Notions whose Lean definition leaves out a condition that the book's definition carries are listed in the
companion file `ch27.dropped.json`: `InitSeg` (the book's `≼` is for sequences in `seq^<(ω)`),
`IsLaverTreeRestrictedTo` and `LaverRestricted` (the book's restriction is to a free filter), `laverRank`
and `IsLaverRank` (the book's `D` is open dense, and the rank is only meaningful on the nodes of `p`),
`nextSet` and `LaverCondition.ptCond` (meaningful only at nodes), and the notation `s⌢n` (which lies in
`seq^<(ω)` only when `n` exceeds the entries of `s`).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-! ### Strictly increasing sequences, initial segments and trees -/

/-- Halbeisen 27.D.strictly_increasing_sequences. `seq^<(ω)` is the set of strictly increasing finite
sequences of natural numbers, as Lean lists: a list belongs to it when its entries strictly increase.
new (Mathlib has no such set; the condition is `List.Pairwise (· < ·)`). -/
def seqLT : Set (List ℕ) :=
  {s | s.Pairwise (· < ·)}

/-- Halbeisen 27.D.initial_segment. The book's `s ≼ t`: `|s| ≤ |t|` and `t|_{|s|} = s`, that is, `s` is an
initial segment of `t`. The book states it for `s, t ∈ seq^<(ω)`; here it is defined for all lists, the
restriction being a dropped condition. variant: bridged to Mathlib's prefix relation `s <+: t` by
`initSeg_iff_isPrefix`. -/
def InitSeg (s t : List ℕ) : Prop :=
  s.length ≤ t.length ∧ t.take s.length = s

/-- Halbeisen 27.D.initial_segment (bridge to Mathlib). The book's `s ≼ t` holds exactly when `s` is a
prefix of `t` in Mathlib's sense. variant. -/
theorem initSeg_iff_isPrefix (s t : List ℕ) : InitSeg s t ↔ s <+: t := by
  constructor
  · rintro ⟨-, h⟩
    exact List.prefix_iff_eq_take.mpr h.symm
  · intro h
    exact ⟨h.length_le, (List.prefix_iff_eq_take.mp h).symm⟩

/-- Halbeisen 27.D.initial_segment (basic API). Every list is an initial segment of itself. new. -/
theorem initSeg_refl (s : List ℕ) : InitSeg s s := by
  rw [initSeg_iff_isPrefix]

/-- Halbeisen 27.D.initial_segment (basic API). The initial-segment relation is transitive. new. -/
theorem initSeg_trans {s t u : List ℕ} (h₁ : InitSeg s t) (h₂ : InitSeg t u) : InitSeg s u := by
  rw [initSeg_iff_isPrefix] at h₁ h₂ ⊢
  exact h₁.trans h₂

/-- Halbeisen 27.D.tree. A tree is a set of strictly increasing finite sequences which is closed under
initial segments: `t ∈ T` and `s ≼ t` imply `s ∈ T`. new (Mathlib's `Descriptive.tree` is for all lists
over a type, without the condition `T ⊆ seq^<(ω)`). The name differs from Chapter 12's `IsTree` because this notion also
requires the sequences to be strictly increasing. -/
def IsIncTree (T : Set (List ℕ)) : Prop :=
  T ⊆ seqLT ∧ ∀ t ∈ T, ∀ s, InitSeg s t → s ∈ T

/-- Halbeisen 27.D.next_set. For a set `T` of finite sequences and a sequence `s`, `nextSet T s` is the
set `next_T(s) = {n ∈ ω : s⌢n ∈ T}`, where `s⌢n = s ++ [n]`. new. -/
def nextSet (T : Set (List ℕ)) (s : List ℕ) : Set ℕ :=
  {n | s ++ [n] ∈ T}

/-! ### Laver trees and their stems -/

/-- Halbeisen 27.D.laver_tree. `IsLaverStem T s`: `s` is a stem of `T`. That is, `s ∈ T`, every node of
`T` is comparable with `s` under `≼`, and for every node `t ∈ T` extending `s` the set `next_T(t)` is
infinite. The stem is unique (`isLaverStem_unique`), so this is the book's `stem(T)`. new. -/
def IsLaverStem (T : Set (List ℕ)) (s : List ℕ) : Prop :=
  s ∈ T ∧ (∀ t ∈ T, InitSeg t s ∨ InitSeg s t) ∧ ∀ t ∈ T, InitSeg s t → (nextSet T t).Infinite

/-- Halbeisen 27.D.laver_tree. `IsLaverTree T`: `T` is a tree that has a stem. new. -/
def IsLaverTree (T : Set (List ℕ)) : Prop :=
  IsIncTree T ∧ ∃ s, IsLaverStem T s

/-- Halbeisen 27.D.laver_tree (basic API, the book's `stem(T)` is well defined). If `s ≼ s'` are both
stems of `T`, then `s = s'`. Used below to show that the stem is unique. new. -/
theorem isLaverStem_unique_of_le {T : Set (List ℕ)} {s s' : List ℕ} (hs : IsLaverStem T s)
    (hs' : IsLaverStem T s') (hle : InitSeg s s') : s = s' := by
  by_contra hne
  have hlen : s.length < s'.length := by
    refine lt_of_le_of_ne hle.1 ?_
    intro h
    apply hne
    have h2 := hle.2
    rw [h, List.take_length] at h2
    exact h2.symm
  have hinf : (nextSet T s).Infinite := hs.2.2 s hs.1 (initSeg_refl s)
  have hex : ∃ m ∈ nextSet T s, ¬ InitSeg (s ++ [m]) s' := by
    by_contra hcon
    have hall : ∀ m ∈ nextSet T s, InitSeg (s ++ [m]) s' :=
      fun m hm => by_contra fun hn => hcon ⟨m, hm, hn⟩
    apply hinf
    apply Set.Subsingleton.finite
    intro a ha b hb
    have ha' := (initSeg_iff_isPrefix _ _).mp (hall a ha)
    have hb' := (initSeg_iff_isPrefix _ _).mp (hall b hb)
    have hab : s ++ [a] = s ++ [b] := by
      rcases List.prefix_or_prefix_of_prefix ha' hb' with h | h
      · exact h.eq_of_length (by simp)
      · exact (h.eq_of_length (by simp)).symm
    simpa using hab
  obtain ⟨m, hm, hnP⟩ := hex
  have hmT : s ++ [m] ∈ T := hm
  rcases hs'.2.1 (s ++ [m]) hmT with h | h
  · exact absurd h hnP
  · have hl1 : s'.length ≤ s.length + 1 := by
      have := h.1
      simp at this
      omega
    have hlen' : s'.length = (s ++ [m]).length := by
      simp
      omega
    have heq : s' = s ++ [m] := by
      have h3 := h.2
      rw [hlen', List.take_length] at h3
      exact h3.symm
    apply hnP
    rw [heq]
    exact initSeg_refl _

/-- Halbeisen 27.D.laver_tree (basic API, the book's `stem(T)`). A Laver tree has at most one stem. new. -/
theorem isLaverStem_unique {T : Set (List ℕ)} {s s' : List ℕ} (hs : IsLaverStem T s)
    (hs' : IsLaverStem T s') : s = s' := by
  rcases hs.2.1 s' hs'.1 with h | h
  · exact (isLaverStem_unique_of_le hs' hs h).symm
  · exact isLaverStem_unique_of_le hs hs' h

/-- Halbeisen 27.D.laver_tree_restricted. `IsLaverTreeRestrictedTo F T`: `T` is a Laver tree with stem `s`,
and `next_T(t) ∈ F` for every `t ∈ T` with `s ≼ t`. The book takes `F` to be a free filter `⊆ [ω]^ω`; this
definition is for any filter (a dropped condition, see the dropped file). new. -/
def IsLaverTreeRestrictedTo (F : Filter ℕ) (T : Set (List ℕ)) : Prop :=
  IsLaverTree T ∧ ∃ s, IsLaverStem T s ∧ ∀ t ∈ T, InitSeg s t → nextSet T t ∈ F

/-! ### Laver forcing -/

/-- Halbeisen 27.D.laver_forcing. An `𝕃`-condition is a pair `(s, T)` where `T` is a Laver tree and `s` is
its stem; the fields are `stem` and `tree`. The poset `𝕃 = (L, ≤)` is this type with the order below.
new. -/
structure LaverCondition where
  /-- The stem `s` of the condition: the book's `stem(p)`. -/
  stem : List ℕ
  /-- The Laver tree `T` of the condition. -/
  tree : Set (List ℕ)
  /-- The tree `T` is a tree: it lies in `seq^<(ω)` and is closed under initial segments. -/
  isTree : IsIncTree tree
  /-- The stem `s` is a stem of `T`, so `T` is a Laver tree with stem `s`. -/
  isStem : IsLaverStem tree stem

/-- Halbeisen 27.D.laver_condition_notation. Membership `t ∈ p` means that `t` is a node of the tree of `p`,
the book's `t ∈ p`. new (the membership is the tree's). -/
instance : Membership (List ℕ) LaverCondition where
  mem p t := t ∈ p.tree

/-- Halbeisen 27.D.laver_forcing. The order of Laver forcing: `(s, T) ≤ (s', T')` iff `s ≼ s'` and
`T' ⊆ T`. So `q` is stronger than `p` when `q` has a longer or equal stem and a smaller tree. The order
is antisymmetric (two conditions below each other have the same stem and the same tree), so it is a
partial order; the forcing notions of Chapters 14 and 15 only use the underlying preorder. new. -/
instance : PartialOrder LaverCondition where
  le p q := InitSeg p.stem q.stem ∧ q.tree ⊆ p.tree
  le_refl p := ⟨initSeg_refl _, subset_refl _⟩
  le_trans _ _ _ h₁ h₂ := ⟨initSeg_trans h₁.1 h₂.1, h₂.2.trans h₁.2⟩
  le_antisymm p q h₁ h₂ := by
    have hs : p.stem = q.stem :=
      ((initSeg_iff_isPrefix _ _).mp h₁.1).eq_of_length (le_antisymm h₁.1.1 h₂.1.1)
    have ht : p.tree = q.tree := subset_antisymm h₂.2 h₁.2
    cases p
    cases q
    cases hs
    cases ht
    rfl

/-- Halbeisen 27.D.laver_forcing (basic API). The order of Laver forcing, unfolded. new. -/
theorem LaverCondition.le_iff (p q : LaverCondition) :
    p ≤ q ↔ InitSeg p.stem q.stem ∧ q.tree ⊆ p.tree :=
  Iff.rfl

/-- Halbeisen 27.D.tree (bridge to Chapter 25). A tree in the sense of this chapter, viewed as a tree
of Chapter 25 (`Descriptive.tree ℕ`, closed under removing the last entry), so that Chapter 25's
`splitNodes` and `treeNext` apply to it. new. -/
def IsIncTree.toTree {T : Set (List ℕ)} (hT : IsIncTree T) : Descriptive.tree ℕ :=
  mkTree T fun x a h => hT.2 _ h x ((initSeg_iff_isPrefix _ _).mpr (List.prefix_append x [a]))

/-- Halbeisen 27.D.tree (bridge to Chapter 25). The nodes of `hT.toTree` are the members of `T`. new. -/
theorem IsIncTree.mem_toTree_iff {T : Set (List ℕ)} (hT : IsIncTree T) (x : List ℕ) :
    x ∈ hT.toTree ↔ x ∈ T :=
  Iff.rfl

/-- Halbeisen 27.D.zero_order. `zeroLE p q` is the book's `p ≤⁰ q`: `p ≤ q` and the stems of `p` and `q`
agree. new. -/
def zeroLE (p q : LaverCondition) : Prop :=
  p ≤ q ∧ p.stem = q.stem

/-- Halbeisen 27.D.laver_condition_notation. The book's `next_p(t)`: the set `{n ∈ ω : t⌢n ∈ p}`, which is
`nextSet p.tree t`. new. -/
def LaverCondition.next (p : LaverCondition) (t : List ℕ) : Set ℕ :=
  nextSet p.tree t

/-- Halbeisen 27.D.laver_condition_notation. The book's `p_t = {t' ∈ p : t' ≼ t or t ≼ t'}`, as a set of
nodes. new. -/
def LaverCondition.pt (p : LaverCondition) (t : List ℕ) : Set (List ℕ) :=
  {u | u ∈ p ∧ (InitSeg u t ∨ InitSeg t u)}

open Classical in
/-- Halbeisen 27.D.laver_condition_notation. The stem of `p_t` as used by the book: it is `t` when the stem
of `p` is an initial segment of `t` (then `p_t` is an `𝕃`-condition with stem `t`), and otherwise the stem of
`p` (then `p_t = p`, as the book notes). new. -/
noncomputable def LaverCondition.ptStem (p : LaverCondition) (t : List ℕ) : List ℕ :=
  if InitSeg p.stem t then t else p.stem

/-- Halbeisen 27.D.laver_condition_notation (the book's `p_t` as a condition). For a node `t` of `p` that
extends the stem of `p`, `p.ptCond t` is the `𝕃`-condition with stem `t` and tree `p_t = p.pt t`. For a
node `t` of `p` that is an initial segment of the stem, the book notes `p_t = p`, and `p.ptCond t` is `p`.
When `t` is not a node of `p` the value is the junk value `p`. new. -/
noncomputable def LaverCondition.ptCond (p : LaverCondition) (t : List ℕ) : LaverCondition := by
  classical
  exact if h : t ∈ p ∧ InitSeg p.stem t then
    { stem := t
      tree := p.pt t
      isTree := by
        refine ⟨fun u hu => p.isTree.1 hu.1, fun u hu v hv => ⟨p.isTree.2 u hu.1 v hv, ?_⟩⟩
        rcases hu.2 with hut | htu
        · exact Or.inl (initSeg_trans hv hut)
        · rw [initSeg_iff_isPrefix, initSeg_iff_isPrefix]
          rw [initSeg_iff_isPrefix] at hv htu
          exact List.prefix_or_prefix_of_prefix hv htu
      isStem := by
        refine ⟨⟨h.1, Or.inl (initSeg_refl t)⟩, fun u hu => hu.2, fun u hu htu => ?_⟩
        refine (p.isStem.2.2 u hu.1 (initSeg_trans h.2 htu)).mono fun n hn => ⟨hn, Or.inr ?_⟩
        rw [initSeg_iff_isPrefix] at htu ⊢
        exact htu.trans (List.prefix_append u [n]) }
  else p

/-- Halbeisen 27.D.laver_condition_notation (basic API). For a node `t` of `p` extending the stem of `p`,
`p.ptCond t` has stem `t` and tree `p_t`. new. -/
theorem LaverCondition.ptCond_of_initSeg {p : LaverCondition} {t : List ℕ} (ht : t ∈ p)
    (h : InitSeg p.stem t) : (p.ptCond t).stem = t ∧ (p.ptCond t).tree = p.pt t := by
  unfold LaverCondition.ptCond
  split_ifs with hc
  · exact ⟨rfl, rfl⟩
  · exact absurd ⟨ht, h⟩ hc

/-- Halbeisen 27.D.laver_condition_notation (basic API). When `t` is not a node of `p` extending the stem,
`p.ptCond t` is `p`. new. -/
theorem LaverCondition.ptCond_of_not {p : LaverCondition} {t : List ℕ}
    (h : ¬ (t ∈ p ∧ InitSeg p.stem t)) : p.ptCond t = p := by
  unfold LaverCondition.ptCond
  split_ifs
  rfl

/-- Halbeisen 27.D.rank_function (construction). `laverRankLE p D α` is the set of nodes `t` of `p` with
`rk^p_D(t) ≤ α`, defined by recursion on the ordinal `α`: `t` belongs to it when some `q ∈ D` satisfies
`p_t ≤⁰ q`, or when infinitely many `n ∈ next_p(t)` have `t⌢n` in `laverRankLE p D β` for some `β < α`.
new. -/
def laverRankLE (p : LaverCondition) (D : Set LaverCondition) (α : Ordinal.{0}) : Set (List ℕ) :=
  {t | t ∈ p ∧ ((∃ q ∈ D, zeroLE (p.ptCond t) q) ∨
    {n | n ∈ p.next t ∧ ∃ β, ∃ _ : β < α, t ++ [n] ∈ laverRankLE p D β}.Infinite)}
termination_by α

/-- Halbeisen 27.D.rank_function (construction). The sets `laverRankLE p D α` increase with `α`. new. -/
theorem laverRankLE_mono (p : LaverCondition) (D : Set LaverCondition) {β α : Ordinal.{0}}
    (h : β ≤ α) : laverRankLE p D β ⊆ laverRankLE p D α := by
  intro t ht
  rw [laverRankLE] at ht ⊢
  refine ⟨ht.1, ht.2.imp id fun hi => hi.mono ?_⟩
  rintro n ⟨hn, γ, hγ, hmem⟩
  exact ⟨hn, γ, hγ.trans_le h, hmem⟩

open Classical in
/-- Halbeisen 27.D.rank_function. `laverRank p D` is the book's rank function `rk^p_D`, with values in
`Ω ∪ {∞}` read as `WithTop Ordinal.{0}` (`∞` is `⊤`): `rk^p_D(t)` is the least ordinal `α` with
`t ∈ laverRankLE p D α`, and `⊤` if there is none. It satisfies the book's clauses
(`isLaverRank_laverRank`). The book takes `D` open dense; the definition is for any set `D` of conditions
(a dropped condition, restored by hypothesis). On lists that are not nodes of `p` the value is `⊤`, a junk
value: the book's function is defined only on the nodes of `p`. new. -/
noncomputable def laverRank (p : LaverCondition) (D : Set LaverCondition) (t : List ℕ) :
    WithTop Ordinal.{0} :=
  if ∃ α, t ∈ laverRankLE p D α then
    ((sInf {α | t ∈ laverRankLE p D α} : Ordinal.{0}) : WithTop Ordinal.{0})
  else ⊤

/-- Halbeisen 27.D.rank_function (basic API). `rk^p_D(t) ≤ α` exactly when `t ∈ laverRankLE p D α`. new. -/
theorem laverRank_le_iff (p : LaverCondition) (D : Set LaverCondition) (t : List ℕ)
    (α : Ordinal.{0}) : laverRank p D t ≤ (α : WithTop Ordinal.{0}) ↔ t ∈ laverRankLE p D α := by
  unfold laverRank
  split_ifs with h
  · rw [WithTop.coe_le_coe]
    exact ⟨fun hle => laverRankLE_mono p D hle (csInf_mem (s := {α | t ∈ laverRankLE p D α}) h), fun hm => csInf_le' hm⟩
  · simp only [top_le_iff, WithTop.coe_ne_top, false_iff]
    exact fun hm => h ⟨α, hm⟩

/-- Halbeisen 27.D.rank_function (basic API). `rk^p_D(t) < α` exactly when `t ∈ laverRankLE p D β` for some
`β < α`. new. -/
theorem laverRank_lt_iff (p : LaverCondition) (D : Set LaverCondition) (t : List ℕ)
    (α : Ordinal.{0}) :
    laverRank p D t < (α : WithTop Ordinal.{0}) ↔ ∃ β < α, t ∈ laverRankLE p D β := by
  constructor
  · intro h
    obtain ⟨γ, hγ⟩ := WithTop.ne_top_iff_exists.mp (ne_top_of_lt h)
    refine ⟨γ, ?_, (laverRank_le_iff p D t γ).mp (le_of_eq hγ.symm)⟩
    rw [← hγ] at h
    exact WithTop.coe_lt_coe.mp h
  · rintro ⟨β, hβ, hm⟩
    exact ((laverRank_le_iff p D t β).mpr hm).trans_lt (WithTop.coe_lt_coe.mpr hβ)

/-- Halbeisen 27.D.rank_function. `IsLaverRank p D rk` says that `rk`, on the nodes `t` of `p`, has the
properties by which the book defines `rk^p_D` (values in `Ω ∪ {∞}`, here `WithTop Ordinal.{0}` with `∞` as
`⊤`):
(1) `rk(t) = 0` iff some `q ∈ D` satisfies `p_t ≤⁰ q` (`p_t` is the condition `p.ptCond t`);
(2) if infinitely many `n ∈ next_p(t)` have `rk(t⌢n) < α`, then `rk(t) ≤ α`;
(3) minimality, the content of the book's transfinite induction: if `rk(t) ≤ α`, then `rk(t) = 0` or
infinitely many `n ∈ next_p(t)` have `rk(t⌢n) < α`.
The book's remaining two clauses (an ordinal value is the least `α` with `rk(t) ≤ α`; a value that is no
ordinal is `∞`) hold automatically for values in `WithTop Ordinal.{0}`. Clauses (1)-(3) determine `rk` on
the nodes of `p` by induction on `α`; `laverRank p D` satisfies them (`isLaverRank_laverRank`). The book
takes `D` open dense (a dropped condition). new. -/
def IsLaverRank (p : LaverCondition) (D : Set LaverCondition)
    (rk : List ℕ → WithTop Ordinal.{0}) : Prop :=
  (∀ t ∈ p, rk t = 0 ↔ ∃ q ∈ D, zeroLE (p.ptCond t) q) ∧
  (∀ t ∈ p, ∀ α : Ordinal.{0},
      {n | n ∈ p.next t ∧ rk (t ++ [n]) < (α : WithTop Ordinal.{0})}.Infinite →
        rk t ≤ (α : WithTop Ordinal.{0})) ∧
  (∀ t ∈ p, ∀ α : Ordinal.{0}, rk t ≤ (α : WithTop Ordinal.{0}) →
      rk t = 0 ∨ {n | n ∈ p.next t ∧ rk (t ++ [n]) < (α : WithTop Ordinal.{0})}.Infinite)

/-- Halbeisen 27.D.rank_function (sanity check: the rank function exists). `laverRank p D` has the defining
properties of `rk^p_D`. new. -/
theorem isLaverRank_laverRank (p : LaverCondition) (D : Set LaverCondition) :
    IsLaverRank p D (laverRank p D) := by
  have key : ∀ t ∈ p, ∀ α : Ordinal.{0}, laverRank p D t ≤ (α : WithTop Ordinal.{0}) ↔
      ((∃ q ∈ D, zeroLE (p.ptCond t) q) ∨
        {n | n ∈ p.next t ∧ laverRank p D (t ++ [n]) < (α : WithTop Ordinal.{0})}.Infinite) := by
    intro t ht α
    rw [laverRank_le_iff, laverRankLE]
    simp only [Set.mem_ofPred_eq, laverRank_lt_iff, exists_prop]
    exact ⟨fun h => h.2, fun h => ⟨ht, h⟩⟩
  have hzero : ∀ t ∈ p, laverRank p D t = 0 ↔ ∃ q ∈ D, zeroLE (p.ptCond t) q := by
    intro t ht
    have h0 : laverRank p D t = 0 ↔
        laverRank p D t ≤ ((0 : Ordinal.{0}) : WithTop Ordinal.{0}) := by
      rw [WithTop.coe_zero]
      exact ⟨fun h => h.le, fun h => le_antisymm h (zero_le)⟩
    have he : ¬ (∅ : Set ℕ).Infinite := Set.not_infinite.mpr Set.finite_empty
    rw [h0, key t ht]
    simp only [WithTop.coe_zero, not_lt_zero, and_false, Set.ofPred_false, he, or_false]
  refine ⟨hzero, fun t ht α h => (key t ht α).mpr (Or.inr h), fun t ht α h => ?_⟩
  rcases (key t ht α).mp h with h' | h'
  · exact Or.inl ((hzero t ht).mpr h')
  · exact Or.inr h'

/-- Halbeisen 27.D.branch_through. `restrictSeq η k` is the book's `η|_k`: the first `k` values of `η`, as a
finite sequence. new. -/
def restrictSeq (η : ℕ → ℕ) (k : ℕ) : List ℕ :=
  (List.range k).map η

/-- Halbeisen 27.D.branch_through. `IsBranchThrough p η`: the function `η` is a branch through `p`, that is,
`η|_k` is a node of `p` for every `k`. new. -/
def IsBranchThrough (p : LaverCondition) (η : ℕ → ℕ) : Prop :=
  ∀ k, restrictSeq η k ∈ p

/-- Halbeisen 27.D.front. `IsFront p F`: `F` is a front of `p`. It is a set of nodes of `p`, no member of
which is a proper initial segment of another (the book's `s ⊀ t`), and every branch through `p` meets `F`.
new. -/
def IsFront (p : LaverCondition) (F : Set (List ℕ)) : Prop :=
  F ⊆ p.tree ∧ (∀ s ∈ F, ∀ t ∈ F, ¬ (InitSeg s t ∧ s ≠ t)) ∧
    ∀ η : ℕ → ℕ, IsBranchThrough p η → ∃ k, restrictSeq η k ∈ F

/-- Halbeisen 27.D.laver_forcing_restricted. `LaverRestricted F` is `𝕃_F`: the `𝕃`-conditions `p` such that
`next_p(t) ∈ F` for every node `t` of `p` that extends the stem. The book takes `F` to be a free filter (a
dropped condition, restored by hypothesis). It carries the order inherited from `LaverCondition`. new. -/
abbrev LaverRestricted (F : Filter ℕ) : Type :=
  {p : LaverCondition // ∀ t ∈ p, InitSeg p.stem t → p.next t ∈ F}

/-- Halbeisen 27.D.laver_frechet. `LaverFrechet` is `𝕃_𝓗`: Laver forcing restricted to the Fréchet filter
`𝓗`, which is Mathlib's `Filter.cofinite`. new. -/
abbrev LaverFrechet : Type :=
  LaverRestricted Filter.cofinite

/-- Halbeisen 27.D.laver_tree_restricted (bridge). A condition `p` is an `𝕃_F`-condition exactly when its tree
is a Laver tree restricted to `F`. new. -/
theorem laverRestricted_iff (F : Filter ℕ) (p : LaverCondition) :
    (∀ t ∈ p, InitSeg p.stem t → p.next t ∈ F) ↔ IsLaverTreeRestrictedTo F p.tree := by
  constructor
  · intro h
    exact ⟨⟨p.isTree, p.stem, p.isStem⟩, p.stem, p.isStem, h⟩
  · rintro ⟨-, s, hs, h⟩ t ht hst
    have hs_eq : s = p.stem := isLaverStem_unique hs p.isStem
    rw [hs_eq] at h
    exact h t ht hst

/-- Halbeisen 27.D.laver_frechet (basic API). The Fréchet filter `Filter.cofinite` is free: its members are
infinite and it contains every cofinite set. Chapter 11's `IsFreeFilter`. new. -/
theorem isFreeFilter_cofinite : IsFreeFilter Filter.cofinite := by
  refine ⟨?_, le_refl _⟩
  intro x hx hfin
  have hc : xᶜ.Finite := Filter.mem_cofinite.mp hx
  have hu : (x ∪ xᶜ).Finite := hfin.union hc
  rw [Set.union_compl_self] at hu
  exact Set.infinite_univ hu

end Halbeisen
