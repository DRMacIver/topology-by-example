/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoherentGapWedge
public import TopologyByExample.Theorems.GapSeparable
public import TopologyByExample.Theorems.FilterTightness
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Tightness and small subspaces of a coherent gap wedge

The same normal Fréchet–Urysohn space works simultaneously for all filters
refining the sequence tail filter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FrechetGap

/-- Every point except the common tip is isolated. -/
public theorem isolated_iff (x : Space) : IsOpen ({x} : Set Space) ↔ x ≠ Wedge.tip := by
  constructor
  · rintro h rfl
    exact isGap.nonisolated h
  · exact fun h ↦ isolated h.symm

/-- The example has metrizable separable subspaces and uncountably tight square. -/
public theorem profile :
    NormalSpace Space ∧ T1Space Space ∧ T35Space Space ∧ FrechetUrysohnSpace Space ∧
      SequentialSpace Space ∧ CountablyTightSpace Space ∧ ¬ FirstCountableTopology Space ∧
      (∀ S : Set Space, SeparableSpace S → S.Countable ∧ MetrizableSpace S) ∧
      ¬ CountablyTightSpace (Space × Space) := by
  refine ⟨inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    CompactHausdorff.sequential_countablyTight, ?_, ?_, square⟩
  · intro _
    exact square CompactHausdorff.sequential_countablyTight
  · intro S _
    exact ⟨countable_subspace S, isGap.metrizable_subspace S⟩

/-- A single example for all proper filters refining the tail filter, with different
filters allowed on the domain and the group. -/
public theorem filter_obstruction (p : Filter ℕ) (hp : p ≤ atTop) (q : Filter ℕ) [NeBot q] :
    ClosedByFilters {p} Space ∧
      ∀ (G : Type*) [TopologicalSpace G] [Group G] [IsTopologicalGroup G],
        ClosedByFilters {q} G → ∀ e : Space → G, ¬ IsEmbedding e := by
  constructor
  · exact fun S hs ↦ isClosed_of_filter_limits hp S (hs p rfl)
  · intro G _ _ _ h e he
    have : CountablyTightSpace G := h.countablyTight (by rintro r (rfl : r = q); infer_instance)
    exact no_embedding he

end TopologyByExample.FrechetGap
