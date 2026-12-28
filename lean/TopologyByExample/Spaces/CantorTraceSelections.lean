/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CantorTraceRefinement
public import TopologyByExample.Theorems.Pracompactness
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.DiscreteCovers
import all TopologyByExample.Spaces.CantorTraceRefinement

/-!
# Countable pracompactness of the Cantor trace refinement

The coarser compact topology still detects cluster points of sequences
on the countable trace. The complement is closed and discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CantorTraceRefinement

open Space

/-- A sequence from the countable dense set keeps each of its ordinary cluster points. -/
theorem countablyPracompact : CountablyPracompactSpace Space := by
  refine ⟨val ⁻¹' D, fun x ↦
    mem_closure_of_trace isOpen_univ (preimage_mono inter_subset_right) (mem_univ x.val), ?_⟩
  intro u hu
  obtain ⟨x, hx⟩ := exists_clusterPt_of_compactSpace (map (val ∘ u) atTop)
  refine ⟨mk x, mapClusterPt_iff_frequently.mpr fun W hw ↦ ?_⟩
  obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp hw
  obtain ⟨U, hU, hxU, hs⟩ := ho _ hm
  have hc : MapClusterPt x atTop (val ∘ u) := hx
  exact (mapClusterPt_iff_frequently.mp hc _ (hU.mem_nhds hxU)).mono fun n hn ↦
    hv (hs ⟨hn, hu n⟩)

/-- Adjoining any one point to the countable trace gives an open set. -/
theorem locallyCountable : LocallyCountableSpace Space := by
  have hc : (val ⁻¹' D).Countable := (countable_range _).preimage val_injective
  exact ⟨fun x ↦ ⟨_, (isOpen_of_contains_D (subset_insert x _)).mem_nhds
    (mem_insert _ _), hc.insert x⟩⟩

/-- The trace complement and countably many singletons cover the space. -/
theorem sigmaClosedDiscrete : SigmaClosedDiscreteSpace Space := by
  let E := val ⁻¹' D
  let A : ℕ → Set Space
    | 0 => Eᶜ
    | n + 1 => {mk (denseSeq C n)}
  refine ⟨A, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_, ?_⟩
  · by_cases h : x ∈ E
    · obtain ⟨n, hn⟩ := h
      exact ⟨n + 1, val_injective hn.symm⟩
    exact ⟨0, h⟩
  rintro (_ | n)
  · refine ⟨(isOpen_of_contains_D Subset.rfl).isClosed_compl,
      isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
        ⟨insert x E, isOpen_of_contains_D (subset_insert _ _), ?_⟩⟩
    ext y
    exact ⟨fun h ↦ h.1.resolve_right h.2, by rintro rfl; exact ⟨mem_insert _ _, hx⟩⟩
  exact ⟨isClosed_singleton, subsingleton_singleton.isDiscrete⟩

end TopologyByExample.CantorTraceRefinement
