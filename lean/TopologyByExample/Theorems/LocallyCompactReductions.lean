/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KolmogorovQuotient
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.CompactHausdorffBatch11LocallyCompactParacompact
import TopologyByExample.Theorems.QuotientCoverProperties
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.FactorTransfers
import TopologyByExample.Theorems.SparseTwin007

/-!
# Locally compact spaces through their Kolmogorov quotients

The Kolmogorov quotient of a regular space is regular and Hausdorff. A theorem about locally
compact Hausdorff spaces therefore loses its separation hypothesis: a regular locally compact
metacompact space with closed sets `Gδ` is paracompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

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
  have : GDeltaSpace (SeparationQuotient X) := KolmogorovQuotient.gDeltaSpace_iff.mpr ‹_›
  exact KolmogorovQuotient.paracompactSpace_iff.mp paracompact_hausdorff

end TopologyByExample
