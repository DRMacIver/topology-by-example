/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.Spaces.FenceFanProperties
import TopologyByExample.Theorems.LocalBaseBounds
import TopologyByExample.Theorems.CountableChainCondition

/-!
# Local bases and three forms of connectedness

Ultraconnectedness turns a σ-locally finite basis into a countable basis.
The fan of fences shows that constancy of continuous real functions does
not suffice. In a locally arc connected zero-dimensional space the components
form a locally finite basis, and every open set is closed.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.LocalBaseProfiles

open FrontierMined Spaces.FenceFan

/-- TBE-OP-7005. The fan is pseudocompact but has uncountably many isolated points. -/
public theorem op7005 : Curated100Frontier7005 :=
  ⟨Space, inferInstance, pseudocompactSpace, sigmaLocallyFiniteBase, not_secondCountableTopology⟩

/-- TBE-OP-7094. Ultraconnectedness forces second countability and hence ccc. -/
public theorem op7094 : ¬ Curated100Frontier7094 := by
  rintro ⟨X, _, _, _, h⟩
  have : SecondCountableTopology X := LocalBaseBounds.secondCountable
  exact h countableChainCondition_of_separableSpace

/-- TBE-OP-7095. Strong connectedness allows a disjoint open family indexed by sets of reals. -/
public theorem op7095 : Curated100Frontier7095 :=
  ⟨Space, inferInstance, sigmaLocallyFiniteBase, stronglyConnectedSpace,
    not_countableChainCondition⟩

/-- TBE-OP-7452. The connected components form a locally finite basis. -/
public theorem op7452 : ¬ Curated100Frontier7452 := by
  rintro ⟨X, _, _, _, h⟩
  exact h LocalBaseBounds.sigmaLocallyFiniteBase

/-- TBE-OP-7453. Every open set is a union of components with open complement. -/
public theorem op7453 : ¬ Curated100Frontier7453 := by
  rintro ⟨X, _, _, _, h⟩
  exact h LocalBaseBounds.extremallyDisconnected

/-- TBE-OP-8516. Second countability bounds the weight. -/
public theorem op8516 : ¬ Curated100Frontier8516 := by
  rintro ⟨X, _, _, _, h⟩
  have : SecondCountableTopology X := LocalBaseBounds.secondCountable
  exact h CompactHausdorff.secondCountable_weightAtMostContinuum

/-- TBE-OP-8749. Each arm contributes a distinct singleton to any basis. -/
public theorem op8749 : Curated100Frontier8749 :=
  ⟨Space, inferInstance, sigmaLocallyFiniteBase, stronglyConnectedSpace, not_weightAtMostContinuum⟩

/-- TBE-OP-9338. Pseudocompactness still permits weight above the continuum. -/
public theorem op9338 : Curated100Frontier9338 :=
  ⟨Space, inferInstance, pseudocompactSpace, sigmaLocallyFiniteBase, not_weightAtMostContinuum⟩

/-- TBE-OP-8807. The height-zero row prevents σ-compactness. -/
public theorem op8807 : Curated100Frontier8807 :=
  ⟨Space, inferInstance, hereditarilyParacompactSpace, stronglyConnectedSpace,
    not_sigmaCompactSpace⟩

/-- TBE-OP-8879. The fan lacks a countable compact cover. -/
public theorem op8879 : Curated100Frontier8879 :=
  ⟨Space, inferInstance, hereditarilyParacompactSpace, stronglyConnectedSpace,
    fun h ↦ not_sigmaCompactSpace h.1⟩

/-- TBE-OP-8919. The apex has no compact neighbourhood. -/
public theorem op8919 : Curated100Frontier8919 :=
  ⟨Space, inferInstance, paracompactSpace, stronglyConnectedSpace,
    fun h ↦ not_weaklyLocallyCompactSpace h.2⟩

/-- TBE-OP-8928. An infinite row has no accumulation point. -/
public theorem op8928 : Curated100Frontier8928 :=
  ⟨Space, inferInstance, hereditarilyParacompactSpace, stronglyConnectedSpace,
    not_compactSpace⟩

/-- TBE-OP-9002. Every tail contains a closed discrete row. -/
public theorem op9002 : Curated100Frontier9002 :=
  ⟨Space, inferInstance, hereditarilyParacompactSpace, stronglyConnectedSpace,
    not_weaklyLocallyCompactSpace⟩

/-- TBE-OP-9003. The height-zero row is uncountable and closed discrete. -/
public theorem op9003 : Curated100Frontier9003 :=
  ⟨Space, inferInstance, hereditarilyParacompactSpace, stronglyConnectedSpace,
    not_lindelofSpace⟩

/-- TBE-OP-9278. Apex neighbourhoods have noncompact closure. -/
public theorem op9278 : Curated100Frontier9278 :=
  ⟨Space, inferInstance, hereditarilyParacompactSpace, stronglyConnectedSpace,
    not_locallyRelativelyCompactSpace⟩

/-- TBE-OP-9279. The fan fails even countable compactness. -/
public theorem op9279 : Curated100Frontier9279 :=
  ⟨Space, inferInstance, hereditarilyParacompactSpace, stronglyConnectedSpace,
    not_seqCompactSpace⟩

/-- TBE-OP-9476. Paracompactness permits an uncountable closed discrete row. -/
public theorem op9476 : Curated100Frontier9476 :=
  ⟨Space, inferInstance, paracompactSpace, stronglyConnectedSpace,
    not_sigmaCompactSpace⟩

/-- TBE-OP-9798. Edge points at height zero have no accumulation point. -/
public theorem op9798 : Curated100Frontier9798 :=
  ⟨Space, inferInstance, hereditarilyParacompactSpace, stronglyConnectedSpace,
    not_limitPointCompact⟩

/-- TBE-OP-9940. No apex neighbourhood has compact closure. -/
public theorem op9940 : Curated100Frontier9940 :=
  ⟨Space, inferInstance, paracompactSpace, stronglyConnectedSpace,
    not_locallyRelativelyCompactSpace⟩

/-- TBE-OP-9955. No compact set contains a tail. -/
public theorem op9955 : Curated100Frontier9955 :=
  ⟨Space, inferInstance, paracompactSpace, stronglyConnectedSpace,
    not_weaklyLocallyCompactSpace⟩

/-- TBE-OP-9961. The fan is paracompact and fails the Lindelöf property. -/
public theorem op9961 : Curated100Frontier9961 :=
  ⟨Space, inferInstance, paracompactSpace, stronglyConnectedSpace,
    not_lindelofSpace⟩

end TopologyByExample.OpenProblems.Solutions.LocalBaseProfiles
