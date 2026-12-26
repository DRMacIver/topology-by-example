/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.CompactClosedTree
import TopologyByExample.Theorems.GDeltaDiagonalCompact
import TopologyByExample.Theorems.CompactNoSequences

/-!
# Anticompactness in the absence of injective convergent sequences

Compact subsets must be finite under either of two hypotheses. A Gδ diagonal
makes them sequentially compact. At cardinality ℵ₁, an infinite compact subset
would contradict the lower bound from the binary tree of closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A space of size ℵ₁ with no injective convergent sequence is anticompact. -/
public theorem anticompact_of_aleph_one_of_no_sequence (hc : Cardinal.mk X = Cardinal.aleph 1)
    (hn : ¬ HasNontrivialConvergentSequence X) : AnticompactSpace X :=
  ⟨fun _ ↦ ClosedTree.finite_of_isCompact (hc.trans_lt (Cardinal.cantor _)) hn⟩

/-- A space with a Gδ diagonal and no injective convergent sequence is anticompact. -/
public theorem anticompact_of_diagonal_of_no_sequence (hd : IsGδ (diagonal X))
    (hn : ¬ HasNontrivialConvergentSequence X) : AnticompactSpace X :=
  anticompact_of_compact_seqCompact_of_no_sequence (fun K hk ↦
    isSeqCompact_iff_seqCompactSpace.mp (CompactSequenceTests.seqCompact_of_diagonal hd K hk)) hn

end TopologyByExample
