/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaLabels

/-!
# A σ-ideal of admitted supports

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

variable {A I : Type} {S T : Set (Label A)}

theorem cover_of_mem (h : S ∈ supports A) :
    #S ≤ 𝔠 ∧ S ⊆ coords A ∧ ∃ P, Covers P S ∧ ∀ p ∈ P, Good p := by
  obtain ⟨a, ha, rfl⟩ := h
  obtain ⟨hd, P, hP, hg⟩ := (eligible_iff a).mp ha
  exact ⟨supp_small a, fun d h ↦ (hd d h).2, P, hP, fun p h ↦ (hg p h).2⟩

theorem restrict_mem (h : S ∈ supports A) (hst : T ⊆ S) : T ∈ supports A := by
  obtain ⟨a, ha, rfl⟩ := h
  obtain ⟨b, _, hb, hv⟩ := trim ha T
  exact ⟨b, hv, hb.trans (inter_eq_self_of_subset_right hst)⟩

variable [Nonempty A]

/-- Cutoffs need no common bound in advance. -/
theorem mem_iff : S ∈ supports A ↔
    #S ≤ 𝔠 ∧ S ⊆ coords A ∧ ∃ P, Covers P S ∧ ∀ p ∈ P, Good p := by
  refine ⟨cover_of_mem, ?_⟩
  rintro ⟨hs, hv, P, hP, hg⟩
  obtain ⟨r, hr⟩ := bound_height hs (fun d : S ↦ rank d.val)
  obtain ⟨t, ht⟩ := bound_height (countable_le hP.1) (fun p : P ↦ p.val.1)
  obtain ⟨a, ha, _, he⟩ := realize S hs (max r t) (Classical.arbitrary A)
  refine ⟨a, ?_, he⟩
  change Eligible a
  rw [eligible_iff, ha, he]
  exact ⟨fun d h ↦ ⟨(hr ⟨d, h⟩).trans_le (le_max_left _ _), hv h⟩, P, hP,
    fun p h ↦ ⟨(ht ⟨p, h⟩).le.trans (le_max_right _ _), hg p h⟩⟩

theorem of_sparse (hs : #S ≤ 𝔠) (hv : S ⊆ coords A)
    (ht : ∀ b, Eligible b → SparseAt S b) : S ∈ supports A := by
  obtain ⟨r, hr⟩ := bound_height hs (fun d : S ↦ rank d.val)
  refine mem_iff.mpr ⟨hs, hv, {(r, S)}, ⟨countable_singleton _, fun d h ↦
    ⟨_, mem_singleton _, h⟩⟩, ?_⟩
  rintro p rfl
  exact ⟨fun d h ↦ hr ⟨d, h⟩, fun b _ ↦ ht b⟩

theorem all_countable : parts (coords A) ⊆ supports A :=
  fun S h ↦ of_sparse (countable_le h.1) h.2 fun _ _ ↦ ⟨S, h.1, fun _ hd _ ↦ hd⟩

theorem union_mem [Countable I] {f : I → Set (Label A)}
    (hf : ∀ i, f i ∈ supports A) : (⋃ i, f i) ∈ supports A := by
  have h (i : I) := cover_of_mem (hf i)
  choose P hp hg using fun i ↦ (h i).2.2
  refine mem_iff.mpr ⟨family_le (mk_le_aleph0.trans aleph0_le_continuum)
    (fun i ↦ (h i).1), iUnion_subset fun i ↦ (h i).2.1, ⋃ i, P i,
    ⟨countable_iUnion fun i ↦ (hp i).1, ?_⟩, ?_⟩
  · intro d hd
    obtain ⟨i, hi⟩ := mem_iUnion.mp hd
    obtain ⟨p, hpi, hdp⟩ := (hp i).2 d hi
    exact ⟨p, mem_iUnion.mpr ⟨i, hpi⟩, hdp⟩
  intro p hP
  obtain ⟨i, hi⟩ := mem_iUnion.mp hP
  exact hg i p hi

end TopologyByExample.RankedSigma
