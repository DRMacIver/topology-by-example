/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.BoundaryGroups
public import TopologyByExample.Theorems.ComplexDynamics.JuliaGraphSections
public import TopologyByExample.Theorems.PairLoops
import TopologyByExample.Theorems.RetractGroups
import TopologyByExample.Theorems.RigidCountableHomotopy

/-!
# Loop and homology obstructions over the Mandelbrot boundary

Any graph containing the quadratic Julia sets retracts onto
the Mandelbrot boundary when restricted to parameters there.
Consequently its fundamental groups and homology retain the
obstructions coming from the parameter space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample

/-- Restrict the parameter in a relation to the boundary of the
Mandelbrot set. -/
noncomputable abbrev overMandelbrotBoundary (R : Set (ℂ × ℂ)) : Set (ℂ × ℂ) :=
  R ∩ Prod.fst ⁻¹' frontier mandelbrotSet

namespace overMandelbrotBoundary

variable {R : Set (ℂ × ℂ)} (hr : quadraticJuliaGraph ⊆ R)

include hr

/-- Restricting to the boundary and then projecting has a continuous
section through fixed points in the Julia sets. -/
theorem retract :
    ∃ (i : C(MandelbrotBoundary, ↥(overMandelbrotBoundary R)))
      (r : C(↥(overMandelbrotBoundary R), MandelbrotBoundary)),
      LeftInverse r i ∧ (∀ p, (r p).val = p.val.1) ∧
        ∀ b, (i b).val.1 = b.val ∧ quadraticMap b.val (i b).val.2 = (i b).val.2 :=
  exists_juliaGraph_section hr isCompact_mandelbrotSet.isClosed.frontier_subset

/-- Each parameter has a point above it with uncountable fundamental group. -/
theorem uncountable_fundamentalGroup (c : MandelbrotBoundary) :
    ∃ p : overMandelbrotBoundary R, p.val.1 = c.val ∧
      Uncountable (FundamentalGroup (overMandelbrotBoundary R) p) := by
  obtain ⟨i, r, h, -, ht⟩ := retract hr
  exact ⟨i c, (ht c).1, uncountable_fundamentalGroup_of_retract i r h c
    (MandelbrotBoundary.uncountable_fundamentalGroup c)⟩

/-- Some loops fail to commute. -/
theorem not_abelianFundamentalGroupSpace :
    ¬AbelianFundamentalGroupSpace (overMandelbrotBoundary R) := by
  obtain ⟨i, r, h, -⟩ := retract hr
  intro
  exact MandelbrotBoundary.not_abelianFundamentalGroupSpace
    (abelianFundamentalGroupSpace_of_retract i r h)

/-- Finite generation of fundamental groups fails. -/
theorem not_finitelyGeneratedFundamentalGroupSpace :
    ¬FinitelyGeneratedFundamentalGroupSpace (overMandelbrotBoundary R) := by
  obtain ⟨i, r, h, -⟩ := retract hr
  intro
  exact MandelbrotBoundary.not_finitelyGeneratedFundamentalGroupSpace
    (fgFundamentalGroup_of_retract i r h)

/-- Semilocal simple connectivity fails. -/
theorem not_semiSimple : ¬LocalHomotopy.SemiSimple (overMandelbrotBoundary R) := by
  obtain ⟨i, r, h, -⟩ := retract hr
  exact fun H ↦ MandelbrotBoundary.not_semiSimple (H.of_retract i r h)

/-- Integral first homology contains an uncountable summand. -/
theorem uncountable_firstHomology :
    Uncountable (SingularHomology ℤ (overMandelbrotBoundary R) 1) := by
  obtain ⟨i, r, h, -⟩ := retract hr
  exact uncountable_singularHomology_of_retract ℤ 1 i r h
    MandelbrotBoundary.uncountable_firstHomology

/-- Rational first homology also contains an uncountable summand. -/
theorem uncountable_rat_firstHomology :
    Uncountable (SingularHomology ℚ (overMandelbrotBoundary R) 1) := by
  obtain ⟨i, r, h, -⟩ := retract hr
  exact uncountable_singularHomology_of_retract ℚ 1 i r h
    MandelbrotBoundary.uncountable_rat_firstHomology

/-- Integral homology fails finite generation. -/
theorem not_finitelyGeneratedHomologySpace :
    ¬FinitelyGeneratedHomologySpace (overMandelbrotBoundary R) := by
  obtain ⟨i, r, h, -⟩ := retract hr
  exact fun H ↦ MandelbrotBoundary.not_finitelyGeneratedHomologySpace
    (fgHomology_of_retract i r h H)

/-- Rational first homology prevents the finiteness required for
vanishing Euler characteristic. -/
theorem not_eulerCharacteristicZeroSpace :
    ¬EulerCharacteristicZeroSpace (overMandelbrotBoundary R) :=
  not_eulerCharacteristicZeroSpace_of_uncountable 1 (uncountable_rat_firstHomology hr)

end overMandelbrotBoundary

end TopologyByExample
