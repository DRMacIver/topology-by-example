/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.Good

/-!
# Point-finite families and countable avoidance at a good ultrafilter

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints LinkedFilters

variable {A I : Type} {p : Ultrafilter A}

/-- For any sequence of members of a good ultrafilter there is a family
of members indexed by the goodness parameter. An ultrafilter containing
infinitely many of them contains the whole original sequence. -/
theorem thin (hp : Good p I) (B : ℕ → Set A) (hb : ∀ n, B n ∈ p) :
    ∃ D : I → Set A, (∀ i, D i ∈ p) ∧
      ∀ q : Ultrafilter A, (∃ n, B n ∉ q) → {i | D i ∈ q}.Finite := by
  let C (s : Finset I) := ⋂ n ∈ Finset.range s.card, B n
  obtain ⟨D, hd, he⟩ := hp C (fun s ↦
    (biInter_finset_mem (f := (p : Filter A)) _).mpr fun n _ ↦ hb n)
  refine ⟨D, hd, ?_⟩
  rintro q ⟨n, hn⟩
  by_contra hi
  obtain ⟨s, hs, hc⟩ := Set.Infinite.exists_subset_card_eq hi (n + 1)
  have hx : finiteIntersection D s ∈ q :=
    (biInter_finset_mem (f := (q : Filter A)) _).mpr fun i h ↦ hs h
  have hn' : n ∈ Finset.range s.card := Finset.mem_range.mpr (hc ▸ Nat.lt_succ_self n)
  have hs' : s.Nonempty := Finset.card_pos.mp (hc.symm ▸ Nat.succ_pos n)
  exact hn (mem_of_superset (f := (q : Filter A)) hx fun x h ↦
    mem_iInter₂.mp (he s hs' h) n hn')

/-- A good ultrafilter at an uncountable index set can be separated
from any countable family of other ultrafilters by a single member. -/
theorem avoid [Uncountable I] (hp : Good p I) {T : Set (Ultrafilter A)}
    (ht : T.Countable) (hn : p ∉ T) : ∃ B ∈ p, ∀ q ∈ T, B ∉ q := by
  rcases T.eq_empty_or_nonempty with rfl | hne
  · exact ⟨_, Filter.univ_mem (f := (p : Filter A)), fun _ h ↦ h.elim⟩
  obtain ⟨q, rfl⟩ := ht.exists_eq_range hne
  have ex (n : ℕ) : ∃ B ∈ p, B ∉ q n := by
    by_contra! h
    exact hn ⟨n, Ultrafilter.eq_of_le (fun _ ha ↦ h _ ha)⟩
  choose B hb he using ex
  obtain ⟨D, hd, hh⟩ := thin hp B hb
  have hc : (⋃ n, {i | D i ∈ q n}).Countable :=
    countable_iUnion fun n ↦ (hh _ ⟨n, he n⟩).countable
  have hex : ∃ i, i ∉ ⋃ n, {i | D i ∈ q n} := by
    by_contra! h
    exact not_countable (countable_univ_iff.mp (hc.mono fun i _ ↦ h i))
  obtain ⟨i, hi⟩ := hex
  refine ⟨_, hd i, ?_⟩
  rintro _ ⟨n, rfl⟩ h
  exact hi (mem_iUnion.mpr ⟨n, h⟩)

/-- Countable incompleteness and goodness give a regularizing family,
written as the finite sets of indices seen by each point. -/
theorem finite_lists (hp : Good p I) (B : ℕ → Set A) (hb : ∀ n, B n ∈ p)
    (he : ∀ x, ∃ n, x ∉ B n) :
    ∃ H : A → Finset I, ∀ i, {x | i ∈ H x} ∈ p := by
  obtain ⟨D, hd, hh⟩ := thin hp B hb
  have hf (x : A) : {i | x ∈ D i}.Finite := hh (pure x) (he x)
  refine ⟨fun x ↦ (hf x).toFinset, fun i ↦ ?_⟩
  exact mem_of_superset (f := (p : Filter A)) (hd i) fun x hx ↦
    (hf x).mem_toFinset.mpr hx

end

end TopologyByExample.StarUltrafilters
