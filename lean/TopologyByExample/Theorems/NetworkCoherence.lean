/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactSequenceTests
public import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.NetworkExtensions
import TopologyByExample.Theorems.LeafBundle027

/-!
# Coherence from locally finite layers and unique sequential limits

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CompactSequenceTests

variable {X : Type*} [TopologicalSpace X] [SigmaLocallyFiniteNetwork X]

private theorem seq_iff_network (K : Set X) : IsCompact K ↔ IsSeqCompact K := by
  have : SigmaLocallyFiniteNetwork K :=
    SigmaLocallyFiniteNetwork.of_isInducing (IsInducing.subtypeVal (t := K))
  have hl [CountablyCompactSpace K] : HereditarilyLindelofSpace K := by
    have : CountableNetwork K := SigmaLocallyFiniteNetwork.countable_of_countablyCompact
    exact CountableNetwork.hereditarilyLindelof
  constructor
  · intro h
    have : CompactSpace K := isCompact_iff_compactSpace.mp h
    have := hl
    exact isSeqCompact_iff_seqCompactSpace.mpr SequenceLimits.compactHL
  · intro h
    have : CountablyCompactSpace K := isCountablyCompact_iff_countablyCompactSpace.mp
      h.isCountablyCompact
    have := hl
    exact isCompact_iff_compactSpace.mpr LindelofSpace.compactSpace

/-- Unique sequential limits give compact intersections in spaces with a σ-locally
finite network. -/
theorem coherent_network [UniqueSequentialLimitsSpace X] : CoherentSpace X :=
  ⟨fun _ _ ha _ hb _ ↦ compact_inter_of_unique seq_iff_network ha hb⟩

end TopologyByExample.CompactSequenceTests
