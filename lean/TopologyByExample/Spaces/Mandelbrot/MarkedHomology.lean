/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.MarkedQuotients
public import TopologyByExample.Theorems.ComponentCardinality
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticFilling
import TopologyByExample.Spaces.Mandelbrot.BoundaryGroups
import TopologyByExample.Spaces.Mandelbrot.Retractions
import TopologyByExample.Spaces.Mandelbrot.MarkedConnectivity

/-!
# Homology of the marked parameter spaces

The degree-zero rank jumps from one to continuum at every nonzero
mark, both for the locus and for the frontier. On the whole locus
this accounts for all homology, since the parameter conditions fill
Jordan curves.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample

variable {z : ℂ}

/-- Nonzero marks give continuum many path components even on the boundary. -/
theorem mk_zerothHomotopy_frontier_markedMandelbrotSet (hz : z ≠ 0) :
    #(ZerothHomotopy (frontier (markedMandelbrotSet z))) = 𝔠 := by
  obtain ⟨_, he⟩ := exists_isOpenEmbedding_connectedComponents_markedMandelbrotSet hz
  let e := (isHomeomorph_connectedComponentsMap_markedMandelbrotSet z).homeomorph
  exact mk_zerothHomotopy_of_cantor_components (e.symm.injective.comp he.injective)

/-- Nonzero marks give continuum many path components in the whole locus. -/
theorem mk_zerothHomotopy_markedMandelbrotSet (hz : z ≠ 0) :
    #(ZerothHomotopy (markedMandelbrotSet z)) = 𝔠 := by
  obtain ⟨_, he⟩ := exists_isOpenEmbedding_connectedComponents_markedMandelbrotSet hz
  exact mk_zerothHomotopy_of_cantor_components he.injective

/-- Degree-zero homology has rank continuum on the frontier for every nonzero mark. -/
theorem rank_H0_frontier_markedMandelbrotSet (hz : z ≠ 0) (R : Type) [CommRing R] [Nontrivial R] :
    Module.rank R (SingularHomology R (frontier (markedMandelbrotSet z)) 0) = 𝔠 :=
  (rank_singularHomology_zero R).trans (mk_zerothHomotopy_frontier_markedMandelbrotSet hz)

/-- For a nonzero mark the only nonvanishing unreduced homology group
of the locus has rank continuum. -/
theorem rank_H0_markedMandelbrotSet (hz : z ≠ 0) (R : Type) [CommRing R] [Nontrivial R] :
    Module.rank R (SingularHomology R (markedMandelbrotSet z) 0) = 𝔠 :=
  (rank_singularHomology_zero R).trans (mk_zerothHomotopy_markedMandelbrotSet hz)

/-- A marked locus is contractible exactly at the critical mark. -/
theorem contractibleSpace_markedMandelbrotSet_iff :
    ContractibleSpace (markedMandelbrotSet z) ↔ z = 0 := by
  refine ⟨fun h ↦ isConnected_markedMandelbrotSet_iff.mp
    (isConnected_iff_connectedSpace.mpr inferInstance), ?_⟩
  rintro rfl
  exact MandelbrotSet.contractibleSpace

/-- Acyclicity is another test for the critical mark. -/
theorem acyclicSpace_markedMandelbrotSet_iff :
    AcyclicSpace (markedMandelbrotSet z) ↔ z = 0 := by
  rw [(fillsJordanCurves_markedMandelbrotSet z).acyclic_iff]
  refine ⟨fun h ↦ isConnected_markedMandelbrotSet_iff.mp
    (isConnected_iff_connectedSpace.mpr inferInstance), ?_⟩
  intro hz
  have := contractibleSpace_markedMandelbrotSet_iff.mpr hz
  infer_instance

/-- Finite generation of homology also singles out zero. -/
theorem fgHomology_markedMandelbrotSet_iff :
    FinitelyGeneratedHomologySpace (markedMandelbrotSet z) ↔ z = 0 := by
  rw [(fillsJordanCurves_markedMandelbrotSet z).fg_iff]
  constructor
  · intro h
    by_contra hn
    exact aleph0_lt_continuum.not_ge
      ((mk_zerothHomotopy_markedMandelbrotSet hn) ▸ (mk_le_aleph0 (α := ZerothHomotopy
        (markedMandelbrotSet z))))
  intro hz
  have := contractibleSpace_markedMandelbrotSet_iff.mpr hz
  infer_instance

/-- The frontier of each noncritical marked locus has infinitely many components. -/
theorem infinite_connectedComponents_frontier_markedMandelbrotSet (hz : z ≠ 0) :
    Infinite (ConnectedComponents (frontier (markedMandelbrotSet z))) := by
  obtain ⟨f, he⟩ := exists_isOpenEmbedding_connectedComponents_markedMandelbrotSet hz
  let e := (isHomeomorph_connectedComponentsMap_markedMandelbrotSet z).homeomorph
  exact Infinite.of_injective (e.symm ∘ f) (e.symm.injective.comp he.injective)

/-- The frontier always has infinitely generated homology. In the critical
case this is already visible in degree one. Otherwise degree zero suffices. -/
theorem not_fgHomology_frontier_markedMandelbrotSet (z : ℂ) :
    ¬FinitelyGeneratedHomologySpace (frontier (markedMandelbrotSet z)) := by
  by_cases hz : z = 0
  · subst z
    exact MandelbrotBoundary.not_finitelyGeneratedHomologySpace
  have := infinite_connectedComponents_frontier_markedMandelbrotSet hz
  exact not_fgHomology_of_infinite_connectedComponents

/-- Rational finiteness already fails on the frontier in every case. -/
theorem not_euler_frontier_markedMandelbrotSet (z : ℂ) :
    ¬EulerCharacteristicZeroSpace (frontier (markedMandelbrotSet z)) := by
  by_cases hz : z = 0
  · subst z
    exact MandelbrotBoundary.not_eulerCharacteristicZeroSpace
  have := infinite_connectedComponents_frontier_markedMandelbrotSet hz
  exact not_euler_of_infinite_connectedComponents

end TopologyByExample
