/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSupportModel
public import TopologyByExample.Theorems.SparseCubeProximal

/-!
# The proximal game for countable mixed products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.RankedSupports

/-- Retain the coordinates in S by truncating to the corresponding labels. -/
theorem Rich.truncates {V : Label → Prop} (h : Rich V) : h.model.Truncates := by
  intro x S
  obtain ⟨a, ha, hx⟩ := x.property
  obtain ⟨b, _, hb, hv⟩ := h.cut ha (Subtype.val '' S)
  refine ⟨⟨code b, b, hv, rfl⟩, funext fun d ↦ ?_⟩
  change code b d.val = S.indicator (fun e ↦ x.val e.val) d
  rw [← hx]
  have he : d.val ∈ Subtype.val '' S ↔ d ∈ S := Subtype.val_injective.mem_set_image
  by_cases hd : d ∈ S
  · rw [indicator_of_mem hd, Bool.eq_iff_iff, code_true, hb, mem_inter_iff, he,
      and_iff_left hd, code_true]
  rw [indicator_of_notMem hd]
  change code b d.val = false
  rw [Bool.eq_false_iff, ne_eq, code_true, hb, mem_inter_iff, he]
  exact fun hh ↦ hd hh.2

namespace Mixed

variable {J : Type} [Countable J] (k : J → Bool)

/-- Retain different sets of coordinates in each factor. -/
theorem truncates : (model k).Truncates :=
  SparseCube.Model.product_truncates (L := fun j ↦ (rich_rule (k j)).model)
    fun j ↦ (rich_rule (k j)).truncates

/-- The common point in a play can be restricted to the coordinates that occurred. -/
theorem proximal : ProximalSpace (Mixed k) := (model k).proximal (truncates k)

end Mixed

end TopologyByExample.RankedSupports
