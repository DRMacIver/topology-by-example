/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CccComplexSpace
import TopologyByExample.Theorems.FibrePatchMaximal

/-!
# Choosing a new vertex under finite restrictions

Give every vertex a finite list of forbidden neighbours. There is a countable
exceptional set outside which each finite face admits uncountably many
extensions whose lists avoid the face. The key point is that a disjoint
family of exceptions can be thinned to a Δ-system before applying ccc.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

open CorsonCcc

namespace Punctured

variable {E : Type} [DecidableEq E] {C : Set (Finset E)}

/-- An uncountable family of faces has a member compatible with
uncountably many other members. -/
theorem compatible (h : IsCccComplex C) {S : Set (Finset E)} (hs : S ⊆ C)
    (hn : ¬ S.Countable) :
    ∃ p ∈ S, ¬ {q ∈ S | p ∪ q ∈ C}.Countable := by
  by_contra! he
  obtain ⟨A, ha⟩ := SquareExtent.maximal_pairwise S (fun p q ↦ p ∪ q ∉ C)
  have hc : A.Countable := by
    by_contra hnc
    obtain ⟨p, hp, q, hq, hne, K, hk, hpk, hqk⟩ := h.ccc A (ha.1.1.trans hs) hnc
    exact ha.1.2 hp hq hne (h.hereditary hk (Finset.union_subset hpk hqk))
  apply hn
  refine (hc.biUnion fun p hp ↦ he p (ha.1.1 hp)).mono ?_
  intro p hp
  by_contra hex
  have hinc (q) (hq : q ∈ A) : q ∪ p ∉ C := fun hqp ↦ hex (mem_biUnion hq ⟨hp, hqp⟩)
  have hins : insert p A ⊆ S ∧ (insert p A).Pairwise (fun q r ↦ q ∪ r ∉ C) := by
    refine ⟨insert_subset hp ha.1.1, ?_⟩
    rintro q (rfl | hq) r (rfl | hr) hne
    · exact (hne rfl).elim
    · rw [Finset.union_comm]
      exact hinc r hr
    · exact hinc q hq
    · exact ha.1.2 hq hr hne
  have hpa := ha.2 hins (subset_insert p A) (mem_insert p A)
  exact hinc p hpa (by simpa only [Finset.union_self] using hs hp)

/-- Extensions whose forbidden list avoids the existing face. -/
def allowed (C : Set (Finset E)) (F : E → Finset E) (p : Finset E) : Set E :=
  {i | insert i p ∈ C ∧ Disjoint p (F i)}

variable [Uncountable E]

private theorem nonempty_bad (h : IsCccComplex C) {F : E → Finset E} {p : Finset E}
    (hp : (allowed C F p).Countable) : p.Nonempty := by
  by_contra hn
  rw [Finset.not_nonempty_iff_eq_empty.mp hn] at hp
  apply (not_countable_univ (α := E))
  refine hp.mono ?_
  exact fun i _ ↦ ⟨h.singleton_mem i, by simp⟩

