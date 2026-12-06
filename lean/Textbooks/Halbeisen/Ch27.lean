/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05
import Halbeisen.Glossary.Ch26
import Halbeisen.Glossary.Ch27
import Halbeisen.Ch11.Part1

/-!
# `Halbeisen.Ch27`

This module consolidates 12 items of the library, each in its own section, in dependency order:

* `Halbeisen.Ch27.S_stem_nodes_splitting`: Halbeisen 27.S.stem_nodes_splitting: nodes above the stem of a Laver tree are splitting nodes
* `Halbeisen.Ch27.S_next_inclusion_order`: Halbeisen 27.S.next_inclusion_order: successor sets shrink along the order of Laver forcing
* `Halbeisen.Ch27.I27_0`: Halbeisen 27.0: restricted Laver forcing is σ-centred
* `Halbeisen.Ch27.S_restricted_laver_proper`: Halbeisen 27.S.restricted_laver_proper: restricted Laver forcing satisfies the countable chain condition
* `Halbeisen.Ch27.S_pt_equals_p_above_stem`: Halbeisen 27.S.pt_equals_p_above_stem: the restriction of a Laver condition below its stem
* `Halbeisen.Ch27.I27_2`: Halbeisen 27.2: the rank of a node above the stem is never infinite
* `Halbeisen.Ch27.I27_3`: Halbeisen 27.3: ranks below ω₁ and a condition whose branches meet the dense set
* `Halbeisen.Ch27.I27_4`: Halbeisen 27.4: fronts inside countably many open dense sets
* `Halbeisen.Ch27.I27_6`: Halbeisen 27.6: Mathias forcing for a Ramsey ultrafilter and restricted Laver forcing are equivalent
* `Halbeisen.Ch27.I27_10`: Halbeisen 27.10: a tail-splitting family indexed by ω₁ under CH
* `Halbeisen.Ch27.RR196`: Halbeisen, Related Result 196: Laver forcing and Borel's conjecture
* `Halbeisen.Ch27.RR203`: Halbeisen, Related Result 203: clubs and stationary sets

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section S_stem_nodes_splitting

/-!
## Halbeisen 27.S.stem_nodes_splitting: nodes above the stem of a Laver tree are splitting nodes

