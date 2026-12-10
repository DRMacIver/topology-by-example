/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.KnasterHyperspace.Inputs

/-!
# The fixed-point property need not pass to the hyperspace of subcontinua

Knaster asked whether the fixed-point property of a metric continuum passes to the
Vietoris hyperspace of its nonempty subcontinua. The square with a winding ray gives
a counterexample. The authors of the published counterexample are S. B. Nadler Jr.
and J. T. Rogers Jr., *A note on hyperspaces and the fixed point property* (1972).

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0054

/-- A metric continuum can have the fixed-point property while its hyperspace of
nonempty subcontinua admits a fixed-point-free continuous self-map. -/
theorem disproved : ¬ ContinuaAndDimension.KnasterSubcontinuaHyperspaceFPP :=
  Knaster54.SpiralSquare.not_knaster_hyperspace

end TopologyByExample.OpenProblems.Solutions.TbeOp0054
