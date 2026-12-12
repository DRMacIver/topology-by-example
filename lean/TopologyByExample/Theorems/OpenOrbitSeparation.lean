/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.CompactMinimalTrace

/-!
# Isolated and closed points in open orbits

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [OpenOrbitsSpace X]

/-- If the orbits are open, scattering forces discreteness. -/
theorem discreteTopology_of_scattered_openOrbits [ScatteredSpace X] : DiscreteTopology X := by
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  let O : Set X := {y | ∃ h : X ≃ₜ X, h x = y}
  have ho : IsOpen O := OpenOrbitsSpace.out x
  obtain ⟨y, hy, U, hu, hsub⟩ := ScatteredSpace.exists_isolated
    (s := O) ⟨x, Homeomorph.refl X, rfl⟩
  have hmem := Filter.mem_of_superset (Filter.inter_mem hu (ho.mem_nhds hy)) hsub
  obtain ⟨e, rfl⟩ := hy
  have hopen : IsOpen ({e x} : Set X) := isOpen_iff_mem_nhds.mpr (by simpa using hmem)
  have he : e ⁻¹' {e x} = {x} := by ext; simp
  rw [← he]
  exact hopen.preimage e.continuous

/-- On a compact T₀ space with open orbits all points are closed. -/
theorem t1Space_of_compact_t0_openOrbits [CompactSpace X] [T0Space X] : T1Space X where
  t1 x := by
    obtain ⟨y, -, hy, hmin⟩ := SecondScott.exists_minimal_below isCompact_univ (mem_univ x)
    obtain ⟨e, he⟩ := specLE_iff_forall_isOpen.mp hy _ (OpenOrbitsSpace.out y)
      ⟨Homeomorph.refl X, rfl⟩
    have hclosed : IsClosed ({y} : Set X) := closure_subset_iff_isClosed.mp
      fun z hz ↦ hmin z (mem_univ _) hz
    simpa [he] using e.isClosedMap _ hclosed

end TopologyByExample
