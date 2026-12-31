/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StronglyKCSequential
public import TopologyByExample.Theorems.DowkerTransfers
import TopologyByExample.Theorems.PseudoRelative
import TopologyByExample.Theorems.AlephOneSequences
import TopologyByExample.Theorems.CompactSplitting
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.OpenProblemTheorems

/-!
# Sequential compactness tests for strongly KC spaces

Sequential compactness on every compact subspace suffices for
sequentiality in a compactly coherent strongly KC space. It holds
for scattered or pseudoradial spaces under these hypotheses, and for
two elementary cardinal bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.StronglyKCSpace

variable {X : Type*} [TopologicalSpace X] [CompactlyCoherentSpace X] [StronglyKCSpace X]


/-- Testing on compact subspaces. -/
theorem sequential_of_compact_tests (h : ∀ C : Set X, IsCompact C → SeqCompactSpace C) :
    SequentialSpace X := by
  refine ⟨fun A ha ↦ (CompactlyCoherentSpace.isClosed_iff A).mpr fun C hc ↦ ?_⟩
  have : StronglyKCSpace C := stronglyKC_of_embedding IsEmbedding.subtypeVal
  have := h C hc
  have : SequentialSpace C := sequentialSpace_of_seqCompactSpace_stronglyKC
  exact (ha.preimage continuous_subtypeVal.seqContinuous).isClosed

/-- Compact subspaces are closed and therefore pseudoradial. -/
theorem sequential_of_pseudoradial [RadialMore.Pseudo X] : SequentialSpace X := by
  refine sequential_of_compact_tests fun C hc ↦ ?_
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc
  have : RadialMore.Pseudo C :=
    RadialMore.Pseudo.of_closedEmbedding (out _ hc.isCountablyCompact).isClosedEmbedding_subtypeVal
  exact RadialMore.Pseudo.seqCompactSpace

/-- A compact scattered space is sequentially compact. -/
theorem sequential_of_scattered [ScatteredSpace X] : SequentialSpace X := by
  refine sequential_of_compact_tests fun C hc ↦ ?_
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc
  have : ScatteredSpace C := ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
  exact OpenProblemTheorems.seqCompactSpace_of_compact_scattered

/-- A space smaller than the continuum has only sequentially compact compact subspaces. -/
theorem sequential_of_lt_continuum (h : #X < 𝔠) : SequentialSpace X := by
  refine sequential_of_compact_tests fun C hc ↦ ?_
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc
  exact CompactSplitting.sequential ((mk_le_of_injective Subtype.val_injective).trans_lt h)

/-- No additional set-theoretic hypothesis is needed at the first uncountable cardinal. -/
theorem sequential_of_alephOne (h : #X = aleph 1) : SequentialSpace X := by
  refine sequential_of_compact_tests fun C hc ↦ ?_
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc
  have hle : #C ≤ aleph 1 := (mk_le_of_injective Subtype.val_injective).trans_eq h
  rcases hle.eq_or_lt with he | hl
  · exact SequenceLimits.seqCompact_of_alephOne he
  have : Countable C := mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp hl)
  exact seqCompactSpace_of_compactSpace_of_countable

end TopologyByExample.StronglyKCSpace
