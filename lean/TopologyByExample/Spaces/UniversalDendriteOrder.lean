/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.InfiniteComponentBoundaryOrder
public import TopologyByExample.Spaces.UniversalDendriteBranches

/-!
# Neighborhood order of universal-dendrite branch points

Finite-boundary neighborhoods exist, and no uniform finite bound holds at a branch point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.UniversalDendriteConstruction

open DendriteTheory

/-- Every neighborhood contains one with finite boundary, at every point of the actual dendrite. -/
theorem finite_boundary_basis (c : Space) {U : Set Space} (hU : IsOpen U) (hc : c ∈ U) :
    ∃ V : Set Space, IsOpen V ∧ c ∈ V ∧ V ⊆ U ∧ (frontier V).Finite := by
  let := metrizableSpaceMetric Space
  let : LocallyPathConnectedSpace Space := LocallyConnectedPaths.locallyPathConnectedSpace
  let : ArcConnectedSpace Space := Peano.arcConnectedSpace
  exact exists_finite_boundary_neighborhood dendriteSpace.2.2.2.2 c hU hc

/-- Every branch point has unbounded finite neighborhood-boundary order. -/
theorem branch_unbounded_boundary_order (c : Space) (hc : ¬AtMostTwoPunctureComponents c)
    (n : ℕ) : ∃ U : Set Space, IsOpen U ∧ c ∈ U ∧
      ∀ V : Set Space, IsOpen V → c ∈ V → V ⊆ U → Nonempty (Fin (n + 1) ↪ frontier V) := by
  let : Infinite (ConnectedComponents ({c}ᶜ : Set Space)) :=
    (infinite_components_iff_retainedPort c).mpr ((branch_iff_retainedPort c).mp hc)
  exact infinite_components_unbounded_boundaries c n

end TopologyByExample.UniversalDendriteConstruction
