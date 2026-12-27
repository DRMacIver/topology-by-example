/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPTuples

/-!
# Planning negative cylinder tests for an arbitrary cover

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

variable {A ι : Type} (U : ι → Set (Space A .sparse))

/-- The indicated positive and negative tests suffice up to rank `r`. -/
def Refines (r : Bound) (P N : Set (Label A)) (i : ι) : Prop :=
  ∀ b (hb : Valid b), ↑(rank b) ≤ r → P ⊆ supp b → Disjoint N (supp b) → point b hb ∈ U i

/-- Countable tuples that complete a given pair of tests to a refinement. -/
def tuples (r : Bound) (P N : Set (Label A)) : Set (ℕ → Label A) :=
  {t | (∀ j, Valid (t j) ∧ ↑(rank (t j)) < r) ∧ ∃ i, Refines U r P (N ∪ range t) i}

theorem cover_hull :
    ∃ M : Set (Label A), #M ≤ 𝔠 ∧ ∀ r ∈ bounds M, ∀ P ∈ parts M,
      ∀ N ∈ parts M, ∀ t ∈ tuples U r P N, (∀ j, t j ∉ M) →
        ∀ a, Valid a → (∀ d ∈ M, ↑(rank d) < r → rank d < rank a) →
          ∃ u ∈ tuples U r P N, range u ⊆ M ∧ ∀ j, u j ∉ supp a := by
  choose C hc hs using fun r P N ↦
    tuple_selection r (tuples U r P N) (fun _ h ↦ h.1)
  let f (K : Set (Label A)) :=
    ⋃ r ∈ bounds K, ⋃ P ∈ parts K, ⋃ N ∈ parts K, C r P N
  have hf (K : Set (Label A)) (hk : K.Countable) : #(f K) ≤ 𝔠 := by
    have hp := parts_le (countable_le hk)
    exact indexed_le (bounds_le (countable_le hk)) fun _ _ ↦
      indexed_le hp fun _ _ ↦ indexed_le hp fun _ _ ↦ hc _ _ _
  obtain ⟨M, hm, h⟩ := closed_hull f hf
  refine ⟨M, hm, fun r hr P hp N hn t ht ht' a hv hlt ↦ ?_⟩
  have hr' : ∃ B ∈ parts M, r ∈ bounds (B ∪ P ∪ N) := by
    rcases hr with htop | ⟨d, hd, rfl⟩
    · exact ⟨∅, ⟨countable_empty, empty_subset _⟩, Or.inl htop⟩
    exact ⟨{d}, ⟨countable_singleton _, singleton_subset_iff.mpr hd⟩,
      Or.inr ⟨d, Or.inl (Or.inl (mem_singleton _)), rfl⟩⟩
  obtain ⟨B, hb, hmem⟩ := hr'
  have sub : C r P N ⊆ M := by
    apply subset_trans _ (h (B ∪ P ∪ N) ⟨(hb.1.union hp.1).union hn.1,
      union_subset (union_subset hb.2 hp.2) hn.2⟩)
    exact fun _ hx ↦ mem_biUnion hmem (mem_biUnion
      ⟨hp.1, subset_union_right.trans subset_union_left⟩ (mem_biUnion
        ⟨hn.1, subset_union_right⟩ hx))
  obtain ⟨u, hu, hus, hmiss⟩ := hs r P N t ht (fun j h' ↦ ht' j (sub h'))
    a hv (fun d hd ↦ hlt d (sub hd))
  exact ⟨u, hu, hus.trans sub, hmiss⟩

end TopologyByExample.RankedP
