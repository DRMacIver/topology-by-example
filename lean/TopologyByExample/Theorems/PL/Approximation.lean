/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Geometric.Charts
public import TopologyByExample.Theorems.PL.Geometric.Triangulation
public import DifferentialGeometry.Topology.PiecewiseLinear.ApproximationManifold
import DifferentialGeometry.Topology.PiecewiseLinear.TriangulationExistence
import DifferentialGeometry.Topology.PiecewiseLinear.ChartGluing
import TopologyByExample.Crosswalk.AssertDecl

/-!
# From piecewise linear approximation to a finite triangulation

Use the chart gluing and polytope gluing theorems of the DifferentialGeometry
contributors in a dimension admitting PL approximation. The new atlas and
the original one give the same topology. Compare the resulting geometric
complex with the abstract realisation in barycentric coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open DifferentialGeometry.Topology.PiecewiseLinear

namespace TopologyByExample.PL

universe u

/-- In a dimension admitting PL approximation, a compact Hausdorff manifold
without boundary has a finite triangulation. -/
theorem finitelyTriangulable_of_plApproximation {n : ℕ} {X : Type u}
    [TopologicalSpace X] [T2Space X] [CompactSpace X]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) X] (h : PLApproximation.{u} n) :
    FinitelyTriangulable X := by
  rcases isEmpty_or_nonempty X with hX | hX
  · exact finitelyTriangulable_empty
  obtain ⟨C, hC⟩ := exists_chartedSpace_hasGroupoid_plGroupoid_of_plApproximation (X := X) h
  let := C
  have : HasGroupoid X (plGroupoid n) := hC
  obtain ⟨T⟩ := exists_pLPiece_univ (n := n) (X := X)
  exact finitelyTriangulable_of_geometric T.piece.finite_faces
    T.piece.continuousOn T.piece.bijOn

assert_standard_axioms finitelyTriangulable_of_plApproximation

end TopologyByExample.PL
