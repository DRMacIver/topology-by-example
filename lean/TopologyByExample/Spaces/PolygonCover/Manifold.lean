/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Signs
public import TopologyByExample.Spaces.PolygonCover.Charts
public import TopologyByExample.Spaces.SmallCover.CubeAspherical
public import TopologyByExample.Spaces.SmallCover.CubeCells
import TopologyByExample.Theorems.LeafBundle024
import all TopologyByExample.Theorems.EuclideanCharts

/-!
# Geometry of the pentagon-heptagon small cover

The free action passes the four-dimensional charts to the quotient.
The cubical decomposition gives a finite CW structure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

theorem cw : CWComplexSpace Space := CubeManifold.cwComplexSpace free

theorem compact : CompactSpace Space := inferInstance

theorem aspherical : AsphericalSpace Space :=
  CubeManifold.base_aspherical (fun _ _ ↦ graph_symm) free

/-- The quotient has local Euclidean coordinates of dimension four. -/
theorem charts : LocalModels.Charts Space (Fin 4 → ℝ) := by
  constructor
  intro x
  obtain ⟨y, rfl⟩ := covering.surjective x
  obtain ⟨d, hd, he⟩ := covering.isCoveringMap.isLocalHomeomorph y
  obtain ⟨e, hy⟩ := CubeManifold.full_chart fan_euclidean.some y
  rw [he]
  refine ⟨d.symm.trans e, d.map_source hd, ?_⟩
  change d.symm (d y) ∈ e.source
  rw [d.left_inv hd]
  exact hy

theorem manifold : LocalModels.Manifold false Space :=
  CubeManifold.base_manifold free fan_euclidean.some

theorem homogeneous : HomogeneousSpace Space := by
  have := connected
  exact LocalModels.homogeneous (LocalModels.dimension manifold)

end TopologyByExample.PolygonCover
