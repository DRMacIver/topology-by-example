/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.Product

/-!
# Open orbits in scattered spaces

Every open orbit in a scattered space contains a point isolated in that orbit. Openness
makes it isolated in the ambient space, and transitivity carries isolation to every point
of the orbit. The product of the discrete naturals with their one-point compactification
is scattered and contains a nondiscrete copy of the second factor.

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

/-- The product of the discrete naturals and their one-point compactification has an orbit
which is not open. -/
theorem disproved :
    ¬ FrontierMined.PartialMatchDiscreteNaturalsTimesOpcDiscreteNaturalsHasOpenOrbits := by
  intro h
  let _ : OpenOrbitsSpace (ℕ × OnePoint ℕ) := h
  let _ : ScatteredSpace (OnePoint ℕ) := scatteredSpace_onePoint_iff.2 inferInstance
  let _ : ScatteredSpace (ℕ × OnePoint ℕ) :=
    scatteredSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩
  have hd := discrete_of_scattered_open_orbits (X := ℕ × OnePoint ℕ)
  apply not_discreteTopology_onePoint_of_not_compactSpace (X := ℕ) _
    (discreteTopology_prod_iff.mp hd).2
  intro hc
  exact Set.infinite_univ (isCompact_univ.finite_of_discrete (X := ℕ))

end TopologyByExample.OpenProblems.Solutions.TbeOp5591
