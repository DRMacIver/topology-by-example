/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompactNetworkType
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.CompactTestSpecialisations
public import TopologyByExample.Theorems.SequentialNetwork
import all TopologyByExample.Theorems.SequentialNetwork
import TopologyByExample.Theorems.HemicompactNetwork
import TopologyByExample.Theorems.LocalToGlobal
import TopologyByExample.Theorems.GDeltaDiagonalCompact

/-!
# Local countable networks on the compact tests

A countable network on a neighbourhood of each point yields countable
networks on all compact sets. This gives local second countability,
coherence, well-filteredness or sequentiality under appropriate compact
test assumptions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.AlphaNetwork

variable {X : Type*} [TopologicalSpace X]

/-- The closure of a countable dense subset of a neighbourhood is a closed compact
neighbourhood in an ω-bounded space. -/
theorem relative_of_omega [h : LocallySeparableSpace X]
    (hb : ∀ S : Set X, S.Countable → IsCompact (closure S)) :
    LocallyRelativelyCompactSpace X := by
  refine locallyRelativelyCompactSpace_iff_closed.mpr fun x ↦ ?_
  obtain ⟨S, hs, _⟩ := h.out x
  obtain ⟨D, hd, -, hds⟩ := exists_countable_dense_subset S
  exact ⟨closure D, mem_of_superset hs hds, isClosed_closure, hb _ hd⟩

variable [LocallyCountableNetwork X]

/-- Restrict local countable networks to a compact set and use Lindelöfness. -/
theorem network (K : Set X) (hk : IsCompact K) : CountableNetwork K := by
  have := isCompact_iff_compactSpace.mp hk
  have : LocallyCountableNetwork K := LocallyCountableNetwork.of_embedding IsEmbedding.subtypeVal
  exact LocallyCountableNetwork.countableNetwork

private theorem second {K : Set X} (hk : IsCompact K) [R1Space K] : SecondCountableTopology K := by
  have := isCompact_iff_compactSpace.mp hk
  have := network K hk
  exact secondCountable_of_weaklyLocallyCompact_r1_network

/-- A compact neighbourhood in an R₁ space has a countable base. -/
theorem second_r1 [WeaklyLocallyCompactSpace X] [R1Space X] :
    LocallySecondCountableSpace X := by
  constructor
  intro x
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  exact ⟨K, hx, second hk⟩

/-- Smaller compact neighbourhoods inside Hausdorff charts work as well. -/
theorem second_chart [LocallyCompactSpace X] [h : LocallyHausdorffSpace X] :
    LocallySecondCountableSpace X := by
  constructor
  intro x
  obtain ⟨U, hu, _⟩ := h.out x
  obtain ⟨K, hx, hk, hs⟩ := LocallyCompactSpace.local_compact_nhds x U hu
  have : T2Space K := (IsEmbedding.inclusion hk).t2Space
  exact ⟨K, hx, second hs⟩

/-- Unique sequential limits make the intersection of compact sets sequentially
compact, hence compact by hereditary Lindelöfness inside the first set. -/
theorem coherent [UniqueSequentialLimitsSpace X] : CoherentSpace X := by
  constructor
  intro A B ha _ hb _
  have hh := CompactSequenceTests.inter (SequentialNetwork.compactSeq network ha)
    (SequentialNetwork.compactSeq network hb)
  exact (local_hl A ha _ inter_subset_left).isCompact hh.isCountablyCompact

/-- Apply the compact network test for well-filteredness. -/
theorem filtered [UniqueSequentialLimitsSpace X] : WellFilteredSpace X :=
  SequentialNetwork.filtered network

open CompactRadialLayers

private theorem stable {A : Set X} (ha : IsSeqClosed A) : StableOnCompact A :=
  stable_of_compact (fun K hk ↦ OnePointTests.hl_of_network (.inl inferInstance) K hk) ha

variable [CompactlyGeneratedSpace X]

/-- Compact Hausdorff tests in a well-filtered R₀ space. -/
theorem sequential_r0 [WellFilteredSpace X] [R0Space X] : SequentialSpace X :=
  ⟨fun _ ha ↦ closed_of_wellFiltered_r0 ha (stable ha).compact⟩

/-- Compact Hausdorff tests in a well-filtered space with locally closed singletons. -/
theorem sequential_td [WellFilteredSpace X] [TDSpace X] : SequentialSpace X :=
  ⟨fun _ ha ↦ StableOnCompact.closed_of_wellFiltered_td (stable ha)⟩

/-- Compact Hausdorff tests with a countable cover by zero-dimensional subspaces. -/
theorem sequential_dimension [CountableDimensionalSpace X] : SequentialSpace X :=
  ⟨fun _ ha ↦ StableOnCompact.closed_of_countableDimensional (stable ha)⟩

/-- Compact Hausdorff tests with a countable dispersion set. -/
theorem sequential_dispersion [HasCountableDispersionSet X] : SequentialSpace X :=
  ⟨fun _ ha ↦ StableOnCompact.closed_of_dispersion (stable ha)⟩

end TopologyByExample.AlphaNetwork
