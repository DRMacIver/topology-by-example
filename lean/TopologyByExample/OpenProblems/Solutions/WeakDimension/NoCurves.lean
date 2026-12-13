/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WeakDimension.Countable
public import TopologyByExample.OpenProblems.Solutions.WeakDimension.Residual

/-!
# Compacta without one-dimensional subcompacta

A closed subspace of a weakly infinite-dimensional compactum gives a witness for
TBE-OP-0490 if it fails property C and each of its compact C-subspaces is totally
disconnected. Finite-dimensional compacta have property C, and totally
disconnected metrizable compacta have covering dimension zero.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

/-- A closed non-C subspace of a weakly infinite-dimensional compact metrizable space
witnesses TBE-OP-0490 if each of its compact C-subspaces is totally disconnected. -/
theorem tbe_op_0490_of_no_C_pieces {X : Type} [TopologicalSpace X]
    [CompactSpace X] [MetrizableSpace X] (hw : IsWeaklyInfiniteDimensional X)
    {S : Set X} (hs : IsClosed S) (hn : ¬ RecentProgress3Part1.IsCSpace S)
    (ht : ∀ K : Set X, K ⊆ S → IsCompact K →
      RecentProgress3Part1.IsCSpace K → IsTotallyDisconnected K) :
    ContinuaAndDimension.WeaklyInfiniteDimCompactumNoOneDimSubcompactum := by
  have : CompactSpace ↥S := isCompact_iff_compactSpace.mp hs.isCompact
  refine ⟨↥S, inferInstance, inferInstance, inferInstance,
    fun hdim ↦ hn (propertyC_of_coveringDimLe hdim),
    weak_iff_partitions.mp (weak_of_isClosed hw hs), ?_⟩
  intro K hk hdim
  let M : Set X := Subtype.val '' K
  have hMS : M ⊆ S := by
    rintro _ ⟨x, _, rfl⟩
    exact x.property
  have hMc : IsCompact M := hk.image continuous_subtypeVal
  have : CompactSpace ↥M := isCompact_iff_compactSpace.mp hMc
  have : CompactSpace ↥K := isCompact_iff_compactSpace.mp hk
  let e : ↥K ≃ₜ ↥M := IsEmbedding.subtypeVal.homeomorphImage K
  have hMdim : CoveringDimLe 1 ↥M :=
    Solutions.TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
      (TopologyByExample.Homeomorph.coveringDimLe_of_homeomorph e
        (Solutions.TbeOp1242.coveringDimLe_shrink_of_coveringDimLe hdim.1))
  have htd : IsTotallyDisconnected M := ht M hMS hMc (propertyC_of_coveringDimLe hMdim)
  have : TotallyDisconnectedSpace ↥K :=
    totallyDisconnectedSpace_subtype_iff.mpr (IsEmbedding.subtypeVal.isTotallyDisconnected htd)
  exact hdim.2 (Solutions.TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
    (PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := ↥K)))

end TopologyByExample.OpenProblems.CoverTests
