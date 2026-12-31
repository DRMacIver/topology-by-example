/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Theorems.TinyBundle004
import Mathlib.Tactic

/-!
# Finite sets avoiding countable obstacles

An uncountable family of conditions has two components forming
Δ-systems. After ignoring countably many indices, each first petal
misses the obstacles attached to the second root.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GluedHeights

open Set Filter Topology
open Cardinal hiding univ

variable {P E I : Type}

theorem uncountable_iff {S : Set P} : ¬ S.Countable ↔ ℵ₁ ≤ #S := by
  rw [aleph_one_le_iff, ← not_le, le_aleph0_iff_set_countable]

theorem hits {S : Set P} {u : P → Set E} (hd : S.Pairwise (fun p q ↦ Disjoint (u p) (u q)))
    (x : E) : {p ∈ S | x ∈ u p}.Subsingleton := by
  rintro p ⟨hp, hx⟩ q ⟨hq, hy⟩
  exact of_not_not fun h ↦ Set.disjoint_left.mp (hd hp hq h) hx hy

theorem avoid_countable {S : Set P} (hs : ¬ S.Countable) {u : P → Set E}
    (hd : S.Pairwise (fun p q ↦ Disjoint (u p) (u q))) {B : Set E} (hb : B.Countable) :
    ¬ {p ∈ S | Disjoint (u p) B}.Countable := by
  intro h
  refine hs ((h.union (hb.biUnion fun x _ ↦ (hits hd x).countable)).mono fun p hp ↦ ?_)
  by_cases he : Disjoint (u p) B
  · exact Or.inl ⟨hp, he⟩
  obtain ⟨x, hx, hb⟩ := Set.not_disjoint_iff.mp he
  exact Or.inr (mem_biUnion hb ⟨hp, hx⟩)

theorem avoid_finite {S : Set P} (hs : S.Infinite) {u : P → Set E}
    (hd : S.Pairwise (fun p q ↦ Disjoint (u p) (u q))) {B : Set E} (hb : B.Finite) :
    ∃ p ∈ S, Disjoint (u p) B := by
  by_contra! h
  refine hs ((hb.biUnion fun x _ ↦ (hits hd x).finite).subset fun p hp ↦ ?_)
  obtain ⟨x, hx, hb⟩ := Set.not_disjoint_iff.mp (h p hp)
  exact mem_biUnion hb ⟨hp, hx⟩

open Classical in
theorem roots {S : Set P} (hs : ¬ S.Countable) (x : P → Finset E) (f : P → Finset I) :
    ∃ (T : Set P) (u : Finset E) (v : Finset I) (n : ℕ), T ⊆ S ∧ ¬ T.Countable ∧
      (∀ p ∈ T, u ⊆ x p ∧ v ⊆ f p ∧ (x p).card = n) ∧
      T.Pairwise (fun p q ↦ Disjoint (x p \ u) (x q \ u)) ∧
      T.Pairwise (fun p q ↦ Disjoint (f p \ v) (f q \ v)) := by
  obtain ⟨A, ha, ha', u, hu, hd⟩ := Morita.exists_deltaSystem isRegular_aleph_one
    aleph0_lt_aleph_one (uncountable_iff.mp hs) x
  obtain ⟨B, hb, hb', v, hv, he⟩ := Morita.exists_deltaSystem isRegular_aleph_one
    aleph0_lt_aleph_one ha' f
  obtain ⟨n, hn⟩ := Morita.exists_fiber_card_le isRegular_aleph_one hb'
    (fun p ↦ (x p).card) (mk_nat.trans_lt aleph0_lt_aleph_one)
  exact ⟨_, u, v, n, (inter_subset_left.trans hb).trans ha, uncountable_iff.mpr hn,
    fun p hp ↦ ⟨hu p (hb hp.1), hv p hp.1, hp.2⟩,
    hd.mono (inter_subset_left.trans hb), he.mono inter_subset_left⟩

end TopologyByExample.OpenProblems.Resolved.GluedHeights
