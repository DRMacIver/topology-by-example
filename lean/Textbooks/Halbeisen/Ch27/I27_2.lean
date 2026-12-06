/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch27

/-!
# Halbeisen 27.2: the rank of a node above the stem is never infinite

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

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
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
private lemma initSeg_antisymm' {a b : List ℕ} (h₁ : InitSeg a b) (h₂ : InitSeg b a) : a = b := by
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
  · have hut : u = t := initSeg_antisymm' hA htu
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
    · have heq : q.stem = t := initSeg_antisymm' hA hle.1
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
