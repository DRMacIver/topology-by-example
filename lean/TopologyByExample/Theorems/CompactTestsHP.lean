/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTestDispersion
public import TopologyByExample.Theorems.CompactSequenceTests
public import TopologyByExample.Theorems.CompactTestSpecialisations
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.SeparableHereditarilyParacompact
import all TopologyByExample.Theorems.CompactSequenceTests
import all TopologyByExample.Theorems.CompactTestDispersion

/-!
# Compact generation and hereditary paracompactness

A closed separable subspace is hereditarily Lindelöf. Thus a sequence
has a subsequence converging to every one of its cluster points. In
addition, sequential compactness agrees with compactness for all subsets.
Together the two conditions let us use the minimal closed set tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CompactRadialLayers

open CompactSequenceTests

variable {X : Type*} [TopologicalSpace X] {A : Set X}
  [HereditarilyParacompactSpace X]

/-- A sequentially closed set satisfies the compact and cluster tests
in every hereditarily paracompact space. -/
theorem stable_hp (ha : IsSeqClosed A) : Stable A := by
  refine ⟨ha, ?_, fun u hu ↦ ?_⟩
  · intro C hc
    rw [seq_iff_hp] at hc ⊢
    intro u hu
    obtain ⟨x, hx, φ, hφ, ht⟩ := hc (x := u) fun n ↦ (hu n).2
    exact ⟨x, ⟨ha (fun n ↦ (hu (φ n)).1) ht, hx⟩, φ, hφ, ht⟩
  let K := closure (range u)
  have hk : IsClosed K := isClosed_closure
  have : Countable (range u) := countable_coe_iff.mpr (countable_range u)
  have : SeparableSpace K :=
    SeparableSpace.of_denseRange (inclusion (subset_closure : range u ⊆ K))
      ((denseRange_inclusion_iff _).mpr Subset.rfl)
  have := hp_subtype K
  have := hereditarilyLindelofSpace_of_separable_of_hereditarilyParacompact (X := K)
  let v : ℕ → K := fun n ↦ ⟨u n, subset_closure (mem_range_self n)⟩
  obtain ⟨φ, hφ, hlim⟩ := SequenceLimits.converges_at_clusters v
  refine ⟨φ, hφ, fun x hx ↦ ?_⟩
  have hxk := hk.mem_of_mapClusterPt hx (Eventually.of_forall fun n ↦ (v (φ n)).property)
  have hz : MapClusterPt (⟨x, hxk⟩ : K) atTop (v ∘ φ) := by
    refine IsInducing.subtypeVal.mapClusterPt_iff.mp ?_
    rw [MapClusterPt, map_map]
    exact hx
  exact ha (fun i ↦ hu (φ i)) (continuous_subtypeVal.continuousAt.tendsto.comp (hlim _ hz))

/-- Countably compact subspaces are compact here. -/
theorem stronglyKC_hp [KCSpace X] : StronglyKCSpace X := by
  refine ⟨fun C hc ↦ KCSpace.isClosed_of_isCompact C ?_⟩
  have := HereditarilyParacompactSpace.out C
  have := isCountablyCompact_iff_countablyCompactSpace.mp hc
  exact isCompact_iff_compactSpace.mpr compactSpace_of_paracompactSpace_of_countablyCompactSpace

/-- KC suffices for the compact subspace test. -/
theorem sequential_hp_kc [CompactlyCoherentSpace X] [KCSpace X] : SequentialSpace X :=
  ⟨fun _ ha ↦ closed_of_kc (stable_hp ha).onCompact⟩

variable [CompactlyGeneratedSpace X]

/-- On a compactly generated space countably many zero-dimensional layers suffice. -/
theorem sequential_hp_of_countableDimensional [CountableDimensionalSpace X] :
    SequentialSpace X :=
  ⟨fun _ ha ↦ closed_of_countableDimensional (stable_hp ha)⟩

/-- A countable dispersion set suffices in the compactly generated case. -/
theorem sequential_hp_of_dispersion [HasCountableDispersionSet X] : SequentialSpace X :=
  ⟨fun _ ha ↦ closed_of_dispersion (stable_hp ha)⟩

/-- Well-filteredness and locally closed points also suffice. -/
theorem sequential_hp_of_wellFiltered_td [WellFilteredSpace X] [TDSpace X] :
    SequentialSpace X :=
  ⟨fun _ ha ↦ closed_of_wellFiltered_td (stable_hp ha)⟩

/-- In the R₀ case the compact part of the test suffices. -/
theorem sequential_hp_of_wellFiltered_r0 [WellFilteredSpace X] [R0Space X] :
    SequentialSpace X :=
  ⟨fun _ ha ↦ closed_of_wellFiltered_r0 ha (stable_hp ha).compact⟩

end TopologyByExample.CompactRadialLayers
