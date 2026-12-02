/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteUniversality
public import TopologyByExample.Spaces.UniversalDendriteInfiniteBranches

/-!
# Universality of the scheduled dendrite

The actual retained ports supply the hypotheses of the branching-target embedding theorem.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.UniversalDendriteConstruction

open DendriteTheory

/-- The actual constructed dendrite contains an embedded copy of every dendrite. -/
theorem universal {X : Type*} [TopologicalSpace X] (hX : DendriteSpace X) :
    ∃ e : C(X, Space), IsClosedEmbedding e := by
  let : CompactSpace X := hX.1
  let : MetrizableSpace X := hX.2.1
  let : ConnectedSpace X := hX.2.2.1
  let : LocallyConnectedSpace X := hX.2.2.2.1
  let := metrizableSpaceMetric X
  let := metrizableSpaceMetric Space
  let : LocallyPathConnectedSpace X := LocallyConnectedPaths.locallyPathConnectedSpace
  let : ArcConnectedSpace X := Peano.arcConnectedSpace
  let : LocallyPathConnectedSpace Space := LocallyConnectedPaths.locallyPathConnectedSpace
  let : ArcConnectedSpace Space := Peano.arcConnectedSpace
  let a : X := Classical.choice inferInstance
  have hP : MeetsSubcontinua retainedPorts := by
    intro C hCc hC hCn
    obtain ⟨c, hc, hp⟩ := retainedPorts_meets_subcontinuum hCc hC hCn
    exact ⟨c, hc, hp⟩
  have hbranch (c : Space) (hc : c ∈ retainedPorts) :
      Infinite (ConnectedComponents ({c}ᶜ : Set Space)) := by
    obtain ⟨k, i, rfl⟩ := mem_iUnion.mp hc
    exact infinite_components_at_port k i
  exact exists_embedding_into_branching_target hX.2.2.2.2 a (denseSeq X) retainedPorts
    dendriteSpace.2.2.2.2 hP countable_retainedPorts hbranch (denseRange_denseSeq X)
      ⟨retained 0 ((stage 0).port 0), mem_iUnion.mpr ⟨0, mem_range_self 0⟩⟩

end TopologyByExample.UniversalDendriteConstruction
