/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep29FIrrationalPlane

/-!
# TBE-OP-5515: the plane minus the rational pairs as a Polish witness

We prove
`FrontierMined.PolishSpacesRowMUA4x165ConnectedAndNotHasCountableDispersionSetAndNotLocaHAE4376`:
there is a completely metrizable separable space that is connected, not has a countable dispersion
set, not locally compact, dimension at most one.

The witness is the plane with the rational pairs removed: the points of `ℝ × ℝ` having at least
one irrational coordinate, a dense $G_\delta$ subset of the plane and hence Polish. It is
arc connected and locally arc connected, nowhere locally compact (so neither locally compact,
σ-compact nor compact), contains vertical segments (so it is not punctiform), is not
contractible, and has no countable dispersion set. It has covering dimension at most one, being
the union of the zero-dimensional sets of points with both coordinates irrational and with exactly
one rational coordinate (`Sweep29FIrrationalPlane.dimAtMostOne`). A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5515

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5515 holds: the plane with the rational pairs removed is a completely metrizable
separable space that is connected, not has a countable dispersion set, not locally compact,
dimension at most one. -/
theorem proved :
    PolishSpacesRowMUA4x165ConnectedAndNotHasCountableDispersionSetAndNotLocaHAE4376 :=
  ⟨IrrationalCoordinatePlane, inferInstance,
    inferInstance,
    Sweep29FIrrationalPlane.preconnected,
    Sweep29FIrrationalPlane.dimAtMostOne,
    irrationalCoordinatePlane_not_hasCountableDispersionSet,
    irrationalCoordinatePlane_not_locallyCompact,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5515
