/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTestDispersion
public import TopologyByExample.Theorems.HereditaryCompactTests
public import TopologyByExample.Theorems.CompactSequenceTests
public import TopologyByExample.Theorems.CompactTestSpecialisations
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.SeparableHereditarilyParacompact
import all TopologyByExample.Theorems.CompactSequenceTests
import all TopologyByExample.Theorems.CompactTestDispersion

/-!
# Compact generation and hereditary paracompactness

Under hereditary paracompactness, sequentially closed sets satisfy the
compact and cluster tests. This lets us use the minimal closed set tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CompactRadialLayers

open CompactSequenceTests

variable {X : Type*} [TopologicalSpace X] [HereditarilyParacompactSpace X]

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
