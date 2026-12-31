/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneExactCompactSequences
public import TopologyByExample.Theorems.LocalCountabilityMaps
public import TopologyByExample.Theorems.CompactTestDispersion
import all TopologyByExample.Theorems.CompactTestDispersion
import TopologyByExample.Theorems.LocalToGlobal
import TopologyByExample.Theorems.PerfectDiagonal

/-!
# Compact tests for spaces with countable networks on compact sets

A locally countable network or a Gδ diagonal suffices. Compact subspaces
are hereditarily Lindelöf, which gives sequential compactness for the
one-point compactification and sequentiality of compactly coherent KC spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OnePointTests

variable {X : Type*} [TopologicalSpace X]

/-- Two sources of countable networks on compact subspaces. -/
theorem hl_of_network (h : LocallyCountableNetwork X ∨ IsGδ (diagonal X))
    (K : Set X) (hk : IsCompact K) : HereditarilyLindelofSpace K := by
  have : CountableNetwork K := by
    rcases h with hl | hd
    · have : LocallyCountableNetwork K := LocallyCountableNetwork.of_embedding
        IsEmbedding.subtypeVal
      have := isCompact_iff_compactSpace.mp hk
      exact LocallyCountableNetwork.countableNetwork
    exact GDeltaSpace.network_of_compact_diagonal hd hk
  exact CountableNetwork.hereditarilyLindelof

/-- One-point compactifications are sequentially compact under either hypothesis. -/
theorem seqCompact_network (h : LocallyCountableNetwork X ∨ IsGδ (diagonal X)) :
    SeqCompactSpace (OnePoint X) :=
  seqCompact_of_compactHL (hl_of_network h)

open CompactRadialLayers

/-- Compactly coherent KC spaces are sequential under either hypothesis. -/
theorem sequential_network [KCSpace X] [CompactlyCoherentSpace X]
    (h : LocallyCountableNetwork X ∨ IsGδ (diagonal X)) : SequentialSpace X :=
  ⟨fun _ ha ↦ closed_of_kc (stable_of_compact (hl_of_network h) ha)⟩

end TopologyByExample.OnePointTests
