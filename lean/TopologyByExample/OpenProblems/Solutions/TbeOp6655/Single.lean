/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.FiniteSupportFilters
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.AnticompactCoherent
import TopologyByExample.Theorems.ChartCardinality
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.DomainTheoryLandmarks

/-!
# Further properties of the finite support extension of the single ultrafilter space

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single

open FrontierMined FiniteSupportExtension

private theorem has_ultraconnected : UltraconnectedSpace SingleFilter := inferInstance

private theorem no_locallyPathConnected : ¬(LocallyPathConnectedSpace SingleFilter) := by
  intro h
  apply SingleFilter.not_locallyConnectedSpace
  exact inferInstance

private theorem no_locallyCompact : ¬(LocallyCompactSpace SingleFilter) := by
  intro h
  apply SingleFilter.not_weaklyLocallyCompactSpace
  exact weaklyLocallyCompactSpace_of_locallyCompactSpace

private theorem has_wellFiltered : WellFilteredSpace SingleFilter := by
  have := SingleFilter.anticompactSpace
  exact anticompact_wellFilteredSpace

private theorem no_coreCompact : ¬(CoreCompactSpace SingleFilter) := by
  intro h
  have := has_wellFiltered
  apply no_locallyCompact
  exact locallyCompactSpace_of_wellFiltered_of_coreCompact

private theorem has_coherent : CoherentSpace SingleFilter := by
  have := SingleFilter.anticompactSpace
  exact coherentSpace_of_anticompactSpace

private theorem has_pathConnected : PathPreconnectedSpace SingleFilter :=
  inferInstance

private theorem has_countable : Countable SingleFilter := inferInstance

private theorem has_hasCountableDispersionSet : HasCountableDispersionSet SingleFilter :=
  inferInstance

private theorem no_sigmaLocallyCompact : ¬(SigmaCompactSpace SingleFilter ∧
    WeaklyLocallyCompactSpace SingleFilter) := by
  intro h
  apply SingleFilter.not_weaklyLocallyCompactSpace
  exact weaklyLocallyCompactSpace_of_sigmaLocallyCompact h

private theorem has_sigmaCompact : SigmaCompactSpace SingleFilter :=
  sigmaCompactSpace_of_countable

private theorem has_cardinalityLessThanC : Cardinal.mk SingleFilter < Cardinal.continuum :=
  countable_cardinalityLessThanContinuum

/-- TBE-OP-6846 follows from the finite support extension of the single ultrafilter space. -/
theorem op6846 : Curated100Frontier6846 :=
  ⟨SingleFilter, inferInstance, SingleFilter.anticompactSpace, has_ultraconnected,
    SingleFilter.not_weaklyLocallyCompactSpace⟩

/-- TBE-OP-7519 follows from the finite support extension of the single ultrafilter space. -/
theorem op7519 : Curated100Frontier7519 :=
  ⟨SingleFilter, inferInstance, has_ultraconnected, SingleFilter.not_firstCountableTopology,
    SingleFilter.not_hasNontrivialConvergentSequence⟩

/-- TBE-OP-7533 follows from the finite support extension of the single ultrafilter space. -/
theorem op7533 : Curated100Frontier7533 :=
  ⟨SingleFilter, inferInstance, SingleFilter.anticompactSpace, has_ultraconnected,
    no_locallyPathConnected⟩

/-- TBE-OP-7663 follows from the finite support extension of the single ultrafilter space. -/
theorem op7663 : Curated100Frontier7663 :=
  ⟨SingleFilter, inferInstance, SingleFilter.anticompactSpace, has_ultraconnected,
    SingleFilter.not_locallyConnectedSpace⟩

/-- TBE-OP-8025 follows from the finite support extension of the single ultrafilter space. -/
theorem op8025 : Curated100Frontier8025 :=
  ⟨SingleFilter, inferInstance, has_ultraconnected,
    SingleFilter.not_hasNontrivialConvergentSequence, no_locallyCompact⟩

/-- TBE-OP-8046 follows from the finite support extension of the single ultrafilter space. -/
theorem op8046 : Curated100Frontier8046 :=
  ⟨SingleFilter, inferInstance, has_ultraconnected, no_coreCompact,
    SingleFilter.not_hasNontrivialConvergentSequence⟩

/-- TBE-OP-8048 follows from the finite support extension of the single ultrafilter space. -/
theorem op8048 : Curated100Frontier8048 :=
  ⟨SingleFilter, inferInstance, has_ultraconnected,
    SingleFilter.not_hasNontrivialConvergentSequence,
    SingleFilter.not_weaklyLocallyCompactSpace⟩

/-- TBE-OP-8226 follows from the finite support extension of the single ultrafilter space. -/
theorem op8226 : Curated100Frontier8226 :=
  ⟨SingleFilter, inferInstance, has_coherent, has_ultraconnected,
    SingleFilter.not_weaklyLocallyCompactSpace⟩

/-- TBE-OP-8496 follows from the finite support extension of the single ultrafilter space. -/
theorem op8496 : Curated100Frontier8496 :=
  ⟨SingleFilter, inferInstance, SingleFilter.anticompactSpace, has_ultraconnected,
    SingleFilter.not_pSpace⟩

