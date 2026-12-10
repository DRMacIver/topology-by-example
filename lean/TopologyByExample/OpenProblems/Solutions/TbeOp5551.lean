/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.StronglyLocallyHomogeneousCdh

/-!
# TBE-OP-5551: `S¹ × ℝP³` is countable dense homogeneous

We prove `FrontierMined.PartialMatchCircleCrossRp3HasCountableDenseHomogeneous`: the product of
the circle and real projective three-space is countable dense homogeneous. The product is a
compact (so completely metrizable) CW-complex, finite-dimensional and homogeneous, so the
library's theorem `CWComplexes.cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous` makes
it strongly locally homogeneous; strongly locally homogeneous completely metrizable spaces are
countable dense homogeneous (a classical fact, here
`StronglyLocallyHomogeneousCdh.countableDenseHomogeneous_of_stronglyLocallyHomogeneous`). Not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5551

open TopologyByExample TopologyByExample.OpenProblems

/-- The circle is homogeneous: left multiplication in the circle group moves any point to any
other. -/
theorem circle_homogeneous : HomogeneousSpace Circle :=
  ⟨fun x y ↦ ⟨Homeomorph.mulLeft (y * x⁻¹), by simp⟩⟩

/-- TBE-OP-5551 holds: `S¹ × ℝP³` is countable dense homogeneous. -/
theorem proved : FrontierMined.PartialMatchCircleCrossRp3HasCountableDenseHomogeneous := by
  have : CWComplexSpace Circle := CWManifolds.circle_cwComplexSpace
  have : CWComplexSpace RealProjectiveThreeSpace :=
    CWManifolds.realProjectiveThreeSpace_cwComplexSpace
  have : CWComplexSpace (Circle × RealProjectiveThreeSpace) :=
    CWComplexes.prod_cwComplex_of_locallyCompact_left
  have : FiniteDimensionalSpace (Circle × RealProjectiveThreeSpace) :=
    CWComplexes.cw_compact_finiteDimensional
  have : HomogeneousSpace Circle := circle_homogeneous
  have : HomogeneousSpace RealProjectiveThreeSpace :=
    CWManifolds.realProjectiveThreeSpace_homogeneous
  have : HomogeneousSpace (Circle × RealProjectiveThreeSpace) := PolishSpaces.prod_homogeneous
  have : StronglyLocallyHomogeneousSpace (Circle × RealProjectiveThreeSpace) :=
    CWComplexes.cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous
  have : TopologicalSpace.MetrizableSpace (Circle × RealProjectiveThreeSpace) :=
    CWComplexes.cw_compact_metrizable
  have : TopologicalSpace.IsCompletelyMetrizableSpace (Circle × RealProjectiveThreeSpace) :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  exact StronglyLocallyHomogeneousCdh.countableDenseHomogeneous_of_stronglyLocallyHomogeneous

end TopologyByExample.OpenProblems.Solutions.TbeOp5551
