/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMemory.Closure
public import TopologyByExample.Theorems.AlphaWRegularGame
public import TopologyByExample.Theorems.AlphaWCountLocal
public import TopologyByExample.Spaces.LadderSystemCountableCharts

/-!
# Metrizability of the puncture and memory at infinity

Over a first countable locally countable locally compact Hausdorff
space the W-property at infinity detects metrizability. On a subspace
containing infinity it detects metrizability of the closure of the
ordinary points in the puncture.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.WSpace

open LadderSystems

variable {X : Type*} [TopologicalSpace X] [T2Space X] [LocallyCompactSpace X]
    [FirstCountableTopology X]

/-- For locally separable punctures the covering criterion is exact. -/
theorem onePoint_meta_iff [LocallySeparableSpace X] :
    WSpace (OnePoint X) ↔ MetaLindelofSpace X := by
  have : LocallyRelativelyCompactSpace X := locallyRelativelyCompactSpace_iff_closed.mpr fun x ↦ by
    obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds x
    exact ⟨K, hn, hk.isClosed, hk⟩
  have := of_first (X := X)
  refine ⟨fun _ ↦ ?_, fun _ ↦ onePoint_meta⟩
  have := strong_of_local (X := X)
  have := paracompact_of_strong (X := X)
  have := para_of_paracompact (X := X)
  exact meta_of_para

variable [LocallyCountableSpace X]

/-- With countable neighbourhoods the criterion becomes metrizability. -/
theorem onePoint_metric : WSpace (OnePoint X) ↔ MetrizableSpace X := by
  have : LocallySeparableSpace X := by
    constructor
    intro x
    obtain ⟨S, hs, hc⟩ := LocallyCountableSpace.out x
    have := hc.to_subtype
    exact ⟨S, hs, inferInstance⟩
  exact onePoint_meta_iff.trans ⟨fun _ ↦ metrizable_of_countable_charts,
    fun _ ↦ (pointCountable_of_metric (X := X)).metaLindelof⟩

/-- On any subspace containing infinity one must test the closure
of the ordinary part. -/
theorem onePoint_subspace_metric {P : Set (OnePoint X)} (h : ∞ ∈ P) :
    WSpace P ↔ MetrizableSpace (closure (((↑) : X → OnePoint X) ⁻¹' P)) := by
  have : LocallyCountableSpace (closure (((↑) : X → OnePoint X) ⁻¹' P)) := by
    constructor
    intro z
    obtain ⟨U, hu, hc⟩ := LocallyCountableSpace.out z.val
    exact ⟨_, continuous_subtypeVal.continuousAt.preimage_mem_nhds hu,
      hc.preimage Subtype.val_injective⟩
  have := (isClosed_closure (s := ((↑) : X → OnePoint X) ⁻¹' P)).locallyCompactSpace
  exact (onePoint_subspace h).trans onePoint_metric

end TopologyByExample.WSpace
