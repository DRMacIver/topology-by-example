/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin017
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.LeafBundle029
import TopologyByExample.Theorems.PeanoRecognition
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesCompactDim

/-!
# Circles in spaces with countable dispersion sets

The image of a nullhomotopy of a circle is compact and inherits a countable
dispersion set. In the Hausdorff case this bounds its dimension by one, so
the circle would be a retract of the image. Composing the nullhomotopy with
the retraction would contract the circle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- No embedded circle in a Hausdorff space with a countable dispersion set is
nullhomotopic. -/
public theorem not_nullhomotopic_circle_of_cds [HasCountableDispersionSet X]
    {f : C(Circle, X)} (hf : Function.Injective f) : ¬ f.Nullhomotopic := by
  rintro ⟨p, ⟨H⟩⟩
  let K := range H
  have : CompactSpace K := isCompact_iff_compactSpace.mp (isCompact_range H.continuous)
  have : HasCountableDispersionSet K := PolishSpaces.hasCountableDispersionSet_subspace K
  have : DimAtMostOneSpace K :=
    PolishSpaces.sigmaCompact_regular_t1_hasCountableDispersionSet_dimAtMostOne
  let g : C(unitInterval × Circle, K) :=
    ⟨fun x ↦ ⟨H x, mem_range_self x⟩, H.continuous.subtype_mk _⟩
  let e : Circle → K := fun z ↦ g (0, z)
  have he : Continuous e := g.continuous.comp (continuous_const.prodMk continuous_id)
  have hi : Function.Injective e := by
    intro z w h
    exact hf ((H.apply_zero z).symm.trans ((congrArg Subtype.val h).trans (H.apply_zero w)))
  obtain ⟨r, hr⟩ := PolishSpaces.circle_extension (he.isClosedEmbedding hi)
    (ContinuousMap.id Circle)
  apply PolishSpaces.circle_not_contractible
  rw [contractible_iff_id_nullhomotopic]
  refine ⟨r (g (1, 1)), ⟨⟨r.comp g, hr, fun z ↦ ?_⟩⟩⟩
  exact congrArg r (Subtype.ext ((H.apply_one z).trans (H.apply_one 1).symm))

/-- A contractible Hausdorff space with a countable dispersion set contains no circle. -/
public theorem noSimpleClosedCurve_of_contractible_cds [ContractibleSpace X]
    [HasCountableDispersionSet X] : NoSimpleClosedCurve X :=
  fun f hf ↦ not_nullhomotopic_circle_of_cds hf ((id_nullhomotopic X).comp_left f)

end TopologyByExample.DendriteTheory
