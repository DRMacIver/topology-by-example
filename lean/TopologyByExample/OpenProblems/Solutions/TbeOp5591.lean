/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.ScatteredOpenOrbits
public import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
public import TopologyByExample.Theorems.CompactParacompactTransfers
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
