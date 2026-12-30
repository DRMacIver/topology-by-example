/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.Space
public import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.Separation

/-!
# A countable union of compact arcs

The countable arm cover witnesses σ-compactness. It also
provides countably many network sets by taking images of
countable bases. The hedgehog is therefore cosmic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

theorem cover : ⋃ w, range (arm w) = univ := by
  refine eq_univ_iff_forall.mpr fun x ↦ ?_
  obtain ⟨w, t, rfl⟩ := exists_arm x
  exact mem_iUnion.mpr ⟨w, mem_range_self t⟩

theorem sigma_compact : SigmaCompactSpace Space := by
  constructor
  rw [← cover]
  exact isSigmaCompact_iUnion_of_isCompact (fun w ↦ range (arm w))
    (fun w ↦ isCompact_range (continuous_arm w))

theorem network : CountableNetwork Space := by
  obtain ⟨B, hb, -, ht⟩ := exists_countable_basis I
  constructor
  refine ⟨⋃ w, Set.image (arm w) '' B, countable_iUnion fun w ↦ hb.image _, ?_⟩
  intro x U hu hx
  obtain ⟨w, t, rfl⟩ := exists_arm x
  obtain ⟨V, hv, hm, hs⟩ :=
    ht.mem_nhds_iff.mp ((hu.preimage (continuous_arm w)).mem_nhds hx)
  exact ⟨arm w '' V, mem_iUnion.mpr ⟨w, mem_image_of_mem _ hv⟩,
    mem_image_of_mem _ hm, image_subset_iff.mpr hs⟩

theorem cosmic : (RegularSpace Space ∧ T2Space Space) ∧ CountableNetwork Space :=
  ⟨⟨inferInstance, inferInstance⟩, network⟩

theorem completely_normal : CompletelyNormalSpace Space ∧ T2Space Space := by
  have : CountableNetwork Space := network
  have := CountableNetwork.hereditarilyLindelof (X := Space)
  have : PerfectlyNormalSpace Space :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  exact ⟨inferInstance, inferInstance⟩

end TopologyByExample.BranchHedgehog
