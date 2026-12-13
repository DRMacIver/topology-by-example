/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.OpenProblems.Solutions.WeakDimension.Finite

/-!
# Weak infinite-dimensionality of compact light restrictions

A closed subspace of the domain of a continuous map between compact metrizable spaces maps onto
a closed subspace of the codomain. If its intersections with the fibers are totally disconnected,
the restricted fibers are zero-dimensional. Thus a positive answer to the zero-dimensional-fiber
question gives weak infinite-dimensionality of the closed subspace when the target has that
property.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

/-- Weak infinite-dimensionality is inherited by closed subspaces. -/
theorem weak_of_isClosed {X : Type*} [TopologicalSpace X] (hw : IsWeaklyInfiniteDimensional X)
    {S : Set X} (hs : IsClosed S) : IsWeaklyInfiniteDimensional S := by
  have := weak_iff_weaklyInfiniteDimensionalSpace.mp hw
  exact weak_iff_weaklyInfiniteDimensionalSpace.mpr
    (PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
      hs.isClosedEmbedding_subtypeVal)

/-- Assume TBE-OP-0699 and let the codomain be weakly infinite-dimensional. A closed
subspace meeting each fiber in a totally disconnected set is weakly infinite-dimensional. -/
theorem weak_of_light_restriction (h : ContinuaAndDimension.ZeroDimFiberMapOntoWeaklyInfiniteDim)
    {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [MetrizableSpace X] [MetrizableSpace Y]
    {f : X → Y} (hf : Continuous f) (hy : IsWeaklyInfiniteDimensional Y)
    {S : Set X} (hs : IsClosed S) (ht : ∀ y, IsTotallyDisconnected (S ∩ f ⁻¹' {y})) :
    IsWeaklyInfiniteDimensional S := by
  have : CompactSpace S := isCompact_iff_compactSpace.mp hs.isCompact
  have himage := hs.isCompact.image hf
  have : CompactSpace ↥(f '' S) := isCompact_iff_compactSpace.mp himage
  let g := imageFactorization f S
  have hg : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  have hw := weak_iff_partitions.mp (weak_of_isClosed hy himage.isClosed)
  refine weak_iff_partitions.mpr
    (h S (f '' S) inferInstance inferInstance inferInstance inferInstance g hg
      imageFactorization_surjective ?_ hw)
  intro y
  let T : Set S := g ⁻¹' {y}
  have : CompactSpace T :=
    isCompact_iff_compactSpace.mp ((isClosed_singleton.preimage hg).isCompact)
  have hsub : Subtype.val '' T ⊆ S ∩ f ⁻¹' {y.val} := by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨x.property, congrArg Subtype.val (mem_singleton_iff.mp hx)⟩
  have htd : IsTotallyDisconnected (Subtype.val '' T) :=
    fun C hC ↦ ht y.val C (hC.trans hsub)
  have : TotallyDisconnectedSpace T :=
    totallyDisconnectedSpace_subtype_iff.mpr (IsEmbedding.subtypeVal.isTotallyDisconnected htd)
  exact Solutions.TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
    (PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := T))

end TopologyByExample.OpenProblems.CoverTests
