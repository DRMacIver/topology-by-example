/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.Connectedness
import Mathlib.Tactic.TypeStar

/-!
# Dispersion sets in injectively path connected spaces

Any neighbourhood of the start of an injective path contains a nontrivial
connected part of the path, and therefore meets every dispersion set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.InjectivelyPathConnectedSpace

variable {X : Type*} [TopologicalSpace X] [InjectivelyPathConnectedSpace X]

/-- Every dispersion set is dense in a nontrivial injectively path connected space. -/
theorem dense_of_dispersion [Nontrivial X] {D : Set X} (hd : IsTotallyDisconnected Dᶜ) :
    Dense D := by
  apply dense_iff_inter_open.mpr
  rintro U hu ⟨x, hx⟩
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨p, hp⟩ := exists_injective_path x y hy.symm
  have : LocallyConnectedSpace unitInterval := locallyConnectedSpace_of_orderTopology
  let V := connectedComponentIn (p ⁻¹' U) 0
  have hv : IsOpen V := (hu.preimage p.continuous).connectedComponentIn
  have hz : 0 ∈ V := mem_connectedComponentIn (show p 0 ∈ U from p.source.symm ▸ hx)
  by_contra hn
  have hs : p '' V ⊆ Dᶜ := by
    rintro _ ⟨t, ht, rfl⟩ h
    exact hn ⟨p t, connectedComponentIn_subset (p ⁻¹' U) 0 ht, h⟩
  have hsub := hd _ hs (isPreconnected_connectedComponentIn.image p p.continuous.continuousOn)
  have he : V = {0} := Subset.antisymm
    (fun _ ht ↦ hp (hsub (mem_image_of_mem p ht) (mem_image_of_mem p hz)))
    (singleton_subset_iff.mpr hz)
  rw [he] at hv
  have hall := IsClopen.eq_univ ⟨isClosed_singleton, hv⟩ (singleton_nonempty 0)
  exact one_ne_zero (show (1 : unitInterval) ∈ ({0} : Set unitInterval) by rw [hall]; trivial)

/-- An injectively path connected space with a countable dispersion set is separable. -/
theorem separable_of_countableDispersion [HasCountableDispersionSet X] : SeparableSpace X := by
  rcases subsingleton_or_nontrivial X with h | h
  · exact ⟨⟨univ, to_countable _, dense_univ⟩⟩
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  exact ⟨⟨D, hc, dense_of_dispersion hd⟩⟩

end TopologyByExample.InjectivelyPathConnectedSpace
