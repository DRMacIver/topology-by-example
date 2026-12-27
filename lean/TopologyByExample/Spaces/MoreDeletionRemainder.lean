/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionBasics
public import TopologyByExample.Spaces.MoreDeletionTransfer
import all TopologyByExample.Theorems.CoverGames

/-!
# Fortissimo games on countable deletions of compact spaces

Both the refinement and the Fortissimo space have closed countable
sets and admit finite selections with countable remainder. This gives
strategies with the same memory restriction in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

open CoverGames

variable {X : Type} [TopologicalSpace X]

/-- On the refinement of a compact original, finitely many chosen
members of any open cover miss only countably many points. -/
theorem countable_remainder [CompactSpace X] : CountableRemainder (CountableDeletion X) := by
  intro U hu
  choose u hm hx using fun x : X ↦ hu.2.2.2 {mk x} ⟨mk x, rfl⟩
  choose V hv h hc using fun x ↦
    near_open (hu.2.1 (u x) (hm x)) (singleton_subset_iff.mp (hx x))
  obtain ⟨F, hf⟩ := isCompact_univ.elim_finite_subcover V hv fun x _ ↦
    mem_iUnion.mpr ⟨x, h x⟩
  refine ⟨u '' F, image_subset_iff.mpr (fun x _ ↦ hm x), F.finite_toSet.image _, ?_⟩
  apply (F.finite_toSet.countable.biUnion fun x _ ↦ hc x).mono
  intro y hy
  obtain ⟨x, hF, hyv⟩ := mem_iUnion₂.mp (hf (mem_univ (out y)))
  exact mem_iUnion₂.mpr ⟨x, hF, hyv, fun h' ↦
    hy (mem_sUnion.mpr ⟨u x, mem_image_of_mem _ hF, h'⟩)⟩

omit [TopologicalSpace X] in
theorem fortissimo_remainder : CountableRemainder (Fortissimo X) := by
  intro U hu
  obtain ⟨u, hm, hx⟩ := hu.2.2.2 {Fortissimo.point} ⟨_, rfl⟩
  have hp := singleton_subset_iff.mp hx
  refine ⟨{u}, singleton_subset_iff.mpr hm, finite_singleton _, ?_⟩
  rw [sUnion_singleton, ← Fortissimo.image_some_preimage_some
    (s := uᶜ) (show Fortissimo.point ∉ uᶜ from fun h ↦ h hp)]
  exact (Fortissimo.isOpen_iff.mp (hu.2.1 u hm) hp).image _

open Cardinal

/-- For an infinite compact original, the corresponding Fortissimo space
has exactly the same finite-choice point games at each memory bound. -/
theorem fortissimo_iff [CompactSpace X] [Infinite X] {m : Memory} :
    Wins .point .fin m (CountableDeletion X) ↔ Wins .point .fin m (Fortissimo X) := by
  have h : Cardinal.mk (Fortissimo X) ≤ Cardinal.mk (CountableDeletion X) := by
    change #(Option X) ≤ #X
    rw [mk_option]
    exact add_le_of_le (aleph0_le_mk X) le_rfl (one_le_aleph0.trans (aleph0_le_mk X))
  obtain ⟨e⟩ := (le_def _ _).mp h
  have : CountableSetsClosed (CountableDeletion X) := closed_countable
  have : CountableSetsClosed (Fortissimo X) := Fortissimo.countableSetsClosed
  exact ⟨transfer e e.injective fortissimo_remainder,
    transfer (Fortissimo.some ∘ out) (Fortissimo.some_injective.comp bijective_out.1)
      countable_remainder⟩

end TopologyByExample.CountableDeletion
