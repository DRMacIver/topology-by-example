/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Approximation
import DifferentialGeometry.Topology.PiecewiseLinear.Approximation.Manifold
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Triangulation of compact topological three-manifolds

Use the PL approximation theorem of the DifferentialGeometry contributors
to change the original topological atlas into a PL atlas. The finite
complex for this new atlas still parametrises the original space.
No differentiable structure is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open DifferentialGeometry.Topology.PiecewiseLinear

namespace TopologyByExample.PL

variable {X : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X]

/-- A closed topological three-manifold admits a finite triangulation. -/
theorem finitelyTriangulable_of_chartedSpace_three
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) X] : FinitelyTriangulable X :=
  finitelyTriangulable_of_plApproximation plApproximation_three

/-- Moise triangulation with only local coordinates as input. -/
theorem finitelyTriangulable_of_three (h : ∀ x : X, LocalModels.At x (Fin 3 → ℝ)) :
    FinitelyTriangulable X := by
  let := (chartedSpace_of_coordinates h).some
  exact finitelyTriangulable_of_chartedSpace_three

assert_standard_axioms finitelyTriangulable_of_chartedSpace_three
assert_standard_axioms finitelyTriangulable_of_three

end TopologyByExample.PL
