/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PermutedPower.Cover
public import TopologyByExample.Spaces.PermutedPower.Complex
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.LeafBundle024

/-!
# Euclidean charts on the permuted power bundle

The universal covering projection is a local homeomorphism. Use the
coordinates upstairs to obtain seventy-two-dimensional charts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.PermutedPower

open LocalModels Topology

/-- A chart at each point of the total space. -/
theorem charts : Charts Space (Fin 72 → ℝ) := by
  constructor
  intro x
  obtain ⟨y, rfl⟩ := covering.surjective x
  obtain ⟨d, hd, he⟩ := covering.isCoveringMap.isLocalHomeomorph y
  apply At.change (M := Universal) _ coordinates
  rw [he]
  exact ⟨d.symm, d.map_source hd⟩

theorem manifold : Manifold false Space := by
  have := t2
  have : SecondCountableTopology Space := covering.isOpenQuotientMap.secondCountableTopology
  exact LocalModels.manifold ⟨72, charts.out⟩

theorem homogeneous : HomogeneousSpace Space := by
  have := t2
  have := connected
  exact LocalModels.homogeneous (dimension manifold)

assert_standard_axioms manifold
assert_standard_axioms homogeneous

end TopologyByExample.TriangleGroups.PermutedPower
