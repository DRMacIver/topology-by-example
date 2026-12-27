/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractCharacterization
public import TopologyByExample.Theorems.SphereRetractions
import TopologyByExample.Theorems.PlaneTopology.JordanDiscs
import TopologyByExample.Theorems.PolishSpacesCore
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# The fixed-point property for locally connected planar compacta

Each bounded complementary component gives a circle retract. In the
absence of such components, a nonempty connected compactum is itself
a retract of the plane. Thus fixed points, contractibility and the
absolute extension property are equivalent for locally connected
planar compacta.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric TauCeti

namespace TopologyByExample

variable {K : Set ℂ}

/-- A locally connected compact plane set with a hole has a circle
retract, even when the set is disconnected. -/
theorem exists_sphere_retraction_of_not_isPreconnected_compl (hk : IsCompact K)
    [LocallyConnectedSpace K] (hu : ¬IsPreconnected Kᶜ) :
    ∃ r : C(K, sphere (0 : ℂ) 1), ∃ i : C(sphere (0 : ℂ) 1, K), ∀ z, r (i z) = z := by
  have h : ¬filledHull K ⊆ K := by
    intro h
    apply hu
    have he := Subset.antisymm h (subset_filledHull (K := K))
    exact he ▸ (isConnected_compl_filledHull
      (by rw [Complex.rank_real_complex]; exact Cardinal.one_lt_two) hk.isBounded).isPreconnected
  obtain ⟨x, hx, hn⟩ := not_subset.mp h
  obtain ⟨e, he, hs⟩ := exists_homeomorph_image_sphere_subset_of_mem_filledHull hk ⟨hx, hn⟩
  obtain ⟨r, i, _, hr⟩ := exists_retraction_sphere_of_image e hs (he ▸ hn)
  exact ⟨r, i, hr⟩

/-- A locally connected planar compactum has the fixed-point property
exactly when it is a continuum with connected complement. -/
theorem fixedPointProperty_iff_isConnected_and_compl (hk : IsCompact K)
    [LocallyConnectedSpace K] :
    FixedPointProperty K ↔ IsConnected K ∧ IsPreconnected Kᶜ := by
  refine ⟨fun _ ↦ ⟨?_, ?_⟩, fun h ↦ fixedPointProperty_of_isPreconnected_compl hk h.1 h.2⟩
  · exact ⟨nonempty_coe_sort.mp PolishSpaces.nonempty_of_fixedPointProperty,
      isPreconnected_iff_preconnectedSpace.mpr PolishSpaces.fixedPointProperty_preconnected⟩
  · by_contra hn
    obtain ⟨r, i, hr⟩ := exists_sphere_retraction_of_not_isPreconnected_compl hk hn
    exact not_fixedPointProperty_unit_sphere ℂ (FixedPointProperty.of_retraction r i hr)

/-- A locally connected planar compactum is contractible precisely when
every continuous self-map has a fixed point. -/
theorem fixedPointProperty_iff_contractibleSpace_of_isCompact (hk : IsCompact K)
    [LocallyConnectedSpace K] : FixedPointProperty K ↔ ContractibleSpace K := by
  rw [fixedPointProperty_iff_isConnected_and_compl hk]
  exact ⟨fun h ↦ contractibleSpace_of_isPreconnected_compl hk h.1 h.2,
    fun _ ↦ ⟨isConnected_iff_connectedSpace.mpr inferInstance,
      (isConnected_compl_of_contractibleSpace hk).isPreconnected⟩⟩

/-- For locally connected planar compacta the fixed-point and Tietze
extension properties agree. -/
theorem fixedPointProperty_iff_tietzeExtension_of_isCompact (hk : IsCompact K)
    [LocallyConnectedSpace K] : FixedPointProperty K ↔ TietzeExtension.{0, 0} K := by
  rw [fixedPointProperty_iff_isConnected_and_compl hk, tietzeExtension_iff_of_isCompact hk,
    and_iff_left (inferInstance : LocallyConnectedSpace K)]

end TopologyByExample
