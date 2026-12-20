/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Questions
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.EmbeddedArcs
import TopologyByExample.Theorems.LeafBundle024
import TopologyByExample.Theorems.OrderableGroupParacompact
import TopologyByExample.Theorems.ParacompactRealcompactness
import TopologyByExample.Theorems.PathsWithoutSequences
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SparseTwin059
import TopologyByExample.Theorems.TriageBatch2Theorems

/-!
# Seven existence problems equivalent to the failure of TBE-OP-4886

A non-realcompact discrete space witnesses all seven assertions. Conversely, if all
discrete spaces are realcompact, every underlying set lies below every measurable
cardinal. Each pair of conditions then suffices for realcompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.RealcompactProfileEquivalences

open FrontierMined

private theorem below (h : DiscreteSpacesRealcompact) (X : Type) : BelowMeasurable X := by
  let : TopologicalSpace X := ⊥
  have : DiscreteTopology X := ⟨rfl⟩
  exact realcompactSpace_iff_belowMeasurable_of_discrete.mp (h X inferInstance)

private theorem counterexample (h : ¬DiscreteSpacesRealcompact) :
    ∃ (X : Type) (_ : TopologicalSpace X), DiscreteTopology X ∧ Nonempty X ∧
      ¬RealcompactSpace X := by
  by_contra hn
  apply h
  intro X t hd
  by_cases hx : Nonempty X
  · by_contra hr
    exact hn ⟨X, t, hd, hx, hr⟩
  · have : IsEmpty X := not_nonempty_iff.mp hx
    exact realcompactSpace_iff_belowMeasurable_of_discrete.mpr BelowMeasurable.of_countable

private theorem fullyReal {X : Type} [TopologicalSpace X] [FullyT4Space X] [T1Space X]
    (h : DiscreteSpacesRealcompact) : RealcompactSpace X := by
  have : ParacompactSpace X := FullyT4Space.paracompactSpace
  exact realcompactSpace_of_paracompact_of_belowMeasurable (below h X)

/-- TBE-OP-7167. Total path disconnectedness supplies the T₁ condition. -/
theorem fullyPath_iff : Curated100Frontier7167 ↔ ¬DiscreteSpacesRealcompact := by
  constructor
  · rintro ⟨X, t, hf, hp, hn⟩ h
    exact hn (fullyReal h)
  · intro h
    obtain ⟨X, t, hd, -, hn⟩ := counterexample h
    exact ⟨X, t, inferInstance, inferInstance, hn⟩

/-- TBE-OP-7173. Total disconnectedness also gives T₁. -/
theorem fullyDisconnected_iff : Curated100Frontier7173 ↔ ¬DiscreteSpacesRealcompact := by
  constructor
  · rintro ⟨X, t, hf, hp, hn⟩ h
    exact hn (fullyReal h)
  · intro h
    obtain ⟨X, t, hd, -, hn⟩ := counterexample h
    exact ⟨X, t, inferInstance, inferInstance, hn⟩

/-- TBE-OP-7284. Sequentially discrete spaces are totally path disconnected. -/
theorem fullySequential_iff : Curated100Frontier7284 ↔ ¬DiscreteSpacesRealcompact := by
  constructor
  · rintro ⟨X, t, hf, hp, hn⟩ h
    exact hn (fullyReal h)
  · intro h
    obtain ⟨X, t, hd, -, hn⟩ := counterexample h
    exact ⟨X, t, inferInstance, SequentiallyDiscreteSpace.of_extremallyDisconnected, hn⟩

/-- TBE-OP-7281. Perfect normality gives paracompactness in a linearly ordered space. -/
theorem perfectOrder_iff : Curated100Frontier7281 ↔ ¬DiscreteSpacesRealcompact := by
  constructor
  · rintro ⟨X, t, ⟨o, ho⟩, hp, hn⟩ h
    have : ParacompactSpace X := paracompactSpace_of_orderTopology_of_perfectlyNormalSpace
    exact hn (realcompactSpace_of_paracompact_of_belowMeasurable (below h X))
  · intro h
    obtain ⟨X, t, hd, -, hn⟩ := counterexample h
    exact ⟨X, t, discrete_linearlyOrderable, inferInstance, hn⟩

/-- TBE-OP-7316. Local arc connectedness forces discreteness in the absence of
injective convergent sequences. -/
theorem localArc_iff : Curated100Frontier7316 ↔ ¬DiscreteSpacesRealcompact := by
  constructor
  · rintro ⟨X, t, ha, hs, hn⟩ h
    exact hn (h X (discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hs))
  · intro h
    obtain ⟨X, t, hd, -, hn⟩ := counterexample h
    have : SequentiallyDiscreteSpace X := SequentiallyDiscreteSpace.of_extremallyDisconnected
    exact ⟨X, t, EmbeddedArcs.of_local_arc,
      CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence, hn⟩

/-- TBE-OP-7918. Submetacompactness and normality suffice below every measurable cardinal. -/
theorem metacompactOrder_iff : Curated100Frontier7918 ↔ ¬DiscreteSpacesRealcompact := by
  constructor
  · rintro ⟨X, t, ⟨o, ho⟩, hm, hn⟩ h
    have : SubmetacompactSpace X := submeta_of_metacompact
    have := below h X
    exact hn (PiReal4.real_of_submeta ⟨inferInstance, inferInstance⟩)
  · intro h
    obtain ⟨X, t, hd, -, hn⟩ := counterexample h
    have : ParacompactSpace X := FullyT4Space.paracompactSpace
    exact ⟨X, t, discrete_linearlyOrderable, inferInstance, hn⟩

/-- TBE-OP-8083. An orderable topological group is hereditarily paracompact. -/
theorem orderableGroup_iff : Curated100Frontier8083 ↔ ¬DiscreteSpacesRealcompact := by
  constructor
  · rintro ⟨X, t, hg, ⟨o, ho⟩, hn⟩ h
    obtain ⟨g, htop⟩ := hg.out
    have : HereditarilyParacompactSpace X := OrderableGroup.hereditarilyParacompactSpace
    have : ParacompactSpace X := CompactHausdorff.hereditarilyParacompact_paracompact
    exact hn (realcompactSpace_of_paracompact_of_belowMeasurable (below h X))
  · intro h
    obtain ⟨X, t, hd, hx, hn⟩ := counterexample h
    exact ⟨X, t, discrete_nonempty_admitsTopologicalGroupStructure, discrete_linearlyOrderable, hn⟩

end TopologyByExample.OpenProblems.Resolved.RealcompactProfileEquivalences
