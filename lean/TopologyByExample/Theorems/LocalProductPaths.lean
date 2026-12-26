/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProductPaths
import Mathlib.Tactic.TypeStar

/-!
# Local injective path connectedness in products

A path connected open set times a nontrivial injectively path connected open set
is injectively path connected. The second set is nontrivial as soon as it is
nonempty and the second factor has no isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ProductPaths

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A locally injectively path connected factor without isolated points suffices
if the other factor is locally path connected. -/
theorem local_right [LocallyPathConnectedSpace X] [LocallyInjectivelyPathConnectedSpace Y]
    (hY : ¬ HasIsolatedPoint Y) : LocallyInjectivelyPathConnectedSpace (X × Y) := by
  refine ⟨fun ⟨x, y⟩ W hW hw ↦ ?_⟩
  obtain ⟨A, B, hA, hB, hx, hy, hsub⟩ := isOpen_prod_iff.mp hW x y hw
  obtain ⟨U, ⟨hu, hxU, hU⟩, hUA⟩ := (isOpen_isPathConnected_basis x).mem_iff.mp (hA.mem_nhds hx)
  obtain ⟨V, hv, hyV, hVB, hV⟩ := LocallyInjectivelyPathConnectedSpace.exists_open y B hB hy
  have : PathConnectedSpace U := isPathConnected_iff_pathConnectedSpace.mp hU
  have : Nontrivial V := nontrivial_coe_sort.mpr <| (nontrivial_iff_ne_singleton hyV).mpr
    fun e ↦ hY ⟨y, e ▸ hv⟩
  exact ⟨U ×ˢ V, hu.prod hv, ⟨hxU, hyV⟩, (prod_mono hUA hVB).trans hsub,
    (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.prod U V)).mpr injective⟩

/-- The same criterion with the factors exchanged. -/
theorem local_left [LocallyPathConnectedSpace Y] [LocallyInjectivelyPathConnectedSpace X]
    (hX : ¬ HasIsolatedPoint X) : LocallyInjectivelyPathConnectedSpace (X × Y) :=
  (Homeomorph.locallyInjectivelyPathConnectedSpace_iff (Homeomorph.prodComm X Y)).mpr
    (local_right hX)

end TopologyByExample.ProductPaths
