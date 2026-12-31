/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionNetwork
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Operators.IndiscreteBlowUps

/-!
# Second countability of connected spaces with a countable dispersion set

The one-point compactification removes the σ-compactness hypothesis.
The Kolmogorov quotient then reduces the separation assumption to R₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DispersionNetwork

variable {X : Type*} [TopologicalSpace X] [WeaklyLocallyCompactSpace X]
  [HasCountableDispersionSet X]


/-- If the original space is noncompact, it is dense in its one-point compactification. -/
theorem secondHausdorff [PreconnectedSpace X] [T2Space X] : SecondCountableTopology X := by
  rcases compactSpace_or_preconnectedSpace_onePoint (X := X) with h | h
  · exact second
  have : HasCountableDispersionSet (OnePoint X) :=
    PolishSpaces.onePoint_hasCountableDispersionSet
  have : SecondCountableTopology (OnePoint X) := second
  exact OnePoint.isOpenEmbedding_coe.isInducing.secondCountableTopology

open KolmogorovQuotient

/-- Second countability of the connected R₁ space. -/
theorem secondConnected [PreconnectedSpace X] [R1Space X] : SecondCountableTopology X := by
  have := t2Space_iff_r1Space.mpr (inferInstance : R1Space X)
  have := weaklyLocallyCompactSpace_iff.mpr (inferInstance : WeaklyLocallyCompactSpace X)
  have := preconnectedSpace_iff.mpr (inferInstance : PreconnectedSpace X)
  have := hasCountableDispersionSet_of (X := X)
  exact secondCountableTopology_iff.mp secondHausdorff

/-- Each connected component, whether open or not, has a countable base. -/
theorem secondComponent [R1Space X] (x : X) : SecondCountableTopology (connectedComponent x) := by
  let C := connectedComponent x
  have : WeaklyLocallyCompactSpace C :=
    (show IsClosed C from isClosed_connectedComponent).weaklyLocallyCompactSpace
  have : PreconnectedSpace C := isPreconnected_iff_preconnectedSpace.mp
    isPreconnected_connectedComponent
  obtain ⟨D, hD, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  have : HasCountableDispersionSet C := by
    refine ⟨⟨Subtype.val ⁻¹' D, hD.preimage Subtype.val_injective, ?_⟩⟩
    exact isTotallyDisconnected_of_image continuous_subtypeVal.continuousOn
      Subtype.val_injective (fun s hs ↦ hd s (hs.trans (image_preimage_subset Subtype.val Dᶜ)))
  exact secondConnected (X := C)

end TopologyByExample.DispersionNetwork
