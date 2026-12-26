/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.AlephOneSequences
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.SmallCountablyCompactSets
import TopologyByExample.Theorems.StronglyKCSequential

/-!
# Sequentiality of compactly coherent strongly KC spaces under CH

The range of a sequence lies in a countably compact set of size at most
the continuum. In a compact strongly KC space this set is itself compact,
so under CH sequential compactness at cardinality ℵ₁ applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.StronglyKCSpace

universe u

variable {X : Type u} [TopologicalSpace X] [StronglyKCSpace X]

/-- Under CH every compact strongly KC space is sequentially compact. -/
theorem seqCompact_of_ch [CompactSpace X] (hCH : continuum.{0} = aleph 1) :
    SeqCompactSpace X := by
  have he : continuum.{u} = aleph 1 := by
    simpa only [lift_continuum, lift_aleph, Ordinal.lift_one] using congrArg lift.{u, 0} hCH
  refine ⟨fun {u} _ ↦ ?_⟩
  obtain ⟨B, hsub, -, hc, hsize⟩ := exists_isCountablyCompact_mk_le
    isCompact_univ.isCountablyCompact (countable_range u) (subset_univ _)
  have : CompactSpace B := isCompact_iff_compactSpace.mp (StronglyKCSpace.out _ hc).isCompact
  have hB : SeqCompactSpace B := by
    rcases (hsize.trans_eq he).eq_or_lt with h | h
    · exact SequenceLimits.seqCompact_of_alephOne h
    have : Countable B := mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp h)
    exact seqCompactSpace_of_compactSpace_of_countable
  obtain ⟨x, -, h⟩ := (isSeqCompact_iff_seqCompactSpace.mpr hB)
    (x := u) fun n ↦ hsub (mem_range_self n)
  exact ⟨x, mem_univ _, h⟩

/-- Under CH every compactly coherent strongly KC space is sequential. -/
theorem sequential_of_ch [CompactlyCoherentSpace X] (hCH : continuum.{0} = aleph 1) :
    SequentialSpace X := by
  refine ⟨fun A ha ↦ (CompactlyCoherentSpace.isClosed_iff A).mpr fun K hk ↦ ?_⟩
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : StronglyKCSpace K := stronglyKC_of_embedding Topology.IsEmbedding.subtypeVal
  have : SeqCompactSpace K := seqCompact_of_ch hCH
  have : SequentialSpace K := sequentialSpace_of_seqCompactSpace_stronglyKC
  exact (ha.preimage continuous_subtypeVal.seqContinuous).isClosed

end TopologyByExample.StronglyKCSpace
