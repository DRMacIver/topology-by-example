/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Resolved.KatetovSquareAndQSets
import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants
import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
import TopologyByExample.Theorems.StronglyConnectedCovering
import TopologyByExample.Theorems.HereditarySeparability
import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.CountableChainCondition

/-!
# Compacta with hereditarily collectionwise normal squares under MA(ℵ₁)

Katětov's obstruction gives first countability and MA(ℵ₁) gives separability.
Consequently the square has countable spread. Each closed subspace of the square
is now a first-countable ccc compactum, so another application of MA(ℵ₁) gives
hereditary separability of the square. Its diagonal is therefore Gδ under MA(ℵ₁).

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.CollectionwiseSquareMA

open Set Cardinal TopologicalSpace CompactHausdorff

private theorem perfect {Y : Type} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    [FirstCountableTopology Y] [CountableSpread Y] (h : SetTheory.MartinsAxiomKappa ℵ₁) :
    PerfectlyNormalSpace Y := by
  have : CountablyTightSpace Y := sequential_countablyTight
  have : HereditarilySeparableSpace Y := by
    apply hereditarilySeparableSpace_of_separableSpace_closure
    intro A
    have : CountableSpread (closure A) := countableSpread_of_embedding
      Topology.IsEmbedding.subtypeVal
    have : CompactSpace (closure A) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
    have : CountablyTightSpace (closure A) := sequential_countablyTight
    exact maAlephOne_compact_t2_ccc_countablyTight_separable ccc_of_countableSpread h
  exact maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal h

/-- The positive consistency direction of TBE-OP-0213. -/
public theorem op0213 (h : SetTheory.MartinsAxiomKappa ℵ₁) :
    PearlTopologyProceedings1.PearlC19CompactHereditarilyCwnSquareMetrizable := by
  intro X t hc ht hs
  have : HereditarilyCollectionwiseNormalSpace (X × X) := by
    refine ⟨fun D ↦ ⟨fun F hF hd ↦ ?_⟩⟩
    obtain ⟨U, hu, hp⟩ := hs D F Subtype.val (fun i ↦ hF _ i.property) hd
    exact ⟨U, fun i ↦ (hu i).1, fun i ↦ (hu i).2, hp⟩
  have hn : CompletelyNormalSpace (X × X) := completelyNormal_of_hereditaryCollectionwise
  have : PerfectlyNormalSpace X := KatetovSquareAndQSets.perfect_of_square
  have : FirstCountableTopology X :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  have : SeparableSpace X := KatetovSquareAndQSets.op0578 h X hc ht hn
  have : CountableSpread (X × X) :=
    SatM.countableSpread_of_ccc_hereditarilyCollectionwiseNormal
      countableChainCondition_of_separableSpace
  have : PerfectlyNormalSpace (X × X) := perfect h
  exact compact_t2_gDelta_diagonal_metrizable (PerfectlyNormalSpace.closed_gdelta isClosed_diagonal)

end TopologyByExample.OpenProblems.Resolved.CollectionwiseSquareMA
