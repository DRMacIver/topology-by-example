/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LiftHull.Cardinality
public import TopologyByExample.Spaces.LiftHull.Coherent
public import TopologyByExample.Spaces.LiftHull.Core
public import TopologyByExample.Spaces.LiftHull.Games
public import TopologyByExample.Spaces.LiftHull.Local
public import TopologyByExample.Operators.CofinitePointCompactTests
public import TopologyByExample.Operators.CofinitePointSize

/-!
# Coherent core-compact T₁ spaces without local compactness

Fix a maximal admissible family. Compact subsets are countable and
hereditarily compact, whereas every neighbourhood is uncountable.
The hereditary property makes it possible to compactify the example
by adding a point with cofinite neighbourhoods while retaining coherence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.LiftHull

/-- A fixed choice for the example. Local choices of the family take precedence. -/
instance (priority := low) maximalFamily : Family := exists_maximal.choose

/-- The chosen family is maximal among admissible families. -/
theorem maximal : Maximal Admissible maximalFamily.member := exists_maximal.choose_spec

/-- Compact intersections are compact in the chosen topology. -/
theorem coherent : CoherentSpace Point := coherentSpace maximal

/-- Adjoining a cofinite point preserves coherence for this example. -/
theorem compact_coherent : CoherentSpace (CofinitePoint Point) :=
  CofinitePoint.coherent_of_compact_subsets fun _ hk _ hs ↦ compact_of_subset maximal hk hs

/-- No point has a compact neighbourhood. -/
theorem no_compact_neighbourhood (x : Point) {K : Set Point} (h : K ∈ 𝓝 x) :
    ¬ IsCompact K :=
  fun hk ↦ not_countable_of_mem_nhds h (compact_countable hk)

/-- The space is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace Point :=
  not_weaklyLocallyCompactSpace_of_countable fun _ hk ↦ compact_countable hk

/-- The space is not locally compact. -/
theorem not_locallyCompactSpace : ¬ LocallyCompactSpace Point :=
  fun _ ↦ not_weaklyLocallyCompactSpace inferInstance

/-- Even the entire space fails compactness. -/
theorem not_compactSpace : ¬ CompactSpace Point :=
  fun _ ↦ not_weaklyLocallyCompactSpace inferInstance

/-- The whole space is uncountable. -/
theorem not_countable : ¬ Countable Point :=
  fun _ ↦ not_countable_of_mem_nhds (x := Classical.arbitrary Point)
    Filter.univ_mem countable_univ

instance : Nontrivial Point := by
  have : Uncountable Point := not_countable_iff.mp not_countable
  infer_instance

/-- First countability fails. -/
theorem not_firstCountable : ¬ FirstCountableTopology Point := not_firstCountableTopology

/-- A core-compact well-filtered space would be locally compact. -/
theorem not_wellFilteredSpace : ¬ WellFilteredSpace Point :=
  fun _ ↦ not_locallyCompactSpace locallyCompactSpace_of_wellFiltered_of_coreCompact

/-- The Scott topology of the equality order would be discrete. -/
theorem not_scottTopologySpace : ¬ ScottTopologySpace Point := by
  intro h
  have : TDSpace Point := tdSpace_of_t1Space
  have : AlexandrovDiscrete Point := alexandrovDiscrete_of_tdSpace_of_scott
  exact not_locallyCompactSpace inferInstance

end TopologyByExample.LiftHull
