/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KolmogorovQuotient
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.CompactHausdorffBatch11LocallyCompactParacompact
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.FactorTransfers
import TopologyByExample.Theorems.SparseTwin007

/-!
# Locally compact spaces through their Kolmogorov quotients

The Kolmogorov quotient of a regular space is regular and Hausdorff. Two theorems about locally
compact Hausdorff spaces therefore lose their separation hypotheses. A pseudometrizable locally
compact locally connected space is locally path connected, and a regular locally compact
metacompact space with closed sets `Gδ` is paracompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A locally connected pseudometrizable space with compact neighbourhoods is locally path
connected. -/
theorem locallyPathConnectedSpace_of_pseudoMetrizable_weaklyLocallyCompact
    [PseudoMetrizableSpace X] [WeaklyLocallyCompactSpace X] [LocallyConnectedSpace X] :
    LocallyPathConnectedSpace X := by
  have : MetrizableSpace (SeparationQuotient X) := by
    let := pseudoMetrizableSpacePseudoMetric X
    exact UniformSpace.metrizableSpace
  have : WeaklyLocallyCompactSpace (SeparationQuotient X) :=
    KolmogorovQuotient.weaklyLocallyCompactSpace_iff.mpr ‹_›
  have : LocallyConnectedSpace (SeparationQuotient X) :=
    KolmogorovQuotient.locallyConnectedSpace_iff.mpr ‹_›
  have : IsCompletelyMetrizableSpace (SeparationQuotient X) :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  exact KolmogorovQuotient.locallyPathConnectedSpace_iff.mp
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected

/-- Closed sets of the Kolmogorov quotient are `Gδ` exactly when closed sets of the space are. -/
theorem KolmogorovQuotient.gdeltaSpace_iff :
    GDeltaSpace (SeparationQuotient X) ↔ GDeltaSpace X := by
  refine ⟨fun h ↦ .of_isInducing SeparationQuotient.isInducing_mk, fun h ↦ ⟨fun s hs ↦ ?_⟩⟩
  obtain ⟨U, hu, he⟩ := isGδ_iff_eq_iInter_nat.mp
    (h.out (hs.preimage SeparationQuotient.continuous_mk))
  have hp n : SeparationQuotient.mk ⁻¹' (SeparationQuotient.mk '' U n) = U n :=
    SeparationQuotient.preimage_image_mk_open (hu n)
  refine isGδ_iff_eq_iInter_nat.mpr
    ⟨fun n ↦ SeparationQuotient.mk '' U n, fun n ↦ ?_, ?_⟩
  · exact SeparationQuotient.isOpenMap_mk _ (hu n)
  · apply SeparationQuotient.surjective_mk.preimage_injective
    simp only [preimage_iInter, hp]
    exact he

private theorem paracompact_hausdorff [T2Space X] [LocallyCompactSpace X] [GDeltaSpace X]
    [MetacompactSpace X] : ParacompactSpace X := by
  apply CompactHausdorff.locallyCompact_t2_locallyCCC_metacompact_paracompact
  · intro x
    obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
    have : CompactSpace K := isCompact_iff_compactSpace.mp hk
    have : GDeltaSpace K := GDeltaSpace.of_isInducing (f := (Subtype.val : K → X)) .subtypeVal
    have : HereditarilyLindelofSpace K := GDeltaSpace.hereditarilyLindelof
    have : HereditarilyLindelofSpace (interior K) :=
      Factors.hereditarilyLindelof (IsEmbedding.inclusion (interior_subset (s := K)))
    exact ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.mpr hx,
      countableChainCondition_of_hereditarilyLindelofSpace⟩
  intro U ho hu
  obtain ⟨V, hv, hcov, hfin, hsub⟩ := MetacompactSpace.pointFinite_refinement U ho hu
  exact ⟨V, Subtype.val, fun i ↦ hv _ i.property, fun i ↦ hsub _ i.property,
    hfin, by simpa [sUnion_eq_biUnion] using hcov⟩

/-- A regular locally compact metacompact space with closed sets `Gδ` is paracompact. -/
theorem paracompactSpace_of_locallyCompact_gdelta_metacompact [RegularSpace X]
    [LocallyCompactSpace X] [GDeltaSpace X] [MetacompactSpace X] : ParacompactSpace X := by
  have : RegularSpace (SeparationQuotient X) := KolmogorovQuotient.regularSpace_iff.mpr ‹_›
  have : LocallyCompactSpace (SeparationQuotient X) :=
    KolmogorovQuotient.locallyCompactSpace_iff.mpr ‹_›
  have : MetacompactSpace (SeparationQuotient X) :=
    KolmogorovQuotient.metacompactSpace_iff.mpr ‹_›
  have : GDeltaSpace (SeparationQuotient X) := KolmogorovQuotient.gdeltaSpace_iff.mpr ‹_›
  exact KolmogorovQuotient.paracompactSpace_iff.mp paracompact_hausdorff

end TopologyByExample
