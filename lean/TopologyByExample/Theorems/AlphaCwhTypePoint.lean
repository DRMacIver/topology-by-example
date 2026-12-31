/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCwhTypeCovers
public import TopologyByExample.Theorems.UltraconnectedDispersion
public import TopologyByExample.Theorems.MengerClosed

/-!
# Closed specialisations in T₀ spaces with a dispersion point

Away from the dispersion point a singleton has at most two points
in its closure. Thus each point has a specialisation with compact
closure and hence a closed specialisation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T0Space X] [HasDispersionPoint X]

/-- Every singleton closure meets the subspace of closed points. -/
theorem closed_specialisation_dispersion_point (x : X) :
    ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X) := by
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  by_cases h : closure ({x} : Set X) ⊆ {p}
  · exact closedPoint_of_compact_closure_singleton x ((finite_singleton _).subset h).isCompact
  obtain ⟨y, hy, hne⟩ := not_subset.mp h
  have hf := (finite_singleton y).insert p
  obtain ⟨z, hz, hc⟩ := closedPoint_of_compact_closure_singleton y
    (hf.subset (closure_singleton_subset_pair_of_dispersion hp hne)).isCompact
  exact ⟨z, closure_minimal (singleton_subset_iff.mpr hy) isClosed_closure hz, hc⟩

/-- Use the D-space theorem for the closed points. -/
theorem vanDouwen_menger_dispersion_point (h : CoverGames.Wins .point .fin .sequence X) :
    VanDouwenDSpace X := by
  apply VanDouwenDSpace.of_menger_closedPoints _ h
  intro x
  obtain ⟨y, hy, hc⟩ := closed_specialisation_dispersion_point x
  exact ⟨y, hc, specializes_iff_mem_closure.mpr hy⟩

/-- Apply the network theorem on the subspace of closed points. -/
theorem vanDouwen_network_dispersion_point [SigmaLocallyFiniteNetwork X] : VanDouwenDSpace X := by
  apply VanDouwenDSpace.of_network_closedPoints
  intro x
  obtain ⟨y, hy, hc⟩ := closed_specialisation_dispersion_point x
  exact ⟨y, hc, specializes_iff_mem_closure.mpr hy⟩

/-- The closed points form a discrete subspace. -/
theorem vanDouwen_cSpace_dispersion_point [CSpace X] : VanDouwenDSpace X := by
  apply VanDouwenDSpace.of_cSpace_closedPoints
  intro x
  obtain ⟨y, hy, hc⟩ := closed_specialisation_dispersion_point x
  exact ⟨y, hc, specializes_iff_mem_closure.mpr hy⟩

/-- Use finite local covers at the closed specialisations. -/
theorem paracompact_dispersion_point [CollectionwiseHausdorffSpace X] [LindelofSpace X]
    (hp : PointwiseCountableType X) : ParacompactSpace X :=
  CollectionwiseHausdorffSpace.paracompact_of_type hp closed_specialisation_dispersion_point

end TopologyByExample
