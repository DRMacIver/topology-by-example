/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactBiconnectedObstructions
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Dispersion points are fixed in T₁ spaces

The component-complement argument for uniqueness also appears in the project's notes
on dispersion sets. Removing any point other than the dispersion point leaves a
preconnected space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample

/-- Every homeomorphism fixes the dispersion point of a T₁ space. -/
theorem fixes_dispersion_point {X : Type*} [TopologicalSpace X] [T1Space X] [PreconnectedSpace X]
    {p : X} (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) (e : X ≃ₜ X) : e p = p := by
  by_contra h
  have hn : Nontrivial X := ⟨e p, p, h⟩
  have hi : Infinite X := infinite_of_t1_nontrivial_preconnected
  have hs := hp _ (connectedComponentIn_subset ({p}ᶜ : Set X) (e p))
    isPreconnected_connectedComponentIn
  have hc := isPreconnected_compl_connectedComponentIn_compl isPreconnected_singleton
    (show e p ∉ ({p} : Set X) from h)
  rw [hs.eq_singleton_of_mem (mem_connectedComponentIn h)] at hc
  have he : e '' ({p}ᶜ : Set X) = {e p}ᶜ := by
    rw [Set.image_compl_eq e.bijective, image_singleton]
  have ht := e.isEmbedding.isTotallyDisconnected_image.mpr hp
  rw [he] at ht
  exact (finite_singleton (e p)).infinite_compl.not_finite (ht _ subset_rfl hc).finite

/-- A T₁ space with a dispersion point has the homeomorphism fixed-point property. -/
theorem hasDispersionPoint_hfpp {X : Type*} [TopologicalSpace X] [T1Space X]
    [h : HasDispersionPoint X] : HomeomorphismFixedPointProperty X := by
  obtain ⟨p, hp⟩ := h.exists_point
  exact ⟨fun e ↦ ⟨p, fixes_dispersion_point hp e⟩⟩

end TopologyByExample
