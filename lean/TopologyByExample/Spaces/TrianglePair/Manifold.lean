/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TrianglePair.Cover
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.LeafBundle024

/-!
# Four-dimensional charts on the triangle fibre product quotient

Take a local inverse of the covering map and compose with the global
coordinates on its domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.PairedPlanes

open LocalModels Topology

/-- Every point of the quotient has a four-dimensional Euclidean chart. -/
theorem charts : Charts Space (Fin 4 → ℝ) := by
  constructor
  intro x
  obtain ⟨y, rfl⟩ := covering.surjective x
  obtain ⟨d, hd, he⟩ := covering.isCoveringMap.isLocalHomeomorph y
  apply At.change (M := Cover) _ coordinates
  rw [he]
  exact ⟨d.symm, d.map_source hd⟩

theorem manifold : Manifold false Space := by
  have := t2
  have : SecondCountableTopology Space := ContinuousConstSMul.secondCountableTopology
  exact LocalModels.manifold ⟨4, charts.out⟩

theorem homogeneous : HomogeneousSpace Space := by
  have := t2
  have := connected
  exact LocalModels.homogeneous (dimension manifold)

end TopologyByExample.TriangleGroups.PairedPlanes
