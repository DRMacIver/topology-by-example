/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.LeafBundle027
import Mathlib.Tactic.TypeStar

/-!
# Local arc connectedness of weak Hausdorff spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [WeakHausdorffSpace X]

/-- Subspaces of weak Hausdorff spaces are weak Hausdorff. -/
theorem WeakHausdorffSpace.subspace (V : Set X) : WeakHausdorffSpace V := by
  constructor
  intro K _ _ _ f hf
  have h := (WeakHausdorffSpace.isClosed_range (continuous_subtypeVal.comp hf)).preimage
    (continuous_subtypeVal (p := fun x ↦ x ∈ V))
  rwa [range_comp, Subtype.val_injective.preimage_image] at h

/-- A locally path connected weak Hausdorff space is locally arc connected. -/
theorem locallyArcConnectedSpace_of_weakHausdorff [LocallyPathConnectedSpace X] :
    LocallyArcConnectedSpace X := by
  refine ⟨fun x U hu hx ↦ ?_⟩
  let V := pathComponentIn U x
  let : PathConnectedSpace V :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponentIn hx)
  let := WeakHausdorffSpace.subspace V
  exact ⟨V, hu.pathComponentIn x, mem_pathComponentIn_self hx, pathComponentIn_subset,
    embedded_of_weak⟩

end TopologyByExample
