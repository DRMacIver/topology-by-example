/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeGroups.FreeTychParatop
public import TopologyByExample.OpenProblems.Solutions.FreeGroups.FreeParatopCompact

/-!
# Existence of free Tychonoff paratopological groups over zero-dimensional spaces

For a zero-dimensional `T₀` space `X`, the group `FreeTychParatop X` satisfies the universal
property `IsFreeTychParatopGroup` of the free Tychonoff paratopological group: it is a Tychonoff
paratopological group, the generator map is an embedding, and every continuous map from `X` to a
Tychonoff paratopological group extends uniquely to a continuous homomorphism
(`FreeTychParatop.isFreeTychParatopGroup`). In particular such a group exists over the one-point
compactification of every discrete space (`FreeTychParatop.isFreeTychParatopGroup_onePoint`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.FreeTychParatop

/-- Over a zero-dimensional `T₀` space, `FreeTychParatop X` is a free Tychonoff paratopological
group. -/
theorem isFreeTychParatopGroup (X : Type) [TopologicalSpace X] [ZeroDimensionalSpace X]
    [T0Space X] : IsFreeTychParatopGroup X (FreeTychParatop X) ι := by
  refine ⟨continuous_mul, inferInstance, isEmbedding_ι, fun H _ _ hH _ f hf => ?_⟩
  have : ContinuousMul H := ⟨hH⟩
  refine ⟨lift f, ⟨continuous_lift hf, lift_ι f⟩, fun φ hφ => hom_ext fun x => ?_⟩
  rw [hφ.2 x, lift_ι]

/-- A free Tychonoff paratopological group exists over the one-point compactification of a
discrete space. -/
theorem isFreeTychParatopGroup_onePoint (D : Type) [TopologicalSpace D] [DiscreteTopology D] :
    IsFreeTychParatopGroup (OnePoint D) (FreeTychParatop (OnePoint D)) ι :=
  have := FreeParatopCompact.zeroDimensionalSpace_onePoint (D := D)
  isFreeTychParatopGroup (OnePoint D)

end TopologyByExample.FreeTychParatop
