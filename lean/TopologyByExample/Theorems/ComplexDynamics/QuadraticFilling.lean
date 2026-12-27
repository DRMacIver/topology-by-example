/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.UnicriticalFilling
public import TopologyByExample.Theorems.PlaneTopology.JordanDetection
public import TopologyByExample.Theorems.ComplexDynamics.MarkedSections
public import TopologyByExample.Theorems.ComplexDynamics.JuliaGraphs
import TopologyByExample.Theorems.ComplexDynamics.QuadraticContinuity

/-!
# Homotopy of bounded quadratic orbits

The starting point and parameter planes are both covered by the
Jordan filling criterion. Thus we can compute positive homotopy and
homology even at a Cremer parameter, and on disconnected parameter
sets of noncritical marks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TauCeti

namespace TopologyByExample

variable {c z : ℂ}

/-- Every filled quadratic Julia set fills its Jordan curves, with no
condition on the parameter. -/
theorem fillsJordanCurves_filledJuliaSet (c : ℂ) : FillsJordanCurves (filledJuliaSet c) :=
  Unicritical.fillsJordanCurves_filledSet (d := 2) one_lt_two c

/-- The same holds for the marked parameter sets. -/
theorem fillsJordanCurves_markedMandelbrotSet (z : ℂ) :
    FillsJordanCurves (markedMandelbrotSet z) :=
  Unicritical.fillsJordanCurves_markedLocus (d := 2) one_lt_two z

/-- Entire markings may depend on the parameter. -/
theorem fillsJordanCurves_quadraticSectionLocus {g : ℂ → ℂ} (hg : Differentiable ℂ g) :
    FillsJordanCurves (quadraticSectionLocus g) :=
  Unicritical.fillsJordanCurves_sectionLocus (d := 2) one_lt_two differentiable_id hg

/-- Entire parameter and starting point maps through the filled graph
have a preimage filling all its Jordan curves. -/
theorem fillsJordanCurves_preimage_quadraticFilledJuliaGraph {p a : ℂ → ℂ}
    (hp : Differentiable ℂ p) (ha : Differentiable ℂ a) :
    FillsJordanCurves ((fun t ↦ (p t, a t)) ⁻¹' quadraticFilledJuliaGraph) :=
  Unicritical.fillsJordanCurves_sectionLocus (d := 2) one_lt_two hp ha

/-- If there is no interior, the conclusion applies to the Julia set itself. -/
theorem fillsJordanCurves_juliaSet (hi : interior (filledJuliaSet c) = ∅) :
    FillsJordanCurves (juliaSet c) := by
  rw [juliaSet_eq_filledJuliaSet_iff.mpr hi]
  exact fillsJordanCurves_filledJuliaSet c

/-- Marked frontiers with empty corresponding interior also fill Jordan curves. -/
theorem fillsJordanCurves_frontier_markedMandelbrotSet
    (hi : interior (markedMandelbrotSet z) = ∅) :
    FillsJordanCurves (frontier (markedMandelbrotSet z)) := by
  rw [frontier, (isClosed_markedMandelbrotSet z).closure_eq, hi, sdiff_empty]
  exact fillsJordanCurves_markedMandelbrotSet z

/-- In particular, all positive singular homology groups of every filled
Julia set vanish. -/
theorem subsingleton_singularHomology_filledJuliaSet (c : ℂ) (R : Type) [CommRing R] (n : ℕ) :
    Subsingleton (SingularHomology R (filledJuliaSet c) (n + 1)) :=
  (fillsJordanCurves_filledJuliaSet c).subsingleton_singularHomology R n

/-- All positive homotopy groups of every filled Julia set vanish. -/
theorem subsingleton_homotopyGroup_filledJuliaSet (c : ℂ) (x : filledJuliaSet c)
    (n : ℕ) (hn : 0 < n) : Subsingleton (HomotopyGroup.Pi n (filledJuliaSet c) x) :=
  (fillsJordanCurves_filledJuliaSet c).subsingleton_homotopyGroup x n hn

/-- Positive homology also vanishes for the parameters of every fixed mark. -/
theorem subsingleton_singularHomology_markedMandelbrotSet (z : ℂ)
    (R : Type) [CommRing R] (n : ℕ) :
    Subsingleton (SingularHomology R (markedMandelbrotSet z) (n + 1)) :=
  (fillsJordanCurves_markedMandelbrotSet z).subsingleton_singularHomology R n

/-- Positive homotopy groups vanish on the parameter side too. -/
theorem subsingleton_homotopyGroup_markedMandelbrotSet (z : ℂ) (x : markedMandelbrotSet z)
    (n : ℕ) (hn : 0 < n) : Subsingleton (HomotopyGroup.Pi n (markedMandelbrotSet z) x) :=
  (fillsJordanCurves_markedMandelbrotSet z).subsingleton_homotopyGroup x n hn

end TopologyByExample
