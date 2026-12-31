/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.EnvelopeTopology
public import TopologyByExample.Theorems.ClosedRetracts

/-!
# Separation and the closed copy in the enlargement

Any pair closed in the final topology could have been separated by
its own column. If countable subsets of the original space are closed,
then so are all countable subsets of the enlargement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

namespace CccEnvelope

variable {Y : Type} [TopologicalSpace Y] [UltranormalSpace Y] [Uncountable Y]

theorem ultranormal : UltranormalSpace (Space Y) := by
  constructor
  intro A B ha hb hd
  let i : Column Y := Sum.inl (A, B)
  have hi : Valid i := ⟨hd, ha.preimage continuous_base, hb.preimage continuous_base⟩
  refine ⟨side i, clopen_side (add_column hi ?_), pos_subset hi, neg_subset hi⟩
  intro x
  by_cases hx : x ∈ side i
  · refine ⟨true, Bᶜ, ∅, hb.isOpen_compl, fun h ↦ neg_subset hi h hx,
      few_of_countable countable_empty, by simp [hx], ?_⟩
    exact fun d _ h hl ↦ ⟨fun _ ↦ hx, fun _ ↦ (extra_side i d).mpr (Or.inr ⟨h, hl⟩)⟩
  refine ⟨false, Aᶜ, ∅, ha.isOpen_compl, fun h ↦ hx (pos_subset hi h),
    few_of_countable countable_empty, by simp [hx], ?_⟩
  intro d _ h hl
  refine ⟨fun hm ↦ ?_, fun he ↦ (hx he).elim⟩
  rcases (extra_side i d).mp hm with hm | hm
  · exact (h hm).elim
  exact (Bool.false_ne_true (hl.symm.trans hm.2)).elim

variable [CountableSetsClosed Y]

/-- A closed trace together with fewer than |Y| rows is closed. -/
theorem closed_of_trace {A : Set (Space Y)} (ha : IsClosed (base ⁻¹' A))
    (hd : Few (extra ⁻¹' A)) : IsClosed A := by
  refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_)
  let i : Column Y := Sum.inl ({x}, A)
  have hi : Valid i := ⟨disjoint_singleton_left.mpr hx,
    CountableSetsClosed.out _ ((countable_singleton x).preimage base_injective), ha⟩
  have hf := add_small hi (few_of_countable ((countable_singleton x).preimage extra_injective)) hd
  exact ⟨side i, fun _ hp hn ↦ neg_subset hi hn hp, (clopen_side hf).isOpen,
    pos_subset hi (mem_singleton x)⟩

theorem countable_closed : CountableSetsClosed (Space Y) :=
  ⟨fun _ ha ↦ closed_of_trace (CountableSetsClosed.out _ (ha.preimage base_injective))
    (few_of_countable (ha.preimage extra_injective))⟩

theorem closed_embedding : IsClosedEmbedding (base (Y := Y)) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap continuous_base base_injective
    (fun A ha ↦ closed_of_trace ?_ ?_)
  · rwa [preimage_image_eq _ base_injective]
  refine few_of_countable (countable_empty.mono ?_)
  rintro _ ⟨_, _, h⟩
  exact nomatch h

end CccEnvelope

end TopologyByExample.Independence
