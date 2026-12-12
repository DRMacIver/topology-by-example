/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.KnasterHyperspace.ForwardValues
public import TopologyByExample.OpenProblems.Solutions.KnasterHyperspace.Reverse

/-!
# Knaster’s fixed-point question for subcontinua

The square with a winding ray has the fixed-point property, while the hyperspace of its
subcontinua retracts onto a cone with a fixed-point-free map. This gives the negative answer
of S. B. Nadler Jr. and J. T. Rogers Jr., A note on hyperspaces and the fixed point property,
Colloquium Mathematicum 25 (1972), 255–257. The realization and coordinate formulas are proved
here.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open TopologyByExample Set Topology Filter Function
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.Knaster54.SpiralSquare
open Winding (Phase S)
noncomputable section

/-- The cone on the circle with a spiral is a retract of the hyperspace. Its fixed-point-free
self-map therefore supplies a fixed-point-free self-map of the hyperspace. -/
theorem hyperspace_not_fpp : ¬ OpenProblems.HasFixedPointProperty (Hyp X) := by
  apply Winding.not_fpp_from_coordinates j jc _ R Rc high high_cont
    (fun K => ⟨high_nn K, high_le K⟩) A Ac positive_angle_relation R_j high_j
  · intro p h
    exact A_j p (fun e => h ((R_j p).trans e))
  · intro p q
    change embedHyp (Winding.forward p) = embedHyp (Winding.forward q) ↔ _
    rw [embedHyp_closed.injective.eq_iff, Winding.forward_fibers]

/-- Knaster's fixed point property implication fails for the metric continuum consisting of the
square and the spiral. -/
theorem not_knaster_hyperspace :
    ¬ OpenProblems.ContinuaAndDimension.KnasterSubcontinuaHyperspaceFPP :=
  fun h => hyperspace_not_fpp (h X metricContinuum fixedPoint)

end
end TopologyByExample.OpenProblems.Solutions.Knaster54.SpiralSquare
