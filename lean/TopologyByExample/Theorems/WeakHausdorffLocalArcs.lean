/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle027
import Mathlib.Tactic.TypeStar

/-!
# Local arcs in weak Hausdorff spaces

Weak Hausdorffness passes to all subspaces, so a base of open path connected
neighbourhoods gives a base of arc connected ones.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.WeakHausdorffSpace

variable {X : Type*} [TopologicalSpace X] [WeakHausdorffSpace X]

/-- Weak Hausdorffness passes to an arbitrary subspace. -/
theorem subspace (s : Set X) : WeakHausdorffSpace s where
  out K _ _ _ f hf := by
    have h := WeakHausdorffSpace.isClosed_range (continuous_subtypeVal.comp hf)
    have he : range f = Subtype.val ⁻¹' range (Subtype.val ∘ f : K → X) := by
      ext x
      simp only [mem_range, mem_preimage, Function.comp_apply, Subtype.val_inj]
    rw [he]
    exact h.preimage continuous_subtypeVal

/-- In a weak Hausdorff space, local path connectedness supplies arbitrarily small
open arc connected neighbourhoods. -/
theorem locallyArcConnected [LocallyPathConnectedSpace X] : LocallyArcConnectedSpace X := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  let V := pathComponentIn U x
  have hV : IsPathConnected V := isPathConnected_pathComponentIn hx
  have : PathConnectedSpace V := isPathConnected_iff_pathConnectedSpace.mp hV
  have : WeakHausdorffSpace V := subspace V
  exact ⟨V, hU.pathComponentIn x, mem_pathComponentIn_self hx, pathComponentIn_subset,
    embedded_of_weak⟩

end TopologyByExample.WeakHausdorffSpace
