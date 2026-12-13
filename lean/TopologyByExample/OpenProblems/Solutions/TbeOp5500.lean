/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep29FWitnesses

/-!
# TBE-OP-5500: disjoint cubes times Baire space as a Polish witness

We prove
`FrontierMined.PolishSpacesRowMUA3x149NowhereLocallyCompactAndNotFiniteDimensionalAndCouHD7F2FC`:
there is a completely metrizable separable space that is nowhere locally compact, not
finite-dimensional, countable-dimensional.

The witness is the product of `DisjointCubes`, the disjoint union of the cubes `[0, 1]^n`
(`n ≥ 1`), with Baire space `ℕ^ℕ`. It is Polish, countable-dimensional (a product of
countable-dimensional spaces), not finite-dimensional (it contains closed copies of every cube), and
nowhere locally compact (Baire space is). A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5500

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5500 holds: the product of the disjoint union of the cubes `[0, 1]^n` with Baire space is
a completely metrizable separable space that is nowhere locally compact, not finite-dimensional,
countable-dimensional. -/
theorem proved :
    PolishSpacesRowMUA3x149NowhereLocallyCompactAndNotFiniteDimensionalAndCouHD7F2FC :=
  ⟨DisjointCubes × (ℕ → ℕ), inferInstance,
    Sweep29FWitnesses.cubesBaire_completelyMetrizable,
    Sweep29FWitnesses.cubesBaire_countableDimensional,
    Sweep29FWitnesses.cubesBaire_not_finiteDimensional,
    Sweep29FWitnesses.cubesBaire_nowhereLocallyCompact,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5500
