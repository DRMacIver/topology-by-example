/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.ThreeManifold
public import TopologyByExample.Theorems.CWCompactTheorems
public import TopologyByExample.Theorems.PL.Sphere.Boundary
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Triangulations of spheres and motion in manifold charts

The boundary of a simplex gives a finite triangulation of the ordinary sphere in
every dimension. For manifolds with a chosen charted-space structure, the motion
theorem also accepts the dimension of the model vector space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.PL

open scoped unitInterval
open FixedPointIndex

/-- The boundary of the standard simplex triangulates the unit sphere
in the coordinate space with the maximum norm. -/
def FiniteTriangulation.coordinateSphere (n : ℕ) :
    FiniteTriangulation (Metric.sphere (0 : Fin n → ℝ) 1) (Fin (n + 1)) :=
  ⟨simplexBoundary Finset.univ, (simplexBoundary_sphere (by simp)).some⟩

/-- A triangulation of the unit sphere in Euclidean space by the boundary
of the standard simplex. -/
def FiniteTriangulation.sphere (n : ℕ) :
    FiniteTriangulation (EuclSphere n) (Fin (n + 2)) :=
  (coordinateSphere (n + 1)).map (CWComplexes.piSphereHomeomorphEuclSphere n)

/-- Every Euclidean unit sphere has a finite triangulation. -/
theorem finitelyTriangulable_sphere (n : ℕ) :
    FinitelyTriangulable (EuclSphere n) :=
  (FiniteTriangulation.sphere n).finitelyTriangulable

/-- The motion theorem for a triangulated space charted over any
three-dimensional real normed space. -/
theorem Triangulation.motion_of_chartedSpace {X V : Type*} [TopologicalSpace X]
    (T : Triangulation X V) (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E] [ChartedSpace E X] (h : Module.finrank ℝ E = 3) :
    ∃ H : Isotopy X, ∀ t : I, 0 < t → ∀ x, H.map t x ≠ x := by
  apply T.motion_of_three
  intro x
  have hc : LocalModels.At x E := ⟨chartAt E x, mem_chart_source E x⟩
  rw [← h]
  exact hc.change (Module.finBasis ℝ E).equivFun.toContinuousLinearEquiv.toHomeomorph

assert_standard_axioms finitelyTriangulable_sphere
assert_standard_axioms Triangulation.motion_of_chartedSpace

end TopologyByExample.PL