private theorem bad_disjoint (h : IsCccComplex C) (F : E → Finset E)
    {A : Set (Finset E)} (ha : A ⊆ {p ∈ C | (allowed C F p).Countable})
    (hd : A.Pairwise Disjoint) : A.Countable := by
  classical
  by_contra hn
  have hne : ∀ p ∈ A, ∃ i : E, i ∈ p := fun p hp ↦ nonempty_bad h (ha hp).2
  choose! v hv using hne
  have hi : InjOn v A := by
    intro p hp q hq he
    by_contra hne
    exact Finset.disjoint_left.mp (hd hp hq hne) (hv p hp) (he.symm ▸ hv q hq)
  have hcard : ℵ₁ ≤ #A := le_of_not_gt fun hlt ↦
    hn (le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp hlt))
  obtain ⟨T, ht, htcard, R, _, hpair⟩ :=
    Morita.exists_deltaSystem isRegular_aleph_one aleph0_lt_aleph_one hcard
      (fun p ↦ p ∪ F (v p))
  have hsmall (i : E) : {p ∈ T | i ∈ p}.Countable := by
    apply Set.Subsingleton.countable
    rintro p ⟨hp, hip⟩ q ⟨hq, hiq⟩
    exact by_contra fun hne ↦ Finset.disjoint_left.mp (hd (ht hp) (ht hq) hne) hip hiq
  let B := {p ∈ T | Disjoint p R}
  have hb : ¬ B.Countable := by
    intro hc
    have htc : T.Countable := by
      refine (hc.union (R.finite_toSet.countable.biUnion fun i _ ↦ hsmall i)).mono ?_
      intro p hp
      by_cases he : Disjoint p R
      · exact Or.inl ⟨hp, he⟩
      obtain ⟨i, hip, hir⟩ := Finset.not_disjoint_iff.mp he
      exact Or.inr (mem_biUnion hir ⟨hp, hip⟩)
    exact htcard.not_gt (lt_aleph_one_iff.mpr (le_aleph0_iff_set_countable.mpr htc))
  have hsub : B ⊆ C := fun _ hq ↦ (ha (ht hq.1)).1
  obtain ⟨p, hp, hlarge⟩ := compatible h hsub hb
  apply hlarge
  have hsub' : {q ∈ B | p ∪ q ∈ C} ⊆ A := fun _ hq ↦ ht hq.1.1
  refine countable_of_injective_of_countable_image (hi.mono hsub') ?_
  refine ((ha (ht hp.1)).2.insert (v p)).mono ?_
  rintro _ ⟨q, ⟨hq, hu⟩, rfl⟩
  by_cases he : p = q
  · exact Or.inl (congrArg v he.symm)
  refine Or.inr ⟨h.hereditary hu (Finset.insert_subset
    (Finset.mem_union_right _ (hv q (ht hq.1))) Finset.subset_union_left), ?_⟩
  refine Finset.disjoint_left.mpr fun {i} hip hif ↦ ?_
  have hnR : i ∉ R := fun hiR ↦ Finset.disjoint_left.mp hp.2 hip hiR
  exact Finset.disjoint_left.mp (hpair hp.1 hq.1 he)
    (Finset.mem_sdiff.mpr ⟨Finset.mem_union_left _ hip, hnR⟩)
    (Finset.mem_sdiff.mpr ⟨Finset.mem_union_right _ hif, hnR⟩)

/-- Avoid the forbidden lists by staying away from one countable set. -/
theorem avoid (h : IsCccComplex C) (F : E → Finset E) :
    ∃ S : Set E, S.Countable ∧ ∀ p ∈ C, Disjoint (p : Set E) S →
      ¬ (allowed C F p).Countable := by
  obtain ⟨A, ha⟩ := SquareExtent.maximal_pairwise
    {p ∈ C | (allowed C F p).Countable} Disjoint
  have hc := bad_disjoint h F ha.1.1 ha.1.2
  refine ⟨⋃ p ∈ A, (p : Set E), hc.biUnion fun p _ ↦ p.finite_toSet.countable,
    fun p hp hd he ↦ ?_⟩
  have hdis (q : Finset E) (hq : q ∈ A) : Disjoint p q :=
    Finset.disjoint_left.mpr fun {_} hip hiq ↦
      disjoint_left.mp hd hip (mem_biUnion hq hiq)
  have hpair : (insert p A).Pairwise Disjoint := by
    rintro q (rfl | hq) r (rfl | hr) hne
    · exact (hne rfl).elim
    · exact hdis r hr
    · exact (hdis q hq).symm
    · exact ha.1.2 hq hr hne
  have hpa := ha.2 ⟨insert_subset ⟨hp, he⟩ ha.1.1, hpair⟩ (subset_insert p A) (mem_insert p A)
  obtain ⟨i, hi⟩ := nonempty_bad h he
  exact Finset.disjoint_left.mp (hdis p hpa) hi hi

end Punctured

end TopologyByExample.Independence
