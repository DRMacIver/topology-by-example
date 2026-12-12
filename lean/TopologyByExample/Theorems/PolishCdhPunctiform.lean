/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CdhOrbits
public import TopologyByExample.Theorems.PolishCdhDispersion
public import TopologyByExample.Theorems.PolishHomogeneousDispersion
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Orbits of Polish CDH spaces with countable dispersion sets

The clopen orbits of a Polish countable dense homogeneous space inherit any
countable dispersion set by restriction. An orbit containing a nondegenerate
continuum must then be locally connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PolishSpaces

open CdhLocallyCompact

variable {X : Type*} [TopologicalSpace X]

/-- A countable dispersion set restricts to each subspace. -/
theorem hasCountableDispersionSet_subspace [HasCountableDispersionSet X] (S : Set X) :
    HasCountableDispersionSet S := by
  obtain ⟨D, hd, ht⟩ := HasCountableDispersionSet.exists_set (X := X)
  refine ⟨Subtype.val ⁻¹' D, hd.preimage Subtype.val_injective, fun t hsub hc x hx y hy ↦ ?_⟩
  exact Subtype.ext (ht _ (image_subset_iff.mpr hsub)
    (hc.image Subtype.val continuous_subtypeVal.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

/-- In a totally path disconnected Polish CDH space a countable dispersion set
forces punctiformity. -/
theorem punctiform_of_polish_cdh_cds_tpd [IsCompletelyMetrizableSpace X] [SeparableSpace X]
    [CountableDenseHomogeneousSpace X] [HasCountableDispersionSet X]
    [TotallyPathDisconnectedSpace X] : PunctiformSpace X := by
  let _ := upgradeIsCompletelyMetrizable X
  refine ⟨fun K hk hc x hx y hy ↦ ?_⟩
  obtain ⟨ho, hhom, _⟩ := (CdhOrbits.decomposition X).2 x
  have hsub := hc.subset_isClopen ho ⟨x, hx, mem_orbit_self x⟩
  have hp : PunctiformSpace (orbit x) := by
    by_contra hn
    have : IsCompletelyMetrizableSpace (orbit x) := ho.isClosed.isCompletelyMetrizableSpace
    have := hasCountableDispersionSet_subspace (orbit x)
    have : TotallyPathDisconnectedSpace (orbit x) :=
      TotallyPathDisconnectedSpace.of_injective Subtype.val_injective continuous_subtypeVal
    have := locallyConnected_of_homogeneous_cds_not_punctiform hn
    have : DiscreteTopology (orbit x) :=
      locallyConnected_completelyMetrizable_totallyPathDisconnected_discrete
    exact hn totallyDisconnected_punctiform
  let T := (Subtype.val : orbit x → X) ⁻¹' K
  have he : Subtype.val '' T = K := image_preimage_eq_of_subset (by
    rwa [Subtype.range_val])
  have htk : IsCompact T := IsInducing.subtypeVal.isCompact_iff.mpr (he.symm ▸ hk)
  have htc : IsPreconnected T := IsInducing.subtypeVal.isPreconnected_image.mp (he.symm ▸ hc)
  exact congrArg Subtype.val (hp.out T htk htc (x := ⟨x, hsub hx⟩) hx (y := ⟨y, hsub hy⟩) hy)

/-- A locally connected Polish CDH space with a countable dispersion set is locally compact. -/
theorem locallyCompact_of_polish_cdh_cds_locallyConnected [IsCompletelyMetrizableSpace X]
    [SeparableSpace X] [CountableDenseHomogeneousSpace X] [HasCountableDispersionSet X]
    [LocallyConnectedSpace X] : LocallyCompactSpace X := by
  let _ := upgradeIsCompletelyMetrizable X
  have : WeaklyLocallyCompactSpace X := by
    refine ⟨fun x ↦ ?_⟩
    obtain ⟨ho, hhom, hcdh⟩ := (CdhOrbits.decomposition X).2 x
    have : LocallyCompactSpace (orbit x) := by
      by_contra hn
      have := homogeneous_t2_not_locallyCompact_nowhereLocallyCompact hn
      have := hasCountableDispersionSet_subspace (orbit x)
      have : PunctiformSpace (orbit x) := punctiform_of_cdh_countableDispersionSet
      have : TotallyPathDisconnectedSpace (orbit x) := punctiform_totallyPathDisconnected
      have : IsCompletelyMetrizableSpace (orbit x) := ho.isClosed.isCompletelyMetrizableSpace
      have := ho.isOpen.locallyConnectedSpace
      have : DiscreteTopology (orbit x) :=
        locallyConnected_completelyMetrizable_totallyPathDisconnected_discrete
      exact hn inferInstance
    obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds (⟨x, mem_orbit_self x⟩ : orbit x)
    exact ⟨Subtype.val '' K, hk.image continuous_subtypeVal,
      ho.isOpen.isOpenEmbedding_subtypeVal.isOpenMap.image_mem_nhds hx⟩
  infer_instance

end TopologyByExample.PolishSpaces
