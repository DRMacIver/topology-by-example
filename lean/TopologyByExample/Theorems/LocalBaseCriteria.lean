/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountabilityImplications
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.PseudoProperties
import Mathlib.Tactic.TypeStar

/-!
# Neighbourhoods with countable bases

Finite neighbourhoods, partition blocks and chart domains give local bases.
A regular countably compact space with Lindelöf neighbourhoods has compact ones.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every finite neighbourhood has a finite base. -/
theorem LocallySecondCountableSpace.of_locallyFinite [h : LocallyFiniteSpace X] :
    LocallySecondCountableSpace X := by
  constructor
  intro x
  obtain ⟨S, hs, hf⟩ := h.out x
  have := hf.to_subtype
  exact ⟨S, hs, inferInstance⟩

/-- The block containing any given point is an open indiscrete neighbourhood. -/
theorem LocallySecondCountableSpace.of_partition [PartitionTopologySpace X] :
    LocallySecondCountableSpace X := by
  have := PartitionTopologySpace.regular (X := X)
  constructor
  intro x
  have ho : IsOpen (closure ({x} : Set X)) :=
    isClosed_compl_iff.mp (PartitionTopologySpace.closed _ isClosed_closure.isOpen_compl)
  have : IndiscreteTopology (closure ({x} : Set X)) := by
    refine IndiscreteTopology.of_forall_inseparable fun y z ↦
      IsInducing.subtypeVal.inseparable_iff.mp ?_
    exact (specializes_iff_inseparable.mp
      (specializes_iff_mem_closure.mpr y.property)).symm.trans
        (specializes_iff_inseparable.mp (specializes_iff_mem_closure.mpr z.property))
  exact ⟨_, ho.mem_nhds (subset_closure (mem_singleton x)), inferInstance⟩

/-- The domain of a chart modelled on a second countable space is second countable. -/
theorem LocalModels.At.secondCountable {M : Type*} [TopologicalSpace M]
    [SecondCountableTopology M] {x : X} (h : LocalModels.At x M) :
    ∃ S ∈ 𝓝 x, SecondCountableTopology S := by
  obtain ⟨e, he⟩ := h
  exact ⟨_, e.open_source.mem_nhds he,
    e.toHomeomorphSourceTarget.isEmbedding.secondCountableTopology⟩

/-- Euclidean charts allow varying dimensions and points on a boundary. -/
theorem LocalModels.Variable.locallySecondCountable {b : Bool} (h : LocalModels.Variable b X) :
    LocallySecondCountableSpace X := by
  constructor
  intro x
  obtain ⟨n, hn⟩ := h.out x
  cases b <;> cases n <;> simp only [LocalModels.ModelAt, Bool.false_eq_true, ↓reduceIte] at hn <;>
    exact LocalModels.At.secondCountable hn

/-- Shrink each Lindelöf neighbourhood to a closed one and use countable compactness. -/
theorem LocallyLindelofSpace.of_countablyCompact [RegularSpace X] [CountablyCompactSpace X]
    [h : LocallyLindelofSpace X] : WeaklyLocallyCompactSpace X := by
  constructor
  intro x
  obtain ⟨S, hs, hl⟩ := h.out x
  obtain ⟨K, hk, hc, hsub⟩ := exists_mem_nhds_isClosed_subset hs
  exact ⟨K, (hl.of_isClosed_subset hc hsub).isCompact hc.isCountablyCompact, hk⟩

end TopologyByExample
