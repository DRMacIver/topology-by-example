/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteContraction
public import TopologyByExample.Theorems.TinyBundle052
import TopologyByExample.Theorems.TinyBundle020

/-!
# Maps through dendrites

Dendrites are contractible. Every image of a Peano continuum in a Hausdorff space
without a simple closed curve is itself a dendrite, possibly a point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample

open Function

/-- Every dendrite is contractible. -/
theorem DendriteSpace.contractibleSpace {Y : Type*} [TopologicalSpace Y] (h : DendriteSpace Y) :
    ContractibleSpace Y := by
  obtain ⟨hc, hm, hk, ho, hn⟩ := h
  let := metrizableSpaceMetric Y
  have : LocallyPathConnectedSpace Y :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  exact hn.contractibleSpace

variable {Y X : Type*} [TopologicalSpace Y] [TopologicalSpace X]
  [CompactSpace Y] [ConnectedSpace Y] [LocallyConnectedSpace Y] [SecondCountableTopology Y]
  [T2Space X]

/-- Every Peano image in a Hausdorff space without a simple closed curve is a dendrite. -/
theorem NoSimpleClosedCurve.dendrite_range (h : NoSimpleClosedCurve X) (f : C(Y, X)) :
    DendriteSpace (range f) := by
  let g : C(Y, range f) := ⟨_, f.continuous.rangeFactorization⟩
  let i : C(range f, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  have hs : Surjective g := rangeFactorization_surjective
  have : CompactSpace (range f) := isCompact_iff_compactSpace.mp (isCompact_range f.continuous)
  have : SecondCountableTopology (range f) :=
    secondCountable_of_compact_surjection g.continuous hs
  exact ⟨inferInstance, inferInstance, isConnected_iff_connectedSpace.mp
    (isConnected_range f.continuous),
    (IsQuotientMap.of_surjective_continuous hs g.continuous).isCoinducing.locallyConnectedSpace,
    fun e he ↦ h (i.comp e) (Subtype.val_injective.comp he)⟩

/-- Maps of Peano continua into Hausdorff spaces without simple closed curves
are nullhomotopic within their own images. -/
theorem NoSimpleClosedCurve.nullhomotopic (h : NoSimpleClosedCurve X) (f : C(Y, X)) :
    f.Nullhomotopic := by
  have := (h.dendrite_range f).contractibleSpace
  exact ((id_nullhomotopic (range f)).comp_left
    ⟨_, f.continuous.rangeFactorization⟩).comp_right ⟨Subtype.val, continuous_subtypeVal⟩

end TopologyByExample
