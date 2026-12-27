/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.GroupCompletion
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Topology.MetricSpace.Completion
import TopologyByExample.Theorems.SparseTwin053

/-!
# Completeness of the group uniformity

A completely metrizable abelian group is complete for its group uniformity.
Inside the completion, the original group is a dense Gδ subgroup. Every
translate must meet it by the Baire category theorem.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace UniformSpace Filter

namespace TopologyByExample.Banach

/-- A dense Gδ additive subgroup of a Baire group is the entire group. -/
theorem surjective_of_denseRange_isGδ {X Y : Type*} [AddGroup X] [AddGroup Y]
    [TopologicalSpace Y] [IsTopologicalAddGroup Y] [BaireSpace Y]
    (f : X →+ Y) (hd : DenseRange f) (hg : IsGδ (range f)) : Function.Surjective f := by
  intro y
  let e := Homeomorph.addLeft y
  have hi := Dense.inter_of_Gδ hg (hg.preimage e.continuous) hd (hd.preimage e.isOpenMap)
  obtain ⟨z, ⟨x, hx⟩, w, hw⟩ := hi.nonempty
  refine ⟨w - x, ?_⟩
  change f w = y + z at hw
  rw [map_sub, hw, hx, add_sub_cancel_right]

/-- Topological complete metrizability suffices for completeness of the
translation-invariant uniformity on an abelian group. -/
theorem completeSpace_of_completelyMetrizable (X : Type*) [AddCommGroup X] [UniformSpace X]
    [IsUniformAddGroup X] [IsCompletelyMetrizableSpace X] : CompleteSpace X := by
  have : (uniformity X).IsCountablyGenerated := by
    rw [uniformity_eq_comap_nhds_zero X]
    infer_instance
  let := UniformSpace.metricSpace X
  let f : X →+ Completion X :=
    { toFun := (↑)
      map_zero' := Completion.coe_zero
      map_add' := Completion.coe_add }
  have he : IsEmbedding f := Completion.isDenseEmbedding_coe.isEmbedding
  have hd : DenseRange f := Completion.denseRange_coe
  have h := surjective_of_denseRange_isGδ f hd (isGδ_range_of_isEmbedding he)
  rw [completeSpace_iff_isComplete_range (Completion.isUniformInducing_coe X)]
  change IsComplete (range f)
  rw [h.range_eq]
  exact isComplete_univ

end TopologyByExample.Banach
