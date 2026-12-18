/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionNetwork
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SmallClasses

/-!
# Compact connected sets in sequentially discrete spaces with countable dispersion sets

The dispersion set gives a countable base on each compact connected subset.
Sequential discreteness then forces the inclusion to be constant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DispersionNetwork

/-- Every compact connected subset of a sequentially discrete Hausdorff space
with a countable dispersion set has at most one point. -/
theorem punctiform {X : Type*} [TopologicalSpace X] [T2Space X] [SequentiallyDiscreteSpace X]
    [HasCountableDispersionSet X] : PunctiformSpace X := by
  constructor
  intro K hk hp
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : PreconnectedSpace K := isPreconnected_iff_preconnectedSpace.mp hp
  obtain ⟨D, hD, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  have : HasCountableDispersionSet K := by
    refine ⟨⟨Subtype.val ⁻¹' D, hD.preimage Subtype.val_injective, ?_⟩⟩
    exact isTotallyDisconnected_of_image continuous_subtypeVal.continuousOn
      Subtype.val_injective (fun s hs ↦ hd s (hs.trans (image_preimage_subset Subtype.val Dᶜ)))
  have : SecondCountableTopology K := second
  have hl : IsLocallyConstant (Subtype.val : K → X) :=
    SequentiallyDiscreteSpace.isLocallyConstant continuous_subtypeVal
  exact fun x hx y hy ↦ hl.apply_eq_of_preconnectedSpace ⟨x, hx⟩ ⟨y, hy⟩

end TopologyByExample.DispersionNetwork
