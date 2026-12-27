/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.BoundaryTopology
public import TopologyByExample.Theorems.CurveGroups
import TopologyByExample.Theorems.CurveHomology

/-!
# Fundamental group and first homology of the Mandelbrot boundary

The boundary is a compact locally path connected curve containing
arbitrarily small essential loops. Its fundamental group is nonabelian
and uncountable, and its first homology remains uncountable after
rationalisation. All integral homology groups are torsion-free and the
higher ones vanish.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.MandelbrotBoundary

attribute [local instance] dimAtMostOneSpace compactSpace connectedSpace

local instance : WeakHausdorffSpace MandelbrotBoundary :=
  ⟨fun _ _ _ _ _ hf ↦ (isCompact_range hf).isClosed⟩

/-- Integral homology of the boundary is torsion-free in every degree. -/
theorem torsionFreeHomologySpace : TorsionFreeHomologySpace MandelbrotBoundary :=
  CurveHomology.torsionFree

/-- All integral homology in degrees above one vanishes. -/
theorem subsingleton_higherHomology (n : ℕ) :
    Subsingleton (SingularHomology ℤ MandelbrotBoundary (n + 2)) :=
  CurveHomology.higher n

/-- Any two boundary points can be joined by a path in the boundary. -/
theorem pathConnectedSpace : PathConnectedSpace MandelbrotBoundary := by
  have := locallyPathConnectedSpace
  exact .of_locallyPathConnectedSpace

/-- Every fundamental group is uncountable. -/
theorem uncountable_fundamentalGroup (x : MandelbrotBoundary) :
    Uncountable (FundamentalGroup MandelbrotBoundary x) := by
  have := locallyPathConnectedSpace
  have := pathConnectedSpace
  exact not_countable_iff.mp fun h ↦ not_semiSimple
    ((semiSimple_iff_countable_fundamentalGroup_of_curve x).mpr h)

/-- The fundamental group is nonabelian. -/
theorem not_abelianFundamentalGroupSpace : ¬AbelianFundamentalGroupSpace MandelbrotBoundary := by
  have := pathConnectedSpace
  exact fun _ ↦ not_semiSimple (LocalHomotopy.semiSimple_of_local_no_circle
    PolishSpaces.locally_no_circle_of_abelian)

/-- Uncountably many loop classes survive abelianisation. -/
theorem uncountable_firstHomology : Uncountable (SingularHomology ℤ MandelbrotBoundary 1) := by
  have := locallyPathConnectedSpace
  have := pathConnectedSpace
  exact not_countable_iff.mp fun h ↦ not_semiSimple
    (semiSimple_iff_countable_firstHomology_of_curve.mpr h)

/-- Even rational first homology is uncountable. -/
theorem uncountable_rat_firstHomology :
    Uncountable (SingularHomology ℚ MandelbrotBoundary 1) := by
  have := locallyPathConnectedSpace
  have := pathConnectedSpace
  exact not_countable_iff.mp fun h ↦ not_semiSimple
    (semiSimple_iff_countable_rat_firstHomology_of_curve.mpr h)

/-- First homology is not finitely generated. -/
theorem not_finitelyGeneratedHomologySpace :
    ¬FinitelyGeneratedHomologySpace MandelbrotBoundary := by
  have := locallyPathConnectedSpace
  have := pathConnectedSpace
  exact fun h ↦ not_semiSimple (hasLocalArguments_of_fg_homology h).semiSimple

/-- The fundamental group is not finitely generated. -/
theorem not_finitelyGeneratedFundamentalGroupSpace :
    ¬FinitelyGeneratedFundamentalGroupSpace MandelbrotBoundary := by
  have := locallyPathConnectedSpace
  exact fun h ↦ not_semiSimple (semiSimple_iff_fg_of_curve.mpr h)

/-- The rational Betti numbers fail the finiteness requirement in the
definition of vanishing Euler characteristic. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace MandelbrotBoundary := by
  have := locallyPathConnectedSpace
  have := pathConnectedSpace
  exact fun h ↦ not_semiSimple (hasLocalArguments_of_euler_zero h).semiSimple

end TopologyByExample.MandelbrotBoundary
