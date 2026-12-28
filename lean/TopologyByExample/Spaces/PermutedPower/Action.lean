/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TrianglePair.Cover
public import TopologyByExample.Theorems.TriangleGroups.Permutation
public import TopologyByExample.Theorems.FlatBundle.Reindex

/-!
# The permuted power bundle and its covering action

Over the triangle fibre product manifold, permute seventeen copies of
the same manifold by the common permutation label. Above the bundle
the covering group also acts independently in each of these factors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.PermutedPower

open Letters (Gamma)

local notation "U" => PairedPlanes.Cover

/-- The covering space of the total space. -/
abbrev Universal := U × (Fin 17 → U)

/-- The action of the semidirect product combines independent deck
transformations of the factors with their permutation. -/
instance action : MulAction G Universal := FlatBundle.onProduct ρ U φ_apply

theorem action_apply (g : G) (z : Universal) :
    g • z = (g.right • z.1, fun i ↦ g.left i • z.2 ((ρ g.right)⁻¹ i)) := rfl

instance continuous_action : ContinuousConstSMul G Universal :=
  FlatBundle.continuous_onProduct ρ φ_apply U

end TopologyByExample.TriangleGroups.PermutedPower
