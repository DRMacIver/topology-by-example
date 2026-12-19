/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Networks
import Mathlib.Topology.Metrizable.Urysohn
import TopologyByExample.Cardinals.StandardQualitative

/-!
# Compact Hausdorff tests with a σ-locally finite network

The network restricts to a countable network on every compact subspace. In the Hausdorff
case this gives a metric, so compact Hausdorff tests can be performed using sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NetworkCompactTests

variable {X : Type*} [TopologicalSpace X] [SigmaLocallyFiniteNetwork X]

/-- Every compact Hausdorff subspace is metrizable. -/
theorem metrizable {K : Set X} (hk : IsCompact K) [T2Space K] : MetrizableSpace K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : SigmaLocallyFiniteNetwork K :=
    SigmaLocallyFiniteNetwork.of_isInducing (IsInducing.subtypeVal (t := K))
  have : CountableNetwork K := SigmaLocallyFiniteNetwork.countable_of_lindelof
  have : SecondCountableTopology K := Cardinals.Standard.secondCountable_of_compact
  exact metrizableSpace_of_t3_secondCountable K

/-- The compact Hausdorff subspaces detect closedness using sequences. -/
theorem sequential [CompactTests.KThree X] : SequentialSpace X := by
  constructor
  intro A ha
  apply CompactTests.KThree.out
  intro K hk ht
  have : MetrizableSpace K := metrizable hk
  exact (ha.preimage continuous_subtypeVal.seqContinuous).isClosed

/-- Within a Hausdorff neighbourhood we can take a compact metrizable neighbourhood. -/
theorem locallyMetrizable [LocallyCompactSpace X] [LocallyHausdorffSpace X] :
    LocallyMetrizableSpace X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, hu, ht⟩ := LocallyHausdorffSpace.out x
  obtain ⟨K, hx, hs, hk⟩ := LocallyCompactSpace.local_compact_nhds x U hu
  have : T2Space K := (IsEmbedding.inclusion hs).t2Space
  exact ⟨K, hx, metrizable hk⟩

/-- If all compact subspaces are Hausdorff, one compact neighbourhood at each point suffices. -/
theorem locallyMetrizable_of_weaklyLocallyCompact [WeaklyLocallyCompactSpace X]
    [CompactTests.KOneHausdorff X] : LocallyMetrizableSpace X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  have : T2Space K := CompactTests.KOneHausdorff.out K hk
  exact ⟨K, hx, metrizable hk⟩

end TopologyByExample.NetworkCompactTests
