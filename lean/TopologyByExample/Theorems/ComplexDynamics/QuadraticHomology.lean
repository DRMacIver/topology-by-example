/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticFilling
public import TopologyByExample.Theorems.PlaneTopology.ThinHomology
public import TopologyByExample.Theorems.PlaneTopology.JordanPaths
public import TopologyByExample.Theorems.ComponentCardinality
import TopologyByExample.Theorems.ComplexDynamics.QuadraticCantor
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements

/-!
# Groups of the dynamical and parameter boundaries

The frontiers have no higher homotopy or integral homology groups, with
no hypothesis of local connectedness. In the escaping case the shift
conjugacy also gives the rank of zeroth homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample

variable {c : ℂ}

/-- Frontiers of entire quadratic sections satisfy the curve group
conclusions even if the sections are unbounded. Continuity suffices. -/
theorem curveGroups_frontier_quadraticSectionLocus {g : ℂ → ℂ} (hg : Continuous g) :
    let S := frontier (quadraticSectionLocus g)
    AsphericalSpace S ∧ TorsionFreeFundamentalGroupSpace S ∧ CurveHomology.Conclusion S :=
  curveGroups_frontier (isClosed_quadraticSectionLocus hg)

/-- The same group calculations hold on every marked boundary. -/
theorem curveGroups_frontier_markedMandelbrotSet (z : ℂ) :
    let S := frontier (markedMandelbrotSet z)
    AsphericalSpace S ∧ TorsionFreeFundamentalGroupSpace S ∧ CurveHomology.Conclusion S :=
  curveGroups_frontier (isClosed_markedMandelbrotSet z)

/-- Regardless of the parameter, quadratic Julia sets are aspherical,
their fundamental groups and integral homology are torsion-free, and
there is no integral homology in degrees above one. -/
theorem curveGroups_juliaSet (c : ℂ) :
    AsphericalSpace (juliaSet c) ∧ TorsionFreeFundamentalGroupSpace (juliaSet c) ∧
      CurveHomology.Conclusion (juliaSet c) :=
  curveGroups_frontier (isCompact_filledJuliaSet c).isClosed

/-- For escaping parameters, zeroth homology of the Julia set has rank continuum. -/
theorem rank_H0_juliaSet_of_notMem (hc : c ∉ mandelbrotSet)
    (R : Type) [CommRing R] [Nontrivial R] :
    Module.rank R (SingularHomology R (juliaSet c) 0) = 𝔠 := by
  obtain ⟨e⟩ := homeomorph_cantor_of_notMem hc
  exact rank_singularHomology_zero_of_surjective_cantor e.continuous e.surjective R

/-- The same holds for the filled Julia set. -/
theorem rank_H0_filledJuliaSet_of_notMem (hc : c ∉ mandelbrotSet)
    (R : Type) [CommRing R] [Nontrivial R] :
    Module.rank R (SingularHomology R (filledJuliaSet c) 0) = 𝔠 := by
  rw [← juliaSet_eq_filledJuliaSet_of_notMem hc]
  exact rank_H0_juliaSet_of_notMem hc R

/-- A filled Julia set cannot have Euler characteristic zero. -/
theorem not_euler_filledJuliaSet (c : ℂ) : ¬EulerCharacteristicZeroSpace (filledJuliaSet c) := by
  have := (nonempty_filledJuliaSet c).to_subtype
  exact (fillsJordanCurves_filledJuliaSet c).not_euler

/-- A marked parameter set cannot have Euler characteristic zero. -/
theorem not_euler_markedMandelbrotSet (z : ℂ) :
    ¬EulerCharacteristicZeroSpace (markedMandelbrotSet z) := by
  have := (nonempty_markedMandelbrotSet z).to_subtype
  exact (fillsJordanCurves_markedMandelbrotSet z).not_euler

/-- If the filled set has empty interior, the Julia set has no positive
homology regardless of its local connectedness. -/
theorem subsingleton_singularHomology_juliaSet_of_empty (hi : interior (filledJuliaSet c) = ∅)
    (R : Type) [CommRing R] (n : ℕ) :
    Subsingleton (SingularHomology R (juliaSet c) (n + 1)) :=
  (fillsJordanCurves_juliaSet hi).subsingleton_singularHomology R n

end TopologyByExample
