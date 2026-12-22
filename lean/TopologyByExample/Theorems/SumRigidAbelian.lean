/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionGroupMatches
import TopologyByExample.Spaces.RigidCWComponent

/-!
# Commuting homeomorphisms of a sum with a rigid space

If a connected summand matches a clopen subspace of the rigid summand,
it too must be rigid.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.IndependentProjection

open HomeoGroups

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Commutation survives adjoining a rigid space to a connected space. -/
theorem sum_rigid_connected_abelian (hx : RigidSpace X) (hc : PreconnectedSpace Y)
    (hy : AbelianHomeomorphismGroup Y) : AbelianHomeomorphismGroup (X ⊕ Y) := by
  refine (abelianHomeomorphismGroup_sum_iff X Y).mpr
    ⟨rigid_abelianHomeomorphismGroup, hy, ?_⟩
  rintro x y ⟨U, V, hu, hv, e, h, rfl⟩
  obtain rfl := hv.eq_univ ⟨_, (e ⟨x, h⟩).property⟩
  have : RigidSpace Y := (Homeomorph.rigidSpace_iff (e.trans (Homeomorph.Set.univ Y))).mp
    (RigidSpace.of_isClopen hu)
  exact ⟨fun f ↦ by rw [RigidSpace.out f]; rfl, fun g ↦ by rw [RigidSpace.out g]; rfl⟩

/-- The symmetric order of the summands. -/
theorem sum_connected_abelian_rigid (hc : PreconnectedSpace X) (hx : AbelianHomeomorphismGroup X)
    (hy : RigidSpace Y) : AbelianHomeomorphismGroup (X ⊕ Y) :=
  (Homeomorph.abelianHomeomorphismGroup_iff (Homeomorph.sumComm Y X)).mp
    (sum_rigid_connected_abelian hy hc hx)

end TopologyByExample.IndependentProjection
