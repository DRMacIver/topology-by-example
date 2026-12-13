/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.DimensionGap.ProductCube
public import TopologyByExample.OpenProblems.Solutions.DimensionGap.Step
public import TopologyByExample.OpenProblems.Solutions.DimensionGap.Strata
public import TopologyByExample.OpenProblems.Solutions.DimensionGap.Sum

/-!
# A square that raises large inductive dimension

Lift one interval with a second interval as a parameter. Then lift the
second interval with the first lift as a parameter. This preserves the
covering dimension lower bound for the square. Each lifted interval has
large inductive dimension at most one, so their disjoint sum works.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.DimensionGap

open Solutions.TbeOp1242

/-- TBE-OP-1198. The disjoint sum of two interval lifts has a clopen
basis and large inductive dimension at most one. Its square contains
their product as a clopen subspace of covering dimension at least two. -/
theorem not_1198 : ¬ Opit1GeneralContinuaAlgCp.MrowkaMetricIndZeroSquareLargeInd := by
  let I := Fin 1 → unitInterval
  obtain ⟨X, _, _, hx, hi, h₁⟩ := exists_cube_lift (exists_step I) 1
  obtain ⟨Y, _, _, hy, hj, h₂⟩ := exists_cube_lift (exists_step X) 1
  refine sum_square hy hx hj.ind_le hi.ind_le fun h ↦ square_not_le (h₁ 1 ?_)
  exact coveringDimLe_of_homeomorph (Homeomorph.prodComm I X) (h₂ 1 h)

end TopologyByExample.OpenProblems.DimensionGap
