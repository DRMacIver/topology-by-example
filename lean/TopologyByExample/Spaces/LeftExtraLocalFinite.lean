/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionTopology

/-!
# Adding locally finite sets to a left deletion

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

variable {I : Rule}

/-- A set locally finite in an ordinary open set is countable there
and acquires no new limit points in that open set. -/
theorem finite_traces {S O : Set ℝ} (ho : IsOpen O) (hs : S ⊆ O)
    {B : Set (Set ℝ)} (hb : B.Countable) (hB : IsTopologicalBasis B)
    (hf : ∀ V ∈ B, V ⊆ O → (S ∩ V).Finite) :
    S.Countable ∧ closure S ∩ O ⊆ S := by
  have h (y : ℝ) (hy : y ∈ O) : ∃ V ∈ B, y ∈ V ∧ (S ∩ V).Finite := by
    obtain ⟨V, hv, hy', ht⟩ := hB.exists_subset_of_mem_open hy ho
    exact ⟨V, hv, hy', hf V hv ht⟩
  constructor
  · have ht : {V ∈ B | (S ∩ V).Finite}.Countable := hb.mono (fun _ hv ↦ hv.1)
    apply (ht.biUnion (fun V hv ↦ (show (S ∩ V).Finite from hv.2).countable)).mono
    intro y hy
    obtain ⟨V, hv, hy', hv'⟩ := h y (hs hy)
    exact mem_iUnion₂.mpr ⟨V, ⟨hv, hv'⟩, hy, hy'⟩
  rintro y ⟨hy, hy'⟩
  obtain ⟨V, hv, hyV, hv'⟩ := h y hy'
  have hc : y ∈ closure (S ∩ V) := by
    refine mem_closure_iff.mpr fun U hu hym ↦ ?_
    obtain ⟨z, ⟨hz, hz'⟩, hzs⟩ := mem_closure_iff.mp hy _
      (hu.inter (hB.isOpen hv)) ⟨hym, hyV⟩
    exact ⟨z, hz, hzs, hz'⟩
  exact (show y ∈ S ∩ V by rwa [hv'.isClosed.closure_eq] at hc).1

/-- Add a countable set having no new accumulation points in the
ordinary open part of the neighbourhood. -/
theorem augment {F S : Set ℝ} {x a c : ℝ} (hf : Hole I x F) (ha : a < c)
    (hs : S ⊆ Ico c x) (hc : S.Countable) (he : closure S ∩ (Ioo a x \ F) ⊆ S) :
    Hole I x (F ∪ S) := by
  refine ⟨I.union hf.small (I.countable hc), union_subset hf.left
    (fun z hz ↦ (hs hz).2), ?_⟩
  have hcl : closure S ⊆ Icc c x :=
    closure_minimal (hs.trans Ico_subset_Icc_self) isClosed_Icc
  have hi : closure S ⊆ insert x (F ∪ S) := by
    intro y hy
    by_cases h : y = x
    · exact Or.inl h
    by_cases h' : y ∈ F
    · exact Or.inr (Or.inl h')
    exact Or.inr (Or.inr (he ⟨hy, ⟨ha.trans_le (hcl hy).1,
      lt_of_le_of_ne (hcl hy).2 h⟩, h'⟩))
  rw [show insert x (F ∪ S) = insert x F ∪ closure S by
    ext y
    constructor
    · rintro (rfl | h | h)
      · exact Or.inl (mem_insert _ _)
      · exact Or.inl (mem_insert_of_mem _ h)
      exact Or.inr (subset_closure h)
    · rintro (h | h)
      · exact insert_subset_insert subset_union_left h
      exact hi h]
  exact hf.closed.union isClosed_closure

end TopologyByExample.LeftDeletion.Line
