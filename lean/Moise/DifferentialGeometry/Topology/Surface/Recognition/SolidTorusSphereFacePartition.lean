/-
Adapted from DifferentialGeometry v1.0.0 for Topology by Example.
Keep only the formula for the squared norm in three dimensions.
Modified by Codex (OpenAI) under the direction of David R. MacIver.
-/
module

public import Mathlib.Analysis.InnerProductSpace.PiL2

@[expose] public section

set_option autoImplicit false

noncomputable section

open Set Function Topology Metric

namespace DifferentialGeometry.Topology.Surface

local notation "E3" => EuclideanSpace ℝ (Fin 3)
local notation "E2" => EuclideanSpace ℝ (Fin 2)

theorem norm_sq_three (v : E3) : ‖v‖ ^ 2 = v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 := by
  rw [EuclideanSpace.norm_eq, Real.sq_sqrt (Finset.sum_nonneg fun _ _ => sq_nonneg _),
    Fin.sum_univ_three]
  simp [Real.norm_eq_abs, sq_abs]

end DifferentialGeometry.Topology.Surface