/-- TBE-OP-8497 follows from the finite support extension of the single ultrafilter space. -/
theorem op8497 : Curated100Frontier8497 :=
  ⟨SingleFilter, inferInstance, SingleFilter.anticompactSpace, has_ultraconnected,
    SingleFilter.not_radialSpace⟩

/-- TBE-OP-8665 follows from the finite support extension of the single ultrafilter space. -/
theorem op8665 : Curated100Frontier8665 :=
  ⟨SingleFilter, inferInstance, SingleFilter.anticompactSpace, has_pathConnected,
    no_locallyPathConnected⟩

/-- TBE-OP-8671 follows from the finite support extension of the single ultrafilter space. -/
theorem op8671 : Curated100Frontier8671 :=
  ⟨SingleFilter, inferInstance, has_countable, has_ultraconnected,
    SingleFilter.not_weaklyLocallyCompactSpace⟩

/-- TBE-OP-8991 follows from the finite support extension of the single ultrafilter space. -/
theorem op8991 : Curated100Frontier8991 :=
  ⟨SingleFilter, inferInstance, has_pathConnected,
    SingleFilter.not_hasNontrivialConvergentSequence, no_locallyPathConnected⟩

/-- TBE-OP-9091 follows from the finite support extension of the single ultrafilter space. -/
theorem op9091 : Curated100Frontier9091 :=
  ⟨SingleFilter, inferInstance, has_ultraconnected,
    SingleFilter.not_hasNontrivialConvergentSequence, SingleFilter.not_locallyConnectedSpace⟩

/-- TBE-OP-9137 follows from the finite support extension of the single ultrafilter space. -/
theorem op9137 : Curated100Frontier9137 :=
  ⟨SingleFilter, inferInstance, has_ultraconnected,
    SingleFilter.not_hasNontrivialConvergentSequence, no_locallyPathConnected⟩

/-- TBE-OP-9182 follows from the finite support extension of the single ultrafilter space. -/
theorem op9182 : Curated100Frontier9182 :=
  ⟨SingleFilter, inferInstance, SingleFilter.anticompactSpace, has_pathConnected,
    SingleFilter.not_locallyConnectedSpace⟩

/-- TBE-OP-9356 follows from the finite support extension of the single ultrafilter space. -/
theorem op9356 : Curated100Frontier9356 :=
  ⟨SingleFilter, inferInstance, has_ultraconnected,
    SingleFilter.not_hasNontrivialConvergentSequence, SingleFilter.not_pSpace⟩

/-- TBE-OP-9357 follows from the finite support extension of the single ultrafilter space. -/
theorem op9357 : Curated100Frontier9357 :=
  ⟨SingleFilter, inferInstance, has_ultraconnected,
    SingleFilter.not_hasNontrivialConvergentSequence, SingleFilter.not_radialSpace⟩

/-- TBE-OP-9405 follows from the finite support extension of the single ultrafilter space. -/
theorem op9405 : Curated100Frontier9405 :=
  ⟨SingleFilter, inferInstance, has_hasCountableDispersionSet, has_ultraconnected,
    no_sigmaLocallyCompact⟩

/-- TBE-OP-9477 follows from the finite support extension of the single ultrafilter space. -/
theorem op9477 : Curated100Frontier9477 :=
  ⟨SingleFilter, inferInstance, has_sigmaCompact, has_ultraconnected,
    SingleFilter.not_weaklyLocallyCompactSpace⟩

/-- TBE-OP-9591 follows from the finite support extension of the single ultrafilter space. -/
theorem op9591 : Curated100Frontier9591 :=
  ⟨SingleFilter, inferInstance, has_pathConnected,
    SingleFilter.not_hasNontrivialConvergentSequence, SingleFilter.not_locallyConnectedSpace⟩

/-- TBE-OP-9930 follows from the finite support extension of the single ultrafilter space. -/
theorem op9930 : Curated100Frontier9930 :=
  ⟨SingleFilter, inferInstance, has_cardinalityLessThanC, has_ultraconnected,
    no_sigmaLocallyCompact⟩

/-- TBE-OP-9945 follows from the finite support extension of the single ultrafilter space. -/
theorem op9945 : Curated100Frontier9945 :=
  ⟨SingleFilter, inferInstance, has_cardinalityLessThanC, has_ultraconnected,
    SingleFilter.not_weaklyLocallyCompactSpace⟩

/-- TBE-OP-9951 follows from the finite support extension of the single ultrafilter space. -/
theorem op9951 : Curated100Frontier9951 :=
  ⟨SingleFilter, inferInstance, has_hasCountableDispersionSet, has_ultraconnected,
    SingleFilter.not_weaklyLocallyCompactSpace⟩

/-- TBE-OP-11081 follows from the finite support extension of the single ultrafilter space. -/
theorem op11081 : Curated100Frontier11081 :=
  ⟨SingleFilter, inferInstance, SingleFilter.scatteredSpace, has_ultraconnected,
    SingleFilter.not_weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single
