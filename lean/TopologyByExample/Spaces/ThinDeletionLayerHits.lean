/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionLayers
public import TopologyByExample.Spaces.ThinDeletionDifference

/-!
# A common point for finitely many open sets

Each original open part contains a relatively dense part of
the same Cantor copy. Their intersection has an original open
piece, so cannot be erased by the finitely many deletions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] [HereditarilyLindelofSpace X]
  {κ : Cardinal.{0}}

theorem hit {m : ℕ} {D : Fin m → Set Cantor} (hd : ∀ i, Dense (D i))
    {f : Cantor → X} (hf : Continuous f) {V : Fin m → Set (Space X κ)}
    (hv : ∀ i, IsOpen (V i)) (hs : ∀ i, ∀ z ∈ D i, toBase.symm (f z) ∈ V i) :
    ∃ x, ∀ i, x ∈ V i := by
  choose W N hw hn he using fun i ↦ represent (hv i)
  have h (i) : Dense (f ⁻¹' W i) := by
    refine (hd i).mono fun z hz ↦ ?_
    exact ((he i).le (hs i z hz)).1
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen (fun i ↦ (hw i).preimage hf) h).nonempty
  have hne : (⋂ i, W i).Nonempty := ⟨f x, mem_iInter.mpr fun i ↦ mem_iInter.mp hx i⟩
  have hd := IsNowhereDense.iUnion fun i ↦ (mem_ideal.mp (hn i)).1
  obtain ⟨p, hp, ht⟩ := open_piece (isOpen_iInter_of_finite hw) hne hd
  exact ⟨toBase.symm p, fun i ↦ (he i).ge ⟨mem_iInter.mp hp i,
    fun h ↦ ht (subset_closure (mem_iUnion.mpr ⟨i, h⟩))⟩⟩

end TopologyByExample.ThinDeletion
