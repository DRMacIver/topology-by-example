/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.CompactParacompactTransfers
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.Product

/-!
# A scattered space with open homeomorphism orbits is discrete

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5591

/-- A scattered space with open homeomorphism orbits is discrete. -/
theorem discrete_of_scattered_open_orbits {X : Type*} [TopologicalSpace X] [ScatteredSpace X]
    [OpenOrbitsSpace X] : DiscreteTopology X := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  let s := {y : X | ∃ h : X ≃ₜ X, h x = y}
  have hs : IsOpen s := OpenOrbitsSpace.out x
  obtain ⟨y, ⟨h, hh⟩, U, hU, hUs⟩ := ScatteredSpace.exists_isolated (s := s)
    ⟨x, Homeomorph.refl X, rfl⟩
  have hy : y ∈ s := ⟨h, hh⟩
  have iso : IsOpen ({y} : Set X) := by
    apply isOpen_iff_mem_nhds.mpr
    rintro z rfl
    exact mem_of_superset (inter_mem hU (hs.mem_nhds hy)) hUs
  have he : h ⁻¹' ({y} : Set X) = {x} := by
    ext z
    simp [← hh]
  rw [← he]
  exact iso.preimage h.continuous

end TopologyByExample.OpenProblems.Solutions.TbeOp5591
