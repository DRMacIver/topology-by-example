/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionLayerHits
public import TopologyByExample.Spaces.ThinDeletionLargeGDelta
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Unbounded covering dimension

Any shrinking of the finite cover separating the layers
must still have full multiplicity at some point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

theorem no_dimension [PolishSpace X] [Uncountable X] :
    ¬ FiniteDimensionalSpace (Space X κ) := by
  intro hfin
  obtain ⟨n, hd⟩ := hfin.out
  obtain ⟨f, hf, hi, hn⟩ := cantor_test X
  obtain ⟨D, hc, he, hp⟩ := layers (n + 2)
  let I := Fin (n + 2)
  let E (i : I) := f '' D i
  have hE : (⋃ i, E i) ∈ ideal X κ :=
    countable_mem (hn.mono (iUnion_subset fun i ↦ image_subset_range f (D i)))
      (countable_iUnion fun i ↦ (hc i).image _)
  let U (i : I) := {y : Space X κ | ∀ j : I, toBase y ∈ E j → j = i}
  have ho (i) : IsOpen (U i) := by
    apply isClosed_compl_iff.mp
    have hs : (U i)ᶜ ⊆ toBase ⁻¹' (⋃ j, E j) := by
      intro y hy
      by_contra hm
      exact hy fun j h ↦ (hm (mem_iUnion.mpr ⟨j, h⟩)).elim
    have h := isClosed_of_mem (mem_mono hE (image_subset_iff.mpr hs))
    rwa [preimage_image_eq _ toBase.injective] at h
  have hU : (⋃ i, U i) = Set.univ := by
    apply eq_univ_of_forall
    intro y
    by_cases h : ∃ i : I, toBase y ∈ E i
    · obtain ⟨i, h⟩ := h
      refine mem_iUnion.mpr ⟨i, fun j hj ↦ ?_⟩
      by_contra hne
      exact disjoint_left.mp (disjoint_image_of_injective hi (hp hne)) hj h
    exact mem_iUnion.mpr ⟨0, fun j hj ↦ (h ⟨j, hj⟩).elim⟩
  obtain ⟨V, hv, hs, hcov, hsize⟩ := hd (n + 2) U ho hU
  have hm (i : I) (z) (hz : z ∈ D i) : toBase.symm (f z) ∈ V i := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov.ge (mem_univ (toBase.symm (f z))))
    exact (hs j hj i ⟨z, hz, rfl⟩).symm ▸ hj
  obtain ⟨y, hy⟩ := hit he hf hv hm
  have heq : {i : Fin (n + 2) | y ∈ V i} = Set.univ := eq_univ_of_forall hy
  have hb := hsize y
  rw [heq, ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin] at hb
  omega

end TopologyByExample.ThinDeletion