This file states the remark from Chapter 27 that, for a Laver tree with stem `s`, every node of the tree that
extends `s` is a splitting node. The tree is a set of strictly increasing finite sequences in the sense of the
glossary (`IsLaverTree`), and the stem is the glossary's `IsLaverStem`. The splitting nodes are the glossary's
`splitNodes` (Chapter 25's `split(T)`), applied to the Chapter 25 tree `hT.1.toTree` that the glossary builds
from the Laver tree. No hypothesis is added and no condition is dropped. The item has no deferred parts.
-/

namespace Halbeisen

open Set

/-- Halbeisen 27.S.stem_nodes_splitting. If `s` is the stem of a Laver tree `T`, then every node `t` of `T`
extending `s` is a splitting node of `T`. -/
theorem splitNodes_of_isLaverStem_initSeg {T : Set (List ℕ)} {s : List ℕ} (hT : IsLaverTree T)
    (hs : IsLaverStem T s) {t : List ℕ} (ht : t ∈ T) (hst : InitSeg s t) :
    t ∈ splitNodes hT.1.toTree := by
  have hinf : (nextSet T t).Infinite := hs.2.2 t ht hst
  have hnext : treeNext hT.1.toTree t = nextSet T t := by
    ext n
    rw [mem_treeNext_iff]
    rfl
  have hinj : InjOn (fun n : ℕ => t ++ [n]) (treeNext hT.1.toTree t) := by
    intro a _ b _ h
    simpa using h
  rw [mem_splitNodes_iff_infinite]
  refine ⟨(hT.1.mem_toTree_iff t).2 ht, ?_⟩
  rw [treeSucc_eq_image, hnext]
  exact Set.Infinite.image hinj (hnext ▸ hinf)

end Halbeisen

end S_stem_nodes_splitting

section S_next_inclusion_order

/-!
## Halbeisen 27.S.next_inclusion_order: successor sets shrink along the order of Laver forcing

This item is a remark on the order of Laver forcing. If a condition `q` is stronger than `p`, then for
every node `t` of the tree of `q` the set of successors of `t` in the tree of `q` is contained in the
set of successors of `t` in the tree of `p`. The Lean statement uses the glossary's `LaverCondition`,
its order and its successor-set operation `LaverCondition.next`, which is `nextSet` of the tree. The
nodes of `q` are nodes of `p` (because `q.tree ⊆ p.tree`), so the successor sets are meaningful. The
book omits the proof as obvious; here it is a direct unfolding of the order, since the tree of `q` is
contained in the tree of `p`.

No deferred parts. No degenerate-case hypothesis is added, and no Cited, Related Result or Unproved
proposition is used.
-/

namespace Halbeisen

/-- Halbeisen 27.S.next_inclusion_order. If `p ≤ q` in Laver forcing, so that `q` is the stronger
condition, then for every node `t` of `q` the successor set of `t` in `q` is contained in the successor
set of `t` in `p`. -/
theorem laver_next_subset_of_le (p q : LaverCondition) (hpq : p ≤ q) (t : List ℕ) (ht : t ∈ q) :
    q.next t ⊆ p.next t := by
  -- The successor of `t` in `q` is a one-step extension `t ++ [n]` lying in `q.tree`, which is
  -- contained in `p.tree` because `q` is stronger. The node `t` is also a node of `p`, so both
  -- successor sets are taken at a node of their tree.
  have hsub : q.tree ⊆ p.tree := ((LaverCondition.le_iff p q).mp hpq).2
  have _htp : t ∈ p.tree := hsub ht
  intro n hn
  exact hsub hn

end Halbeisen

end S_next_inclusion_order

section I27_0

/-!
## Halbeisen 27.0: restricted Laver forcing is σ-centred

For a free filter `F` on `ℕ`, the restricted Laver forcing `𝕃_F` (the type `LaverRestricted F`, with the
order inherited from the Laver conditions) is a countable union of centred sets. The proof shows that two
conditions with the same stem have a common extension in `𝕃_F`, because the intersection of their trees is
again a Laver tree restricted to `F`; the stems are countably many. The book's hypothesis that `F` is a free
filter is carried by `IsFreeFilter F`, which contains the condition `F ⊆ [ω]^ω`.

This item has no deferred parts.
-/

namespace Halbeisen

/-- Members of a free filter are infinite. -/
private lemma infinite_of_mem_free_I27_0 {F : Filter ℕ} (hF : IsFreeFilter F) {A : Set ℕ} (hA : A ∈ F) :
    A.Infinite :=
  ((isFreeFilter_iff F).mp hF).1 A hA

/-- The successor set of a strictly increasing sequence is cofinite, hence in a free filter: its
complement lies below the entries of the sequence. -/
private lemma nextSet_seqLT_mem {F : Filter ℕ} (hF : IsFreeFilter F) (t : List ℕ) (ht : t ∈ seqLT) :
    nextSet seqLT t ∈ F := by
  apply ((isFreeFilter_iff F).mp hF).2
  have hfin : ({x | x ∈ t.toFinset} : Set ℕ).Finite := t.toFinset.finite_toSet
  apply (hfin.biUnion fun x _ => Set.finite_Iic x).subset
  intro n hn
  by_contra hcon
  apply hn
  show t ++ [n] ∈ seqLT
  refine List.pairwise_append.mpr ⟨ht, List.pairwise_singleton _ _, fun a ha b hb => ?_⟩
  rw [List.mem_singleton] at hb
  subst hb
  rcases lt_or_ge a b with h | h
  · exact h
  · exact absurd (Set.mem_iUnion₂.mpr ⟨a, by simpa using ha, h⟩) hcon

/-- The sequence with empty stem and all strictly increasing sequences as nodes is a condition of
`𝕃_F`, the top condition. -/
private def topCond {F : Filter ℕ} (hF : IsFreeFilter F) : LaverRestricted F :=
  ⟨{ stem := []
     tree := seqLT
     isTree := ⟨subset_rfl, fun t ht u hu => by
       have hsub : List.Sublist u t := by
         have := List.take_sublist u.length t
         rw [hu.2] at this
         exact this
       exact ht.sublist hsub⟩
     isStem := ⟨List.Pairwise.nil, fun t _ => Or.inr ⟨by simp, by simp⟩,
       fun t ht _ => infinite_of_mem_free_I27_0 hF (nextSet_seqLT_mem hF t ht)⟩ },
   fun t ht _ => nextSet_seqLT_mem hF t ht⟩

/-- Two or more conditions with the same stem have a common extension in `𝕃_F`: the intersection of
their trees is a Laver tree with that stem, and its successor sets are intersections of finitely many
members of `F`. -/
private lemma exists_common_extension {F : Filter ℕ} (hF : IsFreeFilter F) (G : Finset (LaverRestricted F))
    (hne : G.Nonempty) (s : List ℕ) (hs : ∀ q ∈ G, q.1.stem = s) :
    ∃ p : LaverRestricted F, ∀ q ∈ G, q ≤ p := by
  obtain ⟨q0, hq0⟩ := hne
  have memT : ∀ t, t ∈ (⋂ q ∈ G, q.1.tree) ↔ ∀ q ∈ G, t ∈ q.1.tree := by
    intro t
    simp
  have hseqT : (⋂ q ∈ G, q.1.tree) ⊆ seqLT := fun t ht => q0.1.isTree.1 ((memT t).mp ht q0 hq0)
  have hcl : ∀ t ∈ (⋂ q ∈ G, q.1.tree), ∀ u, InitSeg u t → u ∈ (⋂ q ∈ G, q.1.tree) := fun t ht u hu =>
    (memT u).mpr fun q hq => q.1.isTree.2 t ((memT t).mp ht q hq) u hu
  have hs0 : s ∈ (⋂ q ∈ G, q.1.tree) := (memT s).mpr fun q hq => by
    have h := q.1.isStem.1
    rw [hs q hq] at h
    exact h
  have hcomp : ∀ t ∈ (⋂ q ∈ G, q.1.tree), InitSeg t s ∨ InitSeg s t := fun t ht => by
    have h := q0.1.isStem.2.1 t ((memT t).mp ht q0 hq0)
    rw [hs q0 hq0] at h
    exact h
  have hmemF : ∀ t ∈ (⋂ q ∈ G, q.1.tree), InitSeg s t → nextSet (⋂ q ∈ G, q.1.tree) t ∈ F := by
    intro t ht hst
    have hEq : nextSet (⋂ q ∈ G, q.1.tree) t = ⋂ q ∈ (G : Set (LaverRestricted F)), nextSet q.1.tree t := by
      ext n
      simp [nextSet, memT]
    rw [hEq, Filter.biInter_mem G.finite_toSet]
    intro q hq
    have hq' : q ∈ G := Finset.mem_coe.mp hq
    have hstem : InitSeg q.1.stem t := by
      rw [hs q hq']
      exact hst
    exact q.2 t ((memT t).mp ht q hq') hstem
  let C : LaverCondition :=
    { stem := s
      tree := ⋂ q ∈ G, q.1.tree
      isTree := ⟨hseqT, hcl⟩
      isStem := ⟨hs0, hcomp, fun t ht hst => infinite_of_mem_free_I27_0 hF (hmemF t ht hst)⟩ }
  refine ⟨⟨C, fun t ht hst => hmemF t ht hst⟩, fun q hq => ?_⟩
  refine (LaverCondition.le_iff _ _).mpr ⟨?_, fun t ht => (memT t).mp ht q hq⟩
  show InitSeg q.1.stem s
  rw [hs q hq]
  exact initSeg_refl s

/-- Halbeisen 27.0. For every free filter `F`, the restricted Laver forcing `𝕃_F` is σ-centred. -/
theorem laverRestricted_isSigmaCentred (F : Filter ℕ) (hF : IsFreeFilter F) :
    IsSigmaCentred (LaverRestricted F) := by
  refine ⟨Set.range (fun s : List ℕ => {p : LaverRestricted F | p.1.stem = s}), Set.countable_range _,
    ?_, ?_⟩
  · rintro c ⟨s, rfl⟩ G hG
    have hs : ∀ q ∈ G, q.1.stem = s := fun q hq => hG (Finset.mem_coe.mpr hq)
    rcases G.eq_empty_or_nonempty with rfl | hne
    · exact ⟨topCond hF, by simp⟩
    · exact exists_common_extension hF G hne s hs
  · exact Set.eq_univ_of_forall fun p => ⟨_, ⟨p.1.stem, rfl⟩, rfl⟩

end Halbeisen

end I27_0

section S_restricted_laver_proper

/-!
## Halbeisen 27.S.restricted_laver_proper: restricted Laver forcing satisfies the countable chain condition

The item recalls that, for a free filter `F`, the restricted Laver forcing `𝕃_F` is σ-centred (the recalled fact
is Fact 27.0 and is not restated here), and that σ-centred forcing notions satisfy the countable chain condition
and are therefore proper. The in-scope claim is that `LaverRestricted F` satisfies the countable chain condition
(the glossary predicate `CCC`) for every free filter `F`. The freeness of `F` is the restored condition
`IsFreeFilter F`, which the glossary notion `LaverRestricted` drops.

The proof does not go through σ-centredness. Two conditions with the same stem have a common extension: the
intersection of their trees is a tree with that stem, and each of its successor sets is an intersection of two
members of `F`, hence infinite because `F` is free. So in a forcing antichain distinct members have distinct
stems, and the stems form a countable set of finite sequences.

Left out of this statement: the properness of `𝕃_F` for every free filter `F`, and the properness of the
unrestricted poset of conditions. Both are model-theoretic statements, phrased in terms of generic objects and
of countable elementary substructures, and are deferred (class DEFERRED_META).
-/

namespace Halbeisen

/-- Two conditions of `𝕃_F` with the same stem have a common extension in `𝕃_F`. The stem is shared, and the
tree of the extension is the intersection of the two trees. Each node of that intersection that extends the
stem has successor set equal to the intersection of two members of `F`, which is again a member of `F` and
hence infinite, because `F` is free. -/
private theorem laverRestricted_compatible_of_stem_eq (F : Filter ℕ) (hF : IsFreeFilter F)
    (p q : LaverRestricted F) (hpq : p.1.stem = q.1.stem) :
    Compatible (· ≤ ·) p q := by
  obtain ⟨p, hp⟩ := p
  obtain ⟨q, hq⟩ := q
  have hsq : p.stem ∈ q.tree := by
    rw [hpq]
    exact q.isStem.1
  have hTree : IsIncTree (p.tree ∩ q.tree) :=
    ⟨fun t ht => p.isTree.1 ht.1,
      fun t ht v hv => ⟨p.isTree.2 t ht.1 v hv, q.isTree.2 t ht.2 v hv⟩⟩
  have hnext : ∀ t ∈ p.tree ∩ q.tree, InitSeg p.stem t → nextSet (p.tree ∩ q.tree) t ∈ F := by
    intro t ht hst
    have hst' : InitSeg q.stem t := by
      rw [← hpq]
      exact hst
    have hEq : nextSet (p.tree ∩ q.tree) t = p.next t ∩ q.next t := Set.ext fun n => Iff.rfl
    rw [hEq]
    exact Filter.inter_mem (hp t ht.1 hst) (hq t ht.2 hst')
  have hStem : IsLaverStem (p.tree ∩ q.tree) p.stem := by
    refine ⟨⟨p.isStem.1, hsq⟩, fun t ht => p.isStem.2.1 t ht.1, fun t ht hst => ?_⟩
    exact hF.1 _ (hnext t ht hst)
  have hRes : ∀ t ∈ p.tree ∩ q.tree, InitSeg p.stem t → nextSet (p.tree ∩ q.tree) t ∈ F := hnext
  refine ⟨⟨LaverCondition.mk p.stem (p.tree ∩ q.tree) hTree hStem, hRes⟩, ?_, ?_⟩
  · show InitSeg p.stem p.stem ∧ p.tree ∩ q.tree ⊆ p.tree
    exact ⟨initSeg_refl _, Set.inter_subset_left⟩
  · show InitSeg q.stem p.stem ∧ p.tree ∩ q.tree ⊆ q.tree
    refine ⟨?_, Set.inter_subset_right⟩
    rw [hpq]
    exact initSeg_refl _

/-- Halbeisen 27.S.restricted_laver_proper. For every free filter `F`, the restricted Laver forcing `𝕃_F`
satisfies the countable chain condition. -/
theorem laverRestricted_ccc (F : Filter ℕ) (hF : IsFreeFilter F) :
    CCC (LaverRestricted F) := by
  intro A hA
  have hinj : Set.InjOn (fun p : LaverRestricted F => p.1.stem) A := by
    intro p hp q hq hpq
    by_contra hne
    exact hA p hp q hq hne (laverRestricted_compatible_of_stem_eq F hF p q hpq)
  exact Set.MapsTo.countable_of_injOn (Set.mapsTo_univ _ _) hinj Set.countable_univ

end Halbeisen

end S_restricted_laver_proper

section S_pt_equals_p_above_stem

/-!
## Halbeisen 27.S.pt_equals_p_above_stem: the restriction of a Laver condition below its stem

Halbeisen 27.S.pt_equals_p_above_stem is a remark in the proof section on the properness of Laver forcing. It says
that when a node `t` of a Laver condition `p` is an initial segment of the stem of `p`, the restriction `p_t` of `p`
to `t` is `p` itself. We state it twice: once for the set of nodes `p_t` (`LaverCondition.pt`), and once for the
restriction as an `𝕃`-condition (`LaverCondition.ptCond`), where the book's identity `p_t = p` is read as equality of
conditions. Both statements take `t ∈ p` as a hypothesis, following the glossary's restoration condition for `p_t`.
That hypothesis is redundant, since the stem of `p` is a node of `p` and nodes are closed under initial segments.
The proofs compare the nodes of `p` with the stem: every node of `p` is comparable with the stem, and `t` is an
initial segment of the stem, so every node of `p` is comparable with `t`. The second statement follows from the
first, since the stem of `p_t` then agrees with the stem of `p`.
-/

namespace Halbeisen

/-- Two lists that are initial segments of each other are equal. -/
private theorem initSeg_antisymm'_S_pt_equals_p_above_stem {s t : List ℕ} (h₁ : InitSeg s t) (h₂ : InitSeg t s) : s = t := by
  have h₁' := (initSeg_iff_isPrefix _ _).mp h₁
  have h₂' := (initSeg_iff_isPrefix _ _).mp h₂
  exact h₁'.eq_of_length (le_antisymm h₁'.length_le h₂'.length_le)

/-- Two Laver conditions with equal stems and equal trees are equal. -/
private theorem laverCondition_ext' {p q : LaverCondition} (hs : p.stem = q.stem) (ht : p.tree = q.tree) :
    p = q := by
  cases p
  cases q
  cases hs
  cases ht
  rfl

/-- Halbeisen 27.S.pt_equals_p_above_stem. If a node `t` of a Laver condition `p` is an initial segment of the
stem of `p`, then the set of nodes `p_t` of `p` is the whole tree of `p`. -/
theorem pt_eq_tree_of_initSeg_stem (p : LaverCondition) (t : List ℕ) (ht : t ∈ p)
    (hts : InitSeg t p.stem) : p.pt t = p.tree := by
  have _ht' : t ∈ p := ht
  ext u
  constructor
  · intro hu
    exact hu.1
  · intro hu
    refine ⟨hu, ?_⟩
    rcases p.isStem.2.1 u hu with h | h
    · have h₁ := (initSeg_iff_isPrefix _ _).mp h
      have h₂ := (initSeg_iff_isPrefix _ _).mp hts
      rcases List.prefix_or_prefix_of_prefix h₁ h₂ with h₃ | h₃
      · exact Or.inl ((initSeg_iff_isPrefix _ _).mpr h₃)
      · exact Or.inr ((initSeg_iff_isPrefix _ _).mpr h₃)
    · exact Or.inr (initSeg_trans hts h)

/-- Halbeisen 27.S.pt_equals_p_above_stem. If a node `t` of a Laver condition `p` is an initial segment of the
stem of `p`, then the restriction of `p` to `t`, as a Laver condition, is `p`. -/
theorem ptCond_eq_self_of_initSeg_stem (p : LaverCondition) (t : List ℕ) (ht : t ∈ p)
    (hts : InitSeg t p.stem) : p.ptCond t = p := by
  have hpt := pt_eq_tree_of_initSeg_stem p t ht hts
  unfold LaverCondition.ptCond
  split_ifs with hc
  · exact laverCondition_ext' (initSeg_antisymm'_S_pt_equals_p_above_stem hts hc.2) hpt
  · rfl

end Halbeisen

end S_pt_equals_p_above_stem

section I27_2

/-!
## Halbeisen 27.2: the rank of a node above the stem is never infinite

For an open dense set `D` of Laver conditions, every Laver condition `p`, and every node `t` of `p` that
extends the stem of `p`, the rank `rk^p_D(t)` is an ordinal rather than `∞`. The Lean statement takes
`D` open dense as the hypothesis `IsOpenDense D`, which the book's wording carries, and restricts the
node `t` to lie in `p` and to extend `p.stem`, since the rank is only meaningful on the nodes of `p`.
The value `∞` is the top element `⊤` of `WithTop Ordinal.{0}`.

The proof is by contradiction. Suppose the rank of `t` is `∞`. The nodes of `p` that are comparable with
`t` and whose ranks all stay infinite along the way from `t` form a Laver condition `p'` with stem `t`.
Density of `D` gives a stronger condition `q ∈ D`. The stem of `q` lies in the tree of `p'` and so has
rank `∞`, but `q` witnesses that its rank is `0`, a contradiction.

This item has no deferred parts.
-/

namespace Halbeisen

/-- Helper for 27.2: if `v` is an initial segment of `u`, then the first `k` entries of `u` and `v` agree
for every `k` up to the length of `v`. -/
private lemma take_eq_of_initSeg {v u : List ℕ} (hv : InitSeg v u) {k : ℕ} (hk : k ≤ v.length) :
    u.take k = v.take k := by
  have h := hv.2
  calc u.take k = (u.take v.length).take k := by rw [List.take_take, min_eq_left hk]
    _ = v.take k := by rw [h]

/-- Helper for 27.2: initial segments are antisymmetric. -/
private lemma initSeg_antisymm'_I27_2 {a b : List ℕ} (h₁ : InitSeg a b) (h₂ : InitSeg b a) : a = b := by
  have hl : a.length = b.length := le_antisymm h₁.1 h₂.1
  have h := h₁.2
  rw [hl, List.take_length] at h
  exact h.symm

/-- Helper for 27.2: if a node `u` of `p` extending the stem has infinite rank, then infinitely many of its
children have infinite rank. Proof: otherwise the children of finite rank form an infinite set, their ranks
are bounded by a single ordinal, and then the rank of `u` is an ordinal. -/
private lemma nextTop_infinite (p : LaverCondition) (D : Set LaverCondition) {u : List ℕ}
    (hu : u ∈ p) (hst : InitSeg p.stem u) (htop : laverRank p D u = ⊤) :
    {n | n ∈ p.next u ∧ laverRank p D (u ++ [n]) = ⊤}.Infinite := by
  by_contra hfin
  rw [Set.not_infinite] at hfin
  have hnext : (p.next u).Infinite := p.isStem.2.2 u hu hst
  have hC : (p.next u \ {n | n ∈ p.next u ∧ laverRank p D (u ++ [n]) = ⊤}).Infinite :=
    hnext.sdiff hfin
  have hex : ∀ n ∈ p.next u \ {n | n ∈ p.next u ∧ laverRank p D (u ++ [n]) = ⊤},
      ∃ a : Ordinal.{0}, ((a : Ordinal.{0}) : WithTop Ordinal.{0}) = laverRank p D (u ++ [n]) := by
    intro n hn
    have hne : laverRank p D (u ++ [n]) ≠ ⊤ := fun h => hn.2 ⟨hn.1, h⟩
    exact WithTop.ne_top_iff_exists.mp hne
  choose! o ho using hex
  obtain ⟨β, hβ⟩ := (Ordinal.bddAbove_of_small (s := Set.range o))
  have hsub : p.next u \ {n | n ∈ p.next u ∧ laverRank p D (u ++ [n]) = ⊤} ⊆
      {n | n ∈ p.next u ∧ laverRank p D (u ++ [n]) < ((Order.succ β : Ordinal.{0}) : WithTop Ordinal.{0})} := by
    intro n hn
    refine ⟨hn.1, ?_⟩
    rw [← ho n hn, WithTop.coe_lt_coe]
    exact Order.lt_succ_of_le (hβ (Set.mem_range_self n))
  have hle := (isLaverRank_laverRank p D).2.1 u hu (Order.succ β) (Set.Infinite.mono hsub hC)
  rw [htop] at hle
  simp at hle

/-- Helper for 27.2: the pruned tree `T_t` of the book, of the nodes of `p` that are initial segments of `t`,
together with those nodes that extend `t` and whose ranks are infinite at every length from `t` on. -/
private noncomputable def cutTree (p : LaverCondition) (D : Set LaverCondition) (t : List ℕ) :
    Set (List ℕ) :=
  {u | u ∈ p.tree ∧ (InitSeg u t ∨
    (InitSeg t u ∧ ∀ k, t.length ≤ k → k ≤ u.length → laverRank p D (u.take k) = ⊤))}

/-- Helper for 27.2: unfolding the membership in `cutTree`. -/
private lemma mem_cutTree {p : LaverCondition} {D : Set LaverCondition} {t u : List ℕ} :
    u ∈ cutTree p D t ↔ u ∈ p.tree ∧ (InitSeg u t ∨
      (InitSeg t u ∧ ∀ k, t.length ≤ k → k ≤ u.length → laverRank p D (u.take k) = ⊤)) :=
  Iff.rfl

/-- Helper for 27.2: a node of `cutTree` extending `t` has all its initial segments of length at least
`|t|` of infinite rank. -/
private lemma cutTree_range {p : LaverCondition} {D : Set LaverCondition} {t u : List ℕ}
    (htop : laverRank p D t = ⊤) (hu : u ∈ cutTree p D t) (htu : InitSeg t u) :
    ∀ k, t.length ≤ k → k ≤ u.length → laverRank p D (u.take k) = ⊤ := by
  intro k hk1 hk2
  obtain ⟨_, hcase⟩ := mem_cutTree.1 hu
  rcases hcase with hA | hB
  · have hut : u = t := initSeg_antisymm'_I27_2 hA htu
    have hlen : k = t.length := by
      rw [hut] at hk2
      omega
    rw [hlen, hut, List.take_length]
    exact htop
  · exact hB.2 k hk1 hk2

/-- Helper for 27.2: a node of `cutTree` extending `t` has infinite rank. -/
private lemma cutTree_top {p : LaverCondition} {D : Set LaverCondition} {t u : List ℕ}
    (htop : laverRank p D t = ⊤) (hu : u ∈ cutTree p D t) (htu : InitSeg t u) :
    laverRank p D u = ⊤ := by
  have h := cutTree_range htop hu htu u.length htu.1 le_rfl
  rwa [List.take_length] at h

/-- Helper for 27.2: `cutTree` is a tree in the sense of this chapter. -/
private lemma cutTree_isIncTree {p : LaverCondition} {D : Set LaverCondition} {t : List ℕ} :
    IsIncTree (cutTree p D t) := by
  refine ⟨fun u hu => p.isTree.1 (mem_cutTree.1 hu).1, fun u hu v hv => ?_⟩
  obtain ⟨hup, hcase⟩ := mem_cutTree.1 hu
  have hvp : v ∈ p.tree := p.isTree.2 u hup v hv
  rcases hcase with hA | ⟨hB, hR⟩
  · exact mem_cutTree.2 ⟨hvp, Or.inl (initSeg_trans hv hA)⟩
  · have hpre : v <+: t ∨ t <+: v :=
      List.prefix_or_prefix_of_prefix ((initSeg_iff_isPrefix _ _).mp hv)
        ((initSeg_iff_isPrefix _ _).mp hB)
    rcases hpre with h1 | h1
    · exact mem_cutTree.2 ⟨hvp, Or.inl ((initSeg_iff_isPrefix _ _).mpr h1)⟩
    · refine mem_cutTree.2 ⟨hvp, Or.inr ⟨(initSeg_iff_isPrefix _ _).mpr h1, fun k hk1 hk2 => ?_⟩⟩
      rw [← take_eq_of_initSeg hv hk2]
      exact hR k hk1 (hk2.trans hv.1)

/-- Helper for 27.2: `cutTree` has `t` as a stem, when `t` is a node of `p` extending the stem of `p` whose
rank is infinite. -/
private lemma cutTree_isLaverStem {p : LaverCondition} {D : Set LaverCondition} {t : List ℕ}
    (ht : t ∈ p) (hst : InitSeg p.stem t) (htop : laverRank p D t = ⊤) :
    IsLaverStem (cutTree p D t) t := by
  refine ⟨mem_cutTree.2 ⟨ht, Or.inl (initSeg_refl t)⟩, fun u hu => ?_, fun u hu htu => ?_⟩
  · rcases (mem_cutTree.1 hu).2 with hA | hB
    · exact Or.inl hA
    · exact Or.inr hB.1
  · have hup : InitSeg p.stem u := initSeg_trans hst htu
    have hutop := cutTree_top htop hu htu
    refine Set.Infinite.mono ?_ (nextTop_infinite p D (mem_cutTree.1 hu).1 hup hutop)
    intro n hn
    show u ++ [n] ∈ cutTree p D t
    have hun : InitSeg u (u ++ [n]) := (initSeg_iff_isPrefix _ _).mpr (List.prefix_append u [n])
    refine mem_cutTree.2 ⟨hn.1, Or.inr ⟨initSeg_trans htu hun, fun k hk1 hk2 => ?_⟩⟩
    have hlen : (u ++ [n]).length = u.length + 1 := by simp
    by_cases hk : k ≤ u.length
    · rw [List.take_append_of_le_length hk]
      exact cutTree_range htop hu htu k hk1 hk
    · have hk' : k = (u ++ [n]).length := by omega
      rw [hk', List.take_length]
      exact hn.2

/-- Halbeisen 27.2. For every open dense set `D` of Laver conditions, every Laver condition `p`, and every
node `t` of `p` extending the stem of `p`, the rank `laverRank p D t` is not `∞`. -/
theorem laverRank_ne_top_of_stem_le (D : Set LaverCondition) (hD : IsOpenDense D)
    (p : LaverCondition) (t : List ℕ) (ht : t ∈ p) (hst : InitSeg p.stem t) :
    laverRank p D t ≠ ⊤ := by
  intro htop
  let p' : LaverCondition :=
    { stem := t
      tree := cutTree p D t
      isTree := cutTree_isIncTree
      isStem := cutTree_isLaverStem ht hst htop }
  obtain ⟨q, hqD, hle⟩ := hD.2 p'
  have hq0p' : q.stem ∈ cutTree p D t := hle.2 q.isStem.1
  have hq0top : laverRank p D q.stem = ⊤ := by
    obtain ⟨_, hcase⟩ := mem_cutTree.1 hq0p'
    rcases hcase with hA | ⟨_, hR⟩
    · have heq : q.stem = t := initSeg_antisymm'_I27_2 hA hle.1
      rw [heq]
      exact htop
    · have h := hR q.stem.length hle.1.1 le_rfl
      rwa [List.take_length] at h
  have hmemq : q.stem ∈ p.tree := (mem_cutTree.1 hq0p').1
  have hstq : InitSeg p.stem q.stem := initSeg_trans hst hle.1
  have hzero : laverRank p D q.stem = 0 := by
    refine ((isLaverRank_laverRank p D).1 q.stem hmemq).mpr ⟨q, hqD, ?_⟩
    have hpt := LaverCondition.ptCond_of_initSeg hmemq hstq
    unfold zeroLE
    refine ⟨?_, hpt.1⟩
    rw [LaverCondition.le_iff]
    refine ⟨by rw [hpt.1]; exact initSeg_refl _, ?_⟩
    rw [hpt.2]
    intro u hu
    show u ∈ p.tree ∧ (InitSeg u q.stem ∨ InitSeg q.stem u)
    exact ⟨(mem_cutTree.1 (hle.2 hu)).1, q.isStem.2.1 u hu⟩
  rw [hzero] at hq0top
  simp at hq0top

end Halbeisen

end I27_2

section I27_3

/-!
## Halbeisen 27.3: ranks below ω₁ and a condition whose branches meet the dense set

The item has two claims, both about an open dense set `D` of Laver conditions and a Laver condition `p` with
stem `s`. First, every node `t` of `p` extending `s` has rank `rk^p_D(t)` below `ω₁`. Second, there is a
condition `p̄` with `p ≤⁰ p̄` such that every branch through `p̄` has an initial segment `η|k` whose condition
`p̄_{η|k}` is `≤⁰` some member of `D`. Both are stated for the glossary's `laverRank`, `zeroLE`, `ptCond`,
`restrictSeq` and `IsBranchThrough`, with `ω₁` as `Ordinal.omega 1`. The ranks take values in
`WithTop Ordinal.{0}`, so the first claim is a strict comparison in that order.

Restored condition (glossary dropped list, `laverRank`): the book takes `D` to be open dense, so both claims
carry the hypothesis `hD : IsOpenDense D`. The rank is defined only on the nodes of `p`, so the first claim
quantifies over nodes `t ∈ p` extending the stem. The index `η|k` in the second claim is a node of `p̄`
because `η` is a branch through `p̄`. As in the book, `k` ranges over all of `ω`: for `k` below the length
of the stem, `η|k` is an initial segment of the stem and `p̄_{η|k} = p̄`, which is the book's own value and
the value of `ptCond` there.

The first claim is proved in two parts. A node extending the stem never has rank `⊤`: if it did, all but
finitely many of its children would have rank `⊤` as well, so the rank-`⊤` nodes above it contain a
condition with the same stem, and density yields a node of that condition with rank `0`, a contradiction.
Then a least counterexample of ordinal rank at least `ω₁` gives a countable family of ranks below `ω₁`
whose supremum is below `ω₁`, which bounds the rank of the node itself. The book's Fact 27.2 is therefore
not used as a hypothesis; the rank facts it supplies are proved here from the glossary definition.

The second claim takes `p̄` to be the set of nodes of `p` along which the rank drops at every node of
positive rank above the stem, with the nodes below a first rank-`0` node restricted to a dense witness of
that node. Every branch then meets a rank-`0` node, which is the required witness.
-/

namespace Halbeisen

/-! ### Helper lemmas about initial segments and lists -/

private lemma initSeg_antisymm_aux {u t : List ℕ} (h₁ : InitSeg u t) (h₂ : InitSeg t u) : u = t := by
  rw [initSeg_iff_isPrefix] at h₁ h₂
  exact h₁.eq_of_length (le_antisymm h₁.length_le h₂.length_le)

private lemma initSeg_take_aux (u : List ℕ) (i : ℕ) : InitSeg (u.take i) u := by
  rw [initSeg_iff_isPrefix]
  exact List.take_prefix i u

private lemma initSeg_snoc_aux {w u : List ℕ} {n : ℕ} (h : InitSeg w (u ++ [n])) :
    InitSeg w u ∨ w = u ++ [n] := by
  rw [initSeg_iff_isPrefix, List.prefix_concat_iff] at h
  rcases h with h | h
  · exact Or.inr h
  · exact Or.inl ((initSeg_iff_isPrefix _ _).mpr h)

private lemma initSeg_snoc_self_aux (u : List ℕ) (n : ℕ) : InitSeg u (u ++ [n]) := by
  rw [initSeg_iff_isPrefix]
  exact List.prefix_append u [n]

private lemma initSeg_of_len_aux {s t : List ℕ} (hc : InitSeg t s ∨ InitSeg s t)
    (hl : s.length ≤ t.length) : InitSeg s t := by
  rcases hc with h | h
  · have heq : t = s := ((initSeg_iff_isPrefix _ _).mp h).eq_of_length (le_antisymm h.1 hl)
    rw [heq]
    exact initSeg_refl s
  · exact h

private lemma take_take_aux (v : List ℕ) {j m : ℕ} (h : j ≤ m) : (v.take m).take j = v.take j := by
  rw [List.take_take, min_eq_left h]

private lemma take_eq_aux {w u : List ℕ} (h : InitSeg w u) {j : ℕ} (hj : j ≤ w.length) :
    w.take j = u.take j := by
  have hw : u.take w.length = w := h.2
  calc w.take j = (u.take w.length).take j := by rw [hw]
    _ = u.take j := take_take_aux u hj

private lemma restrictSeq_length_aux (η : ℕ → ℕ) (k : ℕ) : (restrictSeq η k).length = k := by
  simp [restrictSeq]

private lemma restrictSeq_take_aux (η : ℕ → ℕ) {j m : ℕ} (h : j ≤ m) :
    (restrictSeq η m).take j = restrictSeq η j := by
  unfold restrictSeq
  rw [← List.map_take, List.take_range, min_eq_left h]

/-- The zero condition below a node `u` of `p`: a condition `q` with stem `u` whose nodes all lie in `p`
satisfies `p_u ≤⁰ q`. -/
private lemma zeroLE_ptCond_aux (p q : LaverCondition) {u : List ℕ} (hu : u ∈ p)
    (hsu : InitSeg p.stem u) (hqs : q.stem = u) (hqt : ∀ v ∈ q.tree, v ∈ p) :
    zeroLE (p.ptCond u) q := by
  obtain ⟨hst, htr⟩ := LaverCondition.ptCond_of_initSeg hu hsu
  unfold zeroLE
  refine ⟨(LaverCondition.le_iff _ _).mpr ⟨?_, ?_⟩, ?_⟩
  · rw [hst, hqs]
    exact initSeg_refl u
  · rw [htr]
    intro v hv
    have hvp := hqt v hv
    have hcomp : InitSeg v u ∨ InitSeg u v := by
      have := q.isStem.2.1 v hv
      rw [hqs] at this
      exact this
    exact show v ∈ p ∧ (InitSeg v u ∨ InitSeg u v) from ⟨hvp, hcomp⟩
  · rw [hst, hqs]

/-- Consequences of `zeroLE (p.ptCond w) q` for a node `w` of `p` above the stem. -/
private lemma zeroLE_facts_aux {p : LaverCondition} {w : List ℕ} {q : LaverCondition} (hw : w ∈ p)
    (hsw : InitSeg p.stem w) (h : zeroLE (p.ptCond w) q) :
    q.stem = w ∧ ∀ v ∈ q.tree, v ∈ p ∧ (InitSeg v w ∨ InitSeg w v) := by
  obtain ⟨hst, htr⟩ := LaverCondition.ptCond_of_initSeg hw hsw
  unfold zeroLE at h
  obtain ⟨hle, hse⟩ := h
  have hsub : q.tree ⊆ (p.ptCond w).tree := ((LaverCondition.le_iff _ _).mp hle).2
  refine ⟨by rw [← hse, hst], fun v hv => ?_⟩
  have hv' := hsub hv
  rw [htr] at hv'
  exact show v ∈ p ∧ (InitSeg v w ∨ InitSeg w v) from hv'

/-! ### Ranks: the rank of a node above the stem is not `⊤` -/

private def topTree (p : LaverCondition) (rk : List ℕ → WithTop Ordinal.{0}) (t : List ℕ) :
    Set (List ℕ) :=
  {u | u ∈ p ∧ (InitSeg u t ∨ (InitSeg t u ∧ ∀ w, InitSeg t w → InitSeg w u → rk w = ⊤))}

private lemma mem_topTree_aux {p : LaverCondition} {rk : List ℕ → WithTop Ordinal.{0}} {t u : List ℕ} :
    u ∈ topTree p rk t ↔ u ∈ p ∧ (InitSeg u t ∨ (InitSeg t u ∧ ∀ w, InitSeg t w → InitSeg w u → rk w = ⊤)) :=
  Iff.rfl

/-- Along a node `u` of rank `⊤`, all but finitely many children have rank `⊤`. -/
private lemma finite_nontop_aux (p : LaverCondition) (D : Set LaverCondition)
    (rk : List ℕ → WithTop Ordinal.{0}) (hrk : IsLaverRank p D rk) (v : List ℕ) (hv : v ∈ p)
    (htop : rk v = ⊤) : {n | n ∈ p.next v ∧ rk (v ++ [n]) ≠ ⊤}.Finite := by
  have hup := hrk.2.1
  by_contra hinf
  have hval : ∀ n : ℕ, ∃ a : Ordinal.{0}, rk (v ++ [n]) ≠ ⊤ → (a : WithTop Ordinal.{0}) = rk (v ++ [n]) := by
    intro n
    by_cases h : rk (v ++ [n]) = ⊤
    · exact ⟨0, fun h' => absurd h h'⟩
    · obtain ⟨a, ha⟩ := WithTop.ne_top_iff_exists.mp h
      exact ⟨a, fun _ => ha⟩
  choose g hg using hval
  have : Countable (Set.range g) := (Set.countable_range g).to_subtype
  obtain ⟨b, hb⟩ := (Ordinal.bddAbove_of_small (s := Set.range g))
  have hgb : ∀ n, g n ≤ b := fun n => hb ⟨n, rfl⟩
  have hsub : {n | n ∈ p.next v ∧ rk (v ++ [n]) ≠ ⊤} ⊆
      {n | n ∈ p.next v ∧ rk (v ++ [n]) < ((b + 1 : Ordinal.{0}) : WithTop Ordinal.{0})} := by
    rintro n ⟨hn, hne⟩
    refine ⟨hn, ?_⟩
    rw [← hg n hne]
    exact WithTop.coe_lt_coe.mpr ((hgb n).trans_lt (lt_add_one b))
  have h2 := hup v hv (b + 1) (Set.Infinite.mono hsub hinf)
  rw [htop] at h2
  exact WithTop.coe_ne_top (top_le_iff.mp h2)

/-- A node of `p` above the stem does not have rank `⊤`. -/
private lemma rank_not_top_aux (p : LaverCondition) (D : Set LaverCondition)
    (rk : List ℕ → WithTop Ordinal.{0}) (hrk : IsLaverRank p D rk)
    (hdens : ∀ r : LaverCondition, ∃ q ∈ D, r ≤ q)
    (t : List ℕ) (ht : t ∈ p) (hst : InitSeg p.stem t) : rk t ≠ ⊤ := by
  have hz := hrk.1
  intro htop
  have hint : ∀ u ∈ topTree p rk t, InitSeg t u → ∀ w, InitSeg t w → InitSeg w u → rk w = ⊤ := by
    intro u hu hsu w hw hwu
    rcases (mem_topTree_aux.mp hu).2 with h | ⟨-, h⟩
    · have hut : u = t := initSeg_antisymm_aux h hsu
      have hwt : w = t := initSeg_antisymm_aux (hut ▸ hwu) hw
      rw [hwt]
      exact htop
    · exact h w hw hwu
  have hsub : ∀ u ∈ topTree p rk t, ∀ w, InitSeg w u → w ∈ topTree p rk t := by
    intro u hu w hwu
    obtain ⟨hup, hcase⟩ := mem_topTree_aux.mp hu
    have hwp : w ∈ p := p.isTree.2 u hup w hwu
    rcases hcase with h | ⟨hsu, h⟩
    · exact mem_topTree_aux.mpr ⟨hwp, Or.inl (initSeg_trans hwu h)⟩
    · by_cases hwt : InitSeg w t
      · exact mem_topTree_aux.mpr ⟨hwp, Or.inl hwt⟩
      · have hcomp : InitSeg w t ∨ InitSeg t w := by
          rcases List.prefix_or_prefix_of_prefix ((initSeg_iff_isPrefix _ _).mp hwu)
              ((initSeg_iff_isPrefix _ _).mp hsu) with h' | h'
          · exact Or.inl ((initSeg_iff_isPrefix _ _).mpr h')
          · exact Or.inr ((initSeg_iff_isPrefix _ _).mpr h')
        rcases hcomp with h' | h'
        · exact absurd h' hwt
        · exact mem_topTree_aux.mpr ⟨hwp, Or.inr ⟨h', fun x hx hxw => h x hx (initSeg_trans hxw hwu)⟩⟩
  have hTree : IsIncTree (topTree p rk t) :=
    ⟨fun u hu => p.isTree.1 (mem_topTree_aux.mp hu).1, fun u hu w hwu => hsub u hu w hwu⟩
  have hStem : IsLaverStem (topTree p rk t) t := by
    refine ⟨mem_topTree_aux.mpr ⟨ht, Or.inl (initSeg_refl t)⟩, fun u hu => ?_, fun u hu hsu => ?_⟩
    · rcases (mem_topTree_aux.mp hu).2 with h | ⟨h, -⟩
      · exact Or.inl h
      · exact Or.inr h
    · obtain ⟨hup, -⟩ := mem_topTree_aux.mp hu
      have hsp : InitSeg p.stem u := initSeg_trans hst hsu
      have hnext : (nextSet p.tree u).Infinite := p.isStem.2.2 u hup hsp
      have hutop : rk u = ⊤ := hint u hu hsu u hsu (initSeg_refl u)
      have hfin := finite_nontop_aux p D rk hrk u hup hutop
      refine Set.Infinite.mono ?_ (hnext.sdiff hfin)
      rintro n ⟨hnp, hnot⟩
      have hchild : rk (u ++ [n]) = ⊤ := by
        by_contra hc
        exact hnot ⟨hnp, hc⟩
      refine mem_topTree_aux.mpr ⟨hnp, Or.inr ⟨initSeg_trans hsu (initSeg_snoc_self_aux u n), ?_⟩⟩
      intro w hw hwn
      rcases initSeg_snoc_aux hwn with h' | h'
      · exact hint u hu hsu w hw h'
      · rw [h']
        exact hchild
  let r : LaverCondition := ⟨t, topTree p rk t, hTree, hStem⟩
  obtain ⟨q, hqD, hrq⟩ := hdens r
  have hrq' := (LaverCondition.le_iff r q).mp hrq
  have hqs_mem : q.stem ∈ topTree p rk t := hrq'.2 q.isStem.1
  have hqs_p : q.stem ∈ p := (mem_topTree_aux.mp hqs_mem).1
  have hqs_rk : rk q.stem = ⊤ := hint q.stem hqs_mem hrq'.1 q.stem hrq'.1 (initSeg_refl _)
  have hzero : rk q.stem = 0 :=
    (hz q.stem hqs_p).mpr ⟨q, hqD, zeroLE_ptCond_aux p q hqs_p (initSeg_trans hst hrq'.1) rfl
      (fun v hv => (mem_topTree_aux.mp (hrq'.2 hv)).1)⟩
  rw [hqs_rk] at hzero
  exact absurd hzero (by simp)

/-- The rank of a node of `p` above the stem is below `ω₁`. -/
private lemma rank_lt_omega_aux (p : LaverCondition) (D : Set LaverCondition)
    (rk : List ℕ → WithTop Ordinal.{0}) (hrk : IsLaverRank p D rk)
    (hnt : ∀ t ∈ p, InitSeg p.stem t → rk t ≠ ⊤) (t : List ℕ) (ht : t ∈ p) (hst : InitSeg p.stem t) :
    rk t < ((Ordinal.omega 1 : Ordinal.{0}) : WithTop Ordinal.{0}) := by
  have hup := hrk.2.1
  have hdn := hrk.2.2
  by_contra hcon
  have hne : ({α : Ordinal.{0} | ∃ u ∈ p, InitSeg p.stem u ∧ rk u = (α : WithTop Ordinal.{0}) ∧
      Ordinal.omega 1 ≤ α} : Set Ordinal.{0}).Nonempty := by
    obtain ⟨a, ha⟩ := WithTop.ne_top_iff_exists.mp (hnt t ht hst)
    refine ⟨a, t, ht, hst, ha.symm, ?_⟩
    by_contra hlt
    exact hcon (by rw [← ha]; exact WithTop.coe_lt_coe.mpr (not_le.mp hlt))
  obtain ⟨α₀, hα₀S, hmin⟩ := (wellFounded_lt (α := Ordinal.{0})).has_min _ hne
  obtain ⟨t₀, ht₀, hst₀, hr₀, hα₀⟩ := hα₀S
  have hlt0 : (0 : Ordinal.{0}) < Ordinal.omega 1 := Ordinal.omega_pos 1
  have hpos : (α₀ : WithTop Ordinal.{0}) ≠ 0 := by
    intro h
    have h0 : α₀ = 0 := by exact_mod_cast h
    rw [h0] at hα₀
    exact absurd hα₀ (not_le.mpr hlt0)
  rcases hdn t₀ ht₀ α₀ hr₀.le with h0 | hinf
  · exact absurd h0 (by rw [hr₀]; exact hpos)
  · have hg : ∀ n : ℕ, ∃ β : Ordinal.{0}, (n ∈ {n | n ∈ p.next t₀ ∧
        rk (t₀ ++ [n]) < (α₀ : WithTop Ordinal.{0})}) →
          rk (t₀ ++ [n]) = (β : WithTop Ordinal.{0}) ∧ β < Ordinal.omega 1 := by
      intro n
      by_cases hn : n ∈ {n | n ∈ p.next t₀ ∧ rk (t₀ ++ [n]) < (α₀ : WithTop Ordinal.{0})}
      · obtain ⟨hnp, hlt⟩ := hn
        have hstn : InitSeg p.stem (t₀ ++ [n]) := initSeg_trans hst₀ (initSeg_snoc_self_aux t₀ n)
        obtain ⟨β, hβ⟩ := WithTop.ne_top_iff_exists.mp (hnt _ hnp hstn)
        refine ⟨β, fun _ => ⟨hβ.symm, ?_⟩⟩
        by_contra hge
        have hlt' : (β : WithTop Ordinal.{0}) < (α₀ : WithTop Ordinal.{0}) := by
          rw [hβ]
          exact hlt
        exact hmin β ⟨t₀ ++ [n], hnp, hstn, hβ.symm, not_lt.mp hge⟩ (WithTop.coe_lt_coe.mp hlt')
      · exact ⟨0, fun h => absurd h hn⟩
    choose g hg using hg
    have hgb : ∀ n ∈ {n | n ∈ p.next t₀ ∧ rk (t₀ ++ [n]) < (α₀ : WithTop Ordinal.{0})},
        g n ≤ ⨆ i : {n | n ∈ p.next t₀ ∧ rk (t₀ ++ [n]) < (α₀ : WithTop Ordinal.{0})}, g i.1 := by
      intro n hn
      have : Countable (Set.range (fun i : {n | n ∈ p.next t₀ ∧
          rk (t₀ ++ [n]) < (α₀ : WithTop Ordinal.{0})} => g i.1)) :=
        (Set.countable_range _).to_subtype
      have hbdd := Ordinal.bddAbove_of_small (s := Set.range (fun i : {n | n ∈ p.next t₀ ∧
          rk (t₀ ++ [n]) < (α₀ : WithTop Ordinal.{0})} => g i.1))
      exact le_ciSup hbdd ⟨n, hn⟩
    have hbound : ⨆ i : {n | n ∈ p.next t₀ ∧ rk (t₀ ++ [n]) < (α₀ : WithTop Ordinal.{0})}, g i.1 <
        Ordinal.omega 1 :=
      Ordinal.iSup_lt_omega_one (fun i => (hg i.1 i.2).2)
    obtain ⟨b, hb1, hb2⟩ : ∃ b : Ordinal.{0}, b < Ordinal.omega 1 ∧
        ∀ n ∈ {n | n ∈ p.next t₀ ∧ rk (t₀ ++ [n]) < (α₀ : WithTop Ordinal.{0})}, g n ≤ b :=
      ⟨_, hbound, hgb⟩
    have hb1' : b + 1 < Ordinal.omega 1 :=
      Order.IsSuccLimit.add_one_lt (Cardinal.isSuccLimit_omega 1) hb1
    have hsub : {n | n ∈ p.next t₀ ∧ rk (t₀ ++ [n]) < (α₀ : WithTop Ordinal.{0})} ⊆
        {n | n ∈ p.next t₀ ∧ rk (t₀ ++ [n]) < ((b + 1 : Ordinal.{0}) : WithTop Ordinal.{0})} := by
      intro n hn
      refine ⟨hn.1, ?_⟩
      rw [(hg n hn).1]
      exact WithTop.coe_lt_coe.mpr ((hb2 n hn).trans_lt (lt_add_one b))
    have h2 := hup t₀ ht₀ (b + 1) (Set.Infinite.mono hsub hinf)
    rw [hr₀] at h2
    have h3 : α₀ ≤ b + 1 := WithTop.coe_le_coe.mp h2
    exact absurd (hα₀.trans h3) (not_le.mpr hb1')

/-- Halbeisen 27.3, first claim. Let `D` be open dense and let `t` be a node of `p` extending the stem
of `p`. Then the rank of `t` is an ordinal below `ω₁`. -/
theorem laverRank_lt_omega_one (p : LaverCondition) (D : Set LaverCondition) (hD : IsOpenDense D)
    (t : List ℕ) (ht : t ∈ p) (hst : InitSeg p.stem t) :
    laverRank p D t < ((Ordinal.omega 1 : Ordinal.{0}) : WithTop Ordinal.{0}) := by
  have hdens : ∀ r : LaverCondition, ∃ q ∈ D, r ≤ q := fun r => hD.2 r
  exact rank_lt_omega_aux p D (laverRank p D) (isLaverRank_laverRank p D)
    (fun t' ht' hst' => rank_not_top_aux p D (laverRank p D) (isLaverRank_laverRank p D) hdens t' ht' hst')
    t ht hst

/-! ### The pruned condition -/

/-- The nodes `v` of `p` such that every initial segment of `v` extending the stem satisfies the
pruning condition: a node of positive rank whose predecessors all have positive rank has children of
strictly smaller rank, and below the first node of rank `0` the nodes lie in the witness chosen there. -/
private def GoodList (p : LaverCondition) (rk : List ℕ → WithTop Ordinal.{0})
    (W : List ℕ → LaverCondition) (v : List ℕ) : Prop :=
  ∀ i < v.length, InitSeg p.stem (v.take i) →
    (rk (v.take i) = 0 → (∀ j < i, InitSeg p.stem (v.take j) → rk (v.take j) ≠ 0) →
        v ∈ (W (v.take i)).tree) ∧
      (rk (v.take i) ≠ 0 → (∀ j < i, InitSeg p.stem (v.take j) → rk (v.take j) ≠ 0) →
        rk (v.take (i + 1)) < rk (v.take i))

private def pbarSet (p : LaverCondition) (rk : List ℕ → WithTop Ordinal.{0})
    (W : List ℕ → LaverCondition) : Set (List ℕ) :=
  {u | u ∈ p ∧ GoodList p rk W u}

private lemma mem_pbarSet_aux {p : LaverCondition} {rk : List ℕ → WithTop Ordinal.{0}}
    {W : List ℕ → LaverCondition} {u : List ℕ} :
    u ∈ pbarSet p rk W ↔ u ∈ p ∧ GoodList p rk W u :=
  Iff.rfl

private lemma goodList_take_aux {p : LaverCondition} {rk : List ℕ → WithTop Ordinal.{0}}
    {W : List ℕ → LaverCondition} {v : List ℕ} (hG : GoodList p rk W v) (m : ℕ) :
    GoodList p rk W (v.take m) := by
  unfold GoodList at hG ⊢
  intro i hi hs
  have him : i < m := by
    rw [List.length_take] at hi
    omega
  have hiv : i < v.length := by
    rw [List.length_take] at hi
    omega
  have hs' : InitSeg p.stem (v.take i) := by
    rw [take_take_aux v him.le] at hs
    exact hs
  obtain ⟨h1, h2⟩ := hG i hiv hs'
  have hprem_of : ∀ j < i, InitSeg p.stem ((v.take m).take j) → rk ((v.take m).take j) ≠ 0 →
      True := fun _ _ _ _ => trivial
  refine ⟨fun h0 hprem => ?_, fun hne hprem => ?_⟩
  · have h0' : rk (v.take i) = 0 := by
      rw [take_take_aux v him.le] at h0
      exact h0
    have hprem' : ∀ j < i, InitSeg p.stem (v.take j) → rk (v.take j) ≠ 0 := by
      intro j hj hsj
      have := hprem j hj
      rw [take_take_aux v (show j ≤ m by omega)] at this
      exact this hsj
    have hm := h1 h0' hprem'
    have hmt : v.take m ∈ (W (v.take i)).tree :=
      (W (v.take i)).isTree.2 v hm (v.take m) (initSeg_take_aux v m)
    rw [take_take_aux v him.le]
    exact hmt
  · have hne' : rk (v.take i) ≠ 0 := by
      rw [take_take_aux v him.le] at hne
      exact hne
    have hprem' : ∀ j < i, InitSeg p.stem (v.take j) → rk (v.take j) ≠ 0 := by
      intro j hj hsj
      have := hprem j hj
      rw [take_take_aux v (show j ≤ m by omega)] at this
      exact this hsj
    rw [take_take_aux v him.le, take_take_aux v (show i + 1 ≤ m by omega)]
    exact h2 hne' hprem'

private lemma goodList_snoc_aux {p : LaverCondition} {rk : List ℕ → WithTop Ordinal.{0}}
    {W : List ℕ → LaverCondition} {v : List ℕ} (hG : GoodList p rk W v) (n : ℕ)
    (hzone : ∀ j < v.length, InitSeg p.stem (v.take j) → rk (v.take j) ≠ 0)
    (hpos : rk v ≠ 0) (hlt : rk (v ++ [n]) < rk v) :
    GoodList p rk W (v ++ [n]) := by
  unfold GoodList at hG ⊢
  intro i hi hs
  rcases Nat.lt_or_ge i v.length with hiv | hiv
  · have hA : (v ++ [n]).take i = v.take i := List.take_append_of_le_length hiv.le
    have hB : (v ++ [n]).take (i + 1) = v.take (i + 1) := List.take_append_of_le_length (by omega)
    have hs' : InitSeg p.stem (v.take i) := by
      rw [hA] at hs
      exact hs
    obtain ⟨h1, h2⟩ := hG i hiv hs'
    have hpv : ∀ j ≤ i, (v ++ [n]).take j = v.take j := fun j hj =>
      List.take_append_of_le_length (by omega)
    refine ⟨fun h0 _ => ?_, fun hne hprem => ?_⟩
    · exfalso
      rw [hA] at h0
      exact hzone i hiv hs' h0
    · have hprem' : ∀ j < i, InitSeg p.stem (v.take j) → rk (v.take j) ≠ 0 := by
        intro j hj hsj
        have := hprem j hj
        rw [hpv j (by omega)] at this
        exact this hsj
      have hne' : rk (v.take i) ≠ 0 := by
        rw [hA] at hne
        exact hne
      rw [hB, hA]
      exact h2 hne' hprem'
  · have hi' : i = v.length := by
      simp only [List.length_append, List.length_singleton] at hi
      omega
    subst hi'
    have hA : (v ++ [n]).take v.length = v := by
      rw [List.take_append_of_le_length le_rfl, List.take_length]
    have hB : (v ++ [n]).take (v.length + 1) = v ++ [n] :=
      List.take_of_length_le (by simp)
    refine ⟨fun h0 _ => ?_, fun _ _ => ?_⟩
    · rw [hA] at h0
      exact absurd h0 hpos
    · rw [hB, hA]
      exact hlt

private lemma goodList_of_zero_aux {p : LaverCondition} {rk : List ℕ → WithTop Ordinal.{0}}
    {W : List ℕ → LaverCondition} {w : List ℕ} (hGw : GoodList p rk W w)
    (hsw : InitSeg p.stem w) (hz : rk w = 0)
    (hfirst : ∀ j < w.length, InitSeg p.stem (w.take j) → rk (w.take j) ≠ 0)
    {u : List ℕ} (hu : u ∈ (W w).tree) (hwu : InitSeg w u) : GoodList p rk W u := by
  unfold GoodList at hGw ⊢
  intro i hi hs
  have hwu' : u.take w.length = w := hwu.2
  rcases lt_trichotomy i w.length with hiw | hiw | hiw
  · have hA : u.take i = w.take i := (take_eq_aux hwu hiw.le).symm
    have hB : u.take (i + 1) = w.take (i + 1) := (take_eq_aux hwu (by omega)).symm
    have hs' : InitSeg p.stem (w.take i) := by
      rw [hA] at hs
      exact hs
    obtain ⟨h1, h2⟩ := hGw i hiw hs'
    have hpw : ∀ j ≤ i, u.take j = w.take j := fun j hj => (take_eq_aux hwu (by omega)).symm
    refine ⟨fun h0 _ => ?_, fun hne hprem => ?_⟩
    · exfalso
      rw [hA] at h0
      exact hfirst i hiw hs' h0
    · have hprem' : ∀ j < i, InitSeg p.stem (w.take j) → rk (w.take j) ≠ 0 := by
        intro j hj hsj
        have := hprem j hj
        rw [hpw j (by omega)] at this
        exact this hsj
      have hne' : rk (u.take i) ≠ 0 := hne
      rw [hA] at hne'
      rw [hB, hA]
      exact h2 hne' hprem'
  · subst hiw
    refine ⟨fun h0 _ => ?_, fun hne _ => ?_⟩
    · rw [hwu']
      exact hu
    · rw [hwu'] at hne
      exact absurd hz hne
  · have hnz : InitSeg p.stem (u.take w.length) := by
      rw [hwu']
      exact hsw
    refine ⟨fun _ hprem => ?_, fun _ hprem => ?_⟩
    · have h := hprem w.length hiw hnz
      rw [hwu'] at h
      exact absurd hz h
    · have h := hprem w.length hiw hnz
      rw [hwu'] at h
      exact absurd hz h

/-- The stem is in the pruned tree and the pruned tree is closed under initial segments. -/
private lemma pbar_stem_aux {p : LaverCondition} {rk : List ℕ → WithTop Ordinal.{0}}
    {W : List ℕ → LaverCondition} (u : List ℕ) (hu : u ∈ pbarSet p rk W) (w : List ℕ)
    (hwu : InitSeg w u) : w ∈ pbarSet p rk W := by
  obtain ⟨hup, hG⟩ := mem_pbarSet_aux.mp hu
  refine mem_pbarSet_aux.mpr ⟨p.isTree.2 u hup w hwu, ?_⟩
  have h := goodList_take_aux hG w.length
  rw [hwu.2] at h
  exact h

/-- In the pruned set, a node above the stem has infinitely many children. -/
private lemma pbar_next_infinite_aux {p : LaverCondition} {rk : List ℕ → WithTop Ordinal.{0}}
    {W : List ℕ → LaverCondition}
    (hdn : ∀ t ∈ p, ∀ α : Ordinal.{0}, rk t ≤ (α : WithTop Ordinal.{0}) →
      rk t = 0 ∨ {n | n ∈ p.next t ∧ rk (t ++ [n]) < (α : WithTop Ordinal.{0})}.Infinite)
    (hnt : ∀ t ∈ p, InitSeg p.stem t → rk t ≠ ⊤)
    (hW : ∀ w, w ∈ p → InitSeg p.stem w → rk w = 0 → zeroLE (p.ptCond w) (W w))
    {v : List ℕ} (hvp : v ∈ p) (hsv : InitSeg p.stem v) (hG : GoodList p rk W v) :
    (nextSet (pbarSet p rk W) v).Infinite := by
  classical
  by_cases hX : ∃ i, i ≤ v.length ∧ InitSeg p.stem (v.take i) ∧ rk (v.take i) = 0
  · have hkey : ∃ i, i ≤ v.length ∧ InitSeg p.stem (v.take i) ∧ rk (v.take i) = 0 ∧
        ∀ j < i, ¬ (j ≤ v.length ∧ InitSeg p.stem (v.take j) ∧ rk (v.take j) = 0) :=
      ⟨Nat.find hX, (Nat.find_spec hX).1, (Nat.find_spec hX).2.1, (Nat.find_spec hX).2.2,
        fun j hj => Nat.find_min hX hj⟩
    obtain ⟨i, hile, hsi, hzi, hmin⟩ := hkey
    have hfirst_v : ∀ j < i, InitSeg p.stem (v.take j) → rk (v.take j) ≠ 0 :=
      fun j hj hsj hzj => hmin j hj ⟨by omega, hsj, hzj⟩
    have hwp : v.take i ∈ p := p.isTree.2 v hvp (v.take i) (initSeg_take_aux v i)
    have hwG : GoodList p rk W (v.take i) := goodList_take_aux hG i
    obtain ⟨hstemW, hsubW⟩ := zeroLE_facts_aux hwp hsi (hW (v.take i) hwp hsi hzi)
    have hvW : v ∈ (W (v.take i)).tree := by
      rcases Nat.lt_or_ge i v.length with hlt | hge
      · exact (hG i hlt hsi).1 hzi hfirst_v
      · have htk : v.take i = v := by
          rw [show i = v.length by omega, List.take_length]
        rw [htk]
        have h1 := (W v).isStem.1
        rw [htk] at hstemW
        rw [hstemW] at h1
        exact h1
    have hinf := (W (v.take i)).isStem.2.2 v hvW (by rw [hstemW]; exact initSeg_take_aux v i)
    have hfirst_w : ∀ j < (v.take i).length, InitSeg p.stem ((v.take i).take j) →
        rk ((v.take i).take j) ≠ 0 := by
      intro j hj hsj
      rw [List.length_take] at hj
      rw [take_take_aux v (show j ≤ i by omega)] at hsj ⊢
      exact hfirst_v j (by omega) hsj
    refine Set.Infinite.mono ?_ hinf
    intro n hn
    have hn' : v ++ [n] ∈ (W (v.take i)).tree := hn
    have hpn : v ++ [n] ∈ p := (hsubW _ hn').1
    have hwu : InitSeg (v.take i) (v ++ [n]) :=
      (initSeg_iff_isPrefix _ _).mpr ((List.take_prefix i v).trans (List.prefix_append v [n]))
    exact mem_pbarSet_aux.mpr ⟨hpn, goodList_of_zero_aux hwG hsi hzi hfirst_w hn' hwu⟩
  · push Not at hX
    have hzone : ∀ j < v.length, InitSeg p.stem (v.take j) → rk (v.take j) ≠ 0 :=
      fun j hj hsj => hX j hj.le hsj
    have hpos : rk v ≠ 0 := by
      have := hX v.length le_rfl (by rw [List.take_length]; exact hsv)
      rwa [List.take_length] at this
    obtain ⟨a, ha⟩ := WithTop.ne_top_iff_exists.mp (hnt v hvp hsv)
    rcases hdn v hvp a ha.symm.le with h0 | hinf
    · exact absurd h0 hpos
    · refine Set.Infinite.mono ?_ hinf
      intro n hn
      obtain ⟨hnp, hlt⟩ := hn
      have hlt' : rk (v ++ [n]) < rk v := by
        rw [← ha]
        exact hlt
      exact mem_pbarSet_aux.mpr ⟨hnp, goodList_snoc_aux hG n hzone hpos hlt'⟩

private lemma pbarSet_isIncTree_aux {p : LaverCondition} {rk : List ℕ → WithTop Ordinal.{0}}
    {W : List ℕ → LaverCondition} : IsIncTree (pbarSet p rk W) :=
  ⟨fun _ hu => p.isTree.1 (mem_pbarSet_aux.mp hu).1, fun u hu w hwu => pbar_stem_aux u hu w hwu⟩

private lemma claim2_aux (p : LaverCondition) (D : Set LaverCondition)
    (rk : List ℕ → WithTop Ordinal.{0}) (hrk : IsLaverRank p D rk)
    (hnt : ∀ t ∈ p, InitSeg p.stem t → rk t ≠ ⊤) :
    ∃ pbar : LaverCondition, zeroLE p pbar ∧
      ∀ η : ℕ → ℕ, IsBranchThrough pbar η →
        ∃ k : ℕ, ∃ q ∈ D, zeroLE (pbar.ptCond (restrictSeq η k)) q := by
  classical
  have hz := hrk.1
  have hdn := hrk.2.2
  have hWex : ∀ w : List ℕ, ∃ q : LaverCondition, w ∈ p → InitSeg p.stem w → rk w = 0 →
      q ∈ D ∧ zeroLE (p.ptCond w) q := by
    intro w
    by_cases h : w ∈ p ∧ InitSeg p.stem w ∧ rk w = 0
    · obtain ⟨q, hq, hzq⟩ := (hz w h.1).mp h.2.2
      exact ⟨q, fun _ _ _ => ⟨hq, hzq⟩⟩
    · exact ⟨p, fun h1 h2 h3 => absurd ⟨h1, h2, h3⟩ h⟩
  choose W hW using hWex
  have hStem : IsLaverStem (pbarSet p rk W) p.stem := by
    refine ⟨mem_pbarSet_aux.mpr ⟨p.isStem.1, ?_⟩, fun u hu => p.isStem.2.1 u (mem_pbarSet_aux.mp hu).1,
      fun u hu hsu => ?_⟩
    · unfold GoodList
      intro i hi hs
      exfalso
      have h := hs.1
      rw [List.length_take] at h
      omega
    · exact pbar_next_infinite_aux hdn hnt (fun w h1 h2 h3 => (hW w h1 h2 h3).2)
        (mem_pbarSet_aux.mp hu).1 hsu (mem_pbarSet_aux.mp hu).2
  refine ⟨⟨p.stem, pbarSet p rk W, pbarSet_isIncTree_aux, hStem⟩, ?_, ?_⟩
  · unfold zeroLE
    refine ⟨(LaverCondition.le_iff _ _).mpr ⟨initSeg_refl _, fun u hu => (mem_pbarSet_aux.mp hu).1⟩, rfl⟩
  · intro η hη
    have hRp : ∀ k, restrictSeq η k ∈ p := fun k => (mem_pbarSet_aux.mp (hη k)).1
    have hRG : ∀ k, GoodList p rk W (restrictSeq η k) := fun k => (mem_pbarSet_aux.mp (hη k)).2
    have hcomp : ∀ k, InitSeg (restrictSeq η k) p.stem ∨ InitSeg p.stem (restrictSeq η k) :=
      fun k => p.isStem.2.1 _ (hRp k)
    have hex : ∃ k, InitSeg p.stem (restrictSeq η k) ∧ rk (restrictSeq η k) = 0 := by
      by_contra hcon
      push Not at hcon
      have hdec : ∀ j, rk (restrictSeq η (p.stem.length + j + 1)) <
          rk (restrictSeq η (p.stem.length + j)) := by
        intro j
        generalize hk : p.stem.length + j = k
        have hsk : InitSeg p.stem (restrictSeq η k) :=
          initSeg_of_len_aux (hcomp k) (by rw [restrictSeq_length_aux]; omega)
        have hA : (restrictSeq η (k + 1)).take k = restrictSeq η k :=
          restrictSeq_take_aux η (by omega)
        have hB : (restrictSeq η (k + 1)).take (k + 1) = restrictSeq η (k + 1) :=
          List.take_of_length_le (by rw [restrictSeq_length_aux])
        have hG := hRG (k + 1) k (by rw [restrictSeq_length_aux]; omega) (by rw [hA]; exact hsk)
        have hpr : ∀ j' < k, InitSeg p.stem ((restrictSeq η (k + 1)).take j') →
            rk ((restrictSeq η (k + 1)).take j') ≠ 0 := by
          intro j' hj' hsj'
          rw [restrictSeq_take_aux η (by omega : j' ≤ k + 1)] at hsj' ⊢
          exact hcon j' hsj'
        have h2 := hG.2 (by rw [hA]; exact hcon k hsk) hpr
        rw [hB, hA] at h2
        exact h2
      have hdec' : StrictAnti (fun j => rk (restrictSeq η (p.stem.length + j))) :=
        strictAnti_nat_of_succ_lt hdec
      exact not_strictAnti_of_wellFoundedLT _ hdec'
    obtain ⟨k0, hk0⟩ : ∃ k0, k0 = Nat.find hex := ⟨_, rfl⟩
    have hsk0 : InitSeg p.stem (restrictSeq η k0) := hk0 ▸ (Nat.find_spec hex).1
    have hzk0 : rk (restrictSeq η k0) = 0 := hk0 ▸ (Nat.find_spec hex).2
    have hmin : ∀ j < k0, ¬ (InitSeg p.stem (restrictSeq η j) ∧ rk (restrictSeq η j) = 0) := by
      intro j hj
      rw [hk0] at hj
      exact Nat.find_min hex hj
    have hfirst : ∀ j < (restrictSeq η k0).length, InitSeg p.stem ((restrictSeq η k0).take j) →
        rk ((restrictSeq η k0).take j) ≠ 0 := by
      intro j hj hsj hzj
      rw [restrictSeq_length_aux] at hj
      rw [restrictSeq_take_aux η (by omega : j ≤ k0)] at hsj hzj
      exact hmin j hj ⟨hsj, hzj⟩
    obtain ⟨hWD, hzW⟩ := hW (restrictSeq η k0) (hRp k0) hsk0 hzk0
    refine ⟨k0, W (restrictSeq η k0), hWD, ?_⟩
    obtain ⟨hcs, hct⟩ := LaverCondition.ptCond_of_initSeg (hη k0) hsk0
    obtain ⟨hstemW, hsubW⟩ := zeroLE_facts_aux (hRp k0) hsk0 hzW
    unfold zeroLE
    refine ⟨(LaverCondition.le_iff _ _).mpr ⟨?_, ?_⟩, ?_⟩
    · rw [hcs, hstemW]
      exact initSeg_refl _
    · rw [hct]
      intro v hv
      obtain ⟨hvp, hcv⟩ := hsubW v hv
      refine ⟨mem_pbarSet_aux.mpr ⟨hvp, ?_⟩, hcv⟩
      rcases hcv with h' | h'
      · have hv_eq : v = (restrictSeq η k0).take v.length := h'.2.symm
        have hgt := goodList_take_aux (hRG k0) v.length
        rw [← hv_eq] at hgt
        exact hgt
      · exact goodList_of_zero_aux (hRG k0) hsk0 hzk0 hfirst hv h'
    · rw [hcs, hstemW]

/-- Halbeisen 27.3, second claim. Let `D` be open dense and let `p` be a Laver condition. Then there is a
condition `p̄` with `p ≤⁰ p̄` such that for every branch `η` through `p̄` there are some `k` and some
`q ∈ D` with `p̄_{η|k} ≤⁰ q`. -/
theorem exists_zeroLE_branch_ptCond_le_mem (p : LaverCondition) (D : Set LaverCondition)
    (hD : IsOpenDense D) :
    ∃ pbar : LaverCondition, zeroLE p pbar ∧
      ∀ η : ℕ → ℕ, IsBranchThrough pbar η →
        ∃ k : ℕ, ∃ q ∈ D, zeroLE (pbar.ptCond (restrictSeq η k)) q := by
  have hdens : ∀ r : LaverCondition, ∃ q ∈ D, r ≤ q := fun r => hD.2 r
  exact claim2_aux p D (laverRank p D) (isLaverRank_laverRank p D)
    (fun t ht hst => rank_not_top_aux p D (laverRank p D) (isLaverRank_laverRank p D) hdens t ht hst)

end Halbeisen

end I27_3

section I27_4

/-!
## Halbeisen 27.4: fronts inside countably many open dense sets

Given countably many open dense sets `D n` of Laver conditions and a condition `p₀`, there is a condition `q`
with `p₀ ≤⁰ q` (the order `zeroLE`, which keeps the stem) such that for every `n` the nodes `t` of `q` whose
condition `q_t` (the glossary's `LaverCondition.ptCond`) lies in `D n` contain a front of `q` (`IsFront`).
The Lean statement uses the glossary's `LaverCondition`, its order, `IsOpenDense` and `IsFront`; the
book's sets `D n ⊆ L` are indexed by `ℕ`, and the claim is stated with the book's quantifiers.

The proof follows the book's induction on `ω`, organised as a fusion argument. A single step takes a
condition `p` with stem `s`, a level `L ≥ |s|` and one open dense set `D`. Above each node `t` of `p` of
length `L`, Fact 27.3 gives a condition whose branches all reach a node with a witness in `D`; gluing these
conditions together, and then gluing the witnesses in at the first such node of each branch, gives a
condition `q` with `p ≤⁰ q` which keeps every node of `p` of length at most `L`, and along each of whose
branches some `q_t` lies in `D`. Doing this for `D n` at level `|s| + n` gives a sequence whose
intersection is again a condition, because the nodes of each length are eventually fixed. Since `D n` is
open, the property obtained at step `n` passes to the intersection, and the first nodes along the
branches with `q_t ∈ D n` form the required front.

This item has no deferred parts.
-/

namespace Halbeisen

/-! ### Initial segments and restrictions of branches -/

/-- Helper for 27.4: an initial segment at least as long as the list is the list itself. -/
private lemma initSeg_eq_of_len' {a b : List ℕ} (h : InitSeg a b) (hl : b.length ≤ a.length) :
    a = b :=
  ((initSeg_iff_isPrefix a b).mp h).eq_of_length_le hl

/-- Helper for 27.4: two initial segments of one list are comparable. -/
private lemma initSeg_comparable' {a b c : List ℕ} (ha : InitSeg a c) (hb : InitSeg b c) :
    InitSeg a b ∨ InitSeg b a := by
  rw [initSeg_iff_isPrefix] at ha hb
  rw [initSeg_iff_isPrefix, initSeg_iff_isPrefix]
  exact List.prefix_or_prefix_of_prefix ha hb

/-- Helper for 27.4: of two comparable lists, the shorter one is an initial segment of the longer. -/
private lemma initSeg_of_comp_len' {a b : List ℕ} (h : InitSeg b a ∨ InitSeg a b)
    (hl : a.length ≤ b.length) : InitSeg a b := by
  rcases h with h | h
  · rw [initSeg_eq_of_len' h hl]
    exact initSeg_refl a
  · exact h

/-- Helper for 27.4: a proper initial segment is strictly shorter. -/
private lemma initSeg_len_lt' {a b : List ℕ} (h : InitSeg a b) (hne : a ≠ b) :
    a.length < b.length :=
  lt_of_le_of_ne h.1 fun hl => hne (initSeg_eq_of_len' h hl.ge)

/-- Helper for 27.4: an initial segment of `t⌢n` is an initial segment of `t` or is `t⌢n`. -/
private lemma initSeg_snoc' {u t : List ℕ} {n : ℕ} (h : InitSeg u (t ++ [n])) :
    u = t ++ [n] ∨ InitSeg u t := by
  rw [initSeg_iff_isPrefix] at h
  rw [initSeg_iff_isPrefix]
  exact List.prefix_concat_iff.mp h

/-- Helper for 27.4: `t` is an initial segment of `t⌢n`. -/
private lemma initSeg_snoc_self' (t : List ℕ) (n : ℕ) : InitSeg t (t ++ [n]) := by
  rw [initSeg_iff_isPrefix]
  exact List.prefix_append t [n]

/-- Helper for 27.4: `η|k` has length `k`. -/
private lemma restrictSeq_length' (η : ℕ → ℕ) (k : ℕ) : (restrictSeq η k).length = k := by
  simp [restrictSeq]

/-- Helper for 27.4: the first `j` entries of `η|k` form `η|j` when `j ≤ k`. -/
private lemma restrictSeq_take' (η : ℕ → ℕ) {j k : ℕ} (h : j ≤ k) :
    (restrictSeq η k).take j = restrictSeq η j := by
  simp [restrictSeq, ← List.map_take, List.take_range, min_eq_left h]

/-- Helper for 27.4: `η|j` is an initial segment of `η|k` when `j ≤ k`. -/
private lemma restrictSeq_initSeg' (η : ℕ → ℕ) {j k : ℕ} (h : j ≤ k) :
    InitSeg (restrictSeq η j) (restrictSeq η k) :=
  ⟨by rw [restrictSeq_length', restrictSeq_length']; exact h, by
    rw [restrictSeq_length', restrictSeq_take' η h]⟩

/-- Helper for 27.4: the tree of `p_t` is contained in the tree of `p`. -/
private lemma ptCond_tree_sub' (p : LaverCondition) (t : List ℕ) : (p.ptCond t).tree ⊆ p.tree := by
  unfold LaverCondition.ptCond
  split_ifs
  · exact fun v hv => hv.1
  · exact subset_refl _

/-- Helper for 27.4: a node of `p` at least as long as the stem extends the stem. -/
private lemma stem_initSeg_of_len' (p : LaverCondition) {u : List ℕ} (hu : u ∈ p.tree)
    (hl : p.stem.length ≤ u.length) : InitSeg p.stem u :=
  initSeg_of_comp_len' (p.isStem.2.1 u hu) hl

/-- Helper for 27.4: the stem belongs to the tree. -/
private lemma stem_mem' (p : LaverCondition) {u : List ℕ} (h : p.stem = u) : u ∈ p.tree := by
  rw [← h]
  exact p.isStem.1

/-- Helper for 27.4: `≤⁰` is transitive. -/
private lemma zeroLE_trans' {a b c : LaverCondition} (h₁ : zeroLE a b) (h₂ : zeroLE b c) :
    zeroLE a c :=
  ⟨le_trans h₁.1 h₂.1, h₁.2.trans h₂.2⟩

/-! ### Gluing conditions above an antichain of nodes -/

/-- Helper for 27.4: the nodes of `p` which, whenever they pass through some `u ∈ K`, lie in `r u`. -/
private def amalgTree (p : LaverCondition) (K : Set (List ℕ)) (r : List ℕ → LaverCondition) :
    Set (List ℕ) :=
  {v | v ∈ p.tree ∧ ∀ u ∈ K, InitSeg u v → v ∈ (r u).tree}

/-- Helper for 27.4: given an antichain `K` of nodes of `p` above its stem and, for each `u ∈ K`, a
condition `r u` with stem `u` inside `p`, the condition obtained from `p` by replacing the part above each
`u ∈ K` with `r u`. -/
private def amalg (p : LaverCondition) (K : Set (List ℕ)) (r : List ℕ → LaverCondition)
    (hext : ∀ u ∈ K, InitSeg p.stem u) (hanti : ∀ u ∈ K, ∀ u' ∈ K, InitSeg u u' → u = u')
    (hstem : ∀ u ∈ K, (r u).stem = u) (htree : ∀ u ∈ K, (r u).tree ⊆ p.tree) : LaverCondition where
  stem := p.stem
  tree := amalgTree p K r
  isTree := ⟨fun v hv => p.isTree.1 hv.1, fun v hv w hw =>
    ⟨p.isTree.2 v hv.1 w hw, fun u hu huw => (r u).isTree.2 v (hv.2 u hu (initSeg_trans huw hw)) w hw⟩⟩
  isStem := by
    refine ⟨⟨p.isStem.1, fun u hu hus => ?_⟩, fun t ht => p.isStem.2.1 t ht.1, fun t ht hst => ?_⟩
    · have he : u = p.stem := initSeg_eq_of_len' hus (hext u hu).1
      rw [← he]
      exact stem_mem' (r u) (hstem u hu)
    · by_cases h : ∃ u ∈ K, InitSeg u t
      · obtain ⟨u, hu, hut⟩ := h
        have htu : t ∈ (r u).tree := ht.2 u hu hut
        have hinf := (r u).isStem.2.2 t htu (by rw [hstem u hu]; exact hut)
        refine hinf.mono fun n hn => ⟨htree u hu hn, fun u' hu' hu'n => ?_⟩
        have hun : InitSeg u (t ++ [n]) := initSeg_trans hut (initSeg_snoc_self' t n)
        rcases initSeg_comparable' hun hu'n with h' | h'
        · rw [← hanti u hu u' hu' h']
          exact hn
        · rw [hanti u' hu' u hu h']
          exact hn
      · push Not at h
        refine (p.isStem.2.2 t ht.1 hst).mono fun n hn => ⟨hn, fun u hu hun => ?_⟩
        rcases initSeg_snoc' hun with h' | h'
        · exact stem_mem' (r u) ((hstem u hu).trans h')
        · exact absurd h' (h u hu)

section amalg

variable {p : LaverCondition} {K : Set (List ℕ)} {r : List ℕ → LaverCondition}
  {hext : ∀ u ∈ K, InitSeg p.stem u} {hanti : ∀ u ∈ K, ∀ u' ∈ K, InitSeg u u' → u = u'}
  {hstem : ∀ u ∈ K, (r u).stem = u} {htree : ∀ u ∈ K, (r u).tree ⊆ p.tree}

/-- Helper for 27.4: the glued condition has the stem of `p` and a smaller tree. -/
private lemma zeroLE_amalg : zeroLE p (amalg p K r hext hanti hstem htree) :=
  ⟨⟨initSeg_refl _, fun _ hv => hv.1⟩, rfl⟩

/-- Helper for 27.4: a node of `p` passing through no member of `K` other than itself is kept. -/
private lemma mem_amalg_of {v : List ℕ} (hv : v ∈ p.tree) (h : ∀ u ∈ K, InitSeg u v → u = v) :
    v ∈ (amalg p K r hext hanti hstem htree).tree :=
  ⟨hv, fun u hu huv => by
    rw [← h u hu huv]
    exact stem_mem' (r u) (hstem u hu)⟩

/-- Helper for 27.4: each glued-in condition lies inside the glued condition. -/
private lemma tree_sub_amalg {u : List ℕ} (hu : u ∈ K) :
    (r u).tree ⊆ (amalg p K r hext hanti hstem htree).tree := by
  intro v hv
  refine ⟨htree u hu hv, fun u' hu' hu'v => ?_⟩
  rcases (r u).isStem.2.1 v hv with h | h
  · rw [hstem u hu] at h
    rw [hanti u' hu' u hu (initSeg_trans hu'v h)]
    exact hv
  · rw [hstem u hu] at h
    rcases initSeg_comparable' h hu'v with h' | h'
    · rw [← hanti u hu u' hu' h']
      exact hv
    · rw [hanti u' hu' u hu h']
      exact hv

/-- Helper for 27.4: if `r u ∈ D` for an open set `D`, then the glued condition's `q_u` is in `D`. -/
private lemma ptCond_amalg_mem {D : Set LaverCondition} (hD : IsUpperSet D) {u : List ℕ} (hu : u ∈ K)
    (hr : r u ∈ D) : (amalg p K r hext hanti hstem htree).ptCond u ∈ D := by
  have huq : u ∈ (amalg p K r hext hanti hstem htree).tree :=
    tree_sub_amalg hu (stem_mem' (r u) (hstem u hu))
  obtain ⟨h1, h2⟩ := LaverCondition.ptCond_of_initSeg huq (hext u hu)
  refine hD ⟨by rw [h1, hstem u hu]; exact initSeg_refl _, ?_⟩ hr
  rw [h2]
  rintro v ⟨hv, hc⟩
  rcases hc with h | h
  · exact (r u).isTree.2 u (stem_mem' (r u) (hstem u hu)) v h
  · exact hv.2 u hu h

end amalg

/-! ### One step of the fusion -/

/-- Helper for 27.4: the property, for a set `D`, that every branch through `q` has an initial segment
`t` with `q_t ∈ D`. -/
private def BranchesMeet (q : LaverCondition) (D : Set LaverCondition) : Prop :=
  ∀ η : ℕ → ℕ, IsBranchThrough q η → ∃ k, q.ptCond (restrictSeq η k) ∈ D

/-- Helper for 27.4: for an open set `D`, the property `BranchesMeet` passes to `≤⁰`-stronger
conditions. -/
private lemma branchesMeet_mono {a b : LaverCondition} {D : Set LaverCondition} (hD : IsUpperSet D)
    (hab : zeroLE a b) (ha : BranchesMeet a D) : BranchesMeet b D := by
  intro η hη
  obtain ⟨k, hk⟩ := ha η fun k => hab.1.2 (hη k)
  refine ⟨k, hD ?_ hk⟩
  by_cases hs : InitSeg b.stem (restrictSeq η k)
  · have hsa : InitSeg a.stem (restrictSeq η k) := by rw [hab.2]; exact hs
    obtain ⟨hb1, hb2⟩ := LaverCondition.ptCond_of_initSeg (hη k) hs
    obtain ⟨ha1, ha2⟩ := LaverCondition.ptCond_of_initSeg (hab.1.2 (hη k)) hsa
    refine ⟨by rw [ha1, hb1]; exact initSeg_refl _, ?_⟩
    rw [ha2, hb2]
    rintro v ⟨hv, hc⟩
    exact ⟨hab.1.2 hv, hc⟩
  · have hsa : ¬ InitSeg a.stem (restrictSeq η k) := by rw [hab.2]; exact hs
    rw [LaverCondition.ptCond_of_not (fun h => hs h.2), LaverCondition.ptCond_of_not (fun h => hsa h.2)]
    exact hab.1

/-- Helper for 27.4: one step of the fusion. For an open dense `D` and a level `n`, there is `q` with
`p ≤⁰ q` which keeps every node of `p` of length at most `|stem p| + n`, and every branch through which
has an initial segment `t` with `q_t ∈ D`. -/
private lemma fusion_step (p : LaverCondition) (D : Set LaverCondition) (hD : IsOpenDense D) (n : ℕ) :
    ∃ q : LaverCondition, zeroLE p q ∧
      (∀ v ∈ p.tree, v.length ≤ p.stem.length + n → v ∈ q.tree) ∧ BranchesMeet q D := by
  classical
  set L := p.stem.length + n with hLdef
  have hL : p.stem.length ≤ L := Nat.le_add_right _ _
  -- First gluing: above each node of length `L`, a condition from Fact 27.3.
  let T : Set (List ℕ) := {t | t ∈ p.tree ∧ t.length = L}
  let r1 : List ℕ → LaverCondition := fun t =>
    Classical.choose (exists_zeroLE_branch_ptCond_le_mem (p.ptCond t) D hD)
  have hr1 : ∀ t, zeroLE (p.ptCond t) (r1 t) ∧ ∀ η : ℕ → ℕ, IsBranchThrough (r1 t) η →
      ∃ k : ℕ, ∃ q ∈ D, zeroLE ((r1 t).ptCond (restrictSeq η k)) q := fun t =>
    Classical.choose_spec (exists_zeroLE_branch_ptCond_le_mem (p.ptCond t) D hD)
  have hText : ∀ t ∈ T, InitSeg p.stem t := fun t ht =>
    stem_initSeg_of_len' p ht.1 (by rw [ht.2]; exact hL)
  have hTanti : ∀ u ∈ T, ∀ u' ∈ T, InitSeg u u' → u = u' := fun u hu u' hu' h =>
    initSeg_eq_of_len' h (by rw [hu.2, hu'.2])
  have hr1stem : ∀ t ∈ T, (r1 t).stem = t := by
    intro t ht
    rw [← (hr1 t).1.2]
    exact (LaverCondition.ptCond_of_initSeg ht.1 (hText t ht)).1
  have hr1tree : ∀ t ∈ T, (r1 t).tree ⊆ p.tree := fun t _ =>
    (hr1 t).1.1.2.trans (ptCond_tree_sub' p t)
  let p1 := amalg p T r1 hText hTanti hr1stem hr1tree
  have hp1stem : p1.stem = p.stem := rfl
  -- Second gluing: at the first node of length at least `L` with a witness in `D`.
  let Good : List ℕ → Prop := fun u => ∃ r ∈ D, zeroLE (p1.ptCond u) r
  let K : Set (List ℕ) := {u | u ∈ p1.tree ∧ L ≤ u.length ∧ Good u ∧
    ∀ j, L ≤ j → j < u.length → ¬ Good (u.take j)}
  let r2 : List ℕ → LaverCondition := fun u => if h : Good u then Classical.choose h else p1
  have hr2 : ∀ u, Good u → r2 u ∈ D ∧ zeroLE (p1.ptCond u) (r2 u) := by
    intro u h
    simp only [r2, h, ↓reduceDIte]
    exact Classical.choose_spec h
  have hKext : ∀ u ∈ K, InitSeg p1.stem u := fun u hu =>
    stem_initSeg_of_len' p1 hu.1 (by rw [hp1stem]; exact hL.trans hu.2.1)
  have hKanti : ∀ u ∈ K, ∀ u' ∈ K, InitSeg u u' → u = u' := by
    intro u hu u' hu' h
    by_contra hne
    apply hu'.2.2.2 u.length hu.2.1 (initSeg_len_lt' h hne)
    rw [h.2]
    exact hu.2.2.1
  have hr2stem : ∀ u ∈ K, (r2 u).stem = u := by
    intro u hu
    rw [← (hr2 u hu.2.2.1).2.2]
    exact (LaverCondition.ptCond_of_initSeg hu.1 (hKext u hu)).1
  have hr2tree : ∀ u ∈ K, (r2 u).tree ⊆ p1.tree := fun u hu =>
    (hr2 u hu.2.2.1).2.1.2.trans (ptCond_tree_sub' p1 u)
  refine ⟨amalg p1 K r2 hKext hKanti hr2stem hr2tree, zeroLE_trans' zeroLE_amalg zeroLE_amalg,
    fun v hv hvL => ?_, fun η hη => ?_⟩
  · refine mem_amalg_of (mem_amalg_of hv fun u hu huv => ?_) fun u hu huv => ?_
    · exact initSeg_eq_of_len' huv (by rw [hu.2]; exact hvL)
    · exact initSeg_eq_of_len' huv (hvL.trans hu.2.1)
  · have hη1 : IsBranchThrough p1 η := fun k => (hη k).1
    have ht : restrictSeq η L ∈ T := ⟨(hη1 L).1, restrictSeq_length' η L⟩
    have hηr : IsBranchThrough (r1 (restrictSeq η L)) η := by
      intro k
      rcases le_total k L with hk | hk
      · exact (r1 _).isTree.2 _ (stem_mem' _ (hr1stem _ ht)) _ (restrictSeq_initSeg' η hk)
      · exact (hη1 k).2 _ ht (restrictSeq_initSeg' η hk)
    obtain ⟨k, r, hrD, hr⟩ := (hr1 _).2 η hηr
    have hw : r.stem = restrictSeq η (max k L) ∧ r.tree ⊆ (r1 (restrictSeq η L)).tree := by
      refine ⟨?_, hr.1.2.trans (ptCond_tree_sub' _ _)⟩
      rw [← hr.2]
      by_cases hkL : L ≤ k
      · rw [max_eq_left hkL]
        exact (LaverCondition.ptCond_of_initSeg (hηr k)
          (by rw [hr1stem _ ht]; exact restrictSeq_initSeg' η hkL)).1
      · rw [max_eq_right (le_of_not_ge hkL), LaverCondition.ptCond_of_not]
        · exact hr1stem _ ht
        · rintro ⟨-, h⟩
          rw [hr1stem _ ht] at h
          have := h.1
          rw [restrictSeq_length', restrictSeq_length'] at this
          exact hkL this
    have hgood : Good (restrictSeq η (max k L)) := by
      refine ⟨r, hrD, ?_⟩
      have hwl : p1.stem.length ≤ (restrictSeq η (max k L)).length := by
        rw [restrictSeq_length', hp1stem]
        exact hL.trans (le_max_right _ _)
      obtain ⟨hs1, ht1⟩ :=
        LaverCondition.ptCond_of_initSeg (hη1 _) (stem_initSeg_of_len' p1 (hη1 _) hwl)
      refine ⟨⟨by rw [hs1, hw.1]; exact initSeg_refl _, ?_⟩, by rw [hs1, hw.1]⟩
      rw [ht1]
      intro v hv
      refine ⟨tree_sub_amalg ht (hw.2 hv), ?_⟩
      rw [← hw.1]
      exact r.isStem.2.1 v hv
    have hex : ∃ j, L ≤ j ∧ Good (restrictSeq η j) := ⟨max k L, le_max_right _ _, hgood⟩
    have hK : restrictSeq η (Nat.find hex) ∈ K := by
      refine ⟨hη1 _, by rw [restrictSeq_length']; exact (Nat.find_spec hex).1,
        (Nat.find_spec hex).2, fun j hLj hj hg => ?_⟩
      rw [restrictSeq_length'] at hj
      rw [restrictSeq_take' η hj.le] at hg
      exact Nat.find_min hex hj ⟨hLj, hg⟩
    exact ⟨Nat.find hex, ptCond_amalg_mem hD.1 hK (hr2 _ hK.2.2.1).1⟩

/-! ### The fusion sequence and its limit -/

/-- Helper for 27.4: the fusion sequence; step `n + 1` handles `D n` at level `|stem| + n`. -/
private noncomputable def fusionSeq_I27_4 (D : ℕ → Set LaverCondition) (hD : ∀ n, IsOpenDense (D n))
    (p₀ : LaverCondition) : ℕ → LaverCondition
  | 0 => p₀
  | n + 1 => Classical.choose (fusion_step (fusionSeq_I27_4 D hD p₀ n) (D n) (hD n) n)

section fusion

variable (D : ℕ → Set LaverCondition) (hD : ∀ n, IsOpenDense (D n)) (p₀ : LaverCondition)

/-- Helper for 27.4: the properties of one step of the fusion sequence. -/
private lemma fusionSeq_spec (n : ℕ) :
    zeroLE (fusionSeq_I27_4 D hD p₀ n) (fusionSeq_I27_4 D hD p₀ (n + 1)) ∧
      (∀ v ∈ (fusionSeq_I27_4 D hD p₀ n).tree, v.length ≤ (fusionSeq_I27_4 D hD p₀ n).stem.length + n →
        v ∈ (fusionSeq_I27_4 D hD p₀ (n + 1)).tree) ∧
      BranchesMeet (fusionSeq_I27_4 D hD p₀ (n + 1)) (D n) :=
  Classical.choose_spec (fusion_step (fusionSeq_I27_4 D hD p₀ n) (D n) (hD n) n)

/-- Helper for 27.4: every condition of the fusion sequence has the stem of `p₀`. -/
private lemma fusionSeq_stem (n : ℕ) : (fusionSeq_I27_4 D hD p₀ n).stem = p₀.stem := by
  induction n with
  | zero => rfl
  | succ n ih => exact ((fusionSeq_spec D hD p₀ n).1.2).symm.trans ih

/-- Helper for 27.4: the trees of the fusion sequence decrease. -/
private lemma fusionSeq_antitone {m i : ℕ} (h : m ≤ i) :
    (fusionSeq_I27_4 D hD p₀ i).tree ⊆ (fusionSeq_I27_4 D hD p₀ m).tree := by
  induction i, h using Nat.le_induction with
  | base => exact subset_refl _
  | succ i _ ih => exact ((fusionSeq_spec D hD p₀ i).1.1.2).trans ih

/-- Helper for 27.4: a node of length at most `|stem| + m` in step `m` stays in all later steps. -/
private lemma fusionSeq_agree {m : ℕ} {v : List ℕ} (hv : v ∈ (fusionSeq_I27_4 D hD p₀ m).tree)
    (hl : v.length ≤ p₀.stem.length + m) {i : ℕ} (h : m ≤ i) : v ∈ (fusionSeq_I27_4 D hD p₀ i).tree := by
  induction i, h using Nat.le_induction with
  | base => exact hv
  | succ i hmi ih =>
    exact (fusionSeq_spec D hD p₀ i).2.1 v ih (by rw [fusionSeq_stem]; omega)

/-- Helper for 27.4: the intersection of the fusion sequence, a condition with the stem of `p₀`. -/
private noncomputable def fusionLimit : LaverCondition where
  stem := p₀.stem
  tree := ⋂ n, (fusionSeq_I27_4 D hD p₀ n).tree
  isTree := ⟨fun v hv => p₀.isTree.1 (Set.mem_iInter.mp hv 0), fun v hv w hw =>
    Set.mem_iInter.mpr fun n => (fusionSeq_I27_4 D hD p₀ n).isTree.2 v (Set.mem_iInter.mp hv n) w hw⟩
  isStem := by
    refine ⟨Set.mem_iInter.mpr fun n => stem_mem' _ (fusionSeq_stem D hD p₀ n),
      fun t ht => p₀.isStem.2.1 t (Set.mem_iInter.mp ht 0), fun t ht hst => ?_⟩
    have htm : t ∈ (fusionSeq_I27_4 D hD p₀ (t.length + 1)).tree := Set.mem_iInter.mp ht _
    have hinf := (fusionSeq_I27_4 D hD p₀ (t.length + 1)).isStem.2.2 t htm
      (by rw [fusionSeq_stem]; exact hst)
    refine hinf.mono fun n hn => Set.mem_iInter.mpr fun i => ?_
    rcases le_total i (t.length + 1) with hi | hi
    · exact fusionSeq_antitone D hD p₀ hi hn
    · exact fusionSeq_agree D hD p₀ hn (by simp) hi

end fusion

/-- Halbeisen 27.4. If `D n` is an open dense set of Laver conditions for each `n`, and `p₀` is a Laver
condition, then there is `q` with `p₀ ≤⁰ q` such that for every `n` some front of `q` consists of nodes
`t` of `q` with `q_t ∈ D n`. -/
theorem exists_zeroLE_front_in_open_dense_sets (D : ℕ → Set LaverCondition)
    (hD : ∀ n, IsOpenDense (D n)) (p₀ : LaverCondition) :
    ∃ q : LaverCondition, zeroLE p₀ q ∧
      ∀ n, ∃ F : Set (List ℕ), IsFront q F ∧
        F ⊆ {t : List ℕ | t ∈ q ∧ q.ptCond t ∈ D n} := by
  classical
  let q := fusionLimit D hD p₀
  have hq : ∀ n, zeroLE (fusionSeq_I27_4 D hD p₀ n) q := fun n =>
    ⟨⟨by rw [fusionSeq_stem]; exact initSeg_refl _, fun v hv => Set.mem_iInter.mp hv n⟩,
      fusionSeq_stem D hD p₀ n⟩
  refine ⟨q, hq 0, fun n => ?_⟩
  have hP : BranchesMeet q (D n) :=
    branchesMeet_mono (hD n).1 (hq (n + 1)) (fusionSeq_spec D hD p₀ n).2.2
  refine ⟨{t | t ∈ q.tree ∧ q.ptCond t ∈ D n ∧ ∀ j < t.length, q.ptCond (t.take j) ∉ D n},
    ⟨fun t ht => ht.1, ?_, ?_⟩, fun t ht => ⟨ht.1, ht.2.1⟩⟩
  · rintro a ha b hb ⟨hab, hne⟩
    apply hb.2.2 a.length (initSeg_len_lt' hab hne)
    rw [hab.2]
    exact ha.2.1
  · intro η hη
    have hex := hP η hη
    refine ⟨Nat.find hex, hη _, Nat.find_spec hex, fun j hj => ?_⟩
    rw [restrictSeq_length'] at hj
    rw [restrictSeq_take' η hj.le]
    exact Nat.find_min hex hj

end Halbeisen

end I27_4

section I27_6

/-!
## Halbeisen 27.6: Mathias forcing for a Ramsey ultrafilter and restricted Laver forcing are equivalent

The item asserts that, for a Ramsey ultrafilter `U`, the Mathias poset `M_U` and the restricted Laver
poset `L_U` are equivalent forcing notions. Equivalence is proved through a dense embedding `h` from
`M_U` to `L_U`, which the book defines by sending a Mathias condition `(s̃, x)` to the Laver condition with
stem the increasing enumeration of `s̃` and with the tree built from `x`. The book leaves that tree
implicit; `laverTreeOf` is the tree whose nodes are fixed by the book's clauses. The formalisation states
the existence of such a map, and that every map with these values is a dense embedding (the two clauses
of Chapter 15's `IsDenseEmbedding`). The claim that `L_U` and `M_U` are equivalent in the sense of
Chapter 15 is not formalized: that notion is defined through generic models and is a deferred meta-level
notion (class `DEFERRED_META`), reached from the dense embedding via the book's Fact 15.3.

Conventions: the Mathias poset is `MathiasPoset` of the family of sets in `U`, the restricted Laver poset
is `LaverRestricted` of `U` viewed as a filter. The hypothesis that `U` is a free filter is the restoration
that Chapter 27 requires for `L_F`; it follows from `IsRamseyUltrafilter U`. The forcing-notion hypotheses
of Chapter 15 are added to the dense-embedding statement, as the book speaks of forcing notions there. The
book's `max(∅)` is not fixed; for the empty stem the tree clause is read as vacuous, as in Chapter 26.
-/

namespace Halbeisen

-- LOCAL DEF
/-- The family of sets in the ultrafilter `U`, the family `E` over which the Mathias poset `M_U` is built. -/
def ultrafilterFamily (U : Ultrafilter ℕ) : Set (Set ℕ) :=
  {x | x ∈ U}

-- LOCAL DEF
/-- The tree `T(x)` of the book's map for a stem `s` (a strictly increasing list) and a set `x`. Its nodes are
the strictly increasing lists that are initial segments of `s`, together with the lists extending `s` whose
entries after `s` all lie in `x`. For a node `t` extending `s`, the next set is `x` above `max t`, which is the
book's `x \ (max t + 1)`. -/
def laverTreeOf (s : List ℕ) (x : Set ℕ) : Set (List ℕ) :=
  {t | t ∈ seqLT ∧ (InitSeg t s ∨ (InitSeg s t ∧ ∀ n ∈ t.drop s.length, n ∈ x))}

/-! ### Sorted lists -/

private lemma sort_pairwise_lt (s : Finset ℕ) : (s.sort (· ≤ ·)).Pairwise (· < ·) := by
  have h1 : (s.sort (· ≤ ·)).Pairwise (· ≤ ·) := Finset.pairwise_sort s (· ≤ ·)
  have h2 : (s.sort (· ≤ ·)).Pairwise (· ≠ ·) := Finset.sort_nodup s (· ≤ ·)
  exact (h1.and h2).imp fun h => lt_of_le_of_ne h.1 h.2

private lemma sort_insert_max (t : Finset ℕ) (b : ℕ) (hb : ∀ x ∈ t, x < b) :
    (insert b t).sort (· ≤ ·) = t.sort (· ≤ ·) ++ [b] := by
  have hbt : b ∉ t := fun h => lt_irrefl b (hb b h)
  have hnd : (t.sort (· ≤ ·) ++ [b]).Nodup := by
    refine List.nodup_append.2 ⟨Finset.sort_nodup _ _, List.nodup_singleton _, ?_⟩
    intro x hx y hy hxy
    rw [List.mem_singleton] at hy
    subst hy
    subst hxy
    exact hbt ((Finset.mem_sort _).1 hx)
  have hperm : List.Perm ((insert b t).sort (· ≤ ·)) (t.sort (· ≤ ·) ++ [b]) :=
    (List.perm_ext_iff_of_nodup (Finset.sort_nodup _ _) hnd).2 fun x => by
      simp [Finset.mem_sort, or_comm]
  refine List.Perm.eq_of_pairwise' (Finset.pairwise_sort _ _) ?_ hperm
  refine List.pairwise_append.2 ⟨Finset.pairwise_sort _ _, List.pairwise_singleton _ _, ?_⟩
  intro a ha c hc
  rw [List.mem_singleton] at hc
  subst hc
  exact (hb a ((Finset.mem_sort _).1 ha)).le

private lemma sort_initSeg_aux : ∀ t : Finset ℕ, ∀ s : Finset ℕ, s ⊆ t →
    (∀ a ∈ s, ∀ b ∈ t, b ∉ s → a < b) → s.sort (· ≤ ·) <+: t.sort (· ≤ ·) := by
  intro t
  induction t using Finset.induction_on_max with
  | empty =>
    intro s hst _
    have : s = ∅ := Finset.subset_empty.1 hst
    subst this
    simp
  | insert b t hlt ih =>
    intro s hst hcond
    by_cases hb : b ∈ s
    · have hts : t ⊆ s := by
        intro c hc
        by_contra hcs
        exact absurd (hcond b hb c (Finset.mem_insert_of_mem hc) hcs) (not_lt.2 (hlt c hc).le)
      have hseq : s = insert b t := by
        apply Finset.Subset.antisymm hst
        intro c hc
        rcases Finset.mem_insert.1 hc with rfl | hc'
        · exact hb
        · exact hts hc'
      subst hseq
      exact List.prefix_refl _
    · have hsub : s ⊆ t := by
        intro c hc
        rcases Finset.mem_insert.1 (hst hc) with rfl | h
        · exact absurd hc hb
        · exact h
      have hcond' : ∀ a ∈ s, ∀ c ∈ t, c ∉ s → a < c := fun a ha c hc hcs =>
        hcond a ha c (Finset.mem_insert_of_mem hc) hcs
      rw [sort_insert_max t b hlt]
      exact (ih s hsub hcond').trans (List.prefix_append _ _)

private lemma sort_initSeg (s t : Finset ℕ) (hst : s ⊆ t)
    (hcond : ∀ a ∈ s, ∀ b ∈ t, b ∉ s → a < b) :
    InitSeg (s.sort (· ≤ ·)) (t.sort (· ≤ ·)) :=
  (initSeg_iff_isPrefix _ _).2 (sort_initSeg_aux t s hst hcond)

/-! ### Small list and filter facts -/

private lemma not_mem_of_nodup_append {A B : List ℕ} {x : ℕ} (hn : (A ++ B).Nodup) (hx : x ∈ B) :
    x ∉ A := by
  intro hA
  exact (List.nodup_append.1 hn).2.2 x hA x hx rfl

private lemma exists_bound_of_range (A : ℕ → ℕ) (l : List ℕ) (h : ∀ x ∈ l, x ∈ Set.range A) :
    ∃ i, ∀ x ∈ l, ∃ k < i, x = A k := by
  induction l with
  | nil => exact ⟨0, by simp⟩
  | cons y l ih =>
    obtain ⟨i, hi⟩ := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    obtain ⟨k, hk⟩ := h y List.mem_cons_self
    refine ⟨max i (k + 1), ?_⟩
    intro x hx
    rcases List.mem_cons.1 hx with rfl | hx
    · exact ⟨k, by omega, hk.symm⟩
    · obtain ⟨j, hj, hxj⟩ := hi x hx
      exact ⟨j, by omega, hxj⟩

private lemma cofinite_compl_mem {U : Filter ℕ} (hF : IsFreeFilter U) (B : ℕ) :
    (Set.Iic B)ᶜ ∈ U :=
  ((isFreeFilter_iff U).1 hF).2 _ (by rw [compl_compl]; exact Set.finite_Iic B)

/-! ### The trees `T(x)` as Laver trees -/

private lemma laverTreeOf_isIncTree (s : List ℕ) (x : Set ℕ) : IsIncTree (laverTreeOf s x) := by
  refine ⟨fun t ht => ht.1, fun t ht u hu => ?_⟩
  obtain ⟨htSeq, hcase⟩ := ht
  have huSeq : u ∈ seqLT := List.Pairwise.sublist ((initSeg_iff_isPrefix _ _).1 hu).sublist htSeq
  refine ⟨huSeq, ?_⟩
  rcases hcase with hts | ⟨hst, htail⟩
  · exact Or.inl (initSeg_trans hu hts)
  · have hut := (initSeg_iff_isPrefix _ _).1 hu
    obtain ⟨w, hw⟩ := hut
    by_cases hl : u.length ≤ s.length
    · left
      refine (initSeg_iff_isPrefix _ _).2 ?_
      exact List.prefix_of_prefix_length_le ⟨w, hw⟩ ((initSeg_iff_isPrefix _ _).1 hst) hl
    · right
      refine ⟨(initSeg_iff_isPrefix _ _).2 (List.prefix_of_prefix_length_le
        ((initSeg_iff_isPrefix _ _).1 hst) ⟨w, hw⟩ (by omega)), ?_⟩
      intro n hn
      apply htail n
      rw [← hw, List.drop_append_of_le_length (by omega : s.length ≤ u.length)]
      exact List.mem_append_left _ hn

/-- Members of the tree of `S`, extending `S`, have their tail in `x`. -/
private lemma tail_mem_of_tree {S t : List ℕ} {x : Set ℕ} (ht : t ∈ laverTreeOf S x) :
    ∀ n ∈ t.drop S.length, n ∈ x := by
  obtain ⟨_, hcase⟩ := ht
  rcases hcase with h | ⟨_, h⟩
  · intro n hn
    rw [List.drop_eq_nil_of_le h.1] at hn
    simp at hn
  · exact h

private lemma laverTree_next_superset {S : List ℕ} {x : Set ℕ} {t : List ℕ}
    (ht : t ∈ laverTreeOf S x) (hSt : InitSeg S t) {n : ℕ} (hn : n ∈ x)
    (hbound : ∀ y ∈ t, y < n) : n ∈ nextSet (laverTreeOf S x) t := by
  show t ++ [n] ∈ laverTreeOf S x
  have htSeq : t ∈ seqLT := ht.1
  refine ⟨?_, Or.inr ⟨?_, ?_⟩⟩
  · refine List.pairwise_append.2 ⟨htSeq, List.pairwise_singleton _ _, ?_⟩
    intro a ha b hb
    rw [List.mem_singleton] at hb
    subst hb
    exact hbound a ha
  · exact (initSeg_iff_isPrefix _ _).2 (((initSeg_iff_isPrefix _ _).1 hSt).trans (List.prefix_append _ _))
  · have hle : S.length ≤ t.length := hSt.1
    rw [List.drop_append_of_le_length hle]
    intro y hy
    rcases List.mem_append.1 hy with h | h
    · exact tail_mem_of_tree ht y h
    · rw [List.mem_singleton] at h
      subst h
      exact hn

private lemma laverTree_next_mem (U : Filter ℕ) (hF : IsFreeFilter U) (S : List ℕ) (x : Set ℕ)
    (hxU : x ∈ U) (t : List ℕ) (ht : t ∈ laverTreeOf S x) (hSt : InitSeg S t) :
    nextSet (laverTreeOf S x) t ∈ U := by
  refine Filter.mem_of_superset (Filter.inter_mem hxU (cofinite_compl_mem hF t.sum)) ?_
  rintro n ⟨hn, hnB⟩
  refine laverTree_next_superset ht hSt hn (fun y hy => ?_)
  have h1 : y ≤ t.sum := List.le_sum_of_mem hy
  have h2 : t.sum < n := lt_of_not_ge (fun h => hnB (by simpa using h))
  omega

private lemma laverTree_next_infinite (U : Filter ℕ) (hF : IsFreeFilter U) (S : List ℕ) (x : Set ℕ)
    (hxU : x ∈ U) (t : List ℕ) (ht : t ∈ laverTreeOf S x) (hSt : InitSeg S t) :
    (nextSet (laverTreeOf S x) t).Infinite := by
  have hinf : x.Infinite := ((isFreeFilter_iff U).1 hF).1 x hxU
  refine Set.Infinite.mono (s := x \ Set.Iic t.sum) ?_ (hinf.sdiff (Set.finite_Iic t.sum))
  intro n hn
  refine laverTree_next_superset ht hSt hn.1 (fun y hy => ?_)
  have h1 : y ≤ t.sum := List.le_sum_of_mem hy
  have h2 : ¬ n ≤ t.sum := hn.2
  omega

private lemma laverTree_isLaverStem (U : Filter ℕ) (hF : IsFreeFilter U) (S : List ℕ) (x : Set ℕ)
    (hS : S.Pairwise (· < ·)) (hxU : x ∈ U) : IsLaverStem (laverTreeOf S x) S := by
  refine ⟨?_, ?_, ?_⟩
  · refine ⟨hS, Or.inr ⟨initSeg_refl S, ?_⟩⟩
    intro n hn
    simp at hn
  · intro t ht
    rcases ht.2 with h | h
    · exact Or.inl h
    · exact Or.inr h.1
  · intro t ht hSt
    exact laverTree_next_infinite U hF S x hxU t ht hSt

/-! ### The order of Mathias conditions as an order of trees -/

private lemma notMem_drop_of_nodup {S0 S1 : List ℕ} (hpre : S0 <+: S1) (hS1 : S1.Nodup) {n : ℕ}
    (hn : n ∈ S1.drop S0.length) : n ∉ S0 := by
  have htake : S0 = S1.take S0.length := List.prefix_iff_eq_take.1 hpre
  rw [htake]
  have h := hS1
  rw [← List.take_append_drop S0.length S1] at h
  exact not_mem_of_nodup_append h hn

private lemma mathiasLE_iff_laver (U : Ultrafilter ℕ) (p q : Finset ℕ × Set ℕ)
    (hp : MathiasCond (ultrafilterFamily U) p.1 p.2) (hq : MathiasCond (ultrafilterFamily U) q.1 q.2) :
    MathiasLE p q ↔ InitSeg (p.1.sort (· ≤ ·)) (q.1.sort (· ≤ ·)) ∧
      laverTreeOf (q.1.sort (· ≤ ·)) q.2 ⊆ laverTreeOf (p.1.sort (· ≤ ·)) p.2 := by
  constructor
  · rintro ⟨hsub, hx, hres⟩
    have hcond : ∀ a ∈ p.1, ∀ b ∈ q.1, b ∉ p.1 → a < b := by
      intro a ha b hb hbn
      exact hp.2 a ha b (hres (Finset.mem_coe.2 (Finset.mem_sdiff.2 ⟨hb, hbn⟩)))
    have hinit := sort_initSeg p.1 q.1 hsub hcond
    refine ⟨hinit, ?_⟩
    have hpre := (initSeg_iff_isPrefix _ _).1 hinit
    have hmemS : ∀ n ∈ q.1.sort (· ≤ ·), n ∉ p.1.sort (· ≤ ·) → n ∈ p.2 := by
      intro n hn hn'
      rw [Finset.mem_sort] at hn hn'
      exact hres (Finset.mem_coe.2 (Finset.mem_sdiff.2 ⟨hn, hn'⟩))
    have hndS : (q.1.sort (· ≤ ·)).Nodup := Finset.sort_nodup _ _
    rintro t ⟨htSeq, hcase⟩
    refine ⟨htSeq, ?_⟩
    have htnd : t.Nodup := htSeq.imp (fun h => ne_of_lt h)
    rcases hcase with hts | ⟨hst, htail⟩
    · have hts' := (initSeg_iff_isPrefix _ _).1 hts
      by_cases hl : t.length ≤ (p.1.sort (· ≤ ·)).length
      · exact Or.inl ((initSeg_iff_isPrefix _ _).2 (List.prefix_of_prefix_length_le hts' hpre hl))
      · right
        have hS0t : p.1.sort (· ≤ ·) <+: t :=
          List.prefix_of_prefix_length_le hpre hts' (by omega)
        refine ⟨(initSeg_iff_isPrefix _ _).2 hS0t, ?_⟩
        intro n hn
        obtain ⟨v, hv⟩ := hS0t
        rw [← hv, List.drop_left' rfl] at hn
        have hnt : n ∈ t := by rw [← hv]; exact List.mem_append_right _ hn
        have hnS0 : n ∉ p.1.sort (· ≤ ·) := by
          rw [← hv] at htnd
          exact not_mem_of_nodup_append htnd hn
        exact hmemS n (hts'.subset hnt) hnS0
    · have hst' := (initSeg_iff_isPrefix _ _).1 hst
      obtain ⟨v, hv⟩ := hst'
      have hS0t : p.1.sort (· ≤ ·) <+: t := by
        rw [← hv]
        exact hpre.trans (List.prefix_append _ _)
      right
      refine ⟨(initSeg_iff_isPrefix _ _).2 hS0t, ?_⟩
      intro n hn
      rw [← hv, List.drop_append_of_le_length hpre.length_le] at hn
      rcases List.mem_append.1 hn with h1 | h1
      · have hnS0 : n ∉ p.1.sort (· ≤ ·) := notMem_drop_of_nodup hpre hndS h1
        have hnS1 : n ∈ q.1.sort (· ≤ ·) := (List.drop_sublist _ _).subset h1
        exact hmemS n hnS1 hnS0
      · have hv' : n ∈ v := h1
        have := htail n (by rw [← hv, List.drop_left' rfl]; exact hv')
        exact hx this
  · rintro ⟨hinit, hincl⟩
    have hpre := (initSeg_iff_isPrefix _ _).1 hinit
    refine ⟨?_, ?_, ?_⟩
    · intro x hx
      exact (Finset.mem_sort _).1 (hpre.subset ((Finset.mem_sort _).2 hx))
    · intro n hn
      have hpair := sort_pairwise_lt q.1
      have hu : q.1.sort (· ≤ ·) ++ [n] ∈ laverTreeOf (q.1.sort (· ≤ ·)) q.2 := by
        refine ⟨?_, Or.inr ⟨?_, ?_⟩⟩
        · refine List.pairwise_append.2 ⟨hpair, List.pairwise_singleton _ _, ?_⟩
          intro a ha b hb
          rw [List.mem_singleton] at hb
          rw [hb]
          exact hq.2 a ((Finset.mem_sort _).1 ha) n hn
        · exact (initSeg_iff_isPrefix _ _).2 (List.prefix_append _ _)
        · simp [hn]
      have hmem := hincl hu
      rcases hmem.2 with hA | ⟨hB, htail⟩
      · exfalso
        have h1 := (initSeg_iff_isPrefix _ _).1 hA
        have h2 := hpre.length_le
        have h3 := h1.length_le
        simp only [List.length_append, List.length_singleton] at h3
        omega
      · apply htail n
        rw [List.drop_append_of_le_length hpre.length_le]
        exact List.mem_append_right _ (List.mem_singleton_self n)
    · intro m hm
      rw [Finset.mem_coe, Finset.mem_sdiff] at hm
      obtain ⟨hmq, hmp⟩ := hm
      have hmS1 : m ∈ q.1.sort (· ≤ ·) := (Finset.mem_sort _).2 hmq
      have hmS0 : m ∉ p.1.sort (· ≤ ·) := fun h => hmp ((Finset.mem_sort _).1 h)
      obtain ⟨P, Q, hPQ⟩ := List.append_of_mem hmS1
      have hpref : P ++ [m] <+: q.1.sort (· ≤ ·) := ⟨Q, by rw [hPQ]; simp⟩
      have hpair := sort_pairwise_lt q.1
      have hu : P ++ [m] ∈ laverTreeOf (q.1.sort (· ≤ ·)) q.2 :=
        ⟨List.Pairwise.sublist hpref.sublist hpair, Or.inl ((initSeg_iff_isPrefix _ _).2 hpref)⟩
      have hmem := hincl hu
      rcases hmem.2 with hA | ⟨hB, htail⟩
      · exfalso
        have h1 := (initSeg_iff_isPrefix _ _).1 hA
        exact hmS0 (h1.subset (List.mem_append_right _ (List.mem_singleton_self m)))
      · have hB' := (initSeg_iff_isPrefix _ _).1 hB
        have hk : (p.1.sort (· ≤ ·)).length ≤ P.length := by
          by_contra hk
          have hl2 := hB'.length_le
          simp only [List.length_append, List.length_singleton] at hl2
          have heq : p.1.sort (· ≤ ·) = P ++ [m] :=
            hB'.eq_of_length (by simp only [List.length_append, List.length_singleton]; omega)
          exact hmS0 (by rw [heq]; exact List.mem_append_right _ (List.mem_singleton_self m))
        apply htail m
        rw [List.drop_append_of_le_length hk]
        exact List.mem_append_right _ (List.mem_singleton_self m)

/-! ### The existence of the map -/

/-- Halbeisen 27.6. For a Ramsey ultrafilter `U`, there is a map from the Mathias poset `M_U` to the
restricted Laver poset `L_U` sending each Mathias condition `(s̃, x)` to a Laver condition with stem the
increasing enumeration of `s̃` and with tree `T(x)`. -/
theorem exists_mathias_to_laver_map (U : Ultrafilter ℕ) (hU : IsRamseyUltrafilter U)
    (hF : IsFreeFilter (U : Filter ℕ)) :
    ∃ h : MathiasPoset (ultrafilterFamily U) → LaverRestricted (U : Filter ℕ),
      ∀ p : MathiasPoset (ultrafilterFamily U),
        (h p).1.stem = p.1.1.sort (· ≤ ·) ∧ (h p).1.tree = laverTreeOf (p.1.1.sort (· ≤ ·)) p.1.2 := by
  have _hU := hU
  refine ⟨fun p => ⟨⟨p.1.1.sort (· ≤ ·), laverTreeOf (p.1.1.sort (· ≤ ·)) p.1.2,
    laverTreeOf_isIncTree _ _, laverTree_isLaverStem (U : Filter ℕ) hF _ _ (sort_pairwise_lt _) p.2.1⟩,
    fun t ht hst => laverTree_next_mem (U : Filter ℕ) hF _ _ p.2.1 t ht hst⟩, fun p => ⟨rfl, rfl⟩⟩

/-! ### Sorted enumerations of finite sets and the diagonal set of a Laver condition -/

private lemma sort_toFinset_eq (l : List ℕ) (hl : l.Pairwise (· < ·)) :
    l.toFinset.sort (· ≤ ·) = l := by
  have hnd : l.Nodup := hl.imp (fun h => ne_of_lt h)
  refine List.Perm.eq_of_pairwise' (Finset.pairwise_sort _ _) (hl.imp le_of_lt) ?_
  exact (List.perm_ext_iff_of_nodup (Finset.sort_nodup _ _) hnd).2 fun x => by
    simp [Finset.mem_sort]

/-! ### The Maiden's strategy of the book's game -/

open Classical in
/-- The set `next_T(t)` when `t` is a node of `T`, and the whole of `ω` otherwise. -/
private noncomputable def hbNext (T : Set (List ℕ)) (t : List ℕ) : Set ℕ :=
  if t ∈ T then nextSet T t else Set.univ

open Classical in
/-- The Maiden's strategy: she starts with `next(s0) ∩ (B, ∞)`, and after the Death moves `a_0 < … < a_n`
she plays her previous set intersected with `next(s0 ⌢ s ⌢ a_n)` for every finite sub-list `s` of the earlier
moves. -/
private noncomputable def hbStrat (s0 : List ℕ) (T0 : Set (List ℕ)) (B : ℕ) :
    MaidenStrategy (Set ℕ) ℕ := fun h =>
  match h.getLast? with
  | none => hbNext T0 s0 ∩ Set.Ioi B
  | some p => p.1 ∩ ⋂ s ∈ ((h.map Prod.snd).dropLast).sublists, hbNext T0 (s0 ++ s ++ [p.2])

private lemma hbNext_mem {U : Filter ℕ} {s0 : List ℕ} {T0 : Set (List ℕ)}
    (hres : ∀ t ∈ T0, InitSeg s0 t → nextSet T0 t ∈ U) {t : List ℕ} (ht : InitSeg s0 t) :
    hbNext T0 t ∈ U := by
  unfold hbNext
  split_ifs with h
  · exact hres t h ht
  · exact Filter.univ_mem

private lemma hbNext_of_mem {T : Set (List ℕ)} {t : List ℕ} (h : t ∈ T) :
    hbNext T t = nextSet T t := by
  unfold hbNext
  simp [h]

private lemma listInter_mem {U : Filter ℕ} (L : List (List ℕ)) (f : List ℕ → Set ℕ)
    (hf : ∀ s, f s ∈ U) : (⋂ s ∈ L, f s) ∈ U := by
  induction L with
  | nil => simp
  | cons a L ih =>
    simp only [List.mem_cons, Set.iInter_iInter_eq_or_left]
    exact Filter.inter_mem (hf a) ih

private lemma hbStrat_mem {U : Filter ℕ} {s0 : List ℕ} {T0 : Set (List ℕ)} {B : ℕ}
    (hres : ∀ t ∈ T0, InitSeg s0 t → nextSet T0 t ∈ U) (hIoi : Set.Ioi B ∈ U)
    (h : List (Set ℕ × ℕ)) (hh : ∀ p ∈ h, p.1 ∈ U) : hbStrat s0 T0 B h ∈ U := by
  unfold hbStrat
  split
  · exact Filter.inter_mem (hbNext_mem hres (initSeg_refl s0)) hIoi
  · rename_i p hp
    refine Filter.inter_mem (hh p (List.mem_of_getLast? hp)) ?_
    exact listInter_mem _ (fun s => hbNext T0 (s0 ++ s ++ [p.2]))
      (fun s => hbNext_mem hres ((initSeg_iff_isPrefix _ _).2 ⟨s ++ [p.2], by simp⟩))

/-- The diagonal set: for a Laver condition `(s0, T0)` whose next sets are in `U`, and a bound `B` for the
entries of `s0`, there is a set `A` in `U` above `B` such that every increasing finite list with entries in `A`
extends `s0` inside `T0`. The set is the Death set of a run of the book's game in which the Maiden follows
`hbStrat`; Ramseyness of `U` makes the Death set belong to `U`. -/
private lemma exists_diagonal_I27_6 (U : Ultrafilter ℕ) (hU : IsRamseyUltrafilter U)
    (hF : IsFreeFilter (U : Filter ℕ)) (s0 : List ℕ) (T0 : Set (List ℕ)) (hs0 : s0 ∈ T0)
    (hres : ∀ t ∈ T0, InitSeg s0 t → nextSet T0 t ∈ (U : Filter ℕ)) (B : ℕ) :
    ∃ A : Set ℕ, A ∈ (U : Filter ℕ) ∧ (∀ b ∈ A, B < b) ∧
      ∀ l : List ℕ, l.Pairwise (· < ·) → (∀ x ∈ l, x ∈ A) → s0 ++ l ∈ T0 := by
  have hIoi : Set.Ioi B ∈ (U : Filter ℕ) := by
    have := cofinite_compl_mem hF B
    rwa [Set.compl_Iic] at this
  have hRam := (isRamseyUltrafilter_iff_isRamseyFamily_sets U hU.1).1 hU
  have hinto : IsStrategyInto (U : Filter ℕ).sets (hbStrat s0 T0 B) :=
    fun h hh => hbStrat_mem hres hIoi h hh
  have hnot : ¬ IsWinningStrategy maidenDeathLegal (maidenLegal (U : Filter ℕ).sets)
      (maidenDeathWins (U : Filter ℕ).sets) (hbStrat s0 T0 B) :=
    fun hw => hRam.2 ⟨hbStrat s0 T0 B, hinto, hw⟩
  unfold IsWinningStrategy at hnot
  have hex : ∃ r : Run (Set ℕ) ℕ, FollowsStrategy (hbStrat s0 T0 B) r ∧ maidenDeathLegal r ∧
      ¬ (maidenLegal (U : Filter ℕ).sets r ∧ ¬ maidenDeathWins (U : Filter ℕ).sets r) := by
    by_contra hc
    exact hnot (fun r h1 h2 => by_contra fun h3 => hc ⟨r, h1, h2, h3⟩)
  obtain ⟨r, hfol, hdl, hbad0⟩ := hex
  have hbad : maidenLegal (U : Filter ℕ).sets r → maidenDeathWins (U : Filter ℕ).sets r :=
    fun hL => by_contra fun hW => hbad0 ⟨hL, hW⟩
  have hzero : (r 0).1 = hbNext T0 s0 ∩ Set.Ioi B := by
    rw [hfol 0]
    simp [hbStrat, runHistory]
  have hsucc : ∀ n, (r (n + 1)).1 = (r n).1 ∩
      ⋂ s ∈ ((List.range n).map (fun i => (r i).2)).sublists, hbNext T0 (s0 ++ s ++ [(r n).2]) := by
    intro n
    rw [hfol (n + 1)]
    simp [hbStrat, runHistory, List.range_succ]
    rfl
  have hmono : ∀ n, (r (n + 1)).1 ⊆ (r n).1 := fun n => by
    rw [hsucc n]
    exact Set.inter_subset_left
  have hanti : ∀ m n, m ≤ n → (r n).1 ⊆ (r m).1 := fun m n h =>
    antitone_nat_of_succ_le (f := fun k => (r k).1) (fun k => hmono k) h
  have hXmem : ∀ n, (r n).1 ∈ (U : Filter ℕ) := by
    intro n
    induction n with
    | zero =>
      rw [hzero]
      exact Filter.inter_mem (hbNext_mem hres (initSeg_refl s0)) hIoi
    | succ n ih =>
      rw [hsucc n]
      exact Filter.inter_mem ih (listInter_mem _ (fun s => hbNext T0 (s0 ++ s ++ [(r n).2]))
        (fun s => hbNext_mem hres ((initSeg_iff_isPrefix _ _).2 ⟨s ++ [(r n).2], by simp⟩)))
  have hAmem : ∀ n, (r n).2 ∈ (r n).1 := fun n => (hdl n).1
  have hAinc : StrictMono (fun n => (r n).2) :=
    strictMono_nat_of_lt_succ (fun n => (hdl n).2)
  have hlegal : maidenLegal (U : Filter ℕ).sets r := fun i =>
    ⟨hXmem i, (hdl i).1, hmono i, (hdl i).2⟩
  have hwin := hbad hlegal
  have hC : ∀ i : ℕ, ∀ l : List ℕ, l.Pairwise (· < ·) → (∀ x ∈ l, ∃ k < i, x = (r k).2) →
      s0 ++ l ∈ T0 ∧ ∀ m, i ≤ m → (r m).2 ∈ nextSet T0 (s0 ++ l) := by
    intro i
    induction i with
    | zero =>
      intro l hl hmem
      have hnil : l = [] := by
        cases l with
        | nil => rfl
        | cons x l' =>
          obtain ⟨k, hk, _⟩ := hmem x List.mem_cons_self
          omega
      subst hnil
      refine ⟨by simpa using hs0, fun m _ => ?_⟩
      have h0 : (r m).1 ⊆ (r 0).1 := hanti 0 m (Nat.zero_le m)
      rw [hzero] at h0
      have hm := (h0 (hAmem m)).1
      rw [hbNext_of_mem hs0] at hm
      simpa using hm
    | succ i ih =>
      intro l hl hmem
      by_cases hAi : (r i).2 ∈ l
      · obtain ⟨s, t, rfl⟩ := List.append_of_mem hAi
        have hl' := (List.pairwise_append.1 hl)
        obtain ⟨hs, hat, _⟩ := hl'
        have ht : t = [] := by
          cases t with
          | nil => rfl
          | cons y t' =>
            exfalso
            have hy : (r i).2 < y := (List.pairwise_cons.1 hat).1 y List.mem_cons_self
            obtain ⟨k, hk, hyk⟩ := hmem y (by simp)
            have hki : (r k).2 ≤ (r i).2 := hAinc.monotone (by omega : k ≤ i)
            omega
        subst ht
        have hsk : ∀ x ∈ s, ∃ k < i, x = (r k).2 := by
          intro x hx
          obtain ⟨k, hk, hxk⟩ := hmem x (by simp [hx])
          refine ⟨k, ?_, hxk⟩
          by_contra hki
          have hki' : i ≤ k := not_lt.1 hki
          have hxi : x < (r i).2 := (List.pairwise_append.1 hl).2.2 x hx ((r i).2) (by simp)
          have : (r i).2 ≤ (r k).2 := hAinc.monotone hki'
          omega
        obtain ⟨hsI, hnext⟩ := ih s hs hsk
        have hAi_next : (r i).2 ∈ nextSet T0 (s0 ++ s) := hnext i le_rfl
        have hnode : s0 ++ s ++ [(r i).2] ∈ T0 := hAi_next
        refine ⟨?_, fun m hm => ?_⟩
        · rw [← List.append_assoc]
          exact hnode
        · have hsub : (r m).1 ⊆ (r (i + 1)).1 := hanti (i + 1) m hm
          have hmem2 : (r m).2 ∈ (r (i + 1)).1 := hsub (hAmem m)
          rw [hsucc i] at hmem2
          have hsl : s ∈ ((List.range i).map (fun j => (r j).2)).sublists := by
            rw [List.mem_sublists]
            refine List.sublist_of_subperm_of_pairwise ?_ hs ?_
            · refine List.subperm_of_subset (hs.imp (fun h => ne_of_lt h)) ?_
              intro x hx
              obtain ⟨k, hk, hxk⟩ := hsk x hx
              exact List.mem_map.2 ⟨k, List.mem_range.2 hk, hxk.symm⟩
            · have hr : (List.range i).Pairwise (· < ·) := List.pairwise_lt_range
              exact List.Pairwise.map _ (fun a b hab => hAinc hab) hr
          have hm3 := Set.mem_iInter₂.1 hmem2.2 s hsl
          rw [hbNext_of_mem hnode] at hm3
          simpa [List.append_assoc] using hm3
      · have hmem' : ∀ x ∈ l, ∃ k < i, x = (r k).2 := by
          intro x hx
          obtain ⟨k, hk, hxk⟩ := hmem x hx
          rcases Nat.lt_succ_iff_lt_or_eq.1 hk with h | h
          · exact ⟨k, h, hxk⟩
          · subst h
            exact absurd (hxk ▸ hx) hAi
        obtain ⟨h1, h2⟩ := ih l hl hmem'
        exact ⟨h1, fun m hm => h2 m (by omega)⟩
  refine ⟨Set.range (fun i => (r i).2), hwin, ?_, ?_⟩
  · rintro b ⟨m, rfl⟩
    have h0 : (r m).1 ⊆ (r 0).1 := hanti 0 m (Nat.zero_le m)
    rw [hzero] at h0
    exact (h0 (hAmem m)).2
  · intro l hl hmem
    obtain ⟨i, hi⟩ := exists_bound_of_range (fun n => (r n).2) l hmem
    exact (hC i l hl hi).1

/-- Halbeisen 27.6. For a Ramsey ultrafilter `U`, every map from `M_U` to `L_U` with the book's values
(stem the increasing enumeration of `s̃`, tree `T(x)`) is a dense embedding, provided both posets are forcing
notions. -/
theorem laverRestricted_dense_embedding_of_mathias (U : Ultrafilter ℕ) (hU : IsRamseyUltrafilter U)
    (hF : IsFreeFilter (U : Filter ℕ))
    (hP : IsForcingNotion (MathiasPoset (ultrafilterFamily U)))
    (hQ : IsForcingNotion (LaverRestricted (U : Filter ℕ)))
    (h : MathiasPoset (ultrafilterFamily U) → LaverRestricted (U : Filter ℕ))
    (hh : ∀ p : MathiasPoset (ultrafilterFamily U),
      (h p).1.stem = p.1.1.sort (· ≤ ·) ∧ (h p).1.tree = laverTreeOf (p.1.1.sort (· ≤ ·)) p.1.2) :
    IsDenseEmbedding h := by
  have _hP := hP
  have _hQ := hQ
  refine ⟨fun p₀ p₁ => ?_, fun q => ?_⟩
  · have key := mathiasLE_iff_laver U p₀.1 p₁.1 p₀.2 p₁.2
    have e1 : p₀ ≤ p₁ ↔ MathiasLE p₀.1 p₁.1 := Iff.rfl
    have e2 : h p₀ ≤ h p₁ ↔ InitSeg (h p₀).1.stem (h p₁).1.stem ∧
        (h p₁).1.tree ⊆ (h p₀).1.tree := Iff.rfl
    rw [e1, e2, (hh p₀).1, (hh p₁).1, (hh p₀).2, (hh p₁).2]
    exact key
  · obtain ⟨q, hq⟩ := q
    have hs0 : q.stem ∈ q.tree := q.isStem.1
    obtain ⟨A, hA, hAB, hdiag⟩ := exists_diagonal_I27_6 U hU hF q.stem q.tree hs0
      (fun t ht hst => hq t ht hst) q.stem.sum
    have hcond : MathiasCond (ultrafilterFamily U) q.stem.toFinset A :=
      ⟨hA, fun a ha b hb => lt_of_le_of_lt (List.le_sum_of_mem (List.mem_toFinset.1 ha)) (hAB b hb)⟩
    refine ⟨MathiasPoset.mk q.stem.toFinset A hcond, ?_⟩
    show q ≤ (h (MathiasPoset.mk q.stem.toFinset A hcond)).1
    have hsSeq : q.stem.Pairwise (· < ·) := q.isTree.1 hs0
    have hsort : q.stem.toFinset.sort (· ≤ ·) = q.stem := sort_toFinset_eq q.stem hsSeq
    rw [LaverCondition.le_iff, (hh _).1, (hh _).2]
    refine ⟨?_, ?_⟩
    · show InitSeg q.stem (q.stem.toFinset.sort (· ≤ ·))
      rw [hsort]
      exact initSeg_refl _
    · show laverTreeOf (q.stem.toFinset.sort (· ≤ ·)) A ⊆ q.tree
      rw [hsort]
      intro t ht
      obtain ⟨htSeq, hcase⟩ := ht
      rcases hcase with hts | ⟨hst, htail⟩
      · exact q.isTree.2 q.stem hs0 t hts
      · have hte : q.stem ++ t.drop q.stem.length = t := by
          have h' := List.take_append_drop q.stem.length t
          rw [hst.2] at h'
          exact h'
        have hl : (t.drop q.stem.length).Pairwise (· < ·) := by
          rw [← hte] at htSeq
          exact (List.pairwise_append.1 htSeq).2.1
        have hmem := hdiag (t.drop q.stem.length) hl htail
        rw [← hte]
        exact hmem

end Halbeisen

end I27_6

section I27_10

/-!
## Halbeisen 27.10: a tail-splitting family indexed by ω₁ under CH

Under CH we index a splitting family of infinite subsets of ω by the ordinals below ω₁, written as a map
`Set.Iio omegaOne → Set ℕ`. The book's `[ω]^ω` is `infSubsets Set.univ`, its "`x_α` splits `y`" is
`Splits`, and `ω₁` is `omegaOne` from the Chapter 5 glossary.

Erratum. The book's main clause says that once `x_α` splits an infinite `y`, every later `x_β` splits
`y` too. Read literally this is refutable in ZFC: for `α < β`, `x_α` cannot split `x_β` (or `x_β` would
split itself), and from this one shows that no such family is splitting. The book's construction gives
instead that each infinite `y` is split by every `x_β` from some stage on (a tail-splitting family, in the
book's later terminology), and this is enough for the "in particular" clause because ω₁ is regular. We
state that reading: the book's statement says "whenever `x_α` splits `y`, every later member does"; we
assert "every `y` is split by all members beyond some stage".

Nothing in this item is deferred.
-/

namespace Halbeisen

open Set
open scoped Cardinal

open Classical in
/-- A choice of two points `a < b` of `f n` with `N < a`. It is only used through `pickPair_spec`. -/
private noncomputable def pickPair (f : ℕ → Set ℕ) (n N : ℕ) : ℕ × ℕ :=
  if h : ∃ p : ℕ × ℕ, p.1 ∈ f n ∧ p.2 ∈ f n ∧ N < p.1 ∧ p.1 < p.2 then h.choose else (0, 0)

private theorem pickPair_spec {f : ℕ → Set ℕ} (hf : ∀ n, (f n).Infinite) (n N : ℕ) :
    (pickPair f n N).1 ∈ f n ∧ (pickPair f n N).2 ∈ f n ∧ N < (pickPair f n N).1 ∧
      (pickPair f n N).1 < (pickPair f n N).2 := by
  have h : ∃ p : ℕ × ℕ, p.1 ∈ f n ∧ p.2 ∈ f n ∧ N < p.1 ∧ p.1 < p.2 := by
    obtain ⟨a, ha, hNa⟩ := (hf n).exists_gt N
    obtain ⟨b, hb, hab⟩ := (hf n).exists_gt a
    exact ⟨(a, b), ha, hb, hNa, hab⟩
  unfold pickPair
  simp only [h, ↓reduceDIte]
  exact h.choose_spec

/-- The running top point of the construction: `seqM f k` bounds every point used in the first `k`
stages, and the next stage picks its points above it. -/
private noncomputable def seqM (f : ℕ → Set ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => (pickPair f (Nat.unpair k).1 (seqM f k)).2

/-- The point chosen at stage `k`. It lies in `f (Nat.unpair k).1` and above `seqM f k`. -/
private noncomputable def seqA (f : ℕ → Set ℕ) (k : ℕ) : ℕ :=
  (pickPair f (Nat.unpair k).1 (seqM f k)).1

/-- Every sequence of infinite subsets of `ℕ` is split by one infinite set. The witness is the range of
`seqA`. Stage `k` works on the family member with index `(Nat.unpair k).1`: it puts a fresh point of that
member into the set and a later fresh point of it outside the set. Each index recurs at arbitrarily late
stages, so every member is split. -/
private theorem exists_split_nat {f : ℕ → Set ℕ} (hf : ∀ n, (f n).Infinite) :
    ∃ x ∈ infSubsets (Set.univ : Set ℕ), ∀ n, Splits x (f n) := by
  have hspec : ∀ k, seqM f k < seqA f k ∧ seqA f k < seqM f (k + 1) ∧
      seqA f k ∈ f (Nat.unpair k).1 ∧ seqM f (k + 1) ∈ f (Nat.unpair k).1 := by
    intro k
    have hs := pickPair_spec hf (Nat.unpair k).1 (seqM f k)
    exact ⟨hs.2.2.1, hs.2.2.2, hs.1, hs.2.1⟩
  have hMlt : ∀ k, seqM f k < seqA f k := fun k => (hspec k).1
  have hAlt : ∀ k, seqA f k < seqM f (k + 1) := fun k => (hspec k).2.1
  have hAmem : ∀ k, seqA f k ∈ f (Nat.unpair k).1 := fun k => (hspec k).2.2.1
  have hBmem : ∀ k, seqM f (k + 1) ∈ f (Nat.unpair k).1 := fun k => (hspec k).2.2.2
  have hMmono : StrictMono (seqM f) := strictMono_nat_of_lt_succ fun k => (hMlt k).trans (hAlt k)
  have hAmono : StrictMono (seqA f) :=
    strictMono_nat_of_lt_succ fun k => (hAlt k).trans (hMlt (k + 1))
  have hsel : ∀ n N : ℕ, ∃ k, N ≤ k ∧ (Nat.unpair k).1 = n := fun n N =>
    ⟨Nat.pair n N, Nat.right_le_pair n N, by rw [Nat.unpair_pair]⟩
  have hnot : ∀ k j, seqM f (k + 1) ≠ seqA f j := by
    intro k j h
    by_cases hjk : j ≤ k
    · have h1 := hAmono.monotone hjk
      have h2 := hAlt k
      omega
    · have hkj : k + 1 ≤ j := by omega
      have h1 := hMmono.monotone hkj
      have h2 := hMlt j
      omega
  have hbound : ∀ k, k ≤ seqM f k := fun k => hMmono.id_le k
  refine ⟨Set.range (seqA f),
    (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, Set.infinite_range_of_injective hAmono.injective⟩,
    fun n => ?_⟩
  unfold Splits
  constructor
  · apply Set.infinite_of_forall_exists_gt
    intro N
    obtain ⟨k, hNk, hk⟩ := hsel n N
    have hmem : seqA f k ∈ f n := by
      have h := hAmem k
      rw [hk] at h
      exact h
    refine ⟨seqA f k, ⟨hmem, k, rfl⟩, ?_⟩
    have := hbound k
    have := hMlt k
    omega
  · apply Set.infinite_of_forall_exists_gt
    intro N
    obtain ⟨k, hNk, hk⟩ := hsel n N
    have hmem : seqM f (k + 1) ∈ f n := by
      have h := hBmem k
      rw [hk] at h
      exact h
    refine ⟨seqM f (k + 1), ⟨hmem, ?_⟩, ?_⟩
    · rintro ⟨j, hj⟩
      exact hnot k j hj.symm
    · have := hbound (k + 1)
      omega

/-- A countable family of infinite subsets of `ℕ` is split by a single infinite set. -/
private theorem exists_split_of_countable {T : Set (Set ℕ)} (hT : T.Countable)
    (hinf : ∀ z ∈ T, z.Infinite) :
    ∃ x ∈ infSubsets (Set.univ : Set ℕ), ∀ z ∈ T, Splits x z := by
  rcases T.eq_empty_or_nonempty with h | h
  · exact ⟨Set.univ, (mem_infSubsets_nat _ _).2 ⟨subset_rfl, Set.infinite_univ⟩, by simp [h]⟩
  · obtain ⟨f, rfl⟩ := hT.exists_eq_range h
    obtain ⟨x, hx, hs⟩ := exists_split_nat (f := f) (fun n => hinf (f n) ⟨n, rfl⟩)
    refine ⟨x, hx, ?_⟩
    rintro z ⟨n, rfl⟩
    exact hs n

/-- Halbeisen 27.10 (repaired reading, see the module docstring). Under CH there is a family `x` of
infinite subsets of ω indexed by the ordinals below ω₁ whose range is a splitting family, such that every
infinite `y` is split by all `x β` beyond some stage `γ < ω₁`, and such that every countable family
`{y i : i ∈ ω}` of infinite sets is split by a single member `x α`. -/
theorem splitting_family_tail_under_CH (hCH : CH) :
    ∃ x : Set.Iio omegaOne → Set ℕ, IsSplittingFamily (Set.range x) ∧
      (∀ y ∈ infSubsets (Set.univ : Set ℕ), ∃ γ : Set.Iio omegaOne,
        ∀ β : Set.Iio omegaOne, γ < β → Splits (x β) y) ∧
      ∀ y : ℕ → Set ℕ, (∀ i, y i ∈ infSubsets (Set.univ : Set ℕ)) →
        ∃ α : Set.Iio omegaOne, ∀ i, Splits (x α) (y i) := by
  -- The cardinal of `[ω]^ω` is at most `𝔠 = ℵ₁ = |ω₁|`, so there is a surjection from `ω₁`.
  have hcard : Cardinal.lift.{1} #(infSubsets (Set.univ : Set ℕ)) ≤ #(Set.Iio omegaOne) := by
    rw [Ordinal.cardinalMk_Iio, card_omegaOne, hCH]
    exact Cardinal.lift_le.2 mk_infSubsets_le_continuum
  obtain ⟨e, he⟩ : ∃ e : Set.Iio omegaOne → infSubsets (Set.univ : Set ℕ), Function.Surjective e := by
    rw [Function.exists_surjective_iff]
    have hemb : Nonempty (infSubsets (Set.univ : Set ℕ) ↪ Set.Iio omegaOne) :=
      Cardinal.lift_mk_le'.1 (by rw [Cardinal.lift_id'.{0, 1}]; exact hcard)
    exact ⟨⟨fun _ => ⟨Set.univ, (mem_infSubsets_nat _ _).2 ⟨subset_rfl, Set.infinite_univ⟩⟩⟩, hemb⟩
  obtain ⟨enum, henum_mem, henum_surj⟩ : ∃ enum : Set.Iio omegaOne → Set ℕ,
      (∀ β, enum β ∈ infSubsets (Set.univ : Set ℕ)) ∧
        ∀ z ∈ infSubsets (Set.univ : Set ℕ), ∃ β, enum β = z :=
    ⟨fun β => (e β : Set ℕ), fun β => (e β).2, fun z hz => by
      obtain ⟨β, hβ⟩ := he ⟨z, hz⟩
      exact ⟨β, congrArg Subtype.val hβ⟩⟩
  have hlim : Order.IsSuccLimit omegaOne := Cardinal.isSuccLimit_ord (Cardinal.aleph0_le_aleph 1)
  have hω : omegaOne = Ordinal.omega 1 := by
    unfold omegaOne
    exact Cardinal.ord_aleph 1
  -- For each `α < ω₁` the family `{enum β : β < α}` is countable, hence split by one infinite set.
  have hexist : ∀ α : Set.Iio omegaOne, ∃ z ∈ infSubsets (Set.univ : Set ℕ),
      ∀ β : Set.Iio omegaOne, β < α → Splits z (enum β) := by
    intro α
    have hα : (α : Ordinal) < Ordinal.omega 1 := lt_of_lt_of_eq α.2 hω
    have hc : ((Subtype.val : Set.Iio omegaOne → Ordinal) ⁻¹' Set.Iio (α : Ordinal)).Countable :=
      (Cardinal.countable_Iio_of_lt_omega_one hα).preimage Subtype.val_injective
    obtain ⟨z, hz, hsplit⟩ := exists_split_of_countable (hc.image enum) (by
      rintro z ⟨β, -, rfl⟩
      exact ((mem_infSubsets_nat _ _).1 (henum_mem β)).2)
    exact ⟨z, hz, fun β hβ => hsplit _ ⟨β, Subtype.coe_lt_coe.2 hβ, rfl⟩⟩
  choose x hxmem hxsplit using hexist
  -- Every element of `ω₁` lies below a strictly larger one.
  have hsucc : ∀ β : Set.Iio omegaOne, ∃ α : Set.Iio omegaOne, β < α := by
    intro β
    refine ⟨⟨Order.succ (β : Ordinal), hlim.succ_lt β.2⟩, ?_⟩
    show (β : Ordinal) < Order.succ (β : Ordinal)
    exact Order.lt_succ _
  refine ⟨x, ?_, ?_, ?_⟩
  · unfold IsSplittingFamily
    refine ⟨?_, ?_⟩
    · rintro _ ⟨α, rfl⟩
      exact hxmem α
    · intro y hy
      obtain ⟨β, rfl⟩ := henum_surj y hy
      obtain ⟨α, hα⟩ := hsucc β
      exact ⟨x α, ⟨α, rfl⟩, hxsplit α β hα⟩
  · intro y hy
    obtain ⟨β, rfl⟩ := henum_surj y hy
    exact ⟨β, fun α hα => hxsplit α β hα⟩
  · intro y hy
    choose δ hδ using fun i => henum_surj (y i) (hy i)
    have hδlt : ∀ i, (δ i : Ordinal) < omegaOne := fun i => (δ i).2
    have hc : (⨆ i, (δ i : Ordinal)) < omegaOne :=
      lt_of_lt_of_eq (Ordinal.iSup_lt_omega_one fun i => lt_of_lt_of_eq (hδlt i) hω) hω.symm
    have hsc : Order.succ (⨆ i, (δ i : Ordinal)) < omegaOne := hlim.succ_lt hc
    refine ⟨⟨Order.succ (⨆ i, (δ i : Ordinal)), hsc⟩, fun i => ?_⟩
    have hle : (δ i : Ordinal) ≤ ⨆ i, (δ i : Ordinal) :=
      le_ciSup (Ordinal.bddAbove_of_small) i
    have hlt : δ i < (⟨Order.succ (⨆ i, (δ i : Ordinal)), hsc⟩ : Set.Iio omegaOne) := by
      show (δ i : Ordinal) < Order.succ (⨆ i, (δ i : Ordinal))
      exact lt_of_le_of_lt hle (Order.lt_succ _)
    have hs := hxsplit _ (δ i) hlt
    rw [hδ i] at hs
    exact hs

end Halbeisen

end I27_10

section RR196

/-!
## Halbeisen, Related Result 196: Laver forcing and Borel's conjecture

This file records the claims that the Related Result makes about strong measure zero sets of reals and
Borel's conjecture. The two notions are defined here, since the chapter glossary does not contain them and
only this Related Result uses them. A set of reals has strong measure zero when, for every sequence of
positive reals, the set can be covered by a sequence of intervals whose n-th member has Lebesgue measure at
most the n-th term of that sequence. Borel's conjecture says that no uncountable set has strong measure
zero. We read "interval" as any convex subset of the reals (open, closed, half-open, bounded or degenerate),
expressed as `Set.OrdConnected`; any convex set of finite measure is measurable, so the measure of each
interval is given by `MeasureTheory.volume`. The bound on the measure is stated in `ENNReal`, using
`ENNReal.ofReal` of the positive real term.

The main claim is the implication from the equality of the bounding number with the first uncountable
cardinal to the failure of Borel's conjecture. It is stated about the glossary object `boundingNumber`
(Halbeisen 9.D.bounding_number) and `Cardinal.aleph 1`.

The Related Result also says that Laver's model satisfies Borel's conjecture together with the continuum
being `ℵ₂`. That is a consistency claim about a model built by an iteration of Laver forcing, which is
outside this formalization, so it is recorded as a deferred part and not stated.
-/

namespace Halbeisen

-- LOCAL DEF
/-- Halbeisen, Related Result 196 (strong measure zero). `IsStrongMeasureZero X` holds when, for every
sequence `ε` of positive reals, there is a sequence `I` of intervals (convex sets of reals) such that each
`I n` has Lebesgue measure at most `ε n`, and `X` is covered by the union of the `I n`. -/
def IsStrongMeasureZero (X : Set ℝ) : Prop :=
  ∀ ε : ℕ → ℝ, (∀ n, 0 < ε n) →
    ∃ I : ℕ → Set ℝ, (∀ n, (I n).OrdConnected) ∧
      (∀ n, MeasureTheory.volume (I n) ≤ ENNReal.ofReal (ε n)) ∧ X ⊆ ⋃ n, I n

-- LOCAL DEF
/-- Halbeisen, Related Result 196 (Borel's conjecture). Borel's conjecture holds when there is no
uncountable set of reals with strong measure zero. -/
def BorelConjecture : Prop :=
  ¬ ∃ X : Set ℝ, IsStrongMeasureZero X ∧ ¬ X.Countable

/-- Halbeisen, Related Result 196. If the bounding number `𝔟` is `ℵ₁`, then Borel's conjecture fails. -/
def RelatedResult.boundingNumber_aleph_one_refutes_borel_conjecture : Prop :=
  boundingNumber = Cardinal.aleph 1 → ¬ BorelConjecture

end Halbeisen

end RR196

section RR203

/-!
## Halbeisen, Related Result 203: clubs and stationary sets

Halbeisen, Related Result 203 introduces clubs and stationary subsets of a regular uncountable cardinal `κ`, and
records six claims about them: that the fixed points of a continuous strictly increasing map form a club, that
the set of ordinals `α` with `f[α] ⊆ α` is a club, that the intersection of two clubs is a club, that the
intersection of fewer than `κ` clubs is a club, Fodor's lemma on regressive maps, and Solovay's decomposition of
a stationary set into `κ` disjoint stationary sets.

The notions of club, continuity on `κ` and stationary set are not in the chapter glossary, so they are defined
here as local definitions. A club is a subset of `κ` that is closed and unbounded. Closure is required for
sequences of nonempty length only. The book's wording also admits sequences of length zero, whose supremum is
`0`; read literally, that would put `0` into every club. Then `{0}` would meet every club, so it would be
stationary, and it could not be split into `κ` disjoint stationary pieces, which would make the Solovay claim
false. We therefore assume that the length is nonzero. For sequences of successor length the condition is
automatic (the supremum is the last term), so this is the usual notion of closure, which asks it for sequences of
limit length. The continuity clause is taken at non-zero limit ordinals, the usual reading. The book's limit
ordinals include `0`, where the clause would read `f(0) = 0`; that is not part of the intended notion, and the
fixed-point claim holds with or without it. The intersection claim for fewer than `κ` clubs assumes that the
family of clubs is nonempty, since the empty intersection is the whole class of ordinals and is not inside `κ`.

The claims are `def`s of kind `RelatedResult`, not theorems. Bloch's use of the word stationary and the
reference to Jech's proof are literature pointers, and they are not stated.
-/

namespace Halbeisen

open Set
open scoped Cardinal

-- LOCAL DEF
/-- Halbeisen, Related Result 203 (club in `κ`, a local notion). The set `C` of ordinals is a club in `κ`
when `C ⊆ κ`, `C` is closed, and `C` is unbounded in `κ`. Closed means: for every ordinal `γ` with
`0 < γ < κ` and every strictly increasing sequence indexed by `γ` with values in `C`, the supremum of the
sequence lies in `C`. Unbounded means: every `γ < κ` lies below some member of `C`. The nonemptiness of the
index is the degenerate-case repair explained in the module docstring. -/
def IsClubIn (κ : Cardinal.{0}) (C : Set Ordinal.{0}) : Prop :=
  C ⊆ Set.Iio κ.ord ∧
    (∀ (γ : Ordinal.{0}) (α : Set.Iio γ → Ordinal.{0}), 0 < γ → γ < κ.ord → StrictMono α →
      (∀ ξ, α ξ ∈ C) → (⨆ ξ, α ξ) ∈ C) ∧
    ∀ γ < κ.ord, ∃ α ∈ C, γ < α

-- LOCAL DEF
/-- Halbeisen, Related Result 203 (continuity on `κ`, a local notion). The map `f` is continuous on `κ` when,
for every non-zero limit ordinal `lim` below `κ`, the value `f(lim)` is the supremum of the values `f(α)` for
`α < lim`. No condition is imposed at `0`. -/
def IsContinuousOnKappa (κ : Cardinal.{0}) (f : Ordinal.{0} → Ordinal.{0}) : Prop :=
  ∀ lim < κ.ord, Order.IsSuccLimit lim → (⨆ α : Set.Iio lim, f α) = f lim

-- LOCAL DEF
/-- Halbeisen, Related Result 203 (stationary set in `κ`, a local notion). A set `S` of ordinals is stationary
in `κ` when `S ⊆ κ` and `S` meets every club in `κ`. -/
def IsStationaryIn (κ : Cardinal.{0}) (S : Set Ordinal.{0}) : Prop :=
  S ⊆ Set.Iio κ.ord ∧ ∀ C, IsClubIn κ C → (S ∩ C).Nonempty

/-- Halbeisen, Related Result 203, the claim that for a regular uncountable `κ` and a continuous, strictly
increasing map `f` from `κ` to `κ`, the set of ordinals below `κ` that `f` fixes is a club in `κ`. -/
def RelatedResult.club_fixed_points_of_continuous : Prop :=
  ∀ κ : Cardinal.{0}, IsRegularCardinal κ → Cardinal.aleph0 < κ →
    ∀ f : Ordinal.{0} → Ordinal.{0}, (∀ α < κ.ord, f α < κ.ord) →
      IsContinuousOnKappa κ f → StrictMonoOn f (Set.Iio κ.ord) →
        IsClubIn κ {α | α < κ.ord ∧ f α = α}

/-- Halbeisen, Related Result 203, the claim that for a regular uncountable `κ` and any map `f` from `κ` to
`κ`, the set of ordinals `α < κ` whose image under `f` lies inside `α` is a club in `κ`. -/
def RelatedResult.club_of_image_subset : Prop :=
  ∀ κ : Cardinal.{0}, IsRegularCardinal κ → Cardinal.aleph0 < κ →
    ∀ f : Ordinal.{0} → Ordinal.{0}, (∀ α < κ.ord, f α < κ.ord) →
      IsClubIn κ {α | α < κ.ord ∧ f '' Set.Iio α ⊆ Set.Iio α}

/-- Halbeisen, Related Result 203, the claim that for a regular uncountable `κ`, the intersection of two clubs
in `κ` is a club in `κ`. -/
def RelatedResult.inter_two_clubs_is_club : Prop :=
  ∀ κ : Cardinal.{0}, IsRegularCardinal κ → Cardinal.aleph0 < κ →
    ∀ C D : Set Ordinal.{0}, IsClubIn κ C → IsClubIn κ D → IsClubIn κ (C ∩ D)

/-- Halbeisen, Related Result 203, the claim that for a regular uncountable `κ`, the intersection of a nonempty
family of fewer than `κ` clubs in `κ` is a club in `κ`. The family is a set of sets of ordinals, so its
cardinality is taken at the universe of its members, and `κ` is lifted to match. -/
def RelatedResult.inter_small_family_of_clubs_is_club : Prop :=
  ∀ κ : Cardinal.{0}, IsRegularCardinal κ → Cardinal.aleph0 < κ →
    ∀ F : Set (Set Ordinal.{0}), F.Nonempty → #F < Cardinal.lift.{1} κ →
      (∀ C ∈ F, IsClubIn κ C) → IsClubIn κ (⋂₀ F)

/-- Halbeisen, Related Result 203 (Fodor's lemma), the claim that for a regular uncountable `κ`, every stationary
`S ⊆ κ` and every map `f` from `S` into `κ` that is regressive off `0` (so `f(α) < α` whenever `α ≠ 0`) is
constant on some stationary subset of `S`. -/
def RelatedResult.fodor_constant_on_stationary_subset : Prop :=
  ∀ κ : Cardinal.{0}, IsRegularCardinal κ → Cardinal.aleph0 < κ →
    ∀ S : Set Ordinal.{0}, IsStationaryIn κ S →
      ∀ f : Ordinal.{0} → Ordinal.{0}, (∀ α ∈ S, f α < κ.ord) → (∀ α ∈ S, α ≠ 0 → f α < α) →
        ∃ S' : Set Ordinal.{0}, S' ⊆ S ∧ IsStationaryIn κ S' ∧ ∃ β : Ordinal.{0}, ∀ α ∈ S', f α = β

/-- Halbeisen, Related Result 203 (Solovay's theorem), the claim that for a regular uncountable `κ`, every
stationary subset of `κ` can be cut into pairwise disjoint pieces, indexed by the ordinals below `κ` (a set of
cardinality `κ`), each of which is again stationary in `κ`. -/
def RelatedResult.solovay_decomposition_into_stationary_sets : Prop :=
  ∀ κ : Cardinal.{0}, IsRegularCardinal κ → Cardinal.aleph0 < κ →
    ∀ S : Set Ordinal.{0}, IsStationaryIn κ S →
      ∃ A : Set.Iio κ.ord → Set Ordinal.{0},
        (∀ i, A i ⊆ S ∧ IsStationaryIn κ (A i)) ∧
        (∀ i j, i ≠ j → Disjoint (A i) (A j)) ∧ (⋃ i, A i) = S

end Halbeisen

end RR203
