/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.DimensionGap.Transfer
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.DimTools.Basic

/-!
# Covering dimension of the product of two one-dimensional cubes

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.DimensionGap

/-- The product of two one-dimensional cubes has covering dimension at least two. -/
theorem square_not_le :
    ¬ CoveringDimLe 1 ((Fin 1 → unitInterval) × (Fin 1 → unitInterval)) := by
  let e := Homeomorph.funUnique (Fin 1) unitInterval
  intro h
  exact cube_not_le 1 (Solutions.TbeOp1242.coveringDimLe_of_homeomorph
    ((e.prodCongr e).trans Homeomorph.finTwoArrow.symm) h)

end TopologyByExample.OpenProblems.DimensionGap
