/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseGraph

/-!
# Hereditarily Lindelöf graphs

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
namespace TopologyByExample.DenseGraph

/-- Every subspace is covered by its trace on the vertices and countably many
traces in open edges, each a Lindelöf space. -/
theorem hereditarilyLindelof {X : Type*} [TopologicalSpace X]
    [HereditarilyLindelofSpace X] {S : Set X} [Countable S] :
    HereditarilyLindelofSpace (DenseGraph S) := by
  apply HereditarilyLindelofSpace.of_forall_isOpen
  intro A _
  have he : A = v '' (v ⁻¹' A) ∪ ⋃ i : DenseGraphEdge S, edge i '' (edge i ⁻¹' A) := by
    refine Subset.antisymm ?_ (union_subset (image_preimage_subset _ _)
      (iUnion_subset fun i ↦ image_preimage_subset _ _))
    intro z hz
    cases z with
    | v x => exact Or.inl (mem_image_of_mem _ hz)
    | edge i t => exact Or.inr (mem_iUnion.mpr ⟨i,mem_image_of_mem _ hz⟩)
  rw [he]
  exact ((HereditarilyLindelofSpace.isLindelof _).image continuous_v).union
    (isLindelof_iUnion fun i ↦
      (HereditarilyLindelofSpace.isLindelof _).image (continuous_edge i))

end TopologyByExample.DenseGraph
