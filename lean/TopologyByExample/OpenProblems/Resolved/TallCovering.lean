/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.FactorTransfers
import TopologyByExample.Theorems.CompactHausdorffBatch11LocallyCompactParacompact

/-!
# Local compactness and perfect normality

Compact neighbourhoods in the Kolmogorov quotient are hereditarily Lindelöf,
giving the local countable chain condition needed for Tall's theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open TopologicalSpace Topology Set

namespace TopologyByExample.OpenProblems.Resolved.TallCovering

open FrontierMined

private theorem para {X : Type} [TopologicalSpace X] [T2Space X] [LocallyCompactSpace X]
    [PerfectlyNormalSpace X] [MetacompactSpace X] : ParacompactSpace X := by
  apply CompactHausdorff.locallyCompact_t2_locallyCCC_metacompact_paracompact
  · intro x
    obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
    have : CompactSpace K := isCompact_iff_compactSpace.mp hk
    have : HereditarilyLindelofSpace K :=
      hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
    have : HereditarilyLindelofSpace (interior K) :=
      Factors.hereditarilyLindelof (IsEmbedding.inclusion (interior_subset (s := K)))
    exact ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.mpr hx,
      countableChainCondition_of_hereditarilyLindelofSpace⟩
  intro U ho hu
  obtain ⟨V, hv, hcov, hfin, hsub⟩ := MetacompactSpace.pointFinite_refinement U ho hu
  exact ⟨V, Subtype.val, fun i ↦ hv _ i.property, fun i ↦ hsub _ i.property,
    hfin, by simpa [sUnion_eq_biUnion] using hcov⟩

/-- TBE-OP-7587 and TBE-OP-7006 coincide by Tall's theorem on the quotient. -/
public theorem equivalent : Curated100Frontier7587 ↔ Curated100Frontier7006 := by
  constructor
  · rintro ⟨X, t, hl, hp, hn⟩
    exact ⟨X, t, hl, hp, fun _ ↦ hn inferInstance⟩
  rintro ⟨X, t, hl, hp, hn⟩
  refine ⟨X, t, hl, hp, fun hm ↦ hn ?_⟩
  have : LocallyCompactSpace (SeparationQuotient X) :=
    KolmogorovQuotient.locallyCompactSpace_iff.mpr hl
  have : PerfectlyNormalSpace (SeparationQuotient X) :=
    KolmogorovQuotient.perfectlyNormalSpace_iff.mpr hp
  have : MetacompactSpace (SeparationQuotient X) :=
    KolmogorovQuotient.metacompactSpace_iff.mpr hm
  exact KolmogorovQuotient.paracompactSpace_iff.mp para

end TopologyByExample.OpenProblems.Resolved.TallCovering
