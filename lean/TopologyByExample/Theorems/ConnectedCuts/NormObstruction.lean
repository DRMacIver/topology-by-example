/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.NormCover
public import TopologyByExample.Theorems.ConnectedCuts.Transfer
public import TopologyByExample.Theorems.ConnectedCuts.BlockHull
public import TopologyByExample.Theorems.ConnectedCuts.Periodic
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# The norm hull and the block hull are not Polishable

The same obstruction works for every group between the infinite-subspace
indicators and the restricted norm hull, even for the larger union of
restricted norm kernels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

theorem not_polishable_of_covered (E : Submodule Scalar Bits)
    (h : subgroup ≤ E) (hs : (E : Set Bits) ⊆ covered) : ¬ Polishable E := by
  let t : TopologicalSpace E := inferInstance
  let inc := E.subtype.toAddMonoidHom
  let c := fun (i : Coordinate) ↦ (show E →+ Scalar from {
    toFun := fun f ↦ f.val i
    map_zero' := rfl
    map_add' := fun _ _ ↦ rfl })
  have hc : ∀ i, Continuous (c i) := fun i ↦
    (continuous_apply i).comp continuous_subtypeVal
  rintro ⟨u, hu, hg, he⟩
  let : TopologicalSpace E := u
  have hi : Continuous inc := continuous_pi fun i ↦
    transfer_continuity (t := t) (c i) (hc i) u hu hg he
  apply not_range_covered inc hi
  · exact fun f hf ↦ ⟨⟨f, h hf⟩, rfl⟩
  · rintro _ ⟨x, rfl⟩
    exact hs x.property

theorem not_polishable_of_le_hull (E : Submodule Scalar Bits)
    (h : subgroup ≤ E) (hs : E ≤ hull) : ¬ Polishable E :=
  not_polishable_of_covered E h fun _ hf ↦ hull_covered (hs hf)

theorem hull_not_polishable : ¬ Polishable hull :=
  not_polishable_of_le_hull _ subgroup_le_hull le_rfl

theorem blockHull_not_polishable : ¬ Polishable blockHull :=
  not_polishable_of_le_hull _ subgroup_le_blockHull blockHull_le

end TopologyByExample.ConnectedCuts.Boolean
