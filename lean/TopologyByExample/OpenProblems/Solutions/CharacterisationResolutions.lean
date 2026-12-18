/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.ContractibleOrder
public import TopologyByExample.Theorems.CoreCompactNormal
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.ExistingCharacterisations
public import TopologyByExample.Theorems.LocallyConnectedOrder
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SmallPropertySets
public import TopologyByExample.Theorems.StronglyConnectedCovering

/-!
# Open-problem resolutions from characterisations and small property-set closures

Resolves two frontier open problems in ZFC:

* `TBE-OP-9521` (`Curated100Frontier9521`): every contractible linearly orderable space is a
  CW-complex, because it is connected, locally compact, and metrizable, hence Lindelöf and
  separable, hence homeomorphic to `∅`, `Unit`, `[0, 1]`, `[0, 1)`, or `ℝ`.
* `TBE-OP-11101` (`Curated100Frontier11101`): no Corson compact space of cardinality `< 𝔠` can
  fail to be scattered, completing the earlier CH half-award in full ZFC.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CharacterisationResolutions

open TopologicalSpace TopologyByExample.OpenProblems.FrontierMined

/-- **Refutation of `TBE-OP-9521`:** every contractible linearly orderable space is a CW-complex. -/
theorem not_curated100Frontier9521 : ¬ Curated100Frontier9521 := by
  rintro ⟨X, tX, hcontr, hlo, hnotcw⟩
  have _ : AcyclicSpace X := CWComplexes.contractible_acyclic
  have _ : PreconnectedSpace X := CWComplexes.acyclic_connected
  have _ : IsCompletelyMetrizableSpace X := by
    obtain ⟨o, h⟩ := hlo
    have _ : OrderTopology X := h
    exact isCompletelyMetrizableSpace_of_contractibleSpace_orderTopology
  have _ : MetrizableSpace X := metrizableSpace_of_isCompletelyMetrizableSpace
  have _ : LocallyCompactSpace X := by
    obtain ⟨o, h⟩ := hlo
    have _ : OrderTopology X := h
    exact locallyCompactSpace_of_preconnectedSpace_orderTopology
  have _ : CompletelyNormalSpace X := by
    obtain ⟨o, h⟩ := hlo
    have _ : OrderTopology X := h
    exact OrderTopology.completelyNormalSpace
  have _ : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
  have _ : WeaklyLocallyCompactSpace X := SatQ.weaklyLocallyCompact_of_completelyNormal
  have _ : HereditarilyParacompactSpace X := CompactHausdorff.metrizable_hereditarilyParacompact
  have _ : ParacompactSpace X := CompactHausdorff.hereditarilyParacompact_paracompact
  have _ : StronglyParacompactSpace X := strong_of_paracompact
  have _ : LindelofSpace X := SatM.lindelofSpace_of_preconnected_stronglyParacompact
  have _ : TopologicalSpace.SeparableSpace X := inferInstance
  rcases Characterisations.connected_separable_lots hlo with h | h | h | h | h
  · exact hnotcw ((Homeomorph.cwComplexSpace_iff h.some).2 empty_cwComplexSpace)
  · exact hnotcw ((Homeomorph.cwComplexSpace_iff h.some).2 CWManifolds.unit_cwComplexSpace)
  · exact hnotcw ((Homeomorph.cwComplexSpace_iff h.some).2 CWManifolds.unitInterval_cwComplexSpace)
  · exact hnotcw ((Homeomorph.cwComplexSpace_iff h.some).2
      CWManifolds.halfOpenInterval_cwComplexSpace)
  · exact hnotcw ((Homeomorph.cwComplexSpace_iff h.some).2 CWManifolds.realLine_cwComplexSpace)

/-- **ZFC refutation of `TBE-OP-11101`:** every Corson compact space of cardinality `< 𝔠` is
scattered. -/
theorem not_curated100Frontier11101 : ¬ Curated100Frontier11101 := by
  rintro ⟨X, tX, hcard, hcor, hnotsc⟩
  have _ : CompactSpace X := CompactHausdorff.corsonCompact_compact
  have _ : T2Space X := CompactHausdorff.corsonCompact_t2
  exact SmallPropertySets.not_card_lt_continuum_of_compact_t2_not_scattered hnotsc hcard

end TopologyByExample.OpenProblems.Solutions.CharacterisationResolutions
